import { runSocialJourney } from "../class-social-check/journey.ts";
import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { createDiscussionEndpoint } from "../../supabase/functions/class-discussion/runtime.ts";
import { deepStrictEqual, equal, rejects } from "node:assert/strict";

function localEnv(name: string): string {
  const value = Deno.env.get(name);
  if (!value || new URL(value).hostname !== "127.0.0.1") {
    throw new Error(`${name} must point to disposable loopback`);
  }
  return value;
}

const url = localEnv("SUPABASE_URL");
const dbUrl = localEnv("SUPABASE_DB_URL");
const defaultEndpoint = Deno.env.get("OKIRI_DISCUSSION_DEFAULT_URL");
if (defaultEndpoint) {
  const parsed = new URL(defaultEndpoint);
  if (
    parsed.protocol !== "http:" || parsed.hostname !== "127.0.0.1" ||
    parsed.username || parsed.password || parsed.search || parsed.hash ||
    parsed.pathname !== "/functions/v1/class-discussion"
  ) {
    throw new Error(
      "OKIRI_DISCUSSION_DEFAULT_URL must point to a disposable loopback class discussion route",
    );
  }
}
const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const anonKey = Deno.env.get("OKIRI_LOCAL_ANON_KEY")!;
const newClient = (key: string) =>
  createClient(url, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
const admin = newClient(serviceKey);
const sql = postgres(dbUrl, { max: 1 });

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
        `Synthetic MFA enrollment failed: ${factor.error?.code ?? "wrong_factor"}`,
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

const org = crypto.randomUUID();
const classA = crypto.randomUUID();
const classB = crypto.randomUUID();
const prompt = "Synthetic classroom prompt";
const reply = "Synthetic classroom reply";
const classAItemId = "synthetic-class-a-item";

function submissionGate() {
  return {
    entered: Promise.withResolvers<void>(),
    release: Promise.withResolvers<void>(),
  };
}

try {
  const teacher = await createActor("teacher", true);
  const aStudent = await createActor("a-student");
  const bStudent = await createActor("b-student");

  await sql`insert into school.orgs (id, kind) values (${org}, 'school')`;
  await sql`insert into public.languages (code, display_name_en, tokenizer_id)
    values ('xx', 'Synthetic test language', 'fixture') on conflict (code) do nothing`;
  for (const [id, targetLanguage] of [[classA, "fr"], [classB, "xx"]]) {
    await sql`insert into public.classrooms
      (id, organization_id, name, target_language, target_level, grade, lifecycle_state, term_starts_at, term_ends_at)
      values (${id}, ${org}, 'Synthetic classroom', ${targetLanguage}, 'A2', 'higher_ed', 'active',
      now() - interval '1 day', now() + interval '1 day')`;
  }
  for (
    const [classId, actorId, role, age] of [
      [classA, teacher.id, "teacher", null],
      [classA, aStudent.id, "student", "18_plus"],
      [classB, aStudent.id, "student", "18_plus"],
      [classB, bStudent.id, "student", "18_plus"],
    ]
  ) {
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band)
      values (${classId}, ${actorId}, ${role}, ${age})`;
  }

  await runSocialJourney({ sql, classId: classA, otherClassId: classB, teacher, student: aStudent, outsider: bStudent });

  // Only the exact synthetic strings and class A item are cleared by this fixture.
  await sql`insert into school.discussion_library_items(class_id,org_id,item_id,revision,title,language,allowed_uses)
    values(${classA},${org},${classAItemId},'r1','Le paquet','fr',array['discussion'])`;
  let nextScan: ReturnType<typeof submissionGate> | undefined;
  let nextSubmission:
    | (ReturnType<typeof submissionGate> & { draftId: string })
    | undefined;
  const endpoint = createDiscussionEndpoint({
    allowDirect: true,
    scanner: {
      async checkText(classId, text) {
        if (classId === classA && text === reply && nextScan) {
          const gate = nextScan;
          nextScan = undefined;
          gate.entered.resolve();
          await gate.release.promise;
        }
        return classId === classA && (text === prompt || text === reply) ? "clear" : "uncertain";
      },
    },
  });
  const server = Deno.serve(
    { hostname: "127.0.0.1", port: 0, onListen() {} },
    async (req) => {
      const gate = nextSubmission;
      if (gate && req.method === "POST") {
        const body = await req.clone().json();
        if (
          body.classId === classA && body.action === "submit" &&
          body.draftId === gate.draftId
        ) {
          nextSubmission = undefined;
          gate.entered.resolve();
          await gate.release.promise;
        }
      }
      return await endpoint(req);
    },
  );
  const defaultServer = defaultEndpoint ? null : Deno.serve(
    { hostname: "127.0.0.1", port: 0, onListen() {} },
    createDiscussionEndpoint(),
  );
  try {
    const requestAt = (target: string) =>
    async (
      token: string | null,
      classId: string,
      action: string,
      fields: Record<string, unknown> = {},
    ) => {
      const response = await fetch(target, {
        method: "POST",
        signal: AbortSignal.timeout(10_000),
        headers: {
          "Content-Type": "application/json",
          apikey: anonKey,
          ...(token ? { Authorization: `Bearer ${token}` } : {}),
        },
        body: JSON.stringify({ v: 1, classId, action, ...fields }),
      });
      equal(response.headers.get("cache-control"), "no-store");
      return { status: response.status, body: await response.json() };
    };
    const loopback = (port: number) => `http://127.0.0.1:${port}/functions/v1/class-discussion`;
    const request = requestAt(loopback(server.addr.port));
    const withoutScanner = requestAt(
      defaultEndpoint ?? loopback(defaultServer!.addr.port),
    );
    const submit = (draftId: string) => request(aStudent.token, classA, "submit", { draftId });
    const waitForRequest = async (
      gate: ReturnType<typeof submissionGate>,
      response: ReturnType<typeof submit>,
    ) => {
      await Promise.race([
        gate.entered.promise,
        response.then(() => {
          throw new Error("Submission returned before reaching the test gate");
        }),
      ]);
    };
    const submitAcrossChange = async (
      draftId: string,
      change: () => Promise<void>,
    ) => {
      const gate = { ...submissionGate(), draftId };
      nextSubmission = gate;
      const inFlight = submit(draftId);
      try {
        await waitForRequest(gate, inFlight);
        await change();
      } finally {
        nextSubmission = undefined;
        gate.release.resolve();
      }
      return await inFlight;
    };
    equal((await request(null, classA, "list")).status, 401);
    equal((await request(teacher.baseToken, classA, "list")).status, 404);
    equal(
      (await request(teacher.token, classA, "controls", {
        policy: { studentPosting: "direct" },
      })).status,
      200,
    );
    const draft = await request(teacher.token, classA, "compose", {
      kind: "prompt",
      text: prompt,
    });
    equal(draft.status, 201);
    const promptId = draft.body.post.id;
    equal(
      (await request(teacher.token, classA, "submit", { draftId: promptId }))
        .status,
      200,
    );
    const studentDraft = await request(aStudent.token, classA, "compose", {
      kind: "reply",
      text: reply,
      parentId: promptId,
    });
    equal(studentDraft.status, 201);
    const replyId = studentDraft.body.post.id;
    equal(
      (await request(aStudent.token, classB, "submit", { draftId: replyId }))
        .status,
      404,
    );
    const scan = submissionGate();
    nextScan = scan;
    const firstSubmit = submit(replyId);
    const retryArrival = { ...submissionGate(), draftId: replyId };
    let concurrentRetry: ReturnType<typeof submit> | undefined;
    try {
      await waitForRequest(scan, firstSubmit);
      nextSubmission = retryArrival;
      concurrentRetry = submit(replyId);
      await waitForRequest(retryArrival, concurrentRetry);
    } finally {
      nextScan = undefined;
      nextSubmission = undefined;
      retryArrival.release.resolve();
      scan.release.resolve();
    }
    equal((await firstSubmit).status, 200);
    const concurrent = await concurrentRetry;
    if (concurrent.status === 200) equal(concurrent.body.post.id, replyId);
    else {deepStrictEqual(concurrent, {
        status: 503,
        body: { v: 1, error: "discussion_unavailable" },
      });}
    const retry = await submit(replyId);
    equal(retry.status, 200);
    equal(retry.body.post.id, replyId);
    const scoped = await request(aStudent.token, classA, "list");
    equal(scoped.status, 200);
    equal(scoped.body.language, "fr");
    deepStrictEqual(
      scoped.body.posts.map((post: { id: string }) => post.id).sort(),
      [promptId, replyId].sort(),
    );
    const bView = await request(bStudent.token, classB, "list");
    equal(bView.status, 200);
    equal(bView.body.language, "xx");
    deepStrictEqual(bView.body.posts, []);
    equal((await request(bStudent.token, classA, "list")).status, 404);
    equal(
      (await request(bStudent.token, classA, "compose", {
        kind: "reply",
        text: reply,
        parentId: promptId,
      })).status,
      404,
    );
    const [row] = await sql`select author_id, org_id, class_id, thread_id, count(*) over ()::int as rows
      from school.discussion_posts where id = ${replyId}`;
    deepStrictEqual({ ...row }, {
      author_id: aStudent.id,
      org_id: org,
      class_id: classA,
      thread_id: promptId,
      rows: 1,
    });
    const assertDraftAndPublished = async (
      draftId: string,
      publishedIds: string[],
    ) => {
      const [stored] = await sql`select class_id, author_id, thread_id, payload->>'state' as state,
        payload->>'publishedAt' as published_at from school.discussion_posts where id = ${draftId}`;
      deepStrictEqual({ ...stored }, {
        class_id: classA,
        author_id: aStudent.id,
        thread_id: promptId,
        state: "draft",
        published_at: null,
      });
      const feed = await request(teacher.token, classA, "list");
      equal(feed.status, 200);
      deepStrictEqual(
        feed.body.posts.map((post: { id: string }) => post.id).sort(),
        [...publishedIds].sort(),
      );
    };

    const reaction = { postId: replyId, reaction: "thanks" };
    equal(
      (await withoutScanner(aStudent.token, classB, "react", reaction)).status,
      404,
    );
    equal(
      (await withoutScanner(bStudent.token, classA, "react", reaction)).status,
      404,
    );
    const reacted = await withoutScanner(
      aStudent.token,
      classA,
      "react",
      reaction,
    );
    equal(reacted.status, 200);
    deepStrictEqual(
      await withoutScanner(aStudent.token, classA, "react", reaction),
      reacted,
    );
    const reactions = await sql`select class_id, author_id, post_id, reaction from school.discussion_reactions where post_id = ${replyId}`;
    deepStrictEqual(reactions.map((entry) => ({ ...entry })), [{
      class_id: classA,
      author_id: aStudent.id,
      post_id: replyId,
      reaction: "thanks",
    }]);

    const pending = await withoutScanner(aStudent.token, classA, "compose", {
      kind: "reply",
      text: reply,
      parentId: promptId,
    });
    equal(pending.status, 201);
    equal(pending.body.post.grantId, undefined);
    const pendingId = pending.body.post.id;
    const submitPending = () => withoutScanner(aStudent.token, classA, "submit", { draftId: pendingId });
    const controls = (policy: Record<string, unknown>) => withoutScanner(teacher.token, classA, "controls", { policy });
    const disabled = await submitAcrossChange(pendingId, async () => {
      equal((await controls({ studentPosting: "off" })).status, 200);
    });
    deepStrictEqual(disabled, {
      status: 403,
      body: { v: 1, error: "student_posting_off" },
    });
    equal((await submitPending()).body.error, "student_posting_off");
    await assertDraftAndPublished(pendingId, [promptId, replyId]);
    equal(
      (await withoutScanner(aStudent.token, classA, "react", reaction)).body
        .error,
      "student_posting_off",
    );
    equal(
      (await withoutScanner(aStudent.token, classA, "list")).body.posts.length,
      2,
    );
    equal((await controls({ studentPosting: "direct" })).status, 200);
    const locked = await submitAcrossChange(pendingId, async () => {
      equal(
        (await withoutScanner(teacher.token, classA, "lock", {
          postId: promptId,
          locked: true,
        })).status,
        200,
      );
    });
    deepStrictEqual(locked, {
      status: 403,
      body: { v: 1, error: "thread_locked" },
    });
    equal((await submitPending()).body.error, "thread_locked");
    await assertDraftAndPublished(pendingId, [promptId, replyId]);
    equal(
      (await withoutScanner(teacher.token, classA, "lock", {
        postId: promptId,
        locked: false,
      })).status,
      200,
    );
    const held = await submitPending();
    equal(held.status, 202);
    equal(held.body.post.state, "held");
    equal(held.body.post.moderationReason, "check_unavailable");
    deepStrictEqual(held.body.post.missingChecks, ["text"]);
    deepStrictEqual(await submitPending(), held);

    const queue = await withoutScanner(teacher.token, classA, "queue");
    equal(queue.status, 200);
    deepStrictEqual(queue.body.posts.map((post: { id: string }) => post.id), [
      pendingId,
    ]);
    equal((await withoutScanner(aStudent.token, classA, "queue")).status, 403);
    equal((await withoutScanner(bStudent.token, classA, "queue")).status, 404);
    const review = await withoutScanner(teacher.token, classA, "publish", {
      postId: pendingId,
    });
    equal(review.status, 202);
    equal(review.body.post.moderationReason, "check_unavailable");
    const hidden = await withoutScanner(aStudent.token, classA, "list");
    deepStrictEqual(
      hidden.body.posts.map((post: { id: string }) => post.id).sort(),
      [promptId, replyId].sort(),
    );
    const [heldRow] = await sql`select author_id, org_id, class_id, thread_id, payload->>'state' as state,
      payload->>'moderationReason' as reason from school.discussion_posts where id = ${pendingId}`;
    deepStrictEqual({ ...heldRow }, {
      author_id: aStudent.id,
      org_id: org,
      class_id: classA,
      thread_id: promptId,
      state: "held",
      reason: "check_unavailable",
    });
    const cleared = await request(teacher.token, classA, "publish", {
      postId: pendingId,
    });
    equal(cleared.status, 200);
    equal(cleared.body.post.id, pendingId);
    equal(cleared.body.post.authorId, aStudent.id);
    const visible = await withoutScanner(aStudent.token, classA, "list");
    deepStrictEqual(
      visible.body.posts.map((post: { id: string }) => post.id).sort(),
      [promptId, replyId, pendingId].sort(),
    );
    equal(
      visible.body.posts.find((post: { id: string }) => post.id === pendingId)
        .moderationReason,
      undefined,
    );

    equal(
      (await controls({
        studentsMayStart: true,
        allowedMedia: { video: true },
      })).status,
      200,
    );
    equal(
      (await withoutScanner(aStudent.token, classA, "compose", {
        kind: "post",
        reserveMedia: "video",
      })).status,
      201,
    );
    equal(
      (await withoutScanner(aStudent.token, classA, "compose", {
        kind: "share",
        itemId: "synthetic-item",
      })).body.error,
      "item_unavailable",
    );
    equal(
      (await controls({ closed: true, closedRead: "teachers" })).status,
      200,
    );
    equal((await withoutScanner(aStudent.token, classA, "list")).status, 403);
    equal(
      (await withoutScanner(teacher.token, classA, "list")).body.posts.length,
      3,
    );
    equal((await controls({ closedRead: "none" })).status, 200);
    equal((await withoutScanner(teacher.token, classA, "list")).status, 403);
    equal((await controls({ closed: false })).status, 200);
    equal(
      (await withoutScanner(aStudent.token, classA, "list")).body.posts.length,
      3,
    );

    await rejects(async () => {
      await sql`update public.classrooms set target_language = 'xx' where id = ${classA}`;
    }, { code: "23514", message: "Classroom identity is immutable" });
    equal(
      (await withoutScanner(aStudent.token, classA, "list")).body.language,
      "fr",
    );
    equal(
      (await withoutScanner(aStudent.token, classB, "list")).body.language,
      "xx",
    );
    equal(
      (await withoutScanner(aStudent.token, classA, "submit", {
        draftId: replyId,
      })).body.post.language,
      "fr",
    );

    const share = { kind: "share", itemId: classAItemId, itemRevision: "r1" };
    deepStrictEqual((await request(teacher.token, classA, "items")).body.items, [{
      itemId: classAItemId,
      revision: "r1",
      title: "Le paquet",
    }]);
    equal((await request(teacher.token, classB, "items")).status, 404);
    await sql`insert into school.discussion_settings(class_id, policy)
      values (${classB}, ${sql.json({ studentsMayStart: true })})`;
    equal(
      (await request(aStudent.token, classB, "compose", share)).body.error,
      "item_unavailable",
    );
    equal(
      (await request(aStudent.token, classA, "compose", {
        ...share,
        recipientId: bStudent.id,
      })).status,
      400,
    );
    const shareDraft = await request(aStudent.token, classA, "compose", share);
    equal(shareDraft.status, 201);
    const shareId = shareDraft.body.post.id;
    equal(
      (await request(aStudent.token, classB, "submit", { draftId: shareId }))
        .status,
      404,
    );
    const shared = await request(aStudent.token, classA, "submit", {
      draftId: shareId,
    });
    equal(shared.status, 200);
    equal(shared.body.post.itemId, classAItemId);
    equal(shared.body.post.itemTitle, "Le paquet");
    deepStrictEqual(
      (await request(bStudent.token, classB, "list")).body.posts,
      [],
    );
    equal((await request(bStudent.token, classA, "list")).status, 404);
    const [storedShare] =
      await sql`select class_id, author_id, payload->>'itemId' as item_id from school.discussion_posts where id = ${shareId}`;
    deepStrictEqual({ ...storedShare }, {
      class_id: classA,
      author_id: aStudent.id,
      item_id: classAItemId,
    });
    await sql`update school.discussion_library_items set revision='r2' where class_id=${classA} and item_id=${classAItemId}`;
    const withdrawn = (await request(teacher.token, classA, "list")).body.posts
      .find((post: { id: string }) => post.id === shareId);
    equal(withdrawn.itemId, null);
    equal(withdrawn.itemTitle, undefined);

    const originalGrantId = (await request(aStudent.token, classA, "list")).body.grantId;
    const revoking = await request(aStudent.token, classA, "compose", {
      kind: "reply",
      parentId: promptId,
      text: reply,
    });
    equal(revoking.status, 201);
    const revokedDraftId = revoking.body.post.id;
    const revoked = await submitAcrossChange(revokedDraftId, async () => {
      const changed =
        await sql`update school.class_memberships set revoked_at = now() where class_id = ${classA} and actor_id = ${aStudent.id}`;
      equal(changed.count, 1);
    });
    deepStrictEqual(revoked, {
      status: 404,
      body: { v: 1, error: "class_not_found" },
    });
    deepStrictEqual(await submit(revokedDraftId), revoked);
    await assertDraftAndPublished(revokedDraftId, [
      promptId,
      replyId,
      pendingId,
      shareId,
    ]);
    equal((await request(aStudent.token, classA, "list")).status, 404);
    equal(
      (await request(aStudent.token, classA, "submit", { draftId: replyId }))
        .status,
      404,
    );
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band)
      values (${classA}, ${aStudent.id}, 'student', '18_plus')`;
    equal((await request(aStudent.token, classA, "list")).status, 200);
    deepStrictEqual(await submit(revokedDraftId), {
      status: 404,
      body: { v: 1, error: "post_not_found" },
    });
    await assertDraftAndPublished(revokedDraftId, [
      promptId,
      replyId,
      pendingId,
      shareId,
    ]);
    equal(
      (await request(aStudent.token, classA, "submit", { draftId: replyId }))
        .status,
      404,
    );

    const learner = await request(aStudent.token, classA, "list");
    const grantId = learner.body.grantId;
    equal(grantId !== originalGrantId, true);
    equal((await request(aStudent.token, classA, "list", { expectedGrantId: originalGrantId })).status, 409);
    equal(
      (await request(aStudent.token, classA, "compose", { kind: "reply", parentId: promptId, text: reply, grantId: originalGrantId }))
        .status,
      409,
    );
    equal((await request(aStudent.token, classA, "list", { grantId: grantId, expectedGrantId: originalGrantId })).status, 400);
    const actorName = "Professeur L.";
    await sql`insert into school.discussion_identities(class_id,actor_id,display_name) values(${classA},${teacher.id},${actorName})`;
    const announcement = { kind: "announcement", text: prompt, operationId: crypto.randomUUID() };
    const compose = await request(teacher.token, classA, "compose", announcement);
    equal(compose.status, 201);
    const announcementId = compose.body.post.id;
    equal((await request(teacher.token, classA, "compose", announcement)).body.post.id, announcementId);
    equal((await request(teacher.token, classA, "compose", { ...announcement, text: reply })).status, 409);
    equal((await request(teacher.token, classA, "submit", { draftId: announcementId })).status, 200);
    equal((await request(aStudent.token, classA, "pin", { postId: announcementId, pinned: true })).status, 403);
    equal((await request(teacher.token, classA, "pin", { postId: announcementId, pinned: true })).status, 200);
    equal((await controls({ hideRepliesUntilResponse: true, slowModeSeconds: 60 })).status, 200);
    const page = await request(aStudent.token, classA, "list", { limit: 1, expectedGrantId: grantId });
    equal(page.body.posts[0].id, announcementId);
    equal(page.body.posts[0].authorDisplayName, actorName);
    equal(page.body.className, "Synthetic classroom");
    const next = await request(aStudent.token, classA, "list", { limit: 10, cursor: page.body.nextCursor });
    equal(next.status, 200);
    equal(next.body.posts.some((p: { id: string }) => p.id === announcementId || p.id === replyId), false);
    equal((await request(aStudent.token, classA, "react", { postId: replyId, reaction: "thanks" })).status, 404);
    const reserved = await request(aStudent.token, classA, "compose", { kind: "reply", text: reply, parentId: promptId });
    equal(await submit(reserved.body.post.id).then((r) => r.status), 200);
    const unhidden = await request(aStudent.token, classA, "list");
    equal(unhidden.body.posts.some((p: { id: string }) => p.id === replyId), true);
    const again = await request(aStudent.token, classA, "compose", { kind: "reply", text: reply, parentId: promptId });
    equal((await submit(again.body.post.id)).body.error, "slow_mode");
    equal((await request(teacher.token, classA, "mute", { memberId: aStudent.id, duration: "day" })).body.muted, true);
    equal((await submit(again.body.post.id)).body.error, "student_muted");
    equal((await request(teacher.token, classA, "mute", { memberId: aStudent.id, duration: "off" })).body.muted, false);
    const counts = () =>
      request(aStudent.token, classA, "list").then((r) => r.body.posts.find((p: { id: string }) => p.id === replyId).reactionCounts);
    equal(await counts(), null);
    equal((await controls({ showStudentReactionCounts: true })).status, 200);
    deepStrictEqual(await counts(), { like: 0, celebrate: 0, thanks: 1 });
    equal((await request(aStudent.token, classA, "react", { postId: replyId, reaction: "like" })).status, 200);
    equal((await request(aStudent.token, classA, "react", { postId: replyId, reaction: "like" })).status, 200);
    deepStrictEqual(await counts(), { like: 1, celebrate: 0, thanks: 0 });
    await sql`insert into school.discussion_school_policy(org_id,limits) values(${org},'{"showStudentReactionCounts":false,"allowedMedia":{"photo":false}}')`;
    equal(await counts(), null);
    await sql`update school.class_memberships set age_band='13_17' where id=${grantId}`;
    const teenPolicy = (await request(aStudent.token, classA, "list")).body.policy;
    equal(teenPolicy.allowedMedia.video, false);
    equal(
      (await request(aStudent.token, classA, "compose", { kind: "reply", parentId: promptId, reserveMedia: "video" })).body.error,
      "media_disabled",
    );
    await sql`update school.class_memberships set age_band='under_13' where id=${grantId}`;
    equal((await request(aStudent.token, classA, "list")).status, 404);
    equal((await request(aStudent.token, classB, "list")).status, 200);

    const publicTables = await sql`select has_table_privilege('authenticated', 'school.discussion_posts', 'SELECT') as readable`;
    equal(publicTables[0].readable, false);
    const deleted = await admin.auth.admin.deleteUser(aStudent.id);
    equal(deleted.error, null);
    ids.splice(ids.indexOf(aStudent.id), 1);
    const [remaining] =
      await sql`select count(*)::int as count from school.discussion_posts where id in (${replyId}, ${shareId}, ${revokedDraftId})`;
    equal(remaining.count, 0);

    console.log(
      "Class discussion journey passed: MFA, Class A prompt/reply/list/reaction/share, concurrent reply retry, cross-class refusal, in-flight off/lock/revocation refusals with unchanged draft and published feed, persisted no-scanner hold, teacher review cannot clear a missing scan, synthetic scanner clears the same reply, unavailable media/share refusal, scoped share revocation, feed closure and reopening, distinct immutable class languages, grant reissue, pin, keyset pagination, school identity, mute and slow mode, hidden prompt replies, grant-bound compose receipts, school reaction count limits, approved library revision, teen and under-13 policy, private table, account cleanup.",
    );
  } finally {
    await Promise.all([server.shutdown(), defaultServer?.shutdown()]);
  }
} finally {
  await sql`delete from school.class_memberships where class_id in (${classA}, ${classB})`;
  await sql`delete from public.classrooms where id in (${classA}, ${classB})`;
  await sql`delete from school.orgs where id = ${org}`;
  for (const actor of ids) await admin.auth.admin.deleteUser(actor);
  await sql.end();
}
