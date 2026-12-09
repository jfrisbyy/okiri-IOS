import type { ClassroomLifecycle, ClassroomLifecycleState } from "./classroom_lifecycle.ts";

export interface NewClassroom {
  readonly id: string;
  readonly organization_id: string;
  readonly name: string;
  readonly target_language: string;
  readonly target_level: "A1" | "A2" | "B1" | "B2" | "C1" | "C2";
  readonly grade: "K" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9" | "10" | "11" | "12" | "higher_ed" | "adult_programme";
  readonly term_starts_at: string;
  readonly term_ends_at: string;
  readonly news_enabled: boolean;
  readonly maturity_ceiling: 0 | 7 | 10 | 13 | 16;
  readonly blocked_flags: readonly string[];
}

export interface ClassroomManagementTransaction {
  /** Throws for a denied create or unavailable target language. */
  authorizeCreate(actor: string, candidate: NewClassroom): Promise<void>;
  /**
   * Insert on first use of the ID, then hold the row lock through commit.
   * Reuse the stored metadata when the same resource ID already exists.
   */
  lockOrInsertProvisioning(candidate: NewClassroom): Promise<ClassroomLifecycle>;
  /** Locks only the requested class and checks current archive authority, including on retries. */
  lockForArchive(actor: string, classId: string): Promise<ClassroomLifecycle>;
  /**
   * Creates the owner grant for a new class. For an existing one, verifies the actor
   * is the same owner and the operation can be retried. A pending row already
   * in storage cannot be claimed by knowing its ID. Runs in the class transaction.
   */
  ensureOwner(actor: string, classroom: ClassroomLifecycle): Promise<void>;
  /** Disable join codes and revoke classroom grants while holding the class lock. */
  revokeAccess(classroom: ClassroomLifecycle): Promise<void>;
  setLifecycle(classId: string, state: ClassroomLifecycleState): Promise<ClassroomLifecycle>;
}

export interface ClassroomManagementStore {
  /**
   * Commits the callback and its grant changes together or rolls them back on error.
   * Enrollment and join-code writers must take the same class lock and check
   * the active lifecycle before modifying access.
   */
  transaction<T>(run: (tx: ClassroomManagementTransaction) => Promise<T>): Promise<T>;
}

export class ClassroomLifecycleConflict extends Error {}

export async function createClassroom(
  store: ClassroomManagementStore,
  actor: string,
  candidate: NewClassroom,
): Promise<ClassroomLifecycle> {
  return await store.transaction(async (tx) => {
    await tx.authorizeCreate(actor, candidate);
    const classroom = await tx.lockOrInsertProvisioning(candidate);
    if (
      classroom.id !== candidate.id || classroom.organization_id !== candidate.organization_id ||
      classroom.target_language !== candidate.target_language
    ) throw new ClassroomLifecycleConflict("Classroom identity already in use");
    if (classroom.lifecycle_state !== "active" && classroom.lifecycle_state !== "provisioning") {
      throw new ClassroomLifecycleConflict("Classroom is closing or archived");
    }
    await tx.ensureOwner(actor, classroom);
    return classroom.lifecycle_state === "active" ? classroom : await tx.setLifecycle(classroom.id, "active");
  });
}

export async function archiveClassroom(
  store: ClassroomManagementStore,
  actor: string,
  classId: string,
): Promise<ClassroomLifecycle> {
  // Commit the protective state first. A failed cleanup leaves the class
  // inaccessible while the same operation retries.
  const closing = await store.transaction(async (tx) => {
    const classroom = await tx.lockForArchive(actor, classId);
    if (classroom.id !== classId) throw new ClassroomLifecycleConflict("Archive requires the requested classroom");
    if (classroom.lifecycle_state === "archived" || classroom.lifecycle_state === "archiving") return classroom;
    return await tx.setLifecycle(classId, "archiving");
  });
  if (closing.lifecycle_state === "archived") return closing;
  return await store.transaction(async (tx) => {
    const classroom = await tx.lockForArchive(actor, classId);
    if (classroom.id !== classId) throw new ClassroomLifecycleConflict("Archive requires the requested classroom");
    if (classroom.lifecycle_state === "archived") return classroom;
    if (classroom.lifecycle_state !== "archiving") throw new ClassroomLifecycleConflict("Classroom is not closing");
    await tx.revokeAccess(classroom);
    return await tx.setLifecycle(classId, "archived");
  });
}
