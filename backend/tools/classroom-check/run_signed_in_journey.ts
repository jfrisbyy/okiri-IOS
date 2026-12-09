// Independent two-class check. GoTrue and PostgREST are local, and the roster
// and mastery source are test-only. Assignment, credit, and progress use S10.
import assert from "node:assert/strict";
import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";

import {
  type ClassroomActivityEvidence,
  type ClassroomActivityInput,
  persistClassroomActivity,
} from "../../supabase/functions/_shared/classroom_activity.ts";
import {
  bindRosterClassroomAssignmentRemoval,
  bindRosterClassroomAssignments,
  type ClassroomAssignmentEligibility,
} from "../../supabase/functions/_shared/classroom_assignment_store.ts";
import type { ClassroomLifecycle } from "../../supabase/functions/_shared/classroom_lifecycle.ts";
import { rosterClassProgressDependencies } from "../../supabase/functions/_shared/classroom_progress.ts";
import { createClassroomService } from "../../supabase/functions/_shared/classroom_service.ts";
import { callerUserId } from "../../supabase/functions/_shared/runtime.ts";
import { classroomProgressHandler } from "../../supabase/functions/classroom-progress/runtime.ts";

const env = ["SUPABASE_URL", "SUPABASE_DB_URL", "SUPABASE_SERVICE_ROLE_KEY", "SUPABASE_ANON_KEY"];
const classA = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";
const organization = "10000000-0000-4000-8000-000000000010";
const sharedItem = "synthetic:agreement";
const ungradedItem = "synthetic:reading";
const auth = { persistSession: false, autoRefreshToken: false };

function value(name: string): string {
  const val = Deno.env.get(name);
  if (!val) throw new Error(`Set ${name} for the disposable classroom candidate`);
  return val;
}

function loopback(name: string, schemes: string[]): string {
  const url = new URL(value(name));
  if (url.hostname !== "127.0.0.1" || !url.port || !schemes.includes(url.protocol)) {
    throw new Error(`${name} must address a disposable loopback service`);
  }
  return url.href;
}

function connect(key: string, authorization?: string) {
  return createClient(loopback("SUPABASE_URL", ["http:"]), key, {
    auth,
    global: authorization ? { headers: { Authorization: authorization } } : undefined,
  });
}

type Evidence = Omit<ClassroomActivityEvidence, "policyRevision" | "ageBand">;

const eligibility: ClassroomAssignmentEligibility = {
  scope: async (recipient, preview) => ({
    classId: preview.classId,
    learnerId: recipient.learnerId,
    language: preview.language,
    groupIds: [],
    policyRevision: String(preview.policyRevision),
    grantRevision: recipient.grantId,
    steeringRevision: "synthetic-v1",
    newsEnabled: preview.newsEnabled,
  }),
  inputs: async () => ({
    assignments: [],
    completedIds: [],
    focus: [],
    concepts: [],
    items: [sharedItem, ungradedItem].map((id) => ({ id, language: "fr", kind: "micro_lesson", eligible: true })),
  }),
};

function staffAssurance(authorization: string, actorId: string) {
  // Consult the claims only after GoTrue has verified the bearer. The audit
  // RPC independently checks assurance and current roster before disclosure.
  const payload = JSON.parse(atob(authorization.split(".")[1].replaceAll("-", "+").replaceAll("_", "/")));
  return {
    staffMfa: payload.sub === actorId && payload.aal === "aal2",
    exportReauthenticated: payload.sub === actorId && payload.aal === "aal2" &&
      payload.amr?.some((entry: { method: string; timestamp: number }) =>
          entry.method === "totp" && Number.isFinite(entry.timestamp) && Math.abs(Date.now() / 1000 - entry.timestamp) < 300
        ) === true,
  };
}

async function serve() {
  const source = await new Response(Deno.stdin.readable).json() as Evidence[];
  const evidence = new Map(source.map((entry) => [entry.evidenceId, entry]));
  const service = connect(value("SUPABASE_SERVICE_ROLE_KEY"));
  const unused = () => {
    throw new Error("Unexpected action in the signed-in classroom journey");
  };
  const handler = createClassroomService(async (request) => {
    const authorization = request.headers.get("authorization");
    if (!authorization || !/^Bearer\s+\S+$/i.test(authorization)) return null;
    const actorId = await callerUserId(request, service);
    if (!actorId) return null;
    const caller = connect(value("SUPABASE_ANON_KEY"), authorization);
    async function grant(classId: string, grantId?: string) {
      const { data, error } = await caller.rpc("school_workspace_grants");
      if (error) throw new Error(`Workspace grant lookup failed (${error.code})`);
      return data?.find((row: Record<string, unknown>) =>
        row.class_id === classId && (!grantId || (row.grant_id === grantId && row.role === "student"))
      );
    }
    return {
      actorId,
      now: () => new Date(),
      readGrant: async (classId) => {
        const current = await grant(classId);
        return current ? { organizationId: current.org_id, policyRevision: Number(current.policy_revision) } : null;
      },
      lifecycle: {
        readClassroom: async (classId) => {
          const { data, error } = await service.from("classrooms").select("*").eq("id", classId).maybeSingle();
          if (error) throw new Error(`Classroom read failed (${error.code})`);
          return data as ClassroomLifecycle | null;
        },
      },
      management: { transaction: unused },
      assignments: bindRosterClassroomAssignments(caller, service, actorId, eligibility),
      removeAssignment: bindRosterClassroomAssignmentRemoval(caller, service, actorId),
      steering: { learnerScope: unused, inputs: unused },
      activity: {
        async resolveEvidence(studentId, input) {
          const entry = evidence.get(input.evidenceId);
          if (!entry || entry.studentId !== studentId || entry.grantId !== input.grantId) return null;
          const current = await grant(input.classId, input.grantId);
          if (!current || current.target_language !== input.targetLanguage) return null;
          return { ...entry, ageBand: current.age_band, policyRevision: Number(current.policy_revision) };
        },
        persistActivity: (activity, policyRevision, ageBand) => persistClassroomActivity(service, activity, policyRevision, ageBand),
      },
      progress: rosterClassProgressDependencies(service, caller, staffAssurance(authorization, actorId), () => new Date()),
    };
  });
  Deno.serve(
    {
      hostname: "127.0.0.1",
      port: 0,
      onListen: ({ port }) => console.log(port),
    },
    (request) =>
      new URL(request.url).pathname === "/functions/v1/classroom-progress" ? classroomProgressHandler(request) : handler(request),
  );
}

async function start(evidence: Evidence[]) {
  // Recreate the handler process, including its in-memory state, while the
  // disposable database and signed-in accounts remain available.
  const child = new Deno.Command(Deno.execPath(), {
    args: [
      "run",
      "--allow-net=127.0.0.1",
      "--no-lock",
      `--allow-env=${env.join(",")},SUPABASE_SECRET_KEYS,SUPABASE_PUBLISHABLE_KEYS`,
      import.meta.url,
      "--serve",
    ],
    stdin: "piped",
    stdout: "piped",
    stderr: "inherit",
  }).spawn();
  const reader = child.stdout.pipeThrough(new TextDecoderStream()).getReader();
  try {
    const writer = child.stdin.getWriter();
    await writer.write(new TextEncoder().encode(JSON.stringify(evidence)));
    await writer.close();
    let text = "";
    while (!text.includes("\n")) {
      const chunk = await reader.read();
      if (chunk.done) throw new Error("Classroom service stopped before listening");
      text += chunk.value;
    }
    const port = Number(text.trim());
    assert.ok(Number.isInteger(port) && port > 0, "Expected a loopback port from the service");
    reader.releaseLock();
    return {
      url: `http://127.0.0.1:${port}`,
      async stop() {
        child.kill("SIGTERM");
        await child.status;
      },
    };
  } catch (error) {
    try {
      child.kill("SIGTERM");
    } catch {
      // The process may already have stopped during startup.
    }
    await child.status;
    throw error;
  }
}

async function totp(seed: string): Promise<string> {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes: number[] = [];
  let rest = 0;
  let bits = 0;
  for (const symbol of seed.toUpperCase().replace(/=+$/, "")) {
    rest = (rest << 5) | alphabet.indexOf(symbol);
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      bytes.push((rest >>> bits) & 255);
    }
  }
  const counter = new DataView(new ArrayBuffer(8));
  counter.setBigUint64(0, BigInt(Math.floor(Date.now() / 30_000)));
  const key = await crypto.subtle.importKey("raw", Uint8Array.from(bytes), { name: "HMAC", hash: "SHA-1" }, false, ["sign"]);
  const mac = await crypto.subtle.sign("HMAC", key, counter.buffer);
  const digest = new DataView(mac);
  const offset = digest.getUint8(mac.byteLength - 1) & 15;
  return String((digest.getUint32(offset) & 0x7fffffff) % 1_000_000).padStart(6, "0");
}

async function journey() {
  const sql = postgres(loopback("SUPABASE_DB_URL", ["postgres:", "postgresql:"]), { max: 1, onnotice() {} });
  const admin = connect(value("SUPABASE_SERVICE_ROLE_KEY"));
  const studentGrantA = crypto.randomUUID();
  const studentGrantB = crypto.randomUUID();
  const oldAssignment = crypto.randomUUID();
  const otherAssignment = crypto.randomUUID();
  let running: Awaited<ReturnType<typeof start>> | undefined;

  async function account(mfa: boolean) {
    const email = `synthetic-classroom-${crypto.randomUUID()}@example.test`;
    const password = crypto.randomUUID();
    const created = await admin.auth.admin.createUser({ email, password, email_confirm: true });
    assert.equal(created.error, null);
    const client = connect(value("SUPABASE_ANON_KEY"));
    const signed = await client.auth.signInWithPassword({ email, password });
    assert.equal(signed.error, null);
    const session = signed.data.session!;
    if (!mfa) return { id: session.user.id, token: session.access_token };
    const enrolled = await client.auth.mfa.enroll({ factorType: "totp" });
    assert.ok(!enrolled.error && enrolled.data.type === "totp", "Expected local TOTP enrollment");
    const verified = await client.auth.mfa.challengeAndVerify({
      factorId: enrolled.data.id,
      code: await totp(enrolled.data.totp.secret),
    });
    assert.equal(verified.error, null);
    return { id: session.user.id, token: verified.data!.access_token };
  }

  type ResponseBody = { error?: string; result?: unknown };
  async function request<TResult>(
    token: string | null,
    action: string,
    input: object,
    expected: number,
    path = "/classroom",
  ): Promise<TResult> {
    assert.ok(running);
    const response = await fetch(running.url + path, {
      method: "POST",
      headers: { "Content-Type": "application/json", ...(token ? { Authorization: `Bearer ${token}` } : {}) },
      body: JSON.stringify({ action, input }),
    });
    const body: ResponseBody = await response.json();
    assert.equal(response.headers.get("cache-control"), "private, no-store");
    assert.equal(response.status, expected, `${action} returned ${response.status} (${body.error ?? "result"})`);
    if (expected === 403) assert.equal(body.error, "forbidden");
    return body.result as TResult;
  }

  try {
    const teacher = await account(true);
    const learner = await account(false);
    // Use fixed class/organization IDs with relative test dates so this case
    // continues to run outside the original seed's teaching term.
    await sql`insert into school.orgs (id, kind) values (${organization}, 'school')`;
    for (const classId of [classA, classB]) {
      await sql`insert into public.classrooms
        (id, organization_id, name, target_language, target_level, grade, lifecycle_state,
         lifecycle_effective_at, term_starts_at, term_ends_at, news_enabled, maturity_ceiling)
        values (${classId}, ${organization}, 'Synthetic French classroom', 'fr', 'A2', 'higher_ed', 'active',
                now() - interval '2 days', now() - interval '2 days', now() + interval '2 days', ${classId === classB}, 16)`;
    }
    for (const [classId, grantId] of [[classA, studentGrantA], [classB, studentGrantB]]) {
      await sql`insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from) values
        (${grantId}, ${classId}, ${learner.id}, 'student', '18_plus', now() - interval '1 day'),
        (gen_random_uuid(), ${classId}, ${teacher.id}, 'teacher', null, now() - interval '1 day')`;
    }

    const now = Date.now();
    const stamp = (seconds: number) => new Date(now + seconds * 1000).toISOString();
    function attempt(classId: string, grantId: string, assignmentId: string | null, itemId: string): ClassroomActivityInput {
      return {
        classId,
        grantId,
        assignmentId,
        itemId,
        targetLanguage: "fr",
        operationId: crypto.randomUUID(),
        evidenceId: crypto.randomUUID(),
      };
    }
    const partial = attempt(classA, studentGrantA, oldAssignment, sharedItem);
    const removedRetry = attempt(classA, studentGrantA, oldAssignment, sharedItem);
    const ungraded = attempt(classA, studentGrantA, otherAssignment, ungradedItem);
    const bCompletion = attempt(classB, studentGrantB, null, sharedItem);
    const revokedQueue = attempt(classA, studentGrantA, null, sharedItem);
    function proof(input: ClassroomActivityInput, seconds: number, accuracy: number | null, completed: boolean): Evidence {
      return {
        ...input,
        studentId: learner.id,
        occurredAt: stamp(-1),
        mode: "interpretive",
        attempted: true,
        completed,
        accuracy,
        mastered: false,
        foregroundSeconds: seconds,
        capSeconds: seconds,
      };
    }
    const evidence = [
      proof(partial, 35, 0, false),
      proof(removedRetry, 50, 1, true),
      proof(ungraded, 25, null, true),
      proof(bCompletion, 75, 1, true),
      proof(revokedQueue, 80, 1, true),
    ];

    async function restart() {
      const previous = running;
      running = undefined;
      await previous?.stop();
      running = await start(evidence);
    }
    await restart();
    await request(null, "saveAssignment", { classId: classA }, 401);
    for (const [id, subjectId] of [[oldAssignment, sharedItem], [otherAssignment, ungradedItem]]) {
      const result = await request(teacher.token, "saveAssignment", {
        classId: classA,
        id,
        targetKind: "class",
        subjectKind: "item",
        subjectId,
        startsAt: stamp(-60),
        dueAt: stamp(3600),
        expiresAt: stamp(3600),
        pacing: "all_at_once",
        allowLate: false,
      }, 200);
      assert.deepEqual(result, { status: "created" });
    }
    const first = await request<{ status: string; activity: { occurredAt: string } }>(
      learner.token,
      "recordActivity",
      { ...partial, accuracy: 1, mastered: true },
      200,
    );
    assert.equal(first.status, "credited");
    assert.deepEqual({ ...first.activity, occurredAt: new Date(first.activity.occurredAt).toISOString() }, {
      ...partial,
      studentId: learner.id,
      occurredAt: stamp(-1),
      mode: "interpretive",
      attempted: true,
      completed: false,
      accuracy: 0,
      mastered: false,
      activeSeconds: 35,
    });
    const noGrade = await request<{ status: string; activity: { accuracy: unknown } }>(learner.token, "recordActivity", ungraded, 200);
    assert.equal(noGrade.status, "credited");
    assert.equal(noGrade.activity.accuracy, null);
    const bCredit = await request<{ status: string; activity: object }>(learner.token, "recordActivity", bCompletion, 200);
    assert.equal(bCredit.status, "credited");
    console.log("PASS signed-in A assignments, trusted partial zero, ungraded completion, and isolated B credit");

    await restart();
    assert.deepEqual(await request(learner.token, "recordActivity", partial, 200), { ...first, status: "duplicate" });
    assert.deepEqual(
      await request(teacher.token, "removeAssignment", {
        classId: classA,
        assignmentId: oldAssignment,
      }, 200),
      { status: "removed" },
    );
    await restart();
    await request(learner.token, "recordActivity", partial, 403);
    await request(learner.token, "recordActivity", removedRetry, 403);
    assert.deepEqual(await request(learner.token, "recordActivity", bCompletion, 200), { ...bCredit, status: "duplicate" });
    console.log("PASS restarted receipt replay, removal denial on old and new credit, and intact B receipt");

    const progress = { classId: classA, from: stamp(-120), until: new Date().toISOString(), studentId: learner.id };
    type Row = {
      assignment_id: string | null;
      first_attempt_accuracy: number | null;
      status: string | null;
      attempts: number;
      completions: number | null;
      active_seconds: number;
    };
    const dashboard = await request<{ rows: Row[]; activity: Row[] }>(
      teacher.token,
      "readDashboard",
      progress,
      200,
      "/functions/v1/classroom-progress",
    );
    const dataset = await request<{ rows: Row[] }>(teacher.token, "readProgressDataset", progress, 200);
    assert.deepEqual(dataset.rows, [...dashboard.rows, ...dashboard.activity]);
    const scored = dataset.rows.find((row) => row.assignment_id === oldAssignment);
    const missing = dataset.rows.find((row) => row.assignment_id === otherAssignment);
    assert.equal(scored?.status, "removed");
    assert.equal(scored?.first_attempt_accuracy, 0);
    assert.equal(scored?.active_seconds, 35);
    assert.equal(missing?.first_attempt_accuracy, null);
    assert.equal(missing?.status, "completed");
    assert.equal(dashboard.activity[0]?.active_seconds, 60);
    assert.equal(dashboard.activity[0]?.attempts, 2);
    assert.equal(dashboard.activity[0]?.completions, 1);
    const [audits] = await sql`select count(*)::int as count from school.data_access_log
      where actor_id = ${teacher.id} and subject_id = ${learner.id} and class_id = ${classA} and action in ('read', 'export')`;
    assert.equal(audits.count, 2);
    console.log("PASS normal dashboard and ordered dataset parity, zero vs null, and committed view/export audits");
    console.log(JSON.stringify({
      classId: classA,
      removed: { status: scored.status, firstAttemptAccuracy: scored.first_attempt_accuracy, activeSeconds: scored.active_seconds },
      completed: { status: missing.status, firstAttemptAccuracy: missing.first_attempt_accuracy, activeSeconds: missing.active_seconds },
      total: {
        attempts: dashboard.activity[0].attempts,
        completions: dashboard.activity[0].completions,
        activeSeconds: dashboard.activity[0].active_seconds,
      },
      committedAudits: audits.count,
    }));

    await sql.begin(async (tx) => {
      await tx`update school.class_memberships set revoked_at = clock_timestamp() where id = ${studentGrantA}`;
    });
    await request(learner.token, "readClass", { classId: classA }, 404);
    const replacement = crypto.randomUUID();
    await sql`insert into school.class_memberships (id, class_id, actor_id, role, age_band)
      values (${replacement}, ${classA}, ${learner.id}, 'student', '18_plus')`;
    await request(learner.token, "readClass", { classId: classA }, 200);
    await request(learner.token, "recordActivity", revokedQueue, 403);
    await request(learner.token, "recordActivity", { ...revokedQueue, grantId: replacement }, 403);

    const bRead = await request<{ id: string; target_language: string; news_enabled: boolean }>(learner.token, "readClass", {
      classId: classB,
    }, 200);
    assert.deepEqual([bRead.id, bRead.target_language, bRead.news_enabled], [classB, "fr", true]);
    const bDashboard = await request<{ rows: Row[]; activity: Row[] }>(
      learner.token,
      "readDashboard",
      { ...progress, classId: classB },
      200,
      "/functions/v1/classroom-progress",
    );
    assert.equal(bDashboard.activity[0]?.active_seconds, 75);
    const credits = await sql`select class_id, grant_id, count(*)::int as credits from public.classroom_activity_ledger
      where student_id = ${learner.id} group by class_id, grant_id order by class_id`;
    assert.deepEqual([...credits], [
      { class_id: classA, grant_id: studentGrantA, credits: 2 },
      { class_id: classB, grant_id: studentGrantB, credits: 1 },
    ]);
    console.log("PASS replacement A cannot accept or relabel old queued evidence; B and its dashboard remain available");
  } finally {
    await running?.stop();
    await sql.end();
  }
}

if (Deno.args[0] === "--serve") await serve();
else await journey();
