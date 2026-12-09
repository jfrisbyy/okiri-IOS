import {
  type ClassExportBinding,
  ClassExportError,
  type ClassExportJob,
  type ClassProgressDatasetRow,
  sameClassExportBinding,
} from "../_shared/class_export.ts";
import type { Db } from "../_shared/runtime.ts";
import { resolveProgressGrant } from "./progress.ts";

export interface DelegatedProgressRequest {
  jobId: string;
  binding: ClassExportBinding;
  subjectIds: readonly string[];
}

export interface DelegatedProgressConfirmation {
  request: DelegatedProgressRequest;
  confirmationId: string;
  expiresAt: string;
  rows: ClassProgressDatasetRow[];
}

export interface DelegatedProgress {
  // The trusted operation must verify a delegation issued for this persisted job,
  // commit subject audits and its scoped snapshot together, and replay by job ID.
  confirmAndRead(request: DelegatedProgressRequest): Promise<DelegatedProgressConfirmation | null>;
}

export async function readDelegatedProgress(
  service: Db,
  delegation: DelegatedProgress,
  job: ClassExportJob,
  now: () => Date,
): Promise<DelegatedProgressConfirmation> {
  const { binding, id: jobId } = job;
  if (binding.mode !== "teacher" || binding.format !== "progress_csv" || !binding.scopeRevision) {
    throw new ClassExportError("forbidden");
  }
  const grant = await resolveProgressGrant(service, binding, now());
  const subjectIds = [...grant.studentIds].sort();
  const request = { jobId, binding, subjectIds };
  const confirmation = await delegation.confirmAndRead(structuredClone(request));
  if (!confirmation?.request?.binding?.scope || !confirmation.request.binding.window) {
    throw new ClassExportError("forbidden");
  }
  const expiry = Date.parse(confirmation.expiresAt);
  const actual = confirmation.request;
  const subjects = new Set(subjectIds);
  if (
    actual.jobId !== jobId || !sameClassExportBinding(binding, actual.binding) ||
    !Array.isArray(actual.subjectIds) || actual.subjectIds.length !== subjectIds.length ||
    actual.subjectIds.some((id) => typeof id !== "string") ||
    [...actual.subjectIds].sort().some((id, index) => id !== subjectIds[index]) ||
    typeof confirmation.confirmationId !== "string" ||
    !/^[a-zA-Z0-9_-]{1,128}$/.test(confirmation.confirmationId) ||
    typeof confirmation.expiresAt !== "string" || !(now().getTime() < expiry) || !Array.isArray(confirmation.rows) ||
    confirmation.rows.some((row) =>
      !row || row.class_id !== binding.classId || row.target_language !== binding.targetLanguage || !subjects.has(row.student_id)
    )
  ) throw new ClassExportError("forbidden");
  return confirmation;
}
