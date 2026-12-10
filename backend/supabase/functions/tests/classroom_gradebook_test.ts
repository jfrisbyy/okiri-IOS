import assert from "node:assert/strict";
import {
  authorizeClassroomGradebook,
  checkClassroomGradebookDelivery,
  type ClassroomGradebookBinding,
  type ClassroomGradebookWorkerDatabase,
  generateClassroomGradebook,
} from "../_shared/classroom_gradebook.ts";
import { CLASS_PROGRESS_COLUMNS } from "../_shared/classroom_progress.ts";

import type { ClassExportJob } from "../_shared/class_export.ts";
import { canDeliverGradebook, readDelegatedProgress, reserveGradebook } from "../class-export/delegated.ts";

const binding: ClassroomGradebookBinding = {
  jobId: "26000000-0000-4000-8000-000000000001",
  actorId: "25000000-0000-4000-8000-000000000002",
  grantId: "25000000-0000-4000-8000-00000000001a",
  classId: "10000000-0000-4000-8000-0000000000a1",
  studentId: null,
  subjectIds: ["25000000-0000-4000-8000-000000000004"],
  targetLanguage: "fr",
  from: "2026-12-02T00:00:00.000Z",
  until: "2026-12-06T00:00:00.000Z",
  expiresAt: "2026-12-07T00:00:00.000Z",
};

function snapshot(studentId = binding.subjectIds[0]) {
  return {
    classId: binding.classId,
    targetLanguage: binding.targetLanguage,
    assignments: [],
    activity: [{ studentId, attempts: 1, completions: 1, activeSeconds: 45 }],
  };
}

Deno.test("gradebook actor reserves a job while the worker generates and rechecks it without actor credentials", async () => {
  const authorized = await authorizeClassroomGradebook({
    rpc(name, input) {
      assert.equal(name, "authorize_classroom_gradebook");
      assert.deepEqual(input, {
        p_job_id: binding.jobId,
        p_staff_grant_id: binding.grantId,
        p_class_id: binding.classId,
        p_student_id: null,
        p_from: binding.from,
        p_until: binding.until,
      });
      return Promise.resolve({ data: binding, error: null });
    },
  }, binding);
  assert.deepEqual(authorized, binding);
  const worker: ClassroomGradebookWorkerDatabase = {
    rpc(name, input) {
      assert.deepEqual(input, { p_binding: binding });
      return Promise.resolve({
        data: name === "generate_classroom_gradebook" ? { binding, snapshot: snapshot() } : true,
        error: null,
      });
    },
  };
  const generated = await generateClassroomGradebook(worker, binding);
  assert(generated);
  assert.deepEqual(generated.dataset.columns, CLASS_PROGRESS_COLUMNS);
  assert.equal(generated.dataset.rows[0].active_seconds, 45);
  assert(await checkClassroomGradebookDelivery(worker, binding));
});

Deno.test("gradebook output is withheld on a changed binding, cross-subject rows, or failed audit", async () => {
  const rpc = (data: unknown, error: unknown = null): ClassroomGradebookWorkerDatabase => ({
    rpc: () => Promise.resolve({ data, error }),
  });
  for (
    const data of [
      null,
      { binding: { ...binding, until: binding.from }, snapshot: snapshot() },
      { binding: { ...binding, subjectIds: [] }, snapshot: snapshot() },
      { binding, snapshot: snapshot("different-subject") },
    ]
  ) {
    assert.equal(await generateClassroomGradebook(rpc(data), binding), null);
  }
  const auditError = { code: "OK550" };
  await assert.rejects(generateClassroomGradebook(rpc(null, auditError), binding), {
    message: "Classroom gradebook generation unavailable",
    cause: auditError,
  });
  assert.equal(await checkClassroomGradebookDelivery(rpc(false), binding), false);
});

Deno.test("export reservation uses the saved job identity and checks it again before generation and delivery", async () => {
  const job: ClassExportJob = {
    id: binding.jobId,
    requestId: "replayed-request",
    binding: {
      accountId: binding.actorId,
      grantId: binding.grantId,
      schoolId: "school",
      classId: binding.classId,
      mode: "teacher",
      format: "progress_csv",
      scope: { kind: "class" },
      targetLanguage: binding.targetLanguage,
      mediaGrantId: null,
      window: { start: binding.from, end: binding.until },
      schemaVersion: 1,
    },
    createdAt: binding.until,
    expiresAt: binding.expiresAt,
    state: "queued",
    attempts: 0,
    revision: 0,
    snapshot: null,
  };
  const actor = {
    rpc: (_procedure: string, input: { p_job_id: string }) => {
      assert.equal(input.p_job_id, job.id);
      return Promise.resolve({ data: binding, error: null });
    },
  };
  const gradebook = await reserveGradebook(actor, job);
  assert.deepEqual(gradebook, binding);
  const calls: string[] = [];
  const worker: ClassroomGradebookWorkerDatabase = {
    rpc(name, { p_binding }) {
      calls.push(name);
      assert.deepEqual(p_binding, binding);
      const data = name === "generate_classroom_gradebook" ? { binding, snapshot: snapshot() } : true;
      return Promise.resolve({ data, error: null });
    },
  };
  for (
    const candidate of [job, { ...job, gradebook: null }, { ...job, gradebook, id: "different-job" }, {
      ...job,
      gradebook,
      expiresAt: binding.until,
    }, { ...job, gradebook, binding: { ...job.binding, grantId: "replacement" } }]
  ) {
    await assert.rejects(readDelegatedProgress(worker, candidate), /forbidden/);
    assert.equal(await canDeliverGradebook(worker, candidate), false);
  }
  assert.deepEqual(calls, []);
  const saved = { ...job, gradebook };
  assert.equal((await readDelegatedProgress(worker, saved)).confirmationId, job.id);
  assert.equal(await canDeliverGradebook(worker, saved), true);
  assert.deepEqual(calls, ["generate_classroom_gradebook", "check_classroom_gradebook_delivery"]);
});
