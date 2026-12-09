import assert from "node:assert/strict";
import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { liveClassHandler } from "../../supabase/functions/live-class/runtime.ts";

const route = "/functions/v1/live-class";
const classA = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";
const browserClass = "10000000-0000-4000-8000-0000000000c1";
const teenClass = "10000000-0000-4000-8000-0000000000d1";
const kidsClass = "10000000-0000-4000-8000-0000000000e1";
const org = "10000000-0000-4000-8000-000000000010";
const wait = (ms: number) =>
  new Promise<void>((resolve) => setTimeout(resolve, ms));

function env(name: string): string {
  const value = Deno.env.get(name);
  if (!value) throw new Error(`Missing disposable runtime variable ${name}`);
  return value;
}

function loopback(name: string, protocol: string): string {
  const url = new URL(env(name));
  if (url.hostname !== "127.0.0.1" || url.protocol !== protocol || !url.port) {
    throw new Error(`${name} must be loopback`);
  }
  return url.href;
}

function client(key: string) {
  return createClient(loopback("SUPABASE_URL", "http:"), key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
}

async function totp(seed: string): Promise<string> {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes: number[] = [];
  let rest = 0;
  let bits = 0;
  for (const symbol of seed.replace(/=+$/, "")) {
    rest = (rest << 5) | alphabet.indexOf(symbol);
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      bytes.push((rest >>> bits) & 255);
    }
  }
  const counter = new DataView(new ArrayBuffer(8));
  counter.setBigUint64(0, BigInt(Math.floor(Date.now() / 30_000)));
  const key = await crypto.subtle.importKey(
    "raw",
    Uint8Array.from(bytes),
    { name: "HMAC", hash: "SHA-1" },
    false,
    ["sign"],
  );
  const digest = new DataView(
    await crypto.subtle.sign("HMAC", key, counter.buffer),
  );
  const offset = digest.getUint8(digest.byteLength - 1) & 15;
  return String((digest.getUint32(offset) & 0x7fffffff) % 1_000_000).padStart(
    6,
    "0",
  );
}

function serve() {
  Deno.serve(
    {
      hostname: "127.0.0.1",
      port: 0,
      onListen: ({ port }) => console.log(port),
    },
    (request) =>
      new URL(request.url).pathname === route
        ? liveClassHandler(request)
        : new Response(null, { status: 404 }),
  );
}

async function start() {
  const process = new Deno.Command(Deno.execPath(), {
    args: [
      "run",
      "--frozen",
      "--allow-net=127.0.0.1",
      "--allow-env",
      import.meta.url,
      "--serve",
    ],
    stdout: "piped",
    stderr: "inherit",
  }).spawn();
  const reader = process.stdout.pipeThrough(new TextDecoderStream())
    .getReader();
  let text = "";
  try {
    while (!text.includes("\n")) {
      const chunk = await reader.read();
      if (chunk.done) {
        throw new Error("Live Class server stopped before listening");
      }
      text += chunk.value;
    }
    const port = Number(text.trim());
    assert.ok(
      Number.isInteger(port) && port > 0,
      "Expected a loopback Live Class port",
    );
    return {
      url: `http://127.0.0.1:${port}${route}`,
      async stop() {
        process.kill("SIGTERM");
        await process.status;
      },
    };
  } catch (error) {
    try {
      process.kill("SIGTERM");
    } catch { /* process already exited */ }
    await process.status;
    throw error;
  } finally {
    reader.releaseLock();
  }
}

type Snapshot = {
  classID: string;
  sessionID: string | null;
  sequence: number;
  phase: string;
  role: string;
  step?: {
    id: string;
    caption?: string;
    unavailable?: boolean;
    showCountdown?: boolean;
    closesAt?: string;
  };
  result?: { counts: Record<string, number>; correctOptionID?: string };
  board?: { mode: string; leaders: unknown[] };
  self?: { answered: boolean; points: number; rank?: number };
  submission?: { status: string };
};

async function openStream(
  url: string,
  body: object,
  headers: Record<string, string>,
) {
  const cancel = new AbortController();
  const response = await fetch(url, {
    method: "POST",
    body: JSON.stringify(body),
    headers: {
      ...headers,
      "Content-Type": "application/json",
      Accept: "text/event-stream",
    },
    signal: AbortSignal.any([cancel.signal, AbortSignal.timeout(60_000)]),
  });
  assert.equal(response.status, 200, "Expected an authorized live stream");
  assert.equal(response.headers.get("cache-control"), "private, no-store");
  assert.match(
    response.headers.get("content-type") ?? "",
    /^text\/event-stream/,
  );
  const reader = response.body!.pipeThrough(new TextDecoderStream())
    .getReader();
  let text = "";
  return {
    async read() {
      for (;;) {
        const boundary = text.indexOf("\n\n");
        if (boundary >= 0) {
          const message = text.slice(0, boundary);
          text = text.slice(boundary + 2);
          const lines = message.split("\n");
          const data = lines.find((line) => line.startsWith("data: "));
          if (!data) continue;
          return {
            event: lines.find((line) => line.startsWith("event: "))?.slice(7),
            data: JSON.parse(data.slice(6)),
          };
        }
        const chunk = await reader.read();
        if (chunk.done) {
          throw new Error("Live stream closed before the expected event");
        }
        text += chunk.value;
      }
    },
    close() {
      cancel.abort();
    },
  };
}

async function journey() {
  const sql = postgres(loopback("SUPABASE_DB_URL", "postgres:"), {
    max: 1,
    onnotice() {},
  });
  const admin = client(env("SUPABASE_SERVICE_ROLE_KEY"));
  let running: Awaited<ReturnType<typeof start>> | undefined;
  async function account(mfa = false, kids = false) {
    const email = `synthetic-live-${crypto.randomUUID()}@example.test`;
    const password = crypto.randomUUID();
    const created = await admin.auth.admin.createUser({
      email,
      password,
      email_confirm: true,
      ...(kids ? { app_metadata: { okiri_surface: "kids" } } : {}),
    });
    assert.equal(created.error, null);
    const auth = client(env("SUPABASE_ANON_KEY"));
    const signed = await auth.auth.signInWithPassword({ email, password });
    assert.equal(signed.error, null);
    const session = signed.data.session!;
    const base = {
      id: session.user.id,
      token: session.access_token,
      passwordToken: session.access_token,
      email,
      password,
      seed: "",
    };
    if (!mfa) return base;
    const enrolled = await auth.auth.mfa.enroll({ factorType: "totp" });
    assert.ok(
      !enrolled.error && enrolled.data.type === "totp",
      "Expected local TOTP enrollment",
    );
    const seed = enrolled.data.totp.secret;
    const verified = await auth.auth.mfa.challengeAndVerify({
      factorId: enrolled.data.id,
      code: await totp(seed),
    });
    assert.equal(verified.error, null);
    return { ...base, token: verified.data!.access_token, seed };
  }

  async function addClass(
    classID: string,
    teacherID: string,
    grade = "higher_ed",
  ) {
    await sql`insert into public.classrooms
      (id, organization_id, name, target_language, target_level, grade, lifecycle_state,
       lifecycle_effective_at, term_starts_at, term_ends_at, news_enabled, maturity_ceiling)
      values (${classID}, ${org}, 'Synthetic live classroom', 'fr', 'A2', ${grade}, 'active',
              now() - interval '2 days', now() - interval '2 days', now() + interval '2 days', false, ${
      grade === "K" ? 0 : 16
    })`;
    await sql`insert into school.class_memberships (class_id, actor_id, role, valid_from)
      values (${classID}, ${teacherID}, 'teacher', now() - interval '1 day')`;
  }

  const signed = (token: string) => ({ Authorization: `Bearer ${token}` });
  async function send(body: object, headers: Record<string, string>) {
    assert.ok(running);
    const response = await fetch(running.url, {
      method: "POST",
      headers: { ...headers, "Content-Type": "application/json" },
      body: JSON.stringify(body),
    });
    assert.equal(response.headers.get("cache-control"), "private, no-store");
    return { status: response.status, data: await response.json() };
  }
  async function ok<T = Snapshot>(
    body: object,
    headers: Record<string, string>,
  ): Promise<T> {
    const { status, data } = await send(body, headers);
    assert.equal(
      status,
      200,
      `Live operation returned ${status} (${data.error ?? "expected result"})`,
    );
    return data as T;
  }
  const options = [{ id: "a", text: "Synthetic option A" }, {
    id: "b",
    text: "Synthetic option B",
  }];
  const approvedCard = {
    id: "card",
    kind: "card",
    sourceID: "synthetic-card",
    sourceRevision: "revision-1",
  };
  const steps = [
    approvedCard,
    {
      id: "poll",
      kind: "poll",
      prompt: "Synthetic poll",
      options,
      seconds: 30,
    },
    ...["quiz-a", "quiz-b", "exit-a", "exit-b", "exit-c"].map((id) => ({
      id,
      kind: id.startsWith("exit") ? "exit" : "quiz",
      prompt: `Synthetic ${id}`,
      options,
      seconds: 30,
      approved: true,
      correctOptionID: "a",
    })),
  ];

  async function addApprovedCard(classID: string) {
    await sql`insert into school.live_class_cards
      (class_id, source_id, source_revision, target_language, policy_revision, audience, prompt, caption, valid_until)
      select id, ${approvedCard.sourceID}, ${approvedCard.sourceRevision}, target_language, policy_revision,
             'adult', 'Synthetic shared card', 'Synthetic authorized caption', now() + interval '1 hour'
      from public.classrooms where id = ${classID}`;
  }

  async function verifyAudience(
    teacherID: string,
    staff: Record<string, string>,
    kids: boolean,
  ) {
    const classID = kids ? kidsClass : teenClass;
    await addClass(classID, teacherID, kids ? "K" : "higher_ed");
    const first = await account(false, kids);
    const second = await account(false, kids);
    const mainOnly = kids ? await account() : null;
    for (const user of [first, second, ...(mainOnly ? [mainOnly] : [])]) {
      await sql`insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
        values (${classID}, ${user.id}, 'student', ${
        kids ? "under_13" : "13_17"
      }, now() - interval '1 day')`;
    }
    await sql`insert into school.live_class_questions
      (class_id, source_id, source_revision, target_language, policy_revision, audience, kind, prompt, options, correct_option_id, valid_until)
      select id, 'synthetic-audience-quiz', 'revision-1', target_language, policy_revision, ${
      kids ? "kids" : "teen"
    },
        'quiz','Synthetic audience quiz',${
      sql.json(options)
    },'a', now() + interval '1 hour'
      from public.classrooms where id = ${classID}`;
    const start = {
      operation: "start",
      classID,
      commandID: crypto.randomUUID(),
      board: "individual",
      scoring: "accuracy",
      steps: [{
        id: "audience-quiz",
        kind: "quiz",
        sourceID: "synthetic-audience-quiz",
        sourceRevision: "revision-1",
      }],
    };
    if (kids) {
      assert.equal((await send(start, staff)).status, 403);
      await sql`insert into school.live_class_kids_policy (class_id, enabled, minimum_age) values (${classID}, true, 6)`;
    }
    let room = await ok(start, staff);
    const scope = { classID, sessionID: room.sessionID };
    async function action(action: string) {
      room = await ok({
        operation: "command",
        ...scope,
        action,
        expectedSequence: room.sequence,
        commandID: crypto.randomUUID(),
      }, staff);
      return room;
    }
    const open = await action("open");
    assert.equal(open.step?.showCountdown, !kids);
    if (kids) assert.equal(open.step?.closesAt, undefined);
    if (mainOnly) {
      assert.equal(
        (await send(
          { operation: "snapshot", ...scope },
          signed(mainOnly.token),
        )).status,
        403,
      );
    }
    for (const learner of [first, second]) {
      const answer = await ok({
        operation: "submit",
        ...scope,
        stepID: "audience-quiz",
        optionID: "a",
      }, signed(learner.token));
      assert.equal(answer.submission?.status, "accepted");
    }
    await action("close");
    await wait(1550);
    const revealed = await action("reveal");
    assert.equal(revealed.board?.mode, kids ? "teams" : "individual");
    assert.ok(
      revealed.board?.leaders.every((leader) =>
        typeof (leader as { name?: unknown }).name === "string" &&
        (leader as { name: string }).name.startsWith(kids ? "Team " : "Player ")
      ),
    );
    const student = await ok(
      { operation: "snapshot", ...scope },
      signed(first.token),
    );
    assert.equal(student.self?.rank, kids ? undefined : 1);
    await action("end");
  }

  try {
    const [teacher, a, late, b] = await Promise.all([
      account(true),
      account(),
      account(),
      account(),
    ]);
    await sql`insert into school.orgs (id, kind) values (${org}, 'school')`;
    await addClass(classA, teacher.id);
    await addClass(classB, teacher.id);
    const classAUsers = [a, late];
    for (let i = 0; i < 38; i += 4) {
      classAUsers.push(
        ...await Promise.all(
          Array.from({ length: Math.min(4, 38 - i) }, () => account()),
        ),
      );
    }
    for (
      const [classID, users] of [[classA, classAUsers], [classB, [b]]] as const
    ) {
      for (const user of users) {
        await sql`insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
          values (${classID}, ${user.id}, 'student', '18_plus', now() - interval '1 day')`;
      }
    }
    await addApprovedCard(classA);
    running = await start();
    const staff = signed(teacher.token);
    const learner = signed(a.token);
    const side = signed(b.token);
    assert.deepEqual(
      (await ok<{ classes: Array<{ id: string }> }>(
        { operation: "classes" },
        side,
      )).classes.map((item) => item.id),
      [
        classB,
      ],
    );
    const startRequest = {
      operation: "start",
      classID: classA,
      commandID: crypto.randomUUID(),
      board: "teams",
      scoring: "accuracy",
      steps,
    };
    assert.equal(
      (await send(startRequest, signed(teacher.passwordToken))).status,
      403,
    );
    let room = await ok(startRequest, staff);
    assert.equal(room.phase, "lobby");
    assert.ok(room.sessionID);
    const sessionID = room.sessionID;
    const scope = { classID: classA, sessionID };
    const snapshot = { operation: "snapshot", ...scope };
    assert.equal((await send(snapshot, side)).status, 403);
    assert.equal(
      (await send({ ...snapshot, classID: classB }, side)).status,
      403,
    );
    const command = (action: string) => ({
      operation: "command",
      ...scope,
      action,
      commandID: crypto.randomUUID(),
      expectedSequence: room.sequence,
    });
    const advance = async (action: string) =>
      room = await ok(command(action), staff);
    const pair = await ok<{ displayToken: string }>({
      operation: "pair",
      ...scope,
    }, staff);
    const display = { operation: "display", sessionID };
    const displayHeaders = { "X-Okiri-Display-Token": pair.displayToken };
    assert.equal((await send(display, staff)).status, 401);
    assert.equal(
      (await send(
        { ...snapshot, displayToken: pair.displayToken },
        displayHeaders,
      )).status,
      400,
    );

    const open = command("open");
    const competing = { ...open, commandID: crypto.randomUUID() };
    const race = await Promise.all([send(open, staff), send(competing, staff)]);
    assert.deepEqual(race.map((result) => result.status).sort(), [200, 409]);
    const winner = race[0].status === 200 ? open : competing;
    room = race.find((result) => result.status === 200)!.data;
    const screen = await openStream(running.url, display, displayHeaders);
    const student = await openStream(running.url, snapshot, learner);
    assert.equal(
      (await screen.read()).data.step.caption,
      "Synthetic authorized caption",
    );
    assert.equal(
      (await student.read()).data.step.caption,
      "Synthetic authorized caption",
    );
    await sql`update school.live_class_cards set revoked_at = now() where class_id = ${classA}`;
    const withdrawn = await screen.read();
    assert.equal(withdrawn.event, "snapshot");
    assert.equal(withdrawn.data.sequence, room.sequence + 1);
    assert.equal(withdrawn.data.step.unavailable, true);
    assert.equal(withdrawn.data.step.caption, undefined);
    assert.equal((await student.read()).data.sequence, withdrawn.data.sequence);
    student.close();
    screen.close();

    await running.stop();
    running = await start();
    room = await ok(winner, staff);
    assert.equal(room.sequence, withdrawn.data.sequence);
    assert.equal(room.step?.unavailable, true);
    await advance("close");
    await advance("reveal");
    await advance("advance");
    if (room.phase === "lobby") await advance("open");
    assert.equal(room.step?.id, "poll");
    assert.equal(room.result, undefined);

    const submit = (stepID: string, optionID: string) => ({
      operation: "submit",
      ...scope,
      stepID,
      optionID,
    });
    const poll = await Promise.all([
      ok(submit("poll", "a"), learner),
      ok(submit("poll", "b"), learner),
    ]);
    assert.deepEqual(poll.map((result) => result.submission?.status).sort(), [
      "accepted",
      "duplicate",
    ]);
    const firstChoice = poll[0].submission?.status === "accepted" ? "a" : "b";
    await ok(submit("poll", "b"), signed(late.token));
    await advance("close");
    await wait(1550);
    const revealedPoll = await advance("reveal");
    assert.deepEqual(
      revealedPoll.result?.counts,
      firstChoice === "a" ? { a: 1, b: 1 } : { a: 0, b: 2 },
    );
    assert.equal(revealedPoll.result?.correctOptionID, undefined);
    assert.equal((await ok(snapshot, learner)).self?.points, 0);

    await advance("advance");
    if (room.phase === "lobby") await advance("open");
    assert.equal(room.step?.id, "quiz-a");
    const activeStudent = await openStream(running.url, snapshot, learner);
    assert.equal((await activeStudent.read()).data.result, undefined);
    activeStudent.close();
    const classStreams: Array<Awaited<ReturnType<typeof openStream>>> = [];
    try {
      for (let offset = 0; offset < classAUsers.length; offset += 5) {
        classStreams.push(
          ...await Promise.all(
            classAUsers.slice(offset, offset + 5).map((user) =>
              openStream(running!.url, snapshot, signed(user.token))
            ),
          ),
        );
      }
      const initial = await Promise.all(
        classStreams.map((stream) => stream.read()),
      );
      assert.equal(initial.length, 40);
      assert.ok(
        initial.every(({ data }) =>
          data.phase === "open" && data.step.id === "quiz-a" && !data.result
        ),
      );
      const fast = await Promise.all(
        classAUsers.map((user) =>
          ok(submit("quiz-a", "a"), signed(user.token))
        ),
      );
      assert.equal(
        fast.filter((value) => value.submission?.status === "accepted").length,
        40,
      );
      await advance("close");
      assert.equal((await ok(snapshot, learner)).phase, "closed");
      await wait(1550);
      const revealedQuiz = await advance("reveal");
      assert.equal(revealedQuiz.result?.correctOptionID, "a");
      assert.equal(revealedQuiz.result?.counts.a, 40);
      const visible = await Promise.all(classStreams.map(async (stream) => {
        let event = await stream.read();
        if (event.data.phase === "closed") event = await stream.read();
        return event.data;
      }));
      assert.ok(
        visible.every((data) =>
          data.phase === "revealed" && data.result.counts.a === 40
        ),
      );
    } finally {
      for (const stream of classStreams) stream.close();
    }
    const afterReveal = await openStream(running.url, display, displayHeaders);
    const revealed = (await afterReveal.read()).data;
    assert.equal(revealed.self, undefined);
    assert.equal(revealed.board.mode, "teams");
    afterReveal.close();
    assert.equal((await ok(display, displayHeaders)).sequence, room.sequence);
    await sql`update school.live_class_pairs set valid_until = now() - interval '1 second' where session_id = ${sessionID}`;
    assert.equal((await send(display, displayHeaders)).status, 403);
    const repaired = await ok<{ displayToken: string }>({
      operation: "pair",
      ...scope,
    }, staff);
    displayHeaders["X-Okiri-Display-Token"] = repaired.displayToken;

    await advance("advance");
    if (room.phase === "lobby") await advance("open");
    assert.equal(room.step?.id, "quiz-b");
    const revoked = await openStream(running.url, snapshot, signed(late.token));
    assert.equal((await revoked.read()).event, "snapshot");
    await sql`update school.class_memberships set revoked_at = now() where actor_id = ${late.id} and class_id = ${classA}`;
    assert.deepEqual(await revoked.read(), {
      event: "error",
      data: { error: "scope_denied" },
    });
    revoked.close();
    assert.equal((await send(snapshot, signed(late.token))).status, 403);
    await ok(submit("quiz-b", "a"), learner);
    await advance("close");
    await wait(1550);
    await advance("reveal");
    for (const stepID of ["exit-a", "exit-b", "exit-c"]) {
      await advance("advance");
      if (room.phase === "lobby") await advance("open");
      assert.equal(room.step?.id, stepID);
      await ok(submit(stepID, "a"), learner);
      await advance("close");
      await wait(1550);
      await advance("reveal");
    }
    await advance("end");
    assert.equal((await ok(snapshot, learner)).phase, "ended");
    assert.equal((await send(display, displayHeaders)).status, 403);
    await verifyAudience(teacher.id, staff, false);
    await verifyAudience(teacher.id, staff, true);
    console.log(
      "Live Class signed-in HTTP: TOTP staff, exact enrolled classes, command race and restart, SSE withdrawal/revocation, snapshot recovery, 40 concurrent streams and quiz submissions, adult/teen/Kids boards, poll, exit ticket and display expiry passed.",
    );

    const runner = Deno.env.get("LIVE_CLASS_BROWSER_RUNNER");
    if (runner) {
      const webTeacher = await account(true);
      await addClass(browserClass, webTeacher.id);
      for (const student of [a, late]) {
        await sql`insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
          values (${browserClass}, ${student.id}, 'student', '18_plus', now() - interval '1 day')`;
      }
      await addApprovedCard(browserClass);
      const browserSettings: Record<string, string> = {};
      for (
        const name of [
          "LIVE_PLAYWRIGHT_MODULE",
          "LIVE_CHROMIUM",
          "LIVE_BROWSER_CAPTURE_DIR",
        ]
      ) {
        const value = Deno.env.get(name);
        if (value) browserSettings[name] = value;
      }
      const result = await new Deno.Command(runner, {
        clearEnv: true,
        env: {
          ...browserSettings,
          PATH: env("PATH"),
          LIVE_BROWSER_EMAIL: webTeacher.email,
          LIVE_BROWSER_PASSWORD: webTeacher.password,
          LIVE_BROWSER_TOTP: webTeacher.seed,
          LIVE_BROWSER_CLASS_ID: browserClass,
          LIVE_BROWSER_STUDENT_TOKEN_A: a.token,
          LIVE_BROWSER_STUDENT_TOKEN_B: late.token,
          LIVE_BROWSER_SOURCE_ID: approvedCard.sourceID,
          LIVE_BROWSER_SOURCE_REVISION: approvedCard.sourceRevision,
          LIVE_AUTH_URL:
            new URL("auth/v1", loopback("SUPABASE_URL", "http:")).href,
          LIVE_API_URL: running.url,
          LIVE_SUPABASE_PUBLIC_KEY: env("SUPABASE_ANON_KEY"),
        },
        stdin: "null",
        stdout: "inherit",
        stderr: "inherit",
      }).spawn().status;
      assert.ok(result.success, "The disposable browser assertion failed");
    }
  } finally {
    await running?.stop();
    await sql.end();
  }
}

if (Deno.args.includes("--serve")) serve();
else await journey();
