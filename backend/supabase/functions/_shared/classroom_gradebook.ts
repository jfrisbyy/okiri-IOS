// External job storage and artifact delivery attach this canonical binding to
// the original job. The service-side consumer only needs its worker credential.
import {
  CLASS_PROGRESS_COLUMNS,
  type ClassProgressDataset,
  type ClassProgressSnapshot,
  projectClassProgressSnapshot,
} from "./classroom_progress.ts";

export interface ClassroomGradebookRequest {
  jobId: string;
  grantId: string;
  classId: string;
  studentId?: string | null;
  from: string;
  until: string;
}

export interface ClassroomGradebookBinding extends Readonly<Omit<ClassroomGradebookRequest, "studentId">> {
  readonly actorId: string;
  readonly studentId: string | null;
  readonly subjectIds: readonly string[];
  readonly targetLanguage: string;
  readonly expiresAt: string;
}

export interface ClassroomGradebookActorDatabase {
  rpc(
    procedure: "authorize_classroom_gradebook",
    input: {
      p_job_id: string;
      p_staff_grant_id: string;
      p_class_id: string;
      p_student_id: string | null;
      p_from: string;
      p_until: string;
    },
  ): PromiseLike<{ data: unknown; error: unknown }>;
}

export interface ClassroomGradebookWorkerDatabase {
  rpc(
    procedure: "generate_classroom_gradebook" | "check_classroom_gradebook_delivery",
    input: { p_binding: ClassroomGradebookBinding },
  ): PromiseLike<{ data: unknown; error: unknown }>;
}

export interface ClassroomGradebookDataset {
  binding: ClassroomGradebookBinding;
  dataset: ClassProgressDataset;
}

export async function authorizeClassroomGradebook(
  actorDb: ClassroomGradebookActorDatabase,
  request: ClassroomGradebookRequest,
): Promise<ClassroomGradebookBinding | null> {
  const { data, error } = await actorDb.rpc("authorize_classroom_gradebook", {
    p_job_id: request.jobId,
    p_staff_grant_id: request.grantId,
    p_class_id: request.classId,
    p_student_id: request.studentId ?? null,
    p_from: request.from,
    p_until: request.until,
  });
  if (error) throw new Error("Classroom gradebook authorization unavailable", { cause: error });
  return data as ClassroomGradebookBinding | null;
}

const bindingFields = [
  "jobId",
  "actorId",
  "grantId",
  "classId",
  "studentId",
  "targetLanguage",
  "from",
  "until",
  "expiresAt",
] as const;

export async function generateClassroomGradebook(
  workerDb: ClassroomGradebookWorkerDatabase,
  binding: ClassroomGradebookBinding,
): Promise<ClassroomGradebookDataset | null> {
  const { data, error } = await workerDb.rpc("generate_classroom_gradebook", { p_binding: binding });
  if (error) throw new Error("Classroom gradebook generation unavailable", { cause: error });
  if (!data) return null;
  const generated = data as { binding: ClassroomGradebookBinding; snapshot: ClassProgressSnapshot };
  if (
    !generated.binding || !bindingFields.every((key) => generated.binding[key] === binding[key]) ||
    !Array.isArray(generated.binding.subjectIds) || generated.binding.subjectIds.length !== binding.subjectIds.length ||
    !generated.binding.subjectIds.every((id, index) => id === binding.subjectIds[index])
  ) return null;
  const projection = projectClassProgressSnapshot(generated.snapshot, {
    classId: binding.classId,
    targetLanguage: binding.targetLanguage,
    studentIds: binding.subjectIds,
    until: binding.until,
  });
  if (!projection) return null;
  return { binding: generated.binding, dataset: { columns: CLASS_PROGRESS_COLUMNS, rows: [...projection.rows, ...projection.activity] } };
}

// Call immediately before artifact delivery, including after opening storage.
export async function checkClassroomGradebookDelivery(
  workerDb: ClassroomGradebookWorkerDatabase,
  binding: ClassroomGradebookBinding,
): Promise<boolean> {
  const { data, error } = await workerDb.rpc("check_classroom_gradebook_delivery", { p_binding: binding });
  if (error) throw new Error("Classroom gradebook delivery verification unavailable", { cause: error });
  return data === true;
}
