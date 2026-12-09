import assert from "node:assert/strict";
import {
  type ClassExportAttachment,
  type ClassExportAudit,
  type ClassExportDiscussionRow,
  type ClassExportJob,
  type ClassExportPorts,
  type ClassExportProgressRow,
  type ClassExportRequest,
  ClassExportService,
  type ClassExportSession,
  type ClassExportSnapshot,
} from "../_shared/class_export.ts";

const decoder = new TextDecoder();
const mediaBytes = Uint8Array.from(
  atob(
    "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aGhoAAAAASUVORK5CYII=",
  ),
  (byte) => byte.charCodeAt(0),
);
const TIME = "2026-12-03T12:00:00.000Z";
const A = { classId: "A", schoolId: "school", targetLanguage: "fr" };
const WINDOW = { start: "2026-12-01T00:00:00Z", end: "2026-12-05T00:00:00Z" };
const teacherA = { accountId: "teacher", classId: "A", reauthentication: "synthetic-mfa" };
const teacherB = { ...teacherA, classId: "B" };
const personal = { ...teacherA, classId: null };
const adminA = { accountId: "admin", classId: "A", reauthentication: "synthetic-mfa" };
const request = (overrides: Partial<ClassExportRequest> = {}): ClassExportRequest => ({
  requestId: "request",
  classId: "A",
  format: "progress_csv",
  mode: "teacher",
  scope: { kind: "class" },
  window: WINDOW,
  includeMedia: false,
  ...overrides,
});
const discussion = (overrides: Partial<ClassExportRequest> = {}): ClassExportRequest =>
  request({ format: "discussion_zip", mode: "school_admin", ...overrides });

const available = {
  id: "picture",
  mediaType: "image/png",
  status: "available",
  caption: 'Synthetic caption, "A"',
  description: "School exercise image",
  storageUrl: "https://private.example/synthetic/durable-storage-path",
} as const;
const revoked: ClassExportAttachment = { id: "revoked-upload", mediaType: "image/png", status: "revoked" };

function row(overrides: Partial<ClassExportDiscussionRow> = {}): ClassExportDiscussionRow {
  return {
    ...A,
    id: "teacher-post",
    authorId: "teacher",
    createdAt: TIME,
    kind: "post",
    parentId: null,
    status: "live",
    body: "Synthetic Class A prompt",
    attachments: [available, revoked],
    ...overrides,
  };
}

function progress(
  overrides: Partial<ClassExportProgressRow["row"]> = {},
  scope: Partial<Omit<ClassExportProgressRow, "row">> = {},
): ClassExportProgressRow {
  return {
    schoolId: A.schoolId,
    window: WINDOW,
    ...scope,
    row: {
      row_kind: "assignment",
      class_id: A.classId,
      target_language: A.targetLanguage,
      student_id: "student1",
      assignment_id: ' \t=1,"synthetic"\ncontinuation',
      due_at: TIME,
      status: "completed",
      late: false,
      completed_at: TIME,
      attempted: true,
      attempts: 3,
      completions: null,
      first_attempt_accuracy: 0.8,
      mastered: true,
      active_seconds: 30,
      ...overrides,
    },
  };
}

function join(chunks: readonly Uint8Array[]): Uint8Array {
  const bytes = new Uint8Array(chunks.reduce((length, chunk) => length + chunk.byteLength, 0));
  let offset = 0;
  for (const chunk of chunks) {
    bytes.set(chunk, offset);
    offset += chunk.byteLength;
  }
  return bytes;
}

function unzip(bytes: Uint8Array): Map<string, Uint8Array> {
  const read = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  const end = bytes.byteLength - 22;
  assert.equal(read.getUint32(end, true), 0x06054b50);
  const count = read.getUint16(end + 10, true);
  let central = read.getUint32(end + 16, true);
  const entries = new Map<string, Uint8Array>();
  for (let index = 0; index < count; index++) {
    assert.equal(read.getUint32(central, true), 0x02014b50);
    const size = read.getUint32(central + 24, true);
    const nameLength = read.getUint16(central + 28, true);
    const name = decoder.decode(bytes.subarray(central + 46, central + 46 + nameLength));
    const local = read.getUint32(central + 42, true);
    assert.equal(read.getUint32(local, true), 0x04034b50);
    const start = local + 30 + read.getUint16(local + 26, true) + read.getUint16(local + 28, true);
    const descriptor = start + size;
    assert.equal(read.getUint32(descriptor, true), 0x08074b50);
    assert.equal(read.getUint32(descriptor + 4, true), read.getUint32(central + 16, true));
    assert.equal(read.getUint32(descriptor + 12, true), size);
    entries.set(name, bytes.slice(start, start + size));
    central += 46 + nameLength;
  }
  assert.equal(central, end);
  return entries;
}

function fixture() {
  const storageSetting = { name: "env", variable: "OKIRI_EXPORT_TEST_STORE" } as const;
  const storageRoot = Deno.permissions?.querySync(storageSetting).state === "granted" && Deno.env.get(storageSetting.variable);
  const privateDirectory = storageRoot ? Deno.makeTempDirSync({ dir: storageRoot, prefix: "export-fixture-" }) : null;
  const sourceMedia = privateDirectory ? privateDirectory + "/source.png" : null;
  if (sourceMedia) Deno.writeFileSync(sourceMedia, mediaBytes, { mode: 0o600 });
  function artifactPath(job: ClassExportJob): string {
    return privateDirectory + "/" + job.id + (job.binding.format === "progress_csv" ? ".csv" : ".zip");
  }
  const jobs = new Map<string, ClassExportJob>();
  const requests = new Map<string, string>();
  const snapshots = new Map<string, {
    snapshot: ClassExportSnapshot;
    progress: ClassExportProgressRow[];
    discussion: ClassExportDiscussionRow[];
  }>();
  const artifacts = new Map<string, Uint8Array>();
  const audit: ClassExportAudit[] = [];
  const roles = new Map([["teacher:A:teacher", "teacher-A"], ["teacher:B:teacher", "teacher-B"], [
    "admin:A:school_admin",
    "admin-A",
  ], ["teacher:A:incident", "incident-A"]]);
  const state = {
    mediaGrant: "media-admin-A" as string | null,
    today: new Date(TIME),
    retained: true,
    failAudit: false,
    failWrites: 0,
    artifactOpens: 0,
    artifactWrites: 0,
    artifactBytesRead: 0,
    mediaReads: 0,
    snapshotsOpened: 0,
    duringOpen: () => {},
    beforeStore: (_job: ClassExportJob): void => {},
    progress: [
      progress(),
      progress({ assignment_id: "B-PROGRESS", class_id: "B" }),
      progress({ assignment_id: "PERSONAL-PROGRESS" }, { schoolId: "" }),
      progress({ assignment_id: "WRONG-LANGUAGE", target_language: "de" }),
      progress({ assignment_id: "OUTSIDE-WINDOW" }, { window: { ...WINDOW, start: WINDOW.end } }),
      progress({ assignment_id: "ordinary", student_id: "student2" }),
    ],
    discussion: [
      row(),
      row({ id: "reply", authorId: "student1", kind: "reply", parentId: "teacher-post", body: "First student", attachments: [] }),
      row({ id: "held-record", status: "held", incidentId: "incident-1", body: "REDACTED_CLASS_BODY", attachments: [available] }),
      row({ id: "removed-record", status: "removed", incidentId: "incident-2", body: "REDACTED_INCIDENT_BODY", attachments: [] }),
      row({ id: "B-POST", classId: "B", body: "B-ONLY-BODY", attachments: [available] }),
      row({ id: "PERSONAL-POST", schoolId: "", body: "PERSONAL-BODY" }),
    ],
  };
  let nextJobId = 0;
  const ports: ClassExportPorts = {
    now: () => state.today,
    limits: { maxAttempts: 3, artifactLifetimeMs: 24 * 60 * 60_000 },
    newJobId: () => "job-" + ++nextJobId,
    reauthenticate: (session) => Promise.resolve(session.reauthentication === "synthetic-mfa"),
    authorize: (input) => {
      const grantId = roles.get([input.accountId, input.classId, input.mode].join(":"));
      if (!grantId || (input.includeMedia && !state.mediaGrant)) return Promise.resolve(null);
      return Promise.resolve({
        accountId: input.accountId,
        schoolId: "school",
        classId: input.classId,
        targetLanguage: input.classId === "A" ? "fr" : "de",
        mode: input.mode,
        scope: input.scope,
        grantId,
        mediaGrantId: input.includeMedia ? state.mediaGrant : null,
      });
    },
    audit: (event) => {
      if (state.failAudit) return Promise.reject(new Error("synthetic audit unavailable"));
      audit.push(event);
      return Promise.resolve();
    },
    jobs: {
      create(job) {
        const key = job.binding.accountId + ":" + job.requestId;
        const existing = requests.get(key);
        if (existing) return Promise.resolve(structuredClone(jobs.get(existing)!));
        requests.set(key, job.id);
        jobs.set(job.id, structuredClone(job));
        return Promise.resolve(job);
      },
      get: (id) => Promise.resolve(structuredClone(jobs.get(id) ?? null)),
      update(job, expected) {
        if (jobs.get(job.id)?.revision !== expected) return Promise.resolve(false);
        assert.deepEqual(job.binding, jobs.get(job.id)!.binding);
        jobs.set(job.id, structuredClone(job));
        return Promise.resolve(true);
      },
    },
    dataset: {
      snapshot(job) {
        if (!snapshots.has(job.id)) {
          state.snapshotsOpened++;
          snapshots.set(job.id, {
            snapshot: { id: "snapshot-" + job.id, jobId: job.id, binding: structuredClone(job.binding) },
            progress: structuredClone(state.progress),
            discussion: structuredClone(state.discussion),
          });
        }
        return Promise.resolve(structuredClone(snapshots.get(job.id)!.snapshot));
      },
      async *progress(snapshot) {
        yield* snapshots.get(snapshot.jobId)!.progress;
      },
      async *discussion(snapshot) {
        yield* snapshots.get(snapshot.jobId)!.discussion;
      },
      media(snapshot, recordId, attachmentId) {
        state.mediaReads++;
        assert.equal(snapshot.binding.classId, "A");
        assert.equal(recordId, "teacher-post");
        assert.equal(attachmentId, "picture");
        return Promise.resolve((async function* () {
          if (sourceMedia) {
            const file = await Deno.open(sourceMedia);
            yield* file.readable;
          } else yield mediaBytes;
        })());
      },
      current: () => Promise.resolve(state.retained),
      remove(job) {
        snapshots.delete(job.id);
        return Promise.resolve();
      },
    },
    artifacts: {
      async put(job, chunks) {
        assert.ok(!artifacts.has(job.id));
        const path = artifactPath(job);
        const pendingPath = path + ".pending";
        const file = privateDirectory ? await Deno.open(pendingPath, { createNew: true, write: true, mode: 0o600 }) : null;
        const pending: Uint8Array[] = [];
        try {
          for await (const chunk of chunks) {
            if (state.failWrites > 0) {
              state.failWrites--;
              throw new Error("synthetic interrupted upload");
            }
            if (file) {
              let offset = 0;
              while (offset < chunk.byteLength) offset += await file.write(chunk.subarray(offset));
            } else pending.push(chunk);
          }
          state.beforeStore(job);
          if (state.today.getTime() >= Date.parse(job.expiresAt)) throw new Error("synthetic artifact expired before storage commit");
        } catch (error) {
          file?.close();
          if (file) await Deno.remove(pendingPath);
          throw error;
        }
        file?.close();
        if (file) await Deno.rename(pendingPath, path);
        artifacts.set(job.id, join(pending));
        state.artifactWrites++;
      },
      async open(job) {
        state.artifactOpens++;
        state.duringOpen();
        const bytes = artifacts.get(job.id);
        if (!bytes) return null;
        const file = privateDirectory ? await Deno.open(artifactPath(job), { read: true }) : null;
        return new ReadableStream({
          async pull(controller) {
            if (file) {
              const buffer = new Uint8Array(4096);
              const length = await file.read(buffer);
              if (length !== null) {
                state.artifactBytesRead += length;
                controller.enqueue(buffer.subarray(0, length));
                return;
              }
              file.close();
            } else {
              state.artifactBytesRead += bytes.byteLength;
              controller.enqueue(bytes);
            }
            controller.close();
          },
          cancel() {
            file?.close();
          },
        }, { highWaterMark: 0 });
      },
      async remove(job) {
        if (privateDirectory && artifacts.has(job.id)) await Deno.remove(artifactPath(job));
        artifacts.delete(job.id);
      },
    },
  };
  return { service: new ClassExportService(ports), jobs, artifacts, snapshots, audit, roles, state, ports };
}

async function denied(service: ClassExportService, session: ClassExportSession, id: string) {
  await assert.rejects(service.download(session, id), { code: "forbidden" });
}

Deno.test("class export: teacher CSV stays bound to A during context switches and repeat requests", async () => {
  const { service, jobs, state, audit } = fixture();
  const queued = await service.request(teacherA, request());
  assert.equal(queued.state, "queued");
  assert.equal(await service.run(queued.id), "ready");
  assert.equal(jobs.get(queued.id)!.binding.classId, "A");
  await denied(service, teacherB, queued.id);
  await denied(service, personal, queued.id);
  await denied(service, adminA, queued.id);
  assert.equal(state.artifactBytesRead, 0);
  assert.equal(state.artifactOpens, 0);

  const response = await service.download(teacherA, queued.id);
  assert.equal(response.headers.get("cache-control"), "private, no-store");
  assert.equal(response.headers.get("content-type"), "text/csv; charset=utf-8");
  const csv = await response.text();
  assert.ok(csv.startsWith("schema_version,class_id,target_language,window_start,window_end,row_kind,student_id,assignment_id"));
  assert.ok(csv.includes(
    "1,A,fr,2026-12-01T00:00:00.000Z,2026-12-05T00:00:00.000Z,assignment,student1," +
      '"\' \t=1,""synthetic""\ncontinuation",' + TIME + ",completed,false," + TIME + ",true,3,,0.8,true,30\r\n",
  ));
  assert.doesNotMatch(csv, /B-PROGRESS|PERSONAL-PROGRESS|WRONG-LANGUAGE|OUTSIDE-WINDOW/);

  assert.equal((await service.request(teacherA, request())).id, queued.id);
  await assert.rejects(service.request(teacherB, request({ classId: "B" })), { code: "request_conflict" });
  await assert.rejects(service.request(teacherA, request({ scope: { kind: "student", studentId: "student1" } })), {
    code: "request_conflict",
  });
  assert.equal(state.artifactWrites, 1);
  assert.ok(audit.some((entry) => entry.action === "snapshot" && entry.jobId === queued.id && entry.outcome === "allowed"));
  assert.ok(audit.some((entry) => entry.action === "download" && entry.jobId === queued.id && entry.outcome === "denied"));
});

Deno.test("class export: a pending signed authorization leaves worker retries and private storage untouched", async () => {
  const { service, jobs, state } = fixture();
  const { id } = await service.request(teacherA, request());
  const pending = { ...jobs.get(id)!, gradebook: null };
  jobs.set(id, pending);
  for (let retry = 0; retry < 4; retry++) {
    await assert.rejects(service.run(id), { code: "unavailable" });
  }
  assert.deepEqual(jobs.get(id), pending);
  assert.equal(state.snapshotsOpened, 0);
  assert.equal(state.artifactWrites, 0);
});

Deno.test("class export: admin ZIP distinguishes metadata-only and independently granted media", async () => {
  const { service, state } = fixture();
  const metadata = await service.request(adminA, discussion());
  assert.equal(await service.run(metadata.id), "ready");
  const readArchive = async (id: string) => unzip(new Uint8Array(await (await service.download(adminA, id)).arrayBuffer()));
  const referenceZip = await readArchive(metadata.id);
  assert.deepEqual([...referenceZip.keys()], ["discussion.ndjson", "manifest.json"]);
  assert.equal(state.mediaReads, 0);
  const text = decoder.decode(referenceZip.get("discussion.ndjson"));
  assert.match(text, /"id":"picture","mediaType":"image\/png"/);
  assert.match(text, /School exercise image/);
  assert.match(text, /"status":"held","body":null,"attachments":\[\]/);
  assert.doesNotMatch(text, /REDACTED_|durable-storage-path|revoked-upload|B-ONLY-BODY|PERSONAL-BODY/);
  assert.deepEqual(JSON.parse(decoder.decode(referenceZip.get("manifest.json"))).counts, {
    posts: 3,
    replies: 1,
    attachmentReferences: 1,
    mediaFiles: 0,
  });

  state.mediaGrant = null;
  await assert.rejects(service.request(adminA, discussion({ requestId: "media", includeMedia: true })), { code: "forbidden" });
  state.mediaGrant = "media-admin-A";
  const bundle = await service.request(adminA, discussion({ requestId: "media", includeMedia: true }));
  assert.equal(await service.run(bundle.id), "ready");
  const archive = await readArchive(bundle.id);
  assert.deepEqual(archive.get("media/attachment-picture"), mediaBytes);
  assert.deepEqual(JSON.parse(decoder.decode(archive.get("manifest.json"))), {
    schemaVersion: 1,
    exportId: bundle.id,
    schoolId: "school",
    classId: "A",
    targetLanguage: "fr",
    mode: "school_admin",
    scope: { kind: "class" },
    window: { start: "2026-12-01T00:00:00.000Z", end: "2026-12-05T00:00:00.000Z" },
    files: { discussion: "discussion.ndjson", mediaDirectory: "media/" },
    counts: { posts: 3, replies: 1, attachmentReferences: 1, mediaFiles: 1 },
  });
  assert.equal(state.mediaReads, 1);
  state.retained = false;
  await denied(service, adminA, bundle.id);
  assert.equal(state.artifactOpens, 2);
});

Deno.test("class export: worker and download recheck the original grants after revocation", async () => {
  const { service, state, roles, jobs } = fixture();
  const queued = await service.request(teacherA, request());
  const queuedMedia = await service.request(adminA, discussion({ includeMedia: true }));
  roles.delete("teacher:A:teacher");
  state.mediaGrant = null;
  assert.equal(await service.run(queued.id), "revoked");
  assert.equal(await service.run(queuedMedia.id), "revoked");
  assert.equal(state.snapshotsOpened, 0);
  await denied(service, teacherB, queued.id);
  await denied(service, teacherA, queued.id);
  await denied(service, adminA, queuedMedia.id);

  roles.set("teacher:A:teacher", "teacher-A-regranted");
  state.mediaGrant = "media-admin-A-regranted";
  assert.equal(await service.run(queued.id), "revoked");
  await assert.rejects(service.request(teacherA, request()), { code: "request_conflict" });
  await assert.rejects(service.request(adminA, discussion({ includeMedia: true })), { code: "request_conflict" });

  const ready = await service.request(teacherA, request({ requestId: "new-request" }));
  const readyMedia = await service.request(adminA, discussion({ requestId: "new-media-request", includeMedia: true }));
  assert.equal(await service.run(ready.id), "ready");
  assert.equal(await service.run(readyMedia.id), "ready");
  roles.delete("teacher:A:teacher");
  state.mediaGrant = null;
  await denied(service, teacherA, ready.id);
  await denied(service, adminA, readyMedia.id);
  assert.equal(jobs.get(ready.id)!.state, "ready");
  assert.equal(state.artifactOpens, 0);
  assert.equal(state.artifactBytesRead, 0);
});

Deno.test("class export: class and snapshot remain fixed across bounded retries", async () => {
  const { service, state, jobs, artifacts } = fixture();
  const queued = await service.request(teacherA, request());
  state.failWrites = 1;
  assert.equal(await service.run(queued.id), "queued");
  const original = jobs.get(queued.id)!;
  assert.equal(original.attempts, 1);
  assert.equal(artifacts.size, 0);

  state.progress = [progress({ assignment_id: "LATE-DATA" })];
  assert.ok((await Promise.all([service.run(queued.id), service.run(queued.id)])).includes("ready"));
  assert.deepEqual(jobs.get(queued.id)!.snapshot, original.snapshot);
  assert.deepEqual(jobs.get(queued.id)!.binding, original.binding);
  assert.equal(jobs.get(queued.id)!.attempts, 2);
  assert.equal(state.snapshotsOpened, 1);
  assert.equal(artifacts.size, 1);
  assert.doesNotMatch(await (await service.download(teacherA, queued.id)).text(), /LATE-DATA/);

  const neverReady = await service.request(teacherA, request({ requestId: "always-interrupted" }));
  state.failWrites = 10;
  for (let index = 0; index < 4; index++) await service.run(neverReady.id);
  assert.equal(jobs.get(neverReady.id)!.attempts, 3);
  assert.equal(jobs.get(neverReady.id)!.state, "failed");
  assert.equal(state.artifactWrites, 1);
});

Deno.test("class export: student and incident exports exclude related records outside their scope", async () => {
  const { service } = fixture();
  const student = await service.request(adminA, discussion({ scope: { kind: "student", studentId: "student1" } }));
  assert.equal(await service.run(student.id), "ready");
  const own = unzip(new Uint8Array(await (await service.download(adminA, student.id)).arrayBuffer()));
  const report = decoder.decode(own.get("discussion.ndjson"));
  assert.match(report, /"id":"reply".*"parentId":null/);
  assert.doesNotMatch(report, /teacher-post|held-record|B-POST/);

  const input = discussion({ mode: "incident", scope: { kind: "incident", incidentId: "incident-1" } });
  await assert.rejects(service.request(teacherA, { ...input, includeMedia: true }), { code: "invalid_request" });
  const incident = await service.request(teacherA, input);
  assert.equal(await service.run(incident.id), "ready");
  const file = unzip(new Uint8Array(await (await service.download(teacherA, incident.id)).arrayBuffer()));
  const evidence = decoder.decode(file.get("discussion.ndjson"));
  assert.match(evidence, /"id":"held-record".*"status":"held","body":null/);
  assert.doesNotMatch(evidence, /removed-record|REDACTED_CLASS_BODY|teacher-post/);
});

Deno.test("class export: deletes and authority changes during open block delivery", async () => {
  const { service, state, roles, artifacts, snapshots } = fixture();
  await assert.rejects(service.request({ ...teacherA, reauthentication: null }, request()), { code: "forbidden" });
  const queued = await service.request(teacherA, request());
  assert.equal(await service.run(queued.id), "ready");
  await denied(service, { ...teacherA, reauthentication: null }, queued.id);
  state.failAudit = true;
  await assert.rejects(service.download(teacherA, queued.id), /audit unavailable/);
  assert.equal(state.artifactOpens, 0);
  state.failAudit = false;
  state.duringOpen = () => roles.delete("teacher:A:teacher");
  await denied(service, teacherA, queued.id);
  assert.equal(state.artifactOpens, 1);
  assert.equal(state.artifactBytesRead, 0);
  roles.set("teacher:A:teacher", "teacher-A");
  assert.equal(await service.delete(teacherA, queued.id), "deleted");
  assert.equal(artifacts.size, 0);
  assert.equal(snapshots.size, 0);
  assert.deepEqual(await service.request(teacherA, request()), { id: queued.id, state: "deleted", expiresAt: queued.expiresAt });

  const expiring = await service.request(teacherA, request({ requestId: "expiry" }));
  assert.equal(await service.run(expiring.id), "ready");
  state.today = new Date(expiring.expiresAt);
  await assert.rejects(service.download(teacherA, expiring.id), { code: "expired" });
  assert.equal(await service.expire(expiring.id), "expired");
  assert.equal(artifacts.size, 0);
  assert.equal(snapshots.size, 0);

  const slow = await service.request(teacherA, request({ requestId: "slow-worker" }));
  state.beforeStore = (job) => state.today = new Date(job.expiresAt);
  assert.equal(await service.run(slow.id), "expired");
  assert.equal(artifacts.size, 0);
  assert.equal(snapshots.size, 0);
});
