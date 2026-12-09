import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { createClassExportEndpoint } from "../../supabase/functions/class-export/runtime.ts";
import { createExportStorage } from "../../supabase/functions/class-export/storage.ts";
import type { ClassExportJob } from "../../supabase/functions/_shared/class_export.ts";
import { createModerationEndpoint } from "../../supabase/functions/class-moderation/runtime.ts";
import assert from "node:assert/strict";
import { createClassMediaEndpoint } from "../../supabase/functions/class-media/runtime.ts";
import type { ClassMediaSchoolProcessor } from "../../supabase/functions/_shared/class_media.ts";

function localEnv(name: string): string {
  const value = Deno.env.get(name);
  if (!value || new URL(value).hostname !== "127.0.0.1") {
    throw new Error(`${name} must point to disposable loopback`);
  }
  return value;
}

const url = localEnv("SUPABASE_URL");
const dbUrl = localEnv("SUPABASE_DB_URL");
const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
const newClient = (key: string) =>
  createClient(url, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
const admin = newClient(serviceKey);
const sql = postgres(dbUrl, { max: 1 });

function workerRequest(target: string, jobId: string, secret: string | null) {
  return new Request(target, {
    method: "POST",
    headers: secret ? { "x-okiri-export-worker-secret": secret } : {},
    body: JSON.stringify({ v: 1, action: "work", jobId }),
  });
}

const crashExitCode = 71;
if (Deno.args[0] === "--crash-worker") {
  const [, jobId] = Deno.args;
  const secret = Deno.env.get("CLASS_EXPORT_WORKER_SECRET");
  assert.ok(secret);
  const storage = createExportStorage(url, serviceKey, () => new Date());
  const crashing = createClassExportEndpoint({
    artifacts: {
      ...storage,
      async put(job, chunks) {
        assert.equal(job.id, jobId);
        await storage.put(job, chunks);
        Deno.exit(crashExitCode);
      },
    },
    reportError: (error) => console.error(error),
  });
  const response = await crashing(
    workerRequest("http://127.0.0.1/functions/v1/class-export", jobId, secret),
  );
  console.error(
    "Worker completed before the crash checkpoint",
    response.status,
    await response.text(),
  );
  await crashing.close();
  await sql.end();
  Deno.exit(1);
}

async function totp(seed: string): Promise<string> {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes: number[] = [];
  let remainder = 0;
  let bitCount = 0;
  for (const character of seed.toUpperCase().replace(/=+$/, "")) {
    remainder = (remainder << 5) | alphabet.indexOf(character);
    bitCount += 5;
    if (bitCount >= 8) {
      bitCount -= 8;
      bytes.push((remainder >>> bitCount) & 0xff);
    }
  }
  const counter = new ArrayBuffer(8);
  new DataView(counter).setBigUint64(
    0,
    BigInt(Math.floor(Date.now() / 30_000)),
  );
  const key = await crypto.subtle.importKey(
    "raw",
    Uint8Array.from(bytes),
    { name: "HMAC", hash: "SHA-1" },
    false,
    ["sign"],
  );
  const mac = await crypto.subtle.sign("HMAC", key, counter);
  const offset = new DataView(mac).getUint8(mac.byteLength - 1) & 15;
  const otp = (new DataView(mac).getUint32(offset) & 0x7ffffffF) % 1_000_000;
  return String(otp).padStart(6, "0");
}

const ids: string[] = [];

async function createActor(name: string, staff = false) {
  const email = `${name}-${crypto.randomUUID()}@example.test`;
  const password = crypto.randomUUID();
  const created = await admin.auth.admin.createUser({
    email,
    password,
    email_confirm: true,
  });
  if (created.error) {
    throw new Error(
      `Synthetic account creation failed: ${created.error.status}`,
    );
  }
  ids.push(created.data.user.id);
  const client = newClient(anonKey);
  const signedIn = await client.auth.signInWithPassword({ email, password });
  if (signedIn.error) {
    throw new Error(`Synthetic sign-in failed: ${signedIn.error.status}`);
  }
  const baseToken = signedIn.data.session.access_token;
  let token = baseToken;
  if (staff) {
    const factor = await client.auth.mfa.enroll({ factorType: "totp" });
    if (factor.error || factor.data.type !== "totp") {
      throw new Error(
        `Synthetic MFA enrollment failed: ${
          factor.error?.code ?? "wrong_factor"
        }`,
      );
    }
    const verified = await client.auth.mfa.challengeAndVerify({
      factorId: factor.data.id,
      code: await totp(factor.data.totp.secret),
    });
    if (verified.error) {
      throw new Error(
        `Synthetic MFA verification failed: ${verified.error.status}`,
      );
    }
    token = verified.data.access_token;
  }
  return { id: signedIn.data.user.id, baseToken, token };
}

const id = () => crypto.randomUUID();
const org = id();
const classA = id();
const classB = id();
const photo = id();
const revokedPhoto = id();
const revokedPost = id();
const prompt = id();
const assignment = id();
const ungradedAssignment = id();
const cutoff = new Date();
const window = {
  start: new Date(cutoff.getTime() - 60 * 60_000).toISOString(),
  end: cutoff.toISOString(),
};
const at = new Date(cutoff.getTime() - 15 * 60_000).toISOString();
const dueAt = new Date(cutoff.getTime() + 60 * 60_000).toISOString();
const auth = (token: string) => ({
  authorization: "Bearer " + token,
  apikey: anonKey,
});
const sourceKey = "class-media/" + photo + "/display";
const withScanner = Deno.args.includes("--media-fixture");
const withDelegated = Deno.args.includes("--delegated-fixture");
let pauseJob: string | null = null;
const uploadStarted = Promise.withResolvers<void>();
const resumeUpload = Promise.withResolvers<void>();
const artifacts = createExportStorage(url, serviceKey, () => new Date());
const sweepSecret = id();
Deno.env.set("CLASS_EXPORT_WORKER_SECRET", sweepSecret);
const mediaSchool: ClassMediaSchoolProcessor | undefined = withScanner
  ? {
    process: () => Promise.resolve({ outcome: "hold" }),
    check: ({ mediaId, scanId }) =>
      Promise.resolve((mediaId === photo || mediaId === revokedPhoto) && scanId === "synthetic-clear" ? "clear" : "hold"),
  }
  : undefined;
const endpoint = createClassExportEndpoint({
  artifacts: {
    ...artifacts,
    async put(job, chunks) {
      if (job.id === pauseJob) {
        uploadStarted.resolve();
        await resumeUpload.promise;
      }
      await artifacts.put(job, chunks);
    },
  },
  reportError: (error) => console.error(error),
  mediaSchool,
});
const moderation = createModerationEndpoint();
const media = createClassMediaEndpoint({ school: mediaSchool });
const server = Deno.serve(
  { hostname: "127.0.0.1", port: 0, onListen() {} },
  (req) => {
    const path = new URL(req.url).pathname;
    if (path.endsWith("/class-moderation")) return moderation(req);
    if (path.endsWith("/class-media")) return media(req);
    return endpoint(req);
  },
);
const target = "http://127.0.0.1:" + server.addr.port +
  "/functions/v1/class-export";
const request = (
  token: string,
  classId: string,
  action: string,
  fields: Record<string, unknown> = {},
) =>
  fetch(target, {
    method: "POST",
    headers: { ...auth(token), "content-type": "application/json" },
    body: JSON.stringify({ v: 1, classId, action, ...fields }),
  });
async function jsonRequest(
  token: string,
  classId: string,
  action: string,
  status: number,
  fields: Record<string, unknown> = {},
) {
  const result = await request(token, classId, action, fields);
  const body = await result.json();
  assert.equal(result.status, status, JSON.stringify(body));
  return body;
}
function sweeping(jobId: string, secret: string | null = sweepSecret) {
  return fetch(target, {
    method: "POST",
    headers: secret ? { "x-okiri-export-worker-secret": secret } : {},
    body: JSON.stringify({ v: 1, action: "sweep", jobId }),
  });
}

const jobs: string[] = [];
let fixtureImage: Uint8Array<ArrayBuffer> | null = null;

async function storedArtifacts(jobId: string): Promise<string[]> {
  const rows = await sql<{ name: string }[]>`
    select name from storage.objects where bucket_id = 'class-export-private'
      and (name = ${jobId} or starts_with(name, ${jobId + "/"}))
    order by name
  `;
  return rows.map((row) => row.name);
}

async function storedJob(jobId: string): Promise<ClassExportJob> {
  const [stored] = await sql<{ payload: ClassExportJob }[]>`
    select payload from school.class_export_jobs where id = ${jobId}
  `;
  assert.ok(stored);
  return stored.payload;
}

function assertGrades(csv: string) {
  const [header, ...lines] = csv.trimEnd().split("\r\n");
  const keys = header.split(",");
  const gradeColumn = keys.indexOf("first_attempt_accuracy");
  const assignmentColumn = keys.indexOf("assignment_id");
  const attemptedColumn = keys.indexOf("attempted");
  assert.ok(gradeColumn >= 0 && assignmentColumn >= 0 && attemptedColumn >= 0);
  const rows = lines.map((line) => line.split(","));
  const scored = rows.find((row) => row[assignmentColumn] === assignment);
  const missing = rows.find((row) =>
    row[assignmentColumn] === ungradedAssignment
  );
  assert.ok(scored && missing);
  assert.equal(scored[attemptedColumn], "true");
  assert.equal(missing[attemptedColumn], "true");
  assert.equal(scored[gradeColumn], "0");
  assert.equal(missing[gradeColumn], "");
}
try {
  const teacher = await createActor("export-teacher", true);
  const staff = await createActor("export-admin", true);
  const studentA = await createActor("export-student-a");
  const studentB = await createActor("export-student-b", true);
  const teacherGrant = id();
  const teacherGrantB = id();
  const mediaGrant = id();
  const incident = id();
  const removalIncident = id();
  await sql`insert into school.orgs (id, kind) values (${org}, 'school')`;
  await sql`insert into school.org_memberships (org_id, actor_id, role) values (${org}, ${staff.id}, 'school_admin')`;
  for (const classId of [classA, classB]) {
    await sql`insert into public.classrooms
      (id, organization_id, name, target_language, target_level, grade, lifecycle_state, lifecycle_effective_at, term_starts_at, term_ends_at)
      values (${classId}, ${org}, 'Synthetic export', 'fr', 'A2', 'higher_ed', 'active',
        now() - interval '1 day', now() - interval '1 day', now() + interval '1 day')`;
    await sql`insert into school.class_memberships (id, class_id, actor_id, role, valid_from)
      values (${
      classId === classA ? teacherGrant : teacherGrantB
    }, ${classId}, ${teacher.id}, 'teacher', now() - interval '2 hours')`;
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
      values (${classId}, ${
      classId === classA ? studentA.id : studentB.id
    }, 'student', '18_plus', now() - interval '2 hours')`;
  }
  for (const assignmentId of [assignment, ungradedAssignment]) {
    await sql`insert into public.classroom_assignments
      (id, class_id, target_kind, subject_kind, subject_id, starts_at, due_at, expires_at, pacing, allow_late)
      values (${assignmentId}, ${classA}, 'class', 'item', 'synthetic-item', ${at}, ${dueAt}, ${dueAt}, 'all_at_once', false)`;
  }

  const writePost = (
    postId: string,
    classroom: string,
    authorId: string,
    grant: string,
    parentId: string | null,
    state: string,
    text: string,
    attachment?: string,
  ) =>
    sql`insert into school.discussion_posts (id, class_id, org_id, author_id, thread_id, parent_id, created_at, payload)
      values (${postId}, ${classroom}, ${org}, ${authorId}, ${
      parentId ?? postId
    }, ${parentId}, ${at},
        ${
      sql.json({
        id: postId,
        classId: classroom,
        orgId: org,
        authorId,
        threadId: parentId ?? postId,
        parentId,
        language: "fr",
        text,
        state,
        locked: false,
        grantId: grant,
        media: attachment ? { id: attachment, kind: "photo" } : null,
      })
    })`;
  const reply = id();
  const members = await sql<
    { id: string }[]
  >`select id from school.class_memberships where class_id = ${classA} and actor_id = ${studentA.id}`;
  await sql`
    insert into public.classroom_activity_ledger (
      class_id, student_id, grant_id, operation_id, evidence_id, assignment_id,
      target_language, item_id, activity_mode, attempted, completed, accuracy, mastered, active_seconds, occurred_at
    ) values
      (${classA}, ${studentA.id}, ${
    members[0].id
  }, ${id()}, ${id()}, ${assignment},
        'fr', 'synthetic-item', 'interpretive', true, false, 0, false, 20, ${at}),
      (${classA}, ${studentA.id}, ${
    members[0].id
  }, ${id()}, ${id()}, ${ungradedAssignment},
        'fr', 'synthetic-item', 'review', true, false, null, false, 15, ${at})
  `;
  await writePost(
    prompt,
    classA,
    teacher.id,
    teacherGrant,
    null,
    "published",
    'Synthetic, "prompt"\nsecond line',
    photo,
  );
  await writePost(
    reply,
    classA,
    studentA.id,
    members[0].id,
    prompt,
    "published",
    "Student A answer",
  );
  await writePost(
    id(),
    classA,
    teacher.id,
    teacherGrant,
    null,
    "held",
    "REDACTED-SYNTHETIC-BODY",
  );
  await writePost(
    id(),
    classB,
    teacher.id,
    teacherGrantB,
    null,
    "published",
    "B-ONLY-SYNTHETIC",
  );
  if (withScanner) {
    await sql`insert into school.discussion_settings (class_id, policy) values (${classA},
      '{"allowedMedia":{"text":true,"photo":true,"video":false}}'::jsonb)`;
    await writePost(
      revokedPost,
      classA,
      teacher.id,
      teacherGrant,
      null,
      "published",
      "Revoked upload fixture",
      revokedPhoto,
    );
    fixtureImage = await Deno.readFile(
      new URL(
        "../../supabase/functions/tests/fixtures/class_media/photo.png",
        import.meta.url,
      ),
    );
    const digest = await crypto.subtle.digest("SHA-256", fixtureImage);
    const sha256 = Array.from(
      new Uint8Array(digest),
      (byte) => byte.toString(16).padStart(2, "0"),
    ).join("");
    const stored = await admin.storage.from("class-media-private").upload(
      sourceKey,
      fixtureImage,
      { contentType: "image/png" },
    );
    assert.equal(stored.error, null, stored.error?.message);
    for (
      const [mediaId, threadId] of [[photo, prompt], [
        revokedPhoto,
        revokedPost,
      ]]
    ) {
      const payload = {
        mediaId,
        threadId,
        classId: classA,
        orgId: org,
        accountId: teacher.id,
        grantId: teacherGrant,
        language: "fr",
        kind: "photo",
        state: "ready",
        sourceSha256: sha256,
        description: "Synthetic classroom image",
        captions: [],
        originalRemoved: true,
        publication: {
          scanId: "synthetic-clear",
          assets: {
            display: {
              contentType: "image/png",
              byteLength: fixtureImage.length,
              sha256,
            },
          },
        },
      };
      await sql`
        insert into school.class_media_reservations (id, class_id, org_id, thread_id, account_id, grant_id, expires_at, revoked_at, payload)
        values (${mediaId}, ${classA}, ${org}, ${threadId}, ${teacher.id}, ${teacherGrant}, now() + interval '1 hour',
          ${mediaId === revokedPhoto ? new Date() : null}, ${sql.json(payload)})
      `;
    }
  }
  await sql`insert into school.class_export_incident_posts (class_id, incident_id, post_id)
    values (${classA}, ${incident}, ${reply}), (${classA}, ${removalIncident}, ${prompt})`;
  await sql`insert into school.class_export_extra_grants (id, class_id, account_id, kind, resource_id, valid_until)
    values (${mediaGrant}, ${classA}, ${staff.id}, 'media', null, now() + interval '1 hour'),
           (${id()}, ${classA}, ${teacher.id}, 'incident', ${incident}, now() + interval '1 hour'),
           (${id()}, ${classA}, ${teacher.id}, 'incident', ${removalIncident}, now() + interval '1 hour'),
           (${id()}, ${classA}, ${studentB.id}, 'incident', ${removalIncident}, now() + interval '1 hour')`;

  const common = {
    mode: "teacher",
    format: "progress_csv",
    scope: { kind: "class" },
    window,
    includeMedia: false,
  };
  const discussion = {
    ...common,
    mode: "school_admin",
    format: "discussion_zip",
  };
  const queue = async (token: string, data: Record<string, unknown>) => {
    const result = await jsonRequest(token, classA, "request", 202, {
      requestId: id(),
      ...data,
    });
    jobs.push(result.id);
    return result.id as string;
  };
  await jsonRequest(teacher.baseToken, classA, "request", 403, {
    requestId: id(),
    ...common,
  });
  const csvJob = await queue(teacher.token, common);
  assert.equal(
    (await jsonRequest(teacher.token, classA, "generate", 200, {
      jobId: csvJob,
    })).state,
    "ready",
  );
  assert.equal(
    (await jsonRequest(teacher.token, classA, "status", 200, { jobId: csvJob }))
      .state,
    "ready",
  );
  assert.equal(
    (await jsonRequest(teacher.token, classA, "generate", 200, {
      jobId: csvJob,
    })).state,
    "ready",
  );
  const objects = await storedArtifacts(csvJob);
  assert.equal(objects.length, 1);
  const csv = await request(teacher.token, classA, "download", {
    jobId: csvJob,
  });
  assert.equal(csv.status, 200, await csv.clone().text());
  const cells = await csv.text();
  assertGrades(cells);
  assert.match(cells, new RegExp(assignment));
  assert.match(cells, new RegExp(studentA.id));
  assert.doesNotMatch(cells, new RegExp(studentB.id));
  assert.match(csv.headers.get("content-type") ?? "", /^text\/csv/);
  await jsonRequest(teacher.token, classB, "download", 403, { jobId: csvJob });
  await jsonRequest(teacher.token, "personal", "download", 403, {
    jobId: csvJob,
  });
  await jsonRequest(staff.token, classA, "download", 403, { jobId: csvJob });
  for (const path of ["object/authenticated/", "object/sign/"]) {
    const signed = path.includes("/sign/");
    const denied = await fetch(
      url + "/storage/v1/" + path + "class-export-private/" + objects[0],
      {
        method: signed ? "POST" : "GET",
        headers: { ...auth(teacher.token), "content-type": "application/json" },
        ...(signed ? { body: JSON.stringify({ expiresIn: 60 }) } : {}),
      },
    );
    assert.ok(denied.status >= 400);
    await denied.body?.cancel();
  }

  if (!withScanner) {
    await jsonRequest(staff.token, classA, "request", 403, {
      requestId: id(),
      ...discussion,
      includeMedia: true,
    });
  }
  const metadata = await queue(staff.token, discussion);
  assert.equal(
    (await jsonRequest(staff.token, classA, "generate", 200, {
      jobId: metadata,
    })).state,
    "ready",
  );
  const archive = await request(staff.token, classA, "download", {
    jobId: metadata,
  });
  assert.equal(archive.status, 200);
  const text = new TextDecoder().decode(await archive.arrayBuffer());
  assert.match(
    text,
    withScanner
      ? /"posts":3,"replies":1,"attachmentReferences":1,"mediaFiles":0/
      : /"posts":2,"replies":1/,
  );
  assert.match(text, /Student A answer/);
  assert.doesNotMatch(text, /B-ONLY-SYNTHETIC|REDACTED-SYNTHETIC-BODY/);
  assert.doesNotMatch(text, new RegExp(revokedPhoto));
  let mediaBundle: string | undefined;
  let queuedMedia: string | undefined;
  if (fixtureImage) {
    const bundle = await queue(staff.token, {
      ...discussion,
      includeMedia: true,
    });
    assert.equal(
      (await jsonRequest(staff.token, classA, "generate", 200, {
        jobId: bundle,
      })).state,
      "ready",
    );
    const result = await request(staff.token, classA, "download", {
      jobId: bundle,
    });
    assert.equal(result.status, 200);
    const output = new Uint8Array(await result.arrayBuffer());
    const outputText = new TextDecoder().decode(output);
    assert.match(outputText, /"attachmentReferences":1,"mediaFiles":1/);
    assert.match(outputText, new RegExp("media/attachment-" + photo));
    assert.doesNotMatch(outputText, new RegExp(revokedPhoto));
    const expected = fixtureImage;
    assert.ok(
      output.some((byte, index) =>
        byte === expected[0] &&
        expected.every((value, offset) => output[index + offset] === value)
      ),
    );
    mediaBundle = bundle;
    queuedMedia = await queue(staff.token, {
      ...discussion,
      includeMedia: true,
    });
  }

  const isolated = await queue(staff.token, {
    ...discussion,
    scope: { kind: "student", studentId: studentA.id },
  });
  assert.equal(
    (await jsonRequest(staff.token, classA, "generate", 200, {
      jobId: isolated,
    })).state,
    "ready",
  );
  const studentZip = await request(staff.token, classA, "download", {
    jobId: isolated,
  });
  assert.equal(studentZip.status, 200);
  const studentText = new TextDecoder().decode(await studentZip.arrayBuffer());
  assert.match(studentText, /"parentId":null/);
  assert.doesNotMatch(studentText, new RegExp(prompt));

  const incidentJob = await queue(teacher.token, {
    ...discussion,
    mode: "incident",
    scope: { kind: "incident", incidentId: incident },
  });
  assert.equal(
    (await jsonRequest(teacher.token, classA, "generate", 200, {
      jobId: incidentJob,
    })).state,
    "ready",
  );
  const incidentZip = await request(teacher.token, classA, "download", {
    jobId: incidentJob,
  });
  assert.equal(incidentZip.status, 200);
  assert.match(
    new TextDecoder().decode(await incidentZip.arrayBuffer()),
    new RegExp(reply),
  );
  assert.equal(
    (await jsonRequest(teacher.token, classA, "delete", 200, {
      jobId: incidentJob,
    })).state,
    "deleted",
  );
  await jsonRequest(teacher.token, classA, "download", 409, {
    jobId: incidentJob,
  });

  const removalScope = { ...discussion, mode: "incident", scope: { kind: "incident", incidentId: removalIncident } };
  await jsonRequest(studentB.token, classA, "request", 403, { ...discussion, requestId: id() });
  await jsonRequest(studentB.token, classA, "request", 403, { ...removalScope, requestId: id() });
  const beforeRemoval = await queue(teacher.token, removalScope);
  assert.equal((await jsonRequest(teacher.token, classA, "generate", 200, { jobId: beforeRemoval })).state, "ready");
  const moderate = async (token: string, action: string, reason: string, status: number) => {
    const result = await fetch(new URL("class-moderation", target), {
      method: "POST",
      headers: { ...auth(token), "content-type": "application/json" },
      body: JSON.stringify({ v: 1, classId: classA, postId: prompt, action, reason }),
    });
    const body = await result.json();
    assert.equal(result.status, status, JSON.stringify(body));
    if (status === 200) assert.equal(body.result, true);
  };
  await moderate(studentB.token, "report", "privacy", 404);
  await moderate(studentA.token, "report", "privacy", 200);
  await moderate(studentA.token, "report", "privacy", 200);
  const mediaUrl = new URL("class-media", target);
  mediaUrl.search = new URLSearchParams({ classId: classA, threadId: prompt, mediaId: photo, variant: "display" }).toString();
  if (fixtureImage) {
    const preview = await fetch(mediaUrl, { headers: auth(studentA.token) });
    assert.equal(preview.status, 200);
    assert.deepEqual(new Uint8Array(await preview.arrayBuffer()), fixtureImage);
    const foreign = await fetch(mediaUrl, { headers: auth(studentB.token) });
    assert.equal(foreign.status, 404);
    await foreign.body?.cancel();
  }
  await moderate(teacher.token, "remove", "privacy", 200);
  await jsonRequest(teacher.token, classA, "download", 403, { jobId: beforeRemoval });
  if (mediaBundle && queuedMedia) {
    const preview = await fetch(mediaUrl, { headers: { ...auth(studentA.token), range: "bytes=0-7" } });
    assert.equal(preview.status, 404);
    assert.equal((await preview.arrayBuffer()).byteLength, 0);
    await jsonRequest(staff.token, classA, "download", 403, { jobId: mediaBundle });
    await sql`update school.class_export_extra_grants set revoked_at = clock_timestamp() where id = ${mediaGrant}`;
    assert.equal((await jsonRequest(staff.token, classA, "generate", 200, { jobId: queuedMedia })).state, "revoked");
    console.log("class-export HTTP: private PNG matched approved bytes, teacher removal blocked media Range and the old media ZIP, media grant revoked before generation");
  }
  await sql`insert into school.discussion_moderation_holds (class_id, post_id, reason)
    values (${classA}, ${prompt}, 'synthetic private hold reason')`;

  const afterRemoval = await queue(teacher.token, removalScope);
  assert.equal((await jsonRequest(teacher.token, classA, "generate", 200, { jobId: afterRemoval })).state, "ready");
  await sql`insert into school.discussion_retention_settings (class_id, moderation_days) values (${classA}, 0)`;
  const retainedZip = await request(teacher.token, classA, "download", { jobId: afterRemoval });
  assert.equal(retainedZip.status, 200);
  const retainedText = new TextDecoder().decode(await retainedZip.arrayBuffer());
  assert.match(retainedText, /"status":"removed","body":null,"attachments":\[\],"moderation":{"onHold":true/);
  assert.match(retainedText, /"reports":\[{"reason":"privacy","total":1,"reviewed":1}\]/);
  assert.match(retainedText, /"action":"report".*"action":"remove"/);
  for (const value of [studentA.id, reply, photo, "second line", "synthetic private hold reason"]) {
    assert.equal(retainedText.includes(value), false, value);
  }
  await sql`delete from school.discussion_moderation_holds where class_id = ${classA} and post_id = ${prompt}`;
  await jsonRequest(teacher.token, classA, "download", 403, { jobId: afterRemoval });
  console.log("class-export HTTP: moderation report/removal redacted incident content, kept anonymous report counts under hold, and stopped old ZIP delivery at removal and hold release");

  let lateDelegated: string | undefined;
  let readyDelegated: string | undefined;
  if (withDelegated) {
    const work = (jobId: string) => fetch(workerRequest(target, jobId, sweepSecret), { signal: AbortSignal.timeout(10_000) });
    const auditCount = async () => {
      const [row] = await sql<{ count: string }[]>`
        select count(*) from school.data_access_log
        where actor_id = ${teacher.id} and class_id = ${classA} and subject_id = ${studentA.id}
          and action = 'export' and reason = 'gradebook'
      `;
      return Number(row.count);
    };
    const baseline = await auditCount();
    const competing = await queue(teacher.token, common);
    const unauthorized = await fetch(workerRequest(target, competing, null));
    assert.equal(unauthorized.status, 403);
    await unauthorized.body?.cancel();
    pauseJob = competing;
    const first = work(competing);
    try {
      await Promise.race([
        uploadStarted.promise,
        first.then((result) => {
          throw new Error(
            "Worker returned before reaching the concurrency gate: " +
              result.status,
          );
        }),
      ]);
      const duplicate = await fetch(
        workerRequest(target, competing, sweepSecret),
        {
          signal: AbortSignal.timeout(5000),
        },
      );
      assert.equal(duplicate.status, 409);
      await duplicate.body?.cancel();
      resumeUpload.resolve();
      const completed = await first;
      assert.equal(completed.status, 200);
      assert.equal((await completed.json()).state, "ready");
    } finally {
      resumeUpload.resolve();
    }
    assert.equal((await storedJob(competing)).state, "ready");
    assert.equal((await storedJob(competing)).attempts, 1);
    assert.equal(await auditCount(), baseline + 1);
    assert.deepEqual(await storedArtifacts(competing), [
      competing + "/attempt-1",
    ]);
    const delegatedCsv = await request(teacher.token, classA, "download", {
      jobId: competing,
    });
    assert.equal(delegatedCsv.status, 200);
    const delegatedCells = await delegatedCsv.text();
    assertGrades(delegatedCells);
    assert.equal(delegatedCells, cells);

    const restart = await queue(teacher.token, common);
    const child = await new Deno.Command(Deno.execPath(), {
      args: [
        "run",
        "--config=deno.json",
        "--frozen",
        "--allow-net=127.0.0.1",
        "--allow-env",
        new URL(import.meta.url).pathname,
        "--crash-worker",
        restart,
      ],
      stdout: "piped",
      stderr: "piped",
    }).output();
    assert.equal(
      child.code,
      crashExitCode,
      new TextDecoder().decode(child.stderr),
    );
    assert.equal((await storedJob(restart)).state, "running");
    assert.deepEqual(await storedArtifacts(restart), [restart + "/attempt-1"]);
    const crashSnapshot = await sql<
      { id: string; confirmation_id: string | null }[]
    >`
      select id, confirmation_id from school.class_export_snapshots where job_id = ${restart}
    `;
    assert.equal(crashSnapshot.length, 1);
    assert.ok(crashSnapshot[0].confirmation_id);
    await jsonRequest(teacher.token, classA, "download", 409, {
      jobId: restart,
    });
    let resumed = await work(restart);
    for (
      let retry = 0;
      (await storedJob(restart)).state === "running" && retry < 5;
      retry++
    ) {
      await resumed.body?.cancel();
      await new Promise((resolve) => setTimeout(resolve, 100));
      resumed = await work(restart);
    }
    assert.equal(resumed.status, 200);
    await resumed.body?.cancel();
    assert.equal((await storedJob(restart)).state, "ready");
    assert.equal(await auditCount(), baseline + 2);
    const completedPaths = await storedArtifacts(restart);
    assert.deepEqual(completedPaths, [restart + "/attempt-2"]);
    const duplicate = await work(restart);
    assert.equal(duplicate.status, 200);
    await duplicate.body?.cancel();
    assert.equal(await auditCount(), baseline + 2);
    assert.deepEqual(await storedArtifacts(restart), completedPaths);
    const continuedSnapshot = await sql<
      { id: string; confirmation_id: string | null }[]
    >`
      select id, confirmation_id from school.class_export_snapshots where job_id = ${restart}
    `;
    assert.deepEqual(continuedSnapshot, crashSnapshot);
    const [publications] = await sql<{ count: string }[]>`
      select count(*) from school.class_export_audit where job_id = ${restart} and action = 'publish' and outcome = 'allowed'
    `;
    assert.equal(Number(publications.count), 1);
    const restartedCsv = await request(teacher.token, classA, "download", {
      jobId: restart,
    });
    assert.equal(restartedCsv.status, 200);
    assert.equal(await restartedCsv.text(), cells);
    readyDelegated = restart;

    const expiredAt = new Date(Date.now() - 1000).toISOString();
    await sql`update school.class_export_jobs
      set expires_at = ${expiredAt},
          payload = jsonb_set(payload, '{expiresAt}', to_jsonb(${expiredAt}::text))
      where id = ${competing}`;
    const swept = await sweeping(competing);
    assert.equal(swept.status, 200);
    assert.equal((await swept.json()).cleaned, 1);
    await jsonRequest(teacher.token, classA, "download", 410, {
      jobId: competing,
    });
    assert.deepEqual(await storedArtifacts(competing), []);
    assert.equal((await storedJob(competing)).state, "expired");
    assert.equal(
      (await sql`select id from school.class_export_snapshots where job_id = ${competing}`)
        .length,
      0,
    );
    assert.equal(await auditCount(), baseline + 2);

    lateDelegated = await queue(teacher.token, common);
  }

  const late = await queue(teacher.token, common);
  await sql`update school.class_memberships set revoked_at = clock_timestamp() where id = ${teacherGrant}`;
  assert.equal(
    (await jsonRequest(teacher.token, classA, "generate", 200, { jobId: late }))
      .state,
    "revoked",
  );
  await jsonRequest(teacher.token, classA, "download", 403, { jobId: csvJob });
  if (lateDelegated && readyDelegated) {
    const worker = await fetch(
      workerRequest(target, lateDelegated, sweepSecret),
    );
    await worker.body?.cancel();
    assert.equal((await storedJob(lateDelegated)).state, "revoked");
    assert.deepEqual(await storedArtifacts(lateDelegated), []);
    assert.equal(
      (await sql`select id from school.class_export_snapshots where job_id = ${lateDelegated}`)
        .length,
      0,
    );
    await jsonRequest(teacher.token, classA, "download", 403, {
      jobId: readyDelegated,
    });
    console.log(
      "class-export worker: signed job delegation, one audit per subject, crash/restart, private CSV parity, expiry and revoked download",
    );
  }
  const audits = await sql<
    { count: string }[]
  >`select count(*) from school.data_access_log
    where actor_id = ${teacher.id} and class_id = ${classA} and subject_id = ${studentA.id}
      and action = 'export' and reason = 'gradebook'`;
  assert.equal(Number(audits[0].count), withDelegated ? 3 : 1);

  // Expire just the synthetic admin job so a shared disposable stack's other fixtures are untouched.
  const expiredAt = new Date(Date.now() - 1000).toISOString();
  await sql`update school.class_export_jobs set expires_at = ${expiredAt},
    payload = jsonb_set(payload, '{expiresAt}', to_jsonb(${expiredAt}::text))
    where id = ${metadata}`;
  const deniedSweep = await sweeping(metadata, null);
  assert.equal(deniedSweep.status, 403);
  await deniedSweep.body?.cancel();
  const expiry = await sweeping(metadata);
  assert.equal(expiry.status, 200);
  assert.equal((await expiry.json()).cleaned, 1);
  await jsonRequest(staff.token, classA, "download", 410, { jobId: metadata });
  assert.deepEqual(await storedArtifacts(metadata), []);
  assert.deepEqual(await storedArtifacts(incidentJob), []);
  assert.equal((await admin.auth.admin.deleteUser(staff.id)).error, null);
  const dispose = await sweeping(metadata);
  assert.equal(dispose.status, 200);
  await dispose.body?.cancel();
  assert.equal(
    (await sql`select id from school.class_export_jobs where id = ${metadata}`)
      .length,
    0,
  );
  console.log(
    "class-export HTTP: AAL2, audited teacher CSV, one-artifact retry, B/personal denial, private Storage, scoped ZIPs, revocation, delete and expiry",
  );
} catch (error) {
  console.error(error);
  throw error;
} finally {
  await server.shutdown();
  await endpoint.close();
  for (const job of jobs) {
    const paths = await storedArtifacts(job);
    if (paths.length) {
      await admin.storage.from("class-export-private").remove(paths);
    }
  }
  if (withScanner) {
    await admin.storage.from("class-media-private").remove([sourceKey]);
  }
  await sql`delete from school.class_export_jobs where id = any(${jobs}::uuid[])`;
  await sql`delete from school.classroom_gradebook_delegations where job_id = any(${jobs}::uuid[])`;
  await sql`delete from public.classroom_activity_ledger where class_id = ${classA} and assignment_id in (${assignment}, ${ungradedAssignment})`;
  await sql`delete from public.classroom_assignments where id in (${assignment}, ${ungradedAssignment})`;
  if (withScanner) {
    await sql`delete from school.class_media_reservations where id in (${photo}, ${revokedPhoto})`;
  }
  await sql`delete from school.class_memberships where class_id in (${classA}, ${classB})`;
  await sql`delete from public.classrooms where id in (${classA}, ${classB})`;
  await sql`delete from school.org_memberships where org_id = ${org}`;
  await sql`delete from school.orgs where id = ${org}`;
  for (const account of ids) await admin.auth.admin.deleteUser(account);
  await sql.end();
}
