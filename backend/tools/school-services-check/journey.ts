import assert from "node:assert/strict";
import postgres from "npm:postgres@3.4.7";
import { createClassExportEndpoint } from "../../supabase/functions/class-export/runtime.ts";
import { classroomJoinHandler } from "../../supabase/functions/classroom-join/runtime.ts";
import { classroomProgressHandler } from "../../supabase/functions/classroom-progress/runtime.ts";
import { CLASS_PROGRESS_COLUMNS, type ClassDashboard } from "../../supabase/functions/_shared/classroom_progress.ts";
import { account, anonKey, client, dbUrl, serviceKey } from "./local.ts";
import { enableSyntheticAge, seed, seedGrades } from "./fixtures.ts";

const workerSecret = crypto.randomUUID();
Deno.env.set("CLASS_EXPORT_WORKER_SECRET", workerSecret);
const sql = postgres(dbUrl, { max: 2, onnotice() {} });
const exporter = createClassExportEndpoint({
  reportError: (error) => console.error(error),
});
const routes = new Map([
  ["/functions/v1/classroom-join", classroomJoinHandler],
  ["/functions/v1/classroom-progress", classroomProgressHandler],
  ["/functions/v1/class-export", exporter],
]);
const server = Deno.serve(
  { hostname: "127.0.0.1", port: 0, onListen() {} },
  (request) => {
    const handler = routes.get(new URL(request.url).pathname);
    return handler ? handler(request) : new Response(null, { status: 404 });
  },
);
const root = `http://127.0.0.1:${server.addr.port}/functions/v1/`;
const uid = () => crypto.randomUUID();

function post(route: string, body: object, token?: string) {
  return fetch(root + route, {
    method: "POST",
    redirect: "manual",
    headers: {
      "content-type": "application/json",
      ...(token ? { authorization: `Bearer ${token}`, apikey: anonKey } : {}),
    },
    body: JSON.stringify(body),
  });
}

async function checked(response: Response, status: number) {
  const body = await response.json();
  assert.equal(
    response.status,
    status,
    body.error || `Expected HTTP ${status}`,
  );
  assert.equal(response.headers.get("cache-control"), "private, no-store");
  return body;
}

function work(
  jobId: string,
  url = root + "class-export",
  secret: string = workerSecret,
) {
  return fetch(url, {
    method: "POST",
    headers: {
      "x-okiri-export-worker-secret": secret,
      "content-type": "application/json",
    },
    body: JSON.stringify({ v: 1, action: "work", jobId }),
    signal: AbortSignal.timeout(30_000),
  });
}

async function interruptAfterUpload(jobId: string) {
  const controller = new AbortController();
  const child = new Deno.Command(Deno.execPath(), {
    signal: controller.signal,
    args: [
      "run",
      "--config=deno.json",
      "--frozen",
      "--allow-env",
      "--allow-net=127.0.0.1",
      new URL("./crash_worker.ts", import.meta.url).pathname,
      jobId,
    ],
    stdin: "null",
    stdout: "piped",
    stderr: "inherit",
  }).spawn();
  const reader = child.stdout.pipeThrough(new TextDecoderStream()).getReader();
  try {
    let line = "";
    while (!line.includes("\n")) {
      const chunk = await reader.read();
      assert.ok(!chunk.done, "Crash worker exited before listening");
      line += chunk.value;
    }
    const port = Number(line.trim());
    assert.ok(Number.isInteger(port) && port > 0 && port < 65536);
    let result: Response | undefined;
    try {
      result = await work(
        jobId,
        `http://127.0.0.1:${port}/functions/v1/class-export`,
      );
    } catch (error) {
      // Closing the socket mid-request is expected only for the designated exit.
      if (!(error instanceof TypeError)) throw error;
    }
    if (result) {
      const outcome = await result.json();
      const steps = await sql`select action, outcome from school.class_export_audit where job_id=${jobId} order by id`;
      const [snapshot] =
        await sql`select (snapshot is not null) as generated from school.classroom_gradebook_delegations where job_id=${jobId}`;
      throw new Error(
        `Worker returned HTTP ${result.status} (${outcome.state ?? outcome.error}); generated=${snapshot?.generated}; actions=${
          steps.map((step) => step.action + "/" + step.outcome).join(",")
        }`,
      );
    }
    assert.equal(
      (await child.status).code,
      71,
      "Worker exited outside its post-upload checkpoint",
    );
  } finally {
    reader.releaseLock();
    controller.abort();
    await child.status;
  }
}

type Actor = Awaited<ReturnType<typeof account>>;
type Classes = Awaited<ReturnType<typeof seed>>;

function join(token: string, action: string, input: object) {
  return post("classroom-join", { action, input }, token).then((response) => checked(response, 200)).then(({ result }) => result);
}

async function enroll(classes: Classes, teacher: Actor, learner: Actor) {
  const { classA, classB, learnerGrantB, teacherGrant } = classes;
  const roster = client(anonKey, learner.token);
  const grants = async () => {
    const { data, error } = await roster.rpc("school_workspace_grants");
    assert.equal(error, null);
    return data as { grant_id: string; class_id: string }[];
  };
  const b = (await grants()).filter((row) => row.class_id === classB);
  assert.equal(b.length, 1);
  assert.equal(b[0].grant_id, learnerGrantB);
  const issue = async () => {
    const result = await join(teacher.token, "issueJoinCode", {
      classId: classA,
      intendedLearnerId: learner.id,
      staffGrantId: teacherGrant,
      expiresAt: new Date(Date.now() + 10 * 60_000).toISOString(),
    });
    assert.equal(result.outcome, "issued");
    return { code: result.code as string, classId: classA, operationId: uid() };
  };
  const redeem = (claim: Awaited<ReturnType<typeof issue>>) => join(learner.token, "redeemJoinCode", claim);
  const first = await issue();
  const competing = { ...first, operationId: uid() };
  assert.deepEqual(await redeem(first), { outcome: "invalid_code" });
  assert.equal(
    (await sql`select id from school.class_memberships where class_id=${classA} and actor_id=${learner.id}`)
      .length,
    0,
  );
  assert.equal(
    (await sql`select grant_id from school.enrollment_receipts where actor_id=${learner.id}`)
      .length,
    0,
  );
  await enableSyntheticAge(sql, learner.id);
  const withdrawn = await issue();
  assert.deepEqual(
    await join(teacher.token, "revokeJoinCode", {
      classId: classA,
      staffGrantId: teacherGrant,
      code: withdrawn.code,
    }),
    { outcome: "revoked" },
  );
  assert.deepEqual(await redeem(withdrawn), { outcome: "invalid_code" });
  const claims = [first, competing];
  const results = await Promise.all(claims.map(redeem));
  assert.deepEqual(results.map((result) => result.outcome).sort(), [
    "enrolled",
    "invalid_code",
  ]);
  const index = results.findIndex((result) => result.outcome === "enrolled");
  const grant = results[index].grantId as string;
  const winner = claims[index];
  assert.deepEqual(await redeem(winner), {
    outcome: "replayed",
    classId: classA,
    grantId: grant,
  });
  const receipts =
    await sql`select operation_id, grant_id from school.enrollment_receipts where actor_id=${learner.id} and class_id=${classA}`;
  assert.deepEqual([...receipts], [{
    operation_id: winner.operationId,
    grant_id: grant,
  }]);
  assert.deepEqual(
    (await grants()).filter((row) => row.class_id === classA).map((row) => row.grant_id),
    [grant],
  );
  await sql`update school.class_memberships set revoked_at=clock_timestamp() where id=${grant}`;
  assert.deepEqual(await redeem(winner), { outcome: "invalid_code" });
  const replacement = await issue();
  const enrolled = await redeem(replacement);
  assert.equal(enrolled.outcome, "enrolled");
  assert.notEqual(enrolled.grantId, grant);
  assert.deepEqual(await redeem(winner), { outcome: "invalid_code" });
  const current = await grants();
  assert.deepEqual(
    current.filter((row) => row.class_id === classA).map((row) => row.grant_id),
    [enrolled.grantId],
  );
  assert.deepEqual(current.filter((row) => row.class_id === classB), b);
  console.log(
    "Join HTTP: missing age left code and enrollment untouched; two competing operations, one receipt; replay and replacement verified.",
  );
  return {
    grant: enrolled.grantId as string,
    async verifyArchive() {
      const service = client(serviceKey);
      for (const state of ["archiving", "archived"]) {
        const transition = await service.from("classrooms").update({
          lifecycle_state: state,
        }).eq("id", classA).select("lifecycle_state").single();
        assert.equal(transition.error, null);
        assert.equal(transition.data?.lifecycle_state, state);
        assert.deepEqual(await redeem(replacement), {
          outcome: "invalid_code",
        });
      }
      const after = await grants();
      assert.deepEqual(after, b);
      console.log(
        "PostgREST archived Class A; signed-in A redemption denied throughout; learner's Class B grant unchanged.",
      );
    },
  };
}

// Independent wire oracle for the constrained UUID/timestamp/enum fixture.
// Preserve the dashboard's row order and distinguish null from the number zero.
function dashboardBytes(
  dashboard: ClassDashboard,
  from: string,
  until: string,
  learner: string,
  scored: string,
  ungraded: string,
) {
  assert.ok(dashboard.visibility === "detail");
  assert.equal(dashboard.rows.length, 2);
  assert.equal(dashboard.activity.length, 1);
  const scoredRow = dashboard.rows.find((row) => row.assignment_id === scored);
  const ungradedRow = dashboard.rows.find((row) => row.assignment_id === ungraded);
  assert.equal(scoredRow?.first_attempt_accuracy, 0);
  assert.equal(ungradedRow?.first_attempt_accuracy, null);
  assert.equal(scoredRow?.attempted, true);
  assert.equal(ungradedRow?.attempted, true);
  const tail = CLASS_PROGRESS_COLUMNS.filter((column) => column !== "class_id" && column !== "target_language");
  const lines = [
    [
      "schema_version",
      "class_id",
      "target_language",
      "window_start",
      "window_end",
      ...tail,
    ].join(","),
  ];
  for (const row of [...dashboard.rows, ...dashboard.activity]) {
    assert.equal(row.student_id, learner);
    const cells = [
      1,
      row.class_id,
      row.target_language,
      from,
      until,
      ...tail.map((column) => row[column]),
    ];
    for (const cell of cells) assert.doesNotMatch(String(cell), /[",\r\n]/);
    lines.push(cells.join(","));
  }
  return new TextEncoder().encode(lines.join("\r\n") + "\r\n");
}

async function verifyExport(
  classes: Classes,
  teacher: Actor,
  learner: Actor,
  grant: string,
) {
  const { classA, classB, teacherGrant } = classes;
  const { from, until, scoredId, ungradedId } = await seedGrades(sql, {
    classA,
    learnerId: learner.id,
    grantId: grant,
  });
  const action = (
    name: string,
    fields: object,
    token = teacher.token,
    classId = classA,
  ) => post("class-export", { ...fields, v: 1, action: name, classId }, token);
  const fields = {
    mode: "teacher",
    format: "progress_csv",
    scope: { kind: "class" },
    includeMedia: false,
    window: { start: from, end: until },
  };
  const dashboard = await checked(
    await post("classroom-progress", {
      action: "readDashboard",
      input: { classId: classA, from, until },
    }, teacher.token),
    200,
  );
  const expected = dashboardBytes(
    dashboard.result,
    from,
    until,
    learner.id,
    scoredId,
    ungradedId,
  );
  const audits = () =>
    sql`select action, reason, subject_id from school.data_access_log where actor_id=${teacher.id} and class_id=${classA}
    order by action, reason, subject_id`;
  const read = {
    action: "read",
    reason: "instruction",
    subject_id: learner.id,
  };
  const exported = {
    action: "export",
    reason: "gradebook",
    subject_id: learner.id,
  };
  assert.deepEqual([...(await audits())], [read]);
  await checked(
    await action("request", { ...fields, requestId: uid() }, teacher.baseToken),
    403,
  );
  await checked(
    await action("request", {
      ...fields,
      requestId: uid(),
      mode: "school_admin",
      format: "discussion_zip",
      includeMedia: true,
    }),
    403,
  );
  const scheduler = client(serviceKey);
  const unauthorized = await scheduler.rpc("generate_classroom_gradebook", {
    p_binding: { jobId: uid() },
  });
  assert.equal(unauthorized.error, null);
  assert.equal(unauthorized.data, null);
  const request = { ...fields, requestId: uid() };
  const before = Date.now();
  const job = await checked(await action("request", request), 202);
  const after = Date.now();
  const delegation = async (id: string) => {
    const [row] = await sql`select binding, expires_at from school.classroom_gradebook_delegations where job_id=${id}`;
    assert.ok(row, "Expected durable signed-in gradebook delegation");
    return row;
  };
  const authorized = await delegation(job.id);
  assert.equal(authorized.binding.actorId, teacher.id);
  assert.equal(authorized.binding.grantId, teacherGrant);
  assert.equal(authorized.binding.jobId, job.id);
  assert.deepEqual(authorized.binding.subjectIds, [learner.id]);
  const expiry = Date.parse(authorized.binding.expiresAt);
  assert.ok(
    expiry >= before + 900_000 - 1 && expiry <= after + 900_000 + 1,
    "Expected 15-minute authorization at reservation",
  );
  assert.equal(authorized.expires_at.getTime(), expiry);
  assert.equal(Date.parse(job.expiresAt), expiry, "Durable job must share its authorization deadline");
  assert.deepEqual(await checked(await action("request", request), 202), job);

  const artifacts = async (id: string) => {
    const paths = await sql`select name from storage.objects where bucket_id='class-export-private' and starts_with(name, ${
      id + "/"
    }) order by name`;
    return paths.map(({ name }) => name);
  };
  const snapshots = (id: string) => sql`select id, confirmation_id from school.class_export_snapshots where job_id=${id}`;
  await checked(await work(job.id, root + "class-export", ""), 403);
  await interruptAfterUpload(job.id);
  assert.deepEqual(await artifacts(job.id), [job.id + "/attempt-1"]);
  assert.equal(
    (await checked(await action("status", { jobId: job.id }), 200)).state,
    "running",
  );
  await checked(await action("download", { jobId: job.id }), 409);
  const frozen = await snapshots(job.id);
  assert.equal(frozen.length, 1);
  assert.ok(frozen[0].confirmation_id);
  assert.deepEqual([...(await audits())], [exported, read]);

  // PostgreSQL releases the dead process's transaction/advisory lock on disconnect.
  for (let attempt = 0;; attempt++) {
    const response = await work(job.id);
    if (response.status !== 409 || attempt === 20) {
      assert.equal((await checked(response, 200)).state, "ready");
      break;
    }
    await response.body?.cancel();
    await new Promise((resolve) => setTimeout(resolve, 50));
  }
  assert.equal((await checked(await work(job.id), 200)).state, "ready");
  assert.deepEqual(await delegation(job.id), authorized);
  assert.deepEqual([...(await snapshots(job.id))], [...frozen]);
  assert.deepEqual(await artifacts(job.id), [job.id + "/attempt-2"]);
  const publications =
    await sql`select id from school.class_export_audit where job_id=${job.id} and action='publish' and outcome='allowed'`;
  assert.equal(publications.length, 1);
  assert.deepEqual([...(await audits())], [exported, read]);

  const downloaded = await action("download", { jobId: job.id });
  assert.equal(downloaded.status, 200);
  assert.match(downloaded.headers.get("cache-control") ?? "", /no-store/);
  assert.match(downloaded.headers.get("content-type") ?? "", /^text\/csv/);
  assert.equal(downloaded.headers.get("location"), null);
  assert.deepEqual(new Uint8Array(await downloaded.arrayBuffer()), expected);
  const bucket = await sql`select public from storage.buckets where id='class-export-private'`;
  assert.equal(bucket[0]?.public, false);
  const privateStorage = client(anonKey, teacher.token).storage.from(
    "class-export-private",
  );
  const path = job.id + "/attempt-2";
  assert.ok(
    (await privateStorage.download(path)).error,
    "Direct teacher read of private artifact must fail",
  );
  assert.ok(
    (await privateStorage.createSignedUrl(path, 60)).error,
    "Teacher must not be able to mint a Storage capability",
  );
  await checked(
    await action("download", { jobId: job.id }, teacher.token, classB),
    403,
  );
  console.log(
    "Export HTTP: AAL2 with fresh TOTP; 15-minute binding unchanged after upload crash and restart; one publication, one export subject audit.",
  );
  console.log(
    `Delivery streamed ${expected.byteLength} private CSV bytes matching the audited dashboard; zero and missing retained; no signed URL issued.`,
  );

  // Age only the second job's private SQL authorization to exercise the
  // S10 delivery gate while its S11 artifact and job are still live.
  const second = await checked(
    await action("request", { ...fields, requestId: uid() }),
    202,
  );
  assert.equal((await checked(await work(second.id), 200)).state, "ready");
  await sql`update school.classroom_gradebook_delegations set expires_at=clock_timestamp()-interval '1 second' where job_id=${second.id}`;
  await checked(await action("download", { jobId: second.id }), 403);
  await sql`update school.class_memberships set revoked_at=clock_timestamp() where id=${teacherGrant}`;
  await checked(await action("download", { jobId: job.id }), 403);
  assert.deepEqual([...(await audits())], [exported, exported, read]);
  console.log(
    "Expired delegation and revoked staff grant withheld subsequent delivery; two generated jobs produced two subject audits.",
  );
}

try {
  const teacher = await account(true);
  const learner = await account(false);
  const classes = await seed(sql, {
    teacherId: teacher.id,
    learnerId: learner.id,
  });
  const staffDirectory = (token: string) => client(anonKey, token).rpc("school_staff_workspace_directory");
  const [authorized, withoutMFA, learnerDirectory] = await Promise.all([
    staffDirectory(teacher.token),
    staffDirectory(teacher.baseToken),
    staffDirectory(learner.token),
  ]);
  for (const directory of [authorized, withoutMFA, learnerDirectory]) assert.equal(directory.error, null);
  assert.ok(authorized.data.some((row: { class_id: string; grant_id: string; role: string }) =>
    row.class_id === classes.classA && row.grant_id === classes.teacherGrant && row.role === "teacher"
  ));
  assert.deepEqual(withoutMFA.data, []);
  assert.deepEqual(learnerDirectory.data, []);
  console.log("Staff directory returned the current teacher class only at AAL2; a learner and AAL1 staff received no staff grants.");
  const enrollment = await enroll(classes, teacher, learner);
  const adultSocial = async (token: string, classId: string, grant: string) => {
    const result = await client(anonKey, token).rpc("school_adult_classroom_social_allowed", { p_class: classId, p_grant: grant });
    assert.equal(result.error, null);
    return result.data;
  };
  assert.equal(await adultSocial(teacher.token, classes.classA, classes.teacherGrant), true);
  assert.equal(await adultSocial(teacher.baseToken, classes.classA, classes.teacherGrant), false);
  assert.equal(await adultSocial(learner.token, classes.classA, enrollment.grant), true);
  assert.equal(await adultSocial(learner.token, classes.classA, classes.learnerGrantB), false);
  await verifyExport(classes, teacher, learner, enrollment.grant);
  await enrollment.verifyArchive();
} finally {
  await server.shutdown();
  await exporter.close();
  await sql.end();
}
