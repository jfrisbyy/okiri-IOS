import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { deepStrictEqual, equal, ok } from "node:assert/strict";
import { createDiscussionEndpoint } from "../../supabase/functions/class-discussion/runtime.ts";
import { readyClassMediaForDiscussion } from "../../supabase/functions/class-media/authorization.ts";
import { revokeClassMediaForPost } from "../../supabase/functions/class-media/repository.ts";
import {
  CLASS_MEDIA_BUCKET,
  createClassMediaEndpoint,
} from "../../supabase/functions/class-media/runtime.ts";
import {
  type ClassMediaSchoolProcessor,
  classMediaSha256,
} from "../../supabase/functions/_shared/class_media.ts";

function localEnv(name: string): string {
  const value = Deno.env.get(name);
  if (!value || new URL(value).hostname !== "127.0.0.1") {
    throw new Error(`${name} must point to disposable loopback`);
  }
  return value;
}

const api = localEnv("SUPABASE_URL");
const sql = postgres(localEnv("SUPABASE_DB_URL"), { max: 2 });
const createLocalClient = (key: string) =>
  createClient(api, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
const admin = createLocalClient(Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
const anon = Deno.env.get("OKIRI_LOCAL_ANON_KEY")!;
const scheduler = Deno.env.get("CLIP_POOL_CRON_SECRET")!;
const accounts: string[] = [];
const mediaIds = new Set<string>();
const orgId = crypto.randomUUID();
const classA = crypto.randomUUID();
const classB = crypto.randomUUID();
const prompt = "Synthetic classroom media prompt";
const description = "Synthetic blue square";
const photoSha =
  "e051c3f2d2dec3793bb847a31a34e1674b237992deb571a74ccd12941b785e70";
const videoSha =
  "468b6fd1d8f2d266b49e741b1922372b6676a4b671049762a4b14e7661304fb3";
const playableSha =
  "09f0e1b9194b06c8ee4770b3870659030183960b3ae32472c5cff21426714379";
const fixture = (file: string) =>
  Deno.readFile(
    new URL(
      `../../supabase/functions/tests/fixtures/class_media/${file}`,
      import.meta.url,
    ),
  );
const [photo, video, playback] = await Promise.all([
  fixture("photo.png"),
  fixture("video.mp4"),
  fixture("playback.mp4"),
]);
// A different valid MP4 revision with the same size and video data.
const oldVideo = video.slice();
const titleOffset = new TextDecoder("ascii").decode(video).indexOf(
  "Synthetic original metadata",
);
ok(titleOffset >= 0);
oldVideo[titleOffset] = "s".charCodeAt(0);
const oldVideoSha = await classMediaSha256(oldVideo);
ok(oldVideoSha !== videoSha);

async function totp(seed: string): Promise<string> {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes: number[] = [];
  let remainder = 0;
  let bits = 0;
  for (const char of seed.toUpperCase().replace(/=+$/, "")) {
    remainder = (remainder << 5) | alphabet.indexOf(char);
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      bytes.push((remainder >>> bits) & 0xff);
    }
  }
  const counter = new ArrayBuffer(8);
  new DataView(counter).setBigUint64(
    0,
    BigInt(Math.floor(Date.now() / 30_000)),
    false,
  );
  const key = await crypto.subtle.importKey(
    "raw",
    Uint8Array.from(bytes),
    { name: "HMAC", hash: "SHA-1" },
    false,
    ["sign"],
  );
  const mac = new Uint8Array(await crypto.subtle.sign("HMAC", key, counter));
  const offset = mac[mac.length - 1] & 15;
  const otp = (new DataView(mac.buffer).getUint32(offset) & 0x7fffffff) %
    1_000_000;
  return String(otp).padStart(6, "0");
}

async function actor(name: string, staff = false) {
  const email = `media-${name}-${crypto.randomUUID()}@example.test`;
  const password = crypto.randomUUID();
  const created = await admin.auth.admin.createUser({
    email,
    password,
    email_confirm: true,
  });
  if (created.error) {
    throw new Error(`Synthetic user creation failed (${created.error.status})`);
  }
  const { id } = created.data.user;
  accounts.push(id);
  const client = createLocalClient(anon);
  const signed = await client.auth.signInWithPassword({ email, password });
  if (signed.error) {
    throw new Error(`Synthetic sign-in failed (${signed.error.status})`);
  }
  const base = signed.data.session.access_token;
  if (!staff) return { id, base, token: base };
  const enroll = await client.auth.mfa.enroll({ factorType: "totp" });
  if (enroll.error || enroll.data.type !== "totp") {
    throw new Error("Synthetic staff MFA enrollment failed");
  }
  const verified = await client.auth.mfa.challengeAndVerify({
    factorId: enroll.data.id,
    code: await totp(enroll.data.totp.secret),
  });
  if (verified.error) {
    throw new Error(
      `Synthetic staff MFA verification failed (${verified.error.status})`,
    );
  }
  return { id, base, token: verified.data.access_token };
}

type ReceiptBinding = Omit<
  Parameters<ClassMediaSchoolProcessor["check"]>[0],
  "scanId"
>;
const receipts = new Map<string, ReceiptBinding>();
const revokedReceipts = new Set<string>();
const photosAllowed = new Set<string>();
let processing: "clear" | "hold" | "fail" = "clear";
let checks: "clear" | "hold" | "fail" = "clear";
let receiptBinding: "exact" | "stale-revision" | "wrong-class" = "exact";
let processes = 0;
const school: ClassMediaSchoolProcessor = {
  async process(input) {
    processes++;
    if (processing !== "clear") return { outcome: processing };
    const digest = input.kind === "photo" ? photoSha : videoSha;
    if (
      input.orgId !== orgId || input.classId !== classA ||
      input.language !== "fr" || input.description !== description ||
      input.sourceSha256 !== digest ||
      await classMediaSha256(input.bytes) !== digest
    ) return { outcome: "fail" };
    if (input.kind === "photo") photosAllowed.add(input.mediaId);
    const scanId = `synthetic-${input.mediaId}`;
    const {
      sourceSha256,
      accountId,
      grantId,
      orgId: schoolOrg,
      threadId,
      classId,
      language,
      mediaId,
      kind,
    } = input;
    receipts.set(scanId, {
      sourceSha256: receiptBinding === "stale-revision"
        ? oldVideoSha
        : sourceSha256,
      accountId,
      grantId,
      orgId: schoolOrg,
      threadId,
      classId: receiptBinding === "wrong-class" ? classB : classId,
      language,
      mediaId,
      kind,
    });
    return {
      outcome: "clear",
      scanId,
      derivative: input.kind === "photo" ? photo : playback,
      preview: photo,
    };
  },
  check(
    {
      scanId,
      sourceSha256,
      accountId,
      grantId,
      orgId,
      threadId,
      classId,
      language,
      mediaId,
      kind,
    },
  ) {
    const bound = receipts.get(scanId);
    return Promise.resolve(
      bound &&
        JSON.stringify(bound) ===
          JSON.stringify({
            sourceSha256,
            accountId,
            grantId,
            orgId,
            threadId,
            classId,
            language,
            mediaId,
            kind,
          })
        ? revokedReceipts.has(scanId) ? "fail" : checks
        : "hold",
    );
  },
};

function jsonHeaders(
  token: string | null,
  contentType = "application/json",
): HeadersInit {
  return {
    "content-type": contentType,
    ...(token ? { authorization: `Bearer ${token}` } : {}),
  };
}

async function payload(response: Response, status: number) {
  const bytes = await response.text();
  equal(
    response.status,
    status,
    `HTTP ${response.status} at ${new URL(response.url).pathname}: ${bytes}`,
  );
  equal(response.headers.get("location"), null);
  return bytes ? JSON.parse(bytes) : null;
}

async function empty(response: Response, status: number) {
  equal(
    response.status,
    status,
    `Expected ${status} at ${new URL(response.url).pathname}`,
  );
  equal(response.headers.get("location"), null);
  equal((await response.arrayBuffer()).byteLength, 0);
}

async function assertQuarantined(mediaId: string) {
  const [reservation] =
    await sql`select payload->>'state' as state, payload->>'sourceSha256' as source_sha,
    payload->'publication' as publication from school.class_media_reservations where id = ${mediaId}`;
  deepStrictEqual({ ...reservation }, {
    state: "reserved",
    source_sha: videoSha,
    publication: null,
  });
  const bucket = admin.storage.from(CLASS_MEDIA_BUCKET);
  const folder = `class-media/${mediaId}`;
  const listed = await bucket.list(folder);
  ok(!listed.error);
  deepStrictEqual(listed.data.map(({ name }) => name), ["source"]);
  const original = await bucket.download(`${folder}/source`);
  ok(!original.error && original.data);
  equal(
    await classMediaSha256(new Uint8Array(await original.data.arrayBuffer())),
    videoSha,
  );
}

async function denyDirectStorage(
  token: string,
  mediaId: string,
  variant: string,
) {
  const object = `${CLASS_MEDIA_BUCKET}/class-media/${mediaId}/${variant}`;
  const auth = { apikey: anon, authorization: `Bearer ${token}` };
  const direct = await fetch(
    `${api}/storage/v1/object/authenticated/${object}`,
    { headers: auth },
  );
  ok(
    !direct.ok &&
      !(direct.headers.get("content-type") ?? "").startsWith("video/"),
  );
  await direct.body?.cancel();
  const signed = await fetch(`${api}/storage/v1/object/sign/${object}`, {
    method: "POST",
    headers: { ...auth, "content-type": "application/json" },
    body: JSON.stringify({ expiresIn: 60 }),
  });
  ok(!signed.ok && !(await signed.text()).includes("signedURL"));
}

try {
  ok(scheduler, "a synthetic cleanup secret is required for this local runner");
  const [teacher, student, bStudent, other, classmate, reviewer] = await Promise
    .all([
      actor("teacher", true),
      actor("student"),
      actor("class-b"),
      actor("other"),
      actor("a-classmate"),
      actor("a-reviewer", true),
    ]);
  await sql`insert into school.orgs (id, kind) values (${orgId}, 'school')`;
  for (const classId of [classA, classB]) {
    await sql`insert into public.classrooms (id, organization_id, name, target_language, target_level, grade, lifecycle_state, term_starts_at, term_ends_at)
      values (${classId}, ${orgId}, 'Synthetic media classroom', 'fr', 'A2', 'higher_ed', 'active',
        now() - interval '1 day', now() + interval '1 day')`;
  }
  for (
    const [classId, accountId, role, age] of [
      [classA, teacher.id, "teacher", null],
      [classA, reviewer.id, "co_teacher", null],
      [classA, student.id, "student", "18_plus"],
      [classA, classmate.id, "student", "18_plus"],
      [classB, student.id, "student", "18_plus"],
      [classB, bStudent.id, "student", "18_plus"],
    ]
  ) {
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band) values (${classId}, ${accountId}, ${role}, ${age})`;
  }

  const discussion = createDiscussionEndpoint({
    allowDirect: true,
    scanner: {
      checkText: (_classId, text) =>
        Promise.resolve(text === prompt ? "clear" : "uncertain"),
      checkPhoto: (classId, id) =>
        Promise.resolve(
          classId === classA && photosAllowed.has(id) ? "clear" : "uncertain",
        ),
      checkVideo: (classId, id) =>
        Promise.resolve(
          classId === classA && receipts.has(`synthetic-${id}`)
            ? "clear"
            : "uncertain",
        ),
      checkSpeech: (classId, id) =>
        Promise.resolve(
          classId === classA && receipts.has(`synthetic-${id}`)
            ? "clear"
            : "uncertain",
        ),
    },
    media: { school, approvedReference: readyClassMediaForDiscussion },
  });
  const media = createClassMediaEndpoint({ school });
  const unconfigured = createClassMediaEndpoint();
  const server = Deno.serve(
    { hostname: "127.0.0.1", port: 0, onListen() {} },
    (req) => {
      switch (new URL(req.url).pathname) {
        case "/functions/v1/class-discussion":
          return discussion(req);
        case "/functions/v1/class-media":
          return media(req);
        case "/fixture/no-scanner/class-media":
          return unconfigured(req);
        default:
          return new Response(null, { status: 404 });
      }
    },
  );
  try {
    const base = `http://127.0.0.1:${server.addr.port}`;
    const configured = `${base}/functions/v1/class-media`;
    const noScanner = `${base}/fixture/no-scanner/class-media`;
    const post = (url: string, token: string | null, fields: object) =>
      fetch(url, {
        method: "POST",
        headers: jsonHeaders(token),
        body: JSON.stringify({ v: 1, ...fields }),
      });
    const discuss = (
      token: string,
      classId: string,
      action: string,
      fields = {},
    ) =>
      post(`${base}/functions/v1/class-discussion`, token, {
        classId,
        action,
        ...fields,
      });
    const act = (
      token: string | null,
      path: string,
      action: string,
      classId: string,
      threadId: string,
      fields = {},
    ) => post(path, token, { classId, threadId, action, ...fields });
    const query = (
      classId: string,
      threadId: string,
      mediaId: string,
      path = configured,
    ) => `${path}?${new URLSearchParams({ classId, threadId, mediaId })}`;
    const get = (
      token: string | null,
      classId: string,
      threadId: string,
      mediaId: string,
      variant: string,
      path = configured,
      range?: string,
    ) =>
      fetch(`${query(classId, threadId, mediaId, path)}&variant=${variant}`, {
        headers: { ...jsonHeaders(token), ...(range ? { range } : {}) },
      });
    const reserve = async (
      token: string,
      classId: string,
      threadId: string,
      kind: "photo" | "video",
      draftId?: string,
    ) => {
      const type = kind === "photo" ? "image/png" : "video/mp4";
      const bytes = kind === "photo" ? photo : video;
      const input = {
        ...(draftId ? { draftId, operationId: crypto.randomUUID() } : {}),
        kind,
        contentType: type,
        byteLength: bytes.length,
        description,
        captions: kind === "video"
          ? [{ startMs: 0, endMs: 1_000, text: "[Silent]" }]
          : [],
      };
      const reserved = await payload(
        await act(token, configured, "reserve", classId, threadId, { input }),
        201,
      );
      if (draftId) {
        const retried = await payload(
          await act(token, configured, "reserve", classId, threadId, { input }),
          201,
        );
        deepStrictEqual(retried, reserved);
        await payload(
          await act(token, configured, "reserve", classId, threadId, {
            input: { ...input, description: "Different operation content" },
          }),
          409,
        );
      }
      const { mediaId } = reserved;
      ok(typeof mediaId === "string" && mediaId.length === 36);
      mediaIds.add(mediaId);
      const uploaded = await fetch(query(classId, threadId, mediaId), {
        method: "PUT",
        headers: jsonHeaders(token, type),
        body: bytes,
      });
      equal(
        (await payload(uploaded, 200)).sha256,
        kind === "photo" ? photoSha : videoSha,
      );
      return mediaId as string;
    };
    const ready = (
      token: string,
      threadId: string,
      mediaId: string,
      endpoint = configured,
    ) => act(token, endpoint, "finalize", classA, threadId, { mediaId });
    const acceptReply = async (draftId: string, mediaId: string) => {
      equal(
        (await payload(
          await discuss(student.token, classA, "submit", {
            draftId,
            mediaId,
          }),
          202,
        )).post.state,
        "held",
      );
      const accepted = await payload(
        await discuss(teacher.token, classA, "publish", {
          postId: draftId,
        }),
        200,
      );
      equal(accepted.post.media.id, mediaId);
      return accepted.post.id as string;
    };

    await payload(
      await discuss(teacher.token, classA, "controls", {
        policy: {
          studentPosting: "approval",
          studentsMayStart: true,
          allowedMedia: { text: true, photo: true, video: true },
        },
      }),
      200,
    );
    const initial = await payload(
      await discuss(teacher.token, classA, "compose", {
        kind: "prompt",
        text: prompt,
      }),
      201,
    );
    const threadId: string = initial.post.id;
    await payload(
      await discuss(teacher.token, classA, "submit", { draftId: threadId }),
      200,
    );

    const photoId = await reserve(student.token, classA, threadId, "photo");
    const responseDraft = await payload(
      await discuss(student.token, classA, "compose", {
        kind: "reply",
        parentId: threadId,
        reserveMedia: "video",
      }),
      201,
    );
    const responseId: string = responseDraft.post.id;
    const videoId = await reserve(
      student.token,
      classA,
      threadId,
      "video",
      responseId,
    );
    const page = (
      token: string,
      action: "mine" | "queue",
      endpoint = configured,
    ) => post(endpoint, token, { v: 1, classId: classA, action });
    const myPage = await payload(await page(student.token, "mine"), 200);
    equal(
      myPage.items.find((r: { mediaId: string }) => r.mediaId === videoId)
        ?.state,
      "pending_scan",
    );
    for (const token of [student.token, teacher.base, bStudent.token]) {
      await empty(await page(token, "queue"), 404);
    }
    deepStrictEqual(
      (await payload(await page(teacher.token, "queue"), 200)).items,
      [],
    );
    await empty(
      await act(teacher.token, configured, "approve", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    await payload(
      await discuss(teacher.token, classA, "controls", {
        policy: { allowedMedia: { photo: false } },
      }),
      200,
    );
    await empty(await ready(student.token, threadId, photoId), 404);
    await empty(await ready(other.token, threadId, videoId), 404);
    await empty(
      await act(student.token, configured, "finalize", classB, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    await empty(
      await get(bStudent.token, classA, threadId, photoId, "preview"),
      404,
    );
    await empty(
      await get(teacher.base, classA, threadId, videoId, "playback"),
      404,
    );
    equal(processes, 0);
    for (const token of [student.token, teacher.base, bStudent.token]) {
      await empty(
        await act(token, configured, "approve", classA, threadId, {
          mediaId: videoId,
        }),
        404,
      );
    }
    equal(
      (await payload(
        await ready(student.token, threadId, videoId, noScanner),
        202,
      )).status,
      "held",
    );
    await empty(
      await get(
        student.token,
        classA,
        threadId,
        videoId,
        "playback",
        noScanner,
      ),
      404,
    );
    await assertQuarantined(videoId);
    for (const token of [student.token, teacher.token, bStudent.token]) {
      await denyDirectStorage(token, videoId, "source");
    }
    const replaced = await fetch(query(classA, threadId, videoId), {
      method: "PUT",
      headers: jsonHeaders(student.token, "video/mp4"),
      body: oldVideo,
    });
    equal((await payload(replaced, 409)).status, "conflict");
    equal(processes, 0);
    equal(
      (await payload(await ready(student.token, threadId, videoId), 202))
        .status,
      "held",
    );
    const queue = await payload(await page(teacher.token, "queue"), 200);
    deepStrictEqual(queue.items, [{
      mediaId: videoId,
      draftId: responseId,
      threadId,
      kind: "video",
      description,
      state: "awaiting_approval",
    }]);
    equal(queue.nextCursor, null);
    deepStrictEqual(
      (await payload(await page(teacher.token, "queue", noScanner), 200)).items,
      [],
    );
    await empty(
      await act(teacher.token, noScanner, "approve", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    checks = "hold";
    deepStrictEqual(
      (await payload(await page(teacher.token, "queue"), 200)).items,
      [],
    );
    await empty(
      await act(teacher.token, configured, "approve", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    checks = "clear";
    await payload(
      await act(reviewer.token, configured, "approve", classA, threadId, {
        mediaId: videoId,
      }),
      200,
    );

    for (const binding of ["stale-revision", "wrong-class"] as const) {
      receiptBinding = binding;
      equal(
        (await payload(await ready(student.token, threadId, videoId), 202))
          .status,
        "held",
      );
      await assertQuarantined(videoId);
      await empty(
        await get(teacher.token, classA, threadId, videoId, "preview"),
        404,
      );
    }
    receiptBinding = "exact";
    processing = "hold";
    equal(
      (await payload(await ready(student.token, threadId, videoId), 202))
        .status,
      "held",
    );
    processing = "clear";
    const beforeRetry = processes;
    const retries = await Promise.all([
      ready(student.token, threadId, videoId),
      ready(student.token, threadId, videoId),
    ]);
    const [first, exactRetry] = await Promise.all(
      retries.map((res) => payload(res, 200)),
    );
    deepStrictEqual(first, exactRetry);
    equal(processes, beforeRetry + 1);
    deepStrictEqual(first.attachment.variants, [
      "playback",
      "preview",
      "captions",
    ]);
    const [publication] =
      await sql`select count(*)::int as count from school.class_media_reservations
      where id = ${videoId} and payload->>'state' = 'ready'`;
    equal(publication.count, 1);
    await empty(
      await get(student.token, classA, threadId, videoId, "playback"),
      404,
    );
    const secondDraft = await payload(
      await discuss(student.token, classA, "compose", {
        kind: "reply",
        parentId: threadId,
        reserveMedia: "video",
      }),
      201,
    );
    await payload(
      await discuss(student.token, classA, "submit", {
        draftId: secondDraft.post.id,
        mediaId: videoId,
      }),
      403,
    );
    await empty(
      await get(
        classmate.token,
        classA,
        threadId,
        videoId,
        "playback",
        configured,
        "bytes=0-11",
      ),
      404,
    );
    const replyId = await acceptReply(responseId, videoId);
    await empty(
      await act(student.token, configured, "cancel", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    ok(
      !(await payload(await page(student.token, "mine"), 200)).items.some((
        r: { mediaId: string },
      ) => r.mediaId === videoId),
    );
    const abandonedId = await reserve(
      student.token,
      classA,
      threadId,
      "video",
      secondDraft.post.id,
    );
    await empty(
      await act(teacher.token, configured, "cancel", classA, threadId, {
        mediaId: abandonedId,
      }),
      404,
    );
    for (let retry = 0; retry < 2; retry++) {
      equal(
        (await payload(
          await act(student.token, configured, "cancel", classA, threadId, {
            mediaId: abandonedId,
          }),
          200,
        )).status,
        "cancelled",
      );
    }
    await empty(await ready(student.token, threadId, abandonedId), 404);

    equal(
      (await payload(
        await discuss(student.token, classA, "submit", { draftId: replyId }),
        200,
      )).post.id,
      replyId,
    );
    await payload(
      await discuss(student.token, classA, "compose", {
        kind: "reply",
        media: { id: videoId, kind: "video" },
        parentId: threadId,
      }),
      403,
    );
    const [attachments] =
      await sql`select count(*)::int as count from school.discussion_posts
      where class_id = ${classA} and payload->'media'->>'id' = ${videoId}`;
    equal(attachments.count, 1);
    const [aFeed, bFeed] = await Promise.all([
      payload(await discuss(student.token, classA, "list"), 200),
      payload(await discuss(bStudent.token, classB, "list"), 200),
    ]);
    equal(
      aFeed.posts.find((item: { id: string }) => item.id === replyId).media.id,
      videoId,
    );
    equal(bFeed.posts.length, 0);
    for (const classId of [classA, classB]) {
      await payload(
        await discuss(bStudent.token, classId, "compose", {
          kind: "reply",
          media: { id: videoId, kind: "video" },
          parentId: threadId,
        }),
        404,
      );
    }
    const publishedWithoutMedia = async () => {
      const feed = await payload(
        await discuss(student.token, classA, "list"),
        200,
      );
      equal(
        feed.posts.find((post: { id: string }) => post.id === threadId).text,
        prompt,
      );
      const reply = feed.posts.find((post: { id: string }) =>
        post.id === replyId
      );
      equal(reply.state, "published");
      equal(reply.media, null);
    };

    for (const token of [student.token, teacher.token]) {
      const bytes = await get(token, classA, threadId, videoId, "playback");
      equal(bytes.status, 200);
      equal(bytes.headers.get("content-type"), "video/mp4");
      equal(bytes.headers.get("cache-control"), "private, no-store");
      equal(bytes.headers.get("location"), null);
      equal(
        await classMediaSha256(new Uint8Array(await bytes.arrayBuffer())),
        playableSha,
      );
    }
    const classmateRange = () =>
      get(
        classmate.token,
        classA,
        threadId,
        videoId,
        "playback",
        configured,
        "bytes=0-11",
      );
    const changePolicy = async (policy: Record<string, unknown>) =>
      await payload(
        await discuss(teacher.token, classA, "controls", { policy }),
        200,
      );
    const rangeAllowed = async () => {
      const res = await classmateRange();
      equal(res.status, 206);
      deepStrictEqual(
        new Uint8Array(await res.arrayBuffer()),
        playback.slice(0, 12),
      );
    };
    await rangeAllowed();
    await changePolicy({ hideRepliesUntilResponse: true });
    await empty(await classmateRange(), 404);
    await changePolicy({
      hideRepliesUntilResponse: false,
      closed: true,
      closedRead: "teachers",
    });
    await empty(await classmateRange(), 404);
    await changePolicy({ closedRead: "members" });
    await rangeAllowed();
    await changePolicy({ closed: false });
    const range = await get(
      teacher.token,
      classA,
      threadId,
      videoId,
      "playback",
      configured,
      "bytes=0-11",
    );
    equal(range.status, 206);
    equal(range.headers.get("content-range"), `bytes 0-11/${playback.length}`);
    deepStrictEqual(
      new Uint8Array(await range.arrayBuffer()),
      playback.slice(0, 12),
    );
    const captions = await get(
      teacher.token,
      classA,
      threadId,
      videoId,
      "captions",
    );
    equal(captions.headers.get("content-type"), "text/vtt");
    ok((await captions.text()).includes("[Silent]"));
    for (
      const [token, classId] of [[bStudent.token, classA], [
        bStudent.token,
        classB,
      ], [other.token, classA]]
    ) {
      await empty(await get(token, classId, threadId, videoId, "preview"), 404);
    }
    await empty(await get(null, classA, threadId, videoId, "playback"), 401);
    const reference = await payload(
      await act(teacher.token, configured, "attachment", classA, threadId, {
        mediaId: videoId,
      }),
      200,
    );
    deepStrictEqual(reference.attachment, first.attachment);
    ok(!JSON.stringify(reference).includes("class-media/"));
    await empty(
      await get(
        teacher.token,
        classA,
        threadId,
        videoId,
        "playback",
        noScanner,
        "bytes=0-11",
      ),
      404,
    );
    await empty(
      await act(teacher.token, noScanner, "attachment", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    const committedScan = `synthetic-${videoId}`;
    const exactReceipt = receipts.get(committedScan);
    ok(exactReceipt);
    receipts.set(committedScan, { ...exactReceipt, sourceSha256: oldVideoSha });
    await empty(
      await get(
        teacher.token,
        classA,
        threadId,
        videoId,
        "playback",
        configured,
        "bytes=0-11",
      ),
      404,
    );
    receipts.set(committedScan, exactReceipt);
    checks = "hold";
    await empty(
      await get(teacher.token, classA, threadId, videoId, "playback"),
      404,
    );
    checks = "clear";
    await payload(
      await discuss(teacher.token, classA, "lock", {
        postId: threadId,
        locked: true,
      }),
      200,
    );
    await empty(
      await get(teacher.token, classA, threadId, videoId, "preview"),
      404,
    );
    await publishedWithoutMedia();
    await payload(
      await discuss(teacher.token, classA, "lock", {
        postId: threadId,
        locked: false,
      }),
      200,
    );
    await payload(
      await discuss(teacher.token, classA, "controls", {
        policy: { studentPosting: "off" },
      }),
      200,
    );
    await empty(
      await get(teacher.token, classA, threadId, videoId, "preview"),
      404,
    );
    await publishedWithoutMedia();
    await payload(
      await discuss(teacher.token, classA, "controls", {
        policy: { studentPosting: "approval" },
      }),
      200,
    );
    const restored = await get(
      teacher.token,
      classA,
      threadId,
      videoId,
      "playback",
      configured,
      "bytes=0-11",
    );
    equal(restored.status, 206);
    deepStrictEqual(
      new Uint8Array(await restored.arrayBuffer()),
      playback.slice(0, 12),
    );
    for (
      const token of [student.token, teacher.token, bStudent.token, other.token]
    ) {
      await denyDirectStorage(token, videoId, "playback");
    }

    await sql`insert into school.discussion_blocks (class_id, blocker_id, blocked_id) values (${classA}, ${student.id}, ${teacher.id})`;
    await empty(
      await get(student.token, classA, threadId, videoId, "playback"),
      404,
    );
    await sql`delete from school.discussion_blocks where class_id = ${classA} and blocker_id = ${student.id}`;
    const failing = await reserve(student.token, classA, threadId, "video");
    processing = "fail";
    equal(
      (await payload(await ready(student.token, threadId, failing), 422))
        .status,
      "rejected",
    );
    processing = "clear";
    const revoked = await reserve(student.token, classA, threadId, "video");

    await payload(
      await discuss(teacher.token, classA, "controls", {
        policy: { allowedMedia: { photo: true } },
      }),
      200,
    );
    const root = await payload(
      await discuss(teacher.token, classA, "compose", {
        kind: "post",
        reserveMedia: "photo",
      }),
      201,
    );
    const rootId: string = root.post.id;
    const rootMediaId = await reserve(teacher.token, classA, rootId, "photo");
    await payload(await ready(teacher.token, rootId, rootMediaId), 200);
    await empty(
      await get(teacher.token, classA, rootId, rootMediaId, "display"),
      404,
    );
    const rootPost = await payload(
      await discuss(teacher.token, classA, "submit", {
        draftId: rootId,
        mediaId: rootMediaId,
      }),
      200,
    );
    equal(rootPost.post.media.id, rootMediaId);
    const rootBytes = await get(
      student.token,
      classA,
      rootId,
      rootMediaId,
      "display",
    );
    equal(rootBytes.status, 200);
    equal(
      await classMediaSha256(new Uint8Array(await rootBytes.arrayBuffer())),
      photoSha,
    );

    revokedReceipts.add(committedScan);
    await empty(
      await get(
        teacher.token,
        classA,
        threadId,
        videoId,
        "playback",
        configured,
        "bytes=0-11",
      ),
      404,
    );
    await empty(
      await get(student.token, classA, threadId, videoId, "preview"),
      404,
    );
    await empty(
      await act(teacher.token, configured, "attachment", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    await publishedWithoutMedia();

    revokedReceipts.delete(committedScan);
    await rangeAllowed();
    await sql`update school.class_memberships set revoked_at=now() where class_id=${classA} and actor_id=${reviewer.id}`;
    await empty(await classmateRange(), 404);
    await sql`insert into school.class_memberships (class_id,actor_id,role) values (${classA},${reviewer.id},'co_teacher')`;
    await empty(await classmateRange(), 404);

    await sql`update school.class_memberships set revoked_at = now() where class_id = ${classA} and actor_id = ${student.id}`;
    await empty(await ready(student.token, threadId, revoked), 404);
    await empty(
      await get(teacher.token, classA, threadId, videoId, "playback"),
      404,
    );
    await empty(
      await act(teacher.token, configured, "attachment", classA, threadId, {
        mediaId: videoId,
      }),
      404,
    );
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band) values (${classA}, ${student.id}, 'student', '18_plus')`;
    await empty(await ready(student.token, threadId, revoked), 404);
    await empty(
      await get(student.token, classA, threadId, videoId, "playback"),
      404,
    );

    await sql`insert into school.discussion_moderation_holds (class_id, post_id, reason, hold_until)
      values (${classA}, ${rootId}, 'synthetic media retention check', now() + interval '1 minute')`;
    ok(
      await sql.begin((tx) =>
        revokeClassMediaForPost(tx, {
          classId: classA,
          orgId,
          postId: rootId,
          mediaId: rootMediaId,
        })
      ),
    );
    await empty(
      await get(teacher.token, classA, rootId, rootMediaId, "display"),
      404,
    );
    const cleanup = () =>
      fetch(configured, {
        method: "POST",
        headers: { ...jsonHeaders(null), "x-okiri-cron-secret": scheduler },
        body: JSON.stringify({ v: 1, action: "cleanup", limit: 1 }),
      });
    equal((await payload(await cleanup(), 200)).removed, 1);
    for (let i = 0; i < 8; i++) {
      if (!(await payload(await cleanup(), 200)).removed) break;
    }
    const [held] =
      await sql`select count(*)::int as count from school.class_media_reservations where id = ${rootMediaId}`;
    equal(held.count, 1);
    const retained = await admin.storage.from(CLASS_MEDIA_BUCKET).download(
      `class-media/${rootMediaId}/display`,
    );
    ok(!retained.error && retained.data);
    equal(
      await classMediaSha256(new Uint8Array(await retained.data.arrayBuffer())),
      photoSha,
    );
    await sql`delete from school.discussion_moderation_holds where class_id = ${classA} and post_id = ${rootId}`;
    equal((await payload(await cleanup(), 200)).removed, 1);
    const [kept] =
      await sql`select count(*)::int as count from school.class_media_reservations where org_id = ${orgId}`;
    equal(kept.count, 0);
    for (
      const [id, variant] of [[videoId, "playback"], [photoId, "source"], [
        rootMediaId,
        "display",
      ]]
    ) {
      const bytes = await admin.storage.from(CLASS_MEDIA_BUCKET).download(
        `class-media/${id}/${variant}`,
      );
      ok(bytes.error);
    }
    ok(
      await sql.begin((tx) =>
        revokeClassMediaForPost(tx, {
          classId: classA,
          orgId,
          postId: rootId,
          mediaId: rootMediaId,
        })
      ),
    );
    const recordedRoot = await payload(
      await discuss(teacher.token, classA, "compose", {
        kind: "post",
        reserveMedia: "video",
      }),
      201,
    );
    const recordedRootId: string = recordedRoot.post.id;
    const recordedId = await reserve(
      teacher.token,
      classA,
      recordedRootId,
      "video",
    );
    await payload(await ready(teacher.token, recordedRootId, recordedId), 200);
    await empty(
      await get(student.token, classA, recordedRootId, recordedId, "playback"),
      404,
    );
    await payload(
      await discuss(teacher.token, classA, "submit", {
        draftId: recordedRootId,
        mediaId: recordedId,
      }),
      200,
    );
    const recorded = await get(
      student.token,
      classA,
      recordedRootId,
      recordedId,
      "playback",
    );
    equal(recorded.status, 200);
    equal(
      await classMediaSha256(new Uint8Array(await recorded.arrayBuffer())),
      playableSha,
    );

    const removed = await admin.auth.admin.deleteUser(teacher.id);
    ok(!removed.error);
    accounts.splice(accounts.indexOf(teacher.id), 1);
    const [reservation] =
      await sql`select payload->>'state' as state from school.class_media_reservations where id = ${recordedId}`;
    equal(reservation.state, "ready");
    await empty(
      await get(student.token, classA, recordedRootId, recordedId, "playback"),
      404,
    );
    equal((await payload(await cleanup(), 200)).removed, 1);
    const erased = await admin.storage.from(CLASS_MEDIA_BUCKET).download(
      `class-media/${recordedId}/playback`,
    );
    ok(erased.error);
    console.log(
      `class-media journey: grant-bound queue and recovery, exact draft and operation retries, cancellation, classmate Range and closed-class reads, source-only quarantine, absent/failed/stale/wrong-class/revoked receipts, video root+reply, one ready retry row, membership revocation, hold preservation and bounded Storage purge passed; playback bytes=${playback.length} sha256=${playableSha}`,
    );
  } finally {
    await server.shutdown();
  }
} finally {
  const keys = [...mediaIds].flatMap((id) =>
    ["source", "display", "playback", "preview", "captions"].map((variant) =>
      `class-media/${id}/${variant}`
    )
  );
  if (keys.length) await admin.storage.from(CLASS_MEDIA_BUCKET).remove(keys);
  await sql`delete from school.class_media_reservations where org_id = ${orgId}`;
  await sql`delete from school.class_memberships where class_id in (${classA}, ${classB})`;
  await sql`delete from public.classrooms where organization_id = ${orgId}`;
  await sql`delete from school.orgs where id = ${orgId}`;
  for (const id of accounts) await admin.auth.admin.deleteUser(id);
  await sql.end({ timeout: 5 });
}
