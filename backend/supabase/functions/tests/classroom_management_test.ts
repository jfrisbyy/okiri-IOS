import { deepStrictEqual, equal, rejects } from "node:assert/strict";
import { type ClassroomLifecycle, readActiveClassroom } from "../_shared/classroom_lifecycle.ts";
import {
  archiveClassroom,
  type ClassroomManagementStore,
  type ClassroomManagementTransaction,
  createClassroom,
  type NewClassroom,
} from "../_shared/classroom_management.ts";

const teacher = "synthetic-teacher";
const student = "synthetic-student";
const classA: NewClassroom = {
  id: "10000000-0000-4000-8000-0000000000a1",
  organization_id: "10000000-0000-4000-8000-000000000010",
  name: "Synthetic French A",
  target_language: "fr",
  target_level: "A2",
  grade: "higher_ed",
  term_starts_at: "2026-09-01T00:00:00Z",
  term_ends_at: "2027-01-31T00:00:00Z",
  news_enabled: false,
  maturity_ceiling: 16,
  blocked_flags: [],
};
const classB = { ...classA, id: "10000000-0000-4000-8000-0000000000b1", name: "Synthetic French B", news_enabled: true };
const now = new Date("2026-12-08T12:00:00Z");

class FixtureStore implements ClassroomManagementStore {
  private classrooms = new Map<string, ClassroomLifecycle>();
  private owners = new Map<string, string>();
  private codes = new Set<string>();
  failActivation = false;
  failRevocation = false;
  archiveRedirect?: string;

  readClassroom = (id: string) => Promise.resolve(this.classrooms.get(id) ?? null);

  get classCount() {
    return this.classrooms.size;
  }

  get ownerCount() {
    return this.owners.size;
  }

  async enrollWithCode(classId: string): Promise<boolean> {
    return this.codes.has(classId) &&
      await readActiveClassroom(this, classId, classA.organization_id, now) !== null;
  }

  issueCode(classId: string) {
    this.codes.add(classId);
  }

  async transaction<T>(run: (tx: ClassroomManagementTransaction) => Promise<T>): Promise<T> {
    const classrooms = new Map(this.classrooms);
    const owners = new Map(this.owners);
    const codes = new Set(this.codes);
    const result = await run({
      authorizeCreate: (actor) => actor === teacher ? Promise.resolve() : Promise.reject(new Error("denied")),
      lockOrInsertProvisioning: (candidate) => {
        const classroom = classrooms.get(candidate.id) ?? {
          ...candidate,
          lifecycle_state: "provisioning",
          lifecycle_effective_at: now.toISOString(),
          policy_revision: 1,
        };
        classrooms.set(candidate.id, classroom);
        return Promise.resolve(classroom);
      },
      lockForArchive: (actor, id) => {
        const classroom = classrooms.get(this.archiveRedirect ?? id);
        // The fixture uses an organization manager that can still reconcile
        // after class grants have been revoked.
        return classroom && actor === teacher ? Promise.resolve(classroom) : Promise.reject(new Error("denied"));
      },
      ensureOwner: (actor, classroom) => {
        const current = owners.get(classroom.id);
        if (current && current !== actor) return Promise.reject(new Error("denied"));
        owners.set(classroom.id, actor);
        return Promise.resolve();
      },
      revokeAccess: (classroom) => {
        codes.delete(classroom.id);
        owners.delete(classroom.id);
        return this.failRevocation ? Promise.reject(new Error("cleanup interrupted")) : Promise.resolve();
      },
      setLifecycle: (id, state) => {
        const classroom = classrooms.get(id)!;
        if (state === "active" && this.failActivation) return Promise.reject(new Error("activation interrupted"));
        const updated = { ...classroom, lifecycle_state: state, policy_revision: classroom.policy_revision + 1 };
        classrooms.set(id, updated);
        return Promise.resolve(updated);
      },
    });
    this.classrooms = classrooms;
    this.owners = owners;
    this.codes = codes;
    return result;
  }
}

Deno.test("failed activation rolls back the classroom and owner grant, then retry creates both once", async () => {
  const store = new FixtureStore();
  await rejects(createClassroom(store, student, classA), { message: "denied" });
  store.failActivation = true;
  await rejects(createClassroom(store, teacher, classA), { message: "activation interrupted" });
  equal(store.classCount, 0);
  equal(store.ownerCount, 0);

  store.failActivation = false;
  const created = await createClassroom(store, teacher, classA);
  equal(created.lifecycle_state, "active");
  deepStrictEqual(await createClassroom(store, teacher, classA), created);
  deepStrictEqual(await createClassroom(store, teacher, { ...classA, news_enabled: true }), created);
  equal(store.classCount, 1);
  equal(store.ownerCount, 1);
});

Deno.test("an interrupted archive refuses access and code enrollment while another French class stays active", async () => {
  const store = new FixtureStore();
  await createClassroom(store, teacher, classA);
  await createClassroom(store, teacher, classB);
  store.issueCode(classA.id);
  store.issueCode(classB.id);
  equal(await store.enrollWithCode(classA.id), true);
  await rejects(archiveClassroom(store, student, classA.id), { message: "denied" });
  store.archiveRedirect = classB.id;
  await rejects(archiveClassroom(store, teacher, classA.id), { message: "Archive requires the requested classroom" });
  store.archiveRedirect = undefined;

  store.failRevocation = true;
  await rejects(archiveClassroom(store, teacher, classA.id), { message: "cleanup interrupted" });
  equal((await store.readClassroom(classA.id))?.lifecycle_state, "archiving");
  equal(await store.enrollWithCode(classA.id), false);
  equal(await store.enrollWithCode(classB.id), true);

  store.failRevocation = false;
  const archived = await archiveClassroom(store, teacher, classA.id);
  equal(archived.lifecycle_state, "archived");
  deepStrictEqual(await archiveClassroom(store, teacher, classA.id), archived);
  equal(store.ownerCount, 1);
  equal(await store.enrollWithCode(classA.id), false);
  equal(await store.enrollWithCode(classB.id), true);
});
