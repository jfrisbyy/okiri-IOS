import { deepStrictEqual, equal, rejects } from "node:assert/strict";
import { type ClassroomLifecycle, readActiveClassroom } from "../_shared/classroom_lifecycle.ts";

const A: ClassroomLifecycle = {
  id: "10000000-0000-4000-8000-0000000000a1",
  organization_id: "10000000-0000-4000-8000-000000000010",
  target_language: "fr",
  lifecycle_state: "active",
  lifecycle_effective_at: "2026-09-01T00:00:00Z",
  term_starts_at: "2026-09-01T00:00:00Z",
  term_ends_at: "2027-01-31T00:00:00Z",
  news_enabled: false,
  policy_revision: 1,
};
const B: ClassroomLifecycle = {
  ...A,
  id: "10000000-0000-4000-8000-0000000000b1",
  news_enabled: true,
};
const at = new Date("2026-12-08T12:00:00Z");

Deno.test("reads the exact class and organization when two French classrooms have different policy", async () => {
  const rows = new Map([[A.id, A], [B.id, B]]);
  const reader = { readClassroom: (id: string) => Promise.resolve(rows.get(id) ?? null) };
  deepStrictEqual(await readActiveClassroom(reader, A.id, A.organization_id, at), A);
  deepStrictEqual(await readActiveClassroom(reader, B.id, B.organization_id, at), B);
  equal(await readActiveClassroom(reader, A.id, "different-organization", at), null);
  equal(await readActiveClassroom({ readClassroom: () => Promise.resolve(B) }, A.id, A.organization_id, at), null);
});

Deno.test("refuses pending lifecycle changes and expired classes", async () => {
  for (const lifecycle_state of ["provisioning", "archiving", "archived"] as const) {
    const reader = { readClassroom: () => Promise.resolve({ ...A, lifecycle_state }) };
    equal(await readActiveClassroom(reader, A.id, A.organization_id, at), null);
  }
  const reader = { readClassroom: () => Promise.resolve(A) };
  equal(await readActiveClassroom(reader, A.id, A.organization_id, new Date(A.term_ends_at)), null);
  equal(await readActiveClassroom(reader, A.id, A.organization_id, new Date("2026-08-31T23:59:59Z")), null);
});

Deno.test("propagates lookup failures so no fallback classroom is used", async () => {
  const reader = { readClassroom: () => Promise.reject(new Error("service unavailable")) };
  await rejects(readActiveClassroom(reader, A.id, A.organization_id, at), { message: "service unavailable" });
});
