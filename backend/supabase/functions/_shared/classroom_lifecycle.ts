export type ClassroomLifecycleState = "provisioning" | "active" | "archiving" | "archived";

export interface ClassroomLifecycle {
  readonly id: string;
  readonly organization_id: string;
  readonly target_language: string;
  readonly lifecycle_state: ClassroomLifecycleState;
  readonly lifecycle_effective_at: string;
  readonly term_starts_at: string;
  readonly term_ends_at: string;
  readonly news_enabled: boolean;
  readonly policy_revision: number;
}

export interface ClassroomLifecycleReader {
  /** Service-only lookup by the requested class UUID. Transport errors must reject. */
  readClassroom(classId: string): Promise<ClassroomLifecycle | null>;
}

export function classroomIsActive(classroom: ClassroomLifecycle, at: Date): boolean {
  const instant = at.getTime();
  return classroom.lifecycle_state === "active" &&
    Date.parse(classroom.lifecycle_effective_at) <= instant &&
    Date.parse(classroom.term_starts_at) <= instant &&
    instant < Date.parse(classroom.term_ends_at);
}

/** Call alongside current grant checks. A missing, inactive, or foreign class is unavailable. */
export async function readActiveClassroom(
  reader: ClassroomLifecycleReader,
  classId: string,
  organizationId: string,
  at: Date,
): Promise<ClassroomLifecycle | null> {
  const classroom = await reader.readClassroom(classId);
  if (classroom?.id !== classId || classroom.organization_id !== organizationId || !classroomIsActive(classroom, at)) return null;
  return classroom;
}
