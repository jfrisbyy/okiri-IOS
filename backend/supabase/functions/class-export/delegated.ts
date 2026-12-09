import { ClassExportError, type ClassExportJob } from "../_shared/class_export.ts";
import {
  authorizeClassroomGradebook,
  checkClassroomGradebookDelivery,
  type ClassroomGradebookActorDatabase,
  type ClassroomGradebookBinding,
  type ClassroomGradebookWorkerDatabase,
  generateClassroomGradebook,
} from "../_shared/classroom_gradebook.ts";

function matchesJob(job: ClassExportJob, gradebook: ClassroomGradebookBinding): boolean {
  const binding = job.binding;
  return binding.mode === "teacher" && binding.format === "progress_csv" && binding.mediaGrantId === null &&
    binding.scope.kind !== "incident" && gradebook.jobId === job.id && gradebook.actorId === binding.accountId &&
    gradebook.grantId === binding.grantId && gradebook.classId === binding.classId && gradebook.targetLanguage === binding.targetLanguage &&
    gradebook.studentId === (binding.scope.kind === "student" ? binding.scope.studentId : null) &&
    gradebook.from === binding.window.start && gradebook.until === binding.window.end;
}

export async function reserveGradebook(actor: ClassroomGradebookActorDatabase, job: ClassExportJob) {
  const { binding } = job;
  const gradebook = await authorizeClassroomGradebook(actor, {
    jobId: job.id,
    classId: binding.classId,
    grantId: binding.grantId,
    studentId: binding.scope.kind === "student" ? binding.scope.studentId : null,
    from: binding.window.start,
    until: binding.window.end,
  });
  if (!gradebook || !matchesJob(job, gradebook)) throw new ClassExportError("forbidden");
  return gradebook;
}

// The worker receives only the persisted signed-in reservation. S10 checks the original
// grant revision and complete subject set and commits the snapshot with its subject audits.
export async function readDelegatedProgress(worker: ClassroomGradebookWorkerDatabase, job: ClassExportJob) {
  const gradebook = job.gradebook;
  if (!gradebook || !matchesJob(job, gradebook) || gradebook.expiresAt !== job.expiresAt) throw new ClassExportError("forbidden");
  const result = await generateClassroomGradebook(worker, gradebook);
  if (!result) throw new ClassExportError("forbidden");
  return { confirmationId: gradebook.jobId, rows: result.dataset.rows };
}

export function canDeliverGradebook(worker: ClassroomGradebookWorkerDatabase, job: ClassExportJob): Promise<boolean> {
  const gradebook = job.gradebook;
  if (!gradebook || !matchesJob(job, gradebook) || gradebook.expiresAt !== job.expiresAt) return Promise.resolve(false);
  return checkClassroomGradebookDelivery(worker, gradebook);
}
