import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import {
  type ClassMediaSchoolProcessor,
  classMediaSha256,
} from "../../supabase/functions/_shared/class_media.ts";
import { classMediaStorage } from "../../supabase/functions/_shared/class_media_storage.ts";
import { createDiscussionEndpoint } from "../../supabase/functions/class-discussion/runtime.ts";
import { readyClassMediaForDiscussion } from "../../supabase/functions/class-media/authorization.ts";
import {
  CLASS_MEDIA_BUCKET,
  createClassMediaEndpoint,
} from "../../supabase/functions/class-media/runtime.ts";
import { createModerationEndpoint } from "../../supabase/functions/class-moderation/runtime.ts";
import { deepStrictEqual, equal, ok } from "node:assert/strict";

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

const org = crypto.randomUUID();
const classA = crypto.randomUUID();
const classB = crypto.randomUUID();
const archived = crypto.randomUUID();
const cronSecret = crypto.randomUUID();
Deno.env.set("CLASS_MODERATION_CRON_SECRET", cronSecret);
Deno.env.set("CLIP_POOL_CRON_SECRET", cronSecret);
const storage = classMediaStorage(
  `${url}/storage/v1`,
  CLASS_MEDIA_BUCKET,
  serviceKey,
);
const variants = ["source", "display", "playback", "preview", "captions"];
let mediaToClean: string | undefined;

try {
  const teacher = await createActor("moderation-a-teacher", true);
  const learner = await createActor("moderation-a-learner");
  const reporter = await createActor("moderation-a-reporter");
  const reviewerB = await createActor("moderation-b-reviewer", true);
  await sql`insert into school.orgs (id, kind) values (${org}, 'school')`;
  for (const id of [classA, classB, archived]) {
    const old = id === archived;
    await sql`insert into public.classrooms (id, organization_id, name, target_language, target_level, grade,
      lifecycle_state, term_starts_at, term_ends_at) values (${id}, ${org}, 'Synthetic moderation class', 'fr', 'A2', 'higher_ed',
      ${old ? "archived" : "active"}, now() - ${
      old ? "90 days" : "1 day"
    }::interval, now() + ${old ? "-60 days" : "1 day"}::interval)`;
  }
  for (
    const [classId, actor, role] of [
      [classA, teacher, "teacher"],
      [classA, learner, "student"],
      [classA, reporter, "student"],
      [classB, reviewerB, "teacher"],
    ] as const
  ) {
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band)
      values (${classId}, ${actor.id}, ${role}, ${
      role === "student" ? "18_plus" : null
    })`;
  }

  const scanner = {
    checkText: (_classId: string, text: string) =>
      Promise.resolve(
        text === "Synthetic uncertain"
          ? "uncertain" as const
          : text === "Synthetic rejected"
          ? "blocked" as const
          : "clear" as const,
      ),
    checkVideo: () => Promise.resolve("clear" as const),
    checkSpeech: () => Promise.resolve("clear" as const),
  };
  const mediaFixtures = "../../supabase/functions/tests/fixtures/class_media/";
  const [source, playback, preview] = await Promise.all(
    ["video.mp4", "playback.mp4", "photo.png"].map((name) =>
      Deno.readFile(new URL(mediaFixtures + name, import.meta.url))
    ),
  );
  const school: ClassMediaSchoolProcessor = {
    process: ({ mediaId, sourceSha256 }) =>
      Promise.resolve({
        outcome: "clear",
        scanId: `${mediaId}:${sourceSha256}`,
        derivative: playback,
        preview,
      }),
    check: ({ mediaId, scanId, sourceSha256 }) =>
      Promise.resolve(
        scanId === `${mediaId}:${sourceSha256}` ? "clear" : "hold",
      ),
  };
  // The scanner outcomes here are injected fixtures. Auth, authorization, HTTP and PostgreSQL are real local services.
  const discussion = createDiscussionEndpoint({
    allowDirect: true,
    scanner,
    media: { school, approvedReference: readyClassMediaForDiscussion },
  });
  const discussionMissing = createDiscussionEndpoint();
  const moderation = createModerationEndpoint();
  const moderationWithScanner = createModerationEndpoint({
    scanner: { ...scanner, checkText: () => Promise.resolve("clear") },
    mediaSchool: school,
  });
  const media = createClassMediaEndpoint({ school });
  const mediaMissing = createClassMediaEndpoint();
  const server = Deno.serve(
    { hostname: "127.0.0.1", port: 0, onListen() {} },
    (req) => {
      const path = new URL(req.url).pathname;
      if (path === "/functions/v1/class-discussion") return discussion(req);
      if (
        path === "/fixture/class-discussion-without-scanner"
      ) return discussionMissing(req);
      if (path === "/functions/v1/class-moderation") return moderation(req);
      if (
        path === "/fixture/class-moderation-with-scanner"
      ) return moderationWithScanner(req);
      if (path === "/functions/v1/class-media") return media(req);
      if (path === "/fixture/class-media-without-scanner") {
        return mediaMissing(req);
      }
      return new Response(null, { status: 404 });
    },
  );
  try {
    const request = async (
      route: string,
      token: string | null,
      classId: string,
      action: string,
      fields: Record<string, unknown> = {},
      worker = false,
    ) => {
      const response = await fetch(
        `http://127.0.0.1:${server.addr.port}${route}`,
        {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            ...(token ? { Authorization: `Bearer ${token}` } : {}),
            ...(worker ? { "x-okiri-cron-secret": cronSecret } : {}),
          },
          body: JSON.stringify({ v: 1, classId, action, ...fields }),
        },
      );
      equal(response.headers.get("cache-control"), "no-store");
      return { status: response.status, body: await response.json() };
    };

    const discussionRoute = "/functions/v1/class-discussion";
    const moderationRoute = "/functions/v1/class-moderation";
    const moderationFixture = "/fixture/class-moderation-with-scanner";
    equal(
      (await request(discussionRoute, teacher.token, classA, "controls", {
        policy: { studentPosting: "direct" },
      })).status,
      200,
    );
    const publish = async (
      token: string,
      text: string,
      parentId?: string,
      route = discussionRoute,
    ) => {
      const draft = await request(route, token, classA, "compose", {
        text,
        kind: parentId ? "reply" : "prompt",
        ...(parentId && { parentId }),
      });
      equal(draft.status, 201);
      const id: string = draft.body.post.id;
      return {
        id,
        ...await request(route, token, classA, "submit", { draftId: id }),
      };
    };
    const root = await publish(teacher.token, "Synthetic prompt");
    equal(root.status, 200);
    const clear = await publish(
      learner.token,
      "Synthetic cleared reply",
      root.id,
    );
    equal(clear.status, 200);
    const uncertain = await publish(
      learner.token,
      "Synthetic uncertain",
      root.id,
    );
    equal(uncertain.status, 202);
    const rejected = await publish(
      learner.token,
      "Synthetic rejected",
      root.id,
    );
    equal(rejected.status, 422);
    const missing = await publish(
      learner.token,
      "Synthetic no provider",
      root.id,
      "/fixture/class-discussion-without-scanner",
    );
    equal(missing.status, 202);
    const visibleIds = async (token: string, classId = classA) => {
      const result = await request(discussionRoute, token, classId, "list");
      equal(result.status, 200);
      return result.body.posts.map((post: { id: string }) => post.id).sort();
    };
    deepStrictEqual(
      await visibleIds(learner.token),
      [clear.id, root.id].sort(),
    );
    deepStrictEqual(await visibleIds(reviewerB.token, classB), []);
    equal(
      (await request(moderationRoute, reviewerB.token, classA, "queue")).status,
      404,
    );
    equal(
      (await request(moderationRoute, teacher.baseToken, classA, "queue"))
        .status,
      404,
    );
    deepStrictEqual(
      (await request(moderationRoute, reviewerB.token, classB, "queue")).body
        .result.items,
      [],
    );
    const aQueue =
      (await request(moderationRoute, teacher.token, classA, "queue")).body
        .result;
    deepStrictEqual(
      aQueue.items.map((
        { id, reason }: { id: string; reason: string },
      ) => [id, reason]),
      [
        [uncertain.id, "check_uncertain"],
        [missing.id, "check_unavailable"],
      ],
    );
    deepStrictEqual(aQueue.items[1].missingChecks, ["text"]);
    equal(
      (await request(moderationRoute, teacher.token, classA, "approve", {
        postId: missing.id,
        reason: "consistent_with_class_rules",
      }))
        .status,
      404,
    );
    equal(
      (await request(moderationRoute, teacher.token, classA, "approve", {
        postId: uncertain.id,
        reason: "consistent_with_class_rules",
      }))
        .status,
      404,
    );
    equal(
      (await request(moderationFixture, teacher.token, classA, "approve", {
        postId: uncertain.id,
        reason: "consistent_with_class_rules",
      }))
        .status,
      200,
    );
    const report = (token: string) =>
      request(moderationRoute, token, classA, "report", {
        postId: root.id,
        reason: "unsafe",
      });
    deepStrictEqual(
      (await Promise.all([report(learner.token), report(learner.token)])).map((
        { status },
      ) => status),
      [200, 200],
    );
    const [oneReport] =
      await sql`select count(*)::int as total from school.discussion_reports where post_id = ${root.id}`;
    equal(oneReport.total, 1);
    equal(
      (await request(moderationRoute, reporter.token, classA, "preview", {
        postId: root.id,
      })).status,
      200,
    );
    equal((await report(reporter.token)).status, 200);
    deepStrictEqual(await visibleIds(learner.token), []);
    equal(
      (await request(moderationRoute, learner.token, classA, "preview", {
        postId: root.id,
      })).status,
      404,
    );
    equal(
      (await request(moderationRoute, learner.token, classA, "preview", {
        postId: clear.id,
      })).status,
      404,
    );
    equal(
      (await request(moderationRoute, reviewerB.token, classB, "preview", {
        postId: root.id,
      })).status,
      404,
    );
    equal(
      (await request(moderationRoute, teacher.token, classA, "approve", {
        postId: root.id,
        reason: "consistent_with_class_rules",
      })).status,
      404,
    );
    equal(
      (await request(discussionRoute, teacher.token, classA, "publish", {
        postId: root.id,
      })).status,
      409,
    );
    equal(
      (await request(moderationFixture, teacher.token, classA, "approve", {
        postId: root.id,
        reason: "consistent_with_class_rules",
      }))
        .status,
      200,
    );
    const [stored] =
      await sql`select p.author_id, a.reason from school.discussion_posts p
      join school.discussion_moderation_audit a on a.post_id = p.id and a.action = 'approve' where p.id = ${root.id}`;
    equal(stored.author_id, teacher.id);
    equal(stored.reason, "consistent_with_class_rules");
    equal(
      (await request(moderationRoute, reporter.token, classA, "block", {
        memberId: learner.id,
      })).status,
      200,
    );
    deepStrictEqual(await visibleIds(reporter.token), [root.id]);

    equal(
      (await request(moderationRoute, reporter.token, classA, "unblock", {
        memberId: learner.id,
      })).status,
      200,
    );
    equal(
      (await request(discussionRoute, teacher.token, classA, "controls", {
        policy: { allowedMedia: { video: true } },
      })).status,
      200,
    );
    const own = await publish(
      learner.token,
      "Synthetic author's contribution",
      root.id,
    );
    equal(own.status, 200);
    equal(
      (await request(moderationRoute, reporter.token, classA, "delete", {
        postId: own.id,
      })).status,
      404,
    );
    for (let retry = 0; retry < 2; retry++) {
      equal(
        (await request(moderationRoute, learner.token, classA, "delete", {
          postId: own.id,
        })).status,
        200,
      );
    }
    equal(
      (await request(moderationRoute, reporter.token, classA, "preview", {
        postId: own.id,
      })).status,
      404,
    );
    const [deletes] =
      await sql`select count(*)::int as total from school.discussion_moderation_audit
      where class_id=${classA} and post_id=${own.id} and action='delete'`;
    equal(deletes.total, 1);
    const mediaRoute = "/functions/v1/class-media";
    const mediaScope = { classId: classA, threadId: root.id };
    const mediaControl = async (
      route: string,
      token: string | null,
      body: object,
      worker = false,
    ) => {
      return await fetch(`http://127.0.0.1:${server.addr.port}${route}`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          ...(token ? { Authorization: `Bearer ${token}` } : {}),
          ...(worker ? { "x-okiri-cron-secret": cronSecret } : {}),
        },
        body: JSON.stringify({ v: 1, ...mediaScope, ...body }),
      });
    };
    const reservation = await mediaControl(mediaRoute, learner.token, {
      action: "reserve",
      input: {
        kind: "video",
        contentType: "video/mp4",
        byteLength: source.length,
        description: "Synthetic blue square",
        captions: [{ startMs: 0, endMs: 1000, text: "[Silent]" }],
      },
    });
    equal(reservation.status, 201);
    const mediaId: string = (await reservation.json()).mediaId;
    mediaToClean = mediaId;
    const mediaQuery = new URLSearchParams({
      ...mediaScope,
      mediaId,
      variant: "playback",
    });
    const mediaUrl =
      `http://127.0.0.1:${server.addr.port}${mediaRoute}?${mediaQuery}`;
    const auth = (token: string) => ({ Authorization: `Bearer ${token}` });
    const upload = await fetch(mediaUrl, {
      method: "PUT",
      headers: { ...auth(learner.token), "Content-Type": "video/mp4" },
      body: Uint8Array.from(source),
    });
    equal(upload.status, 200);
    await upload.body?.cancel();
    const finalized = await mediaControl(mediaRoute, learner.token, {
      action: "finalize",
      mediaId,
    });
    equal(finalized.status, 200);
    await finalized.body?.cancel();
    const mediaPost = await request(
      discussionRoute,
      learner.token,
      classA,
      "compose",
      {
        kind: "reply",
        parentId: root.id,
        media: { kind: "video", id: mediaId },
      },
    );
    equal(mediaPost.status, 201);
    const mediaPostId: string = mediaPost.body.post.id;
    equal(
      (await request(discussionRoute, learner.token, classA, "submit", {
        draftId: mediaPostId,
      })).status,
      200,
    );
    const delivery = await fetch(mediaUrl, { headers: auth(reporter.token) });
    equal(delivery.status, 200);
    const deliveryHash = await classMediaSha256(
      new Uint8Array(await delivery.arrayBuffer()),
    );
    equal(deliveryHash, await classMediaSha256(playback));
    equal(delivery.headers.get("location"), null);
    const otherClass = await fetch(mediaUrl, {
      headers: auth(reviewerB.token),
    });
    equal(otherClass.status, 404);
    equal((await otherClass.arrayBuffer()).byteLength, 0);
    const noProvider = await fetch(
      mediaUrl.replace(mediaRoute, "/fixture/class-media-without-scanner"),
      { headers: auth(reporter.token) },
    );
    equal(noProvider.status, 404);
    equal((await noProvider.arrayBuffer()).byteLength, 0);
    equal(
      (await request(moderationFixture, reporter.token, classA, "preview", {
        postId: mediaPostId,
      })).body.result.media.id,
      mediaId,
    );
    equal(
      (await request(moderationRoute, reporter.token, classA, "preview", {
        postId: mediaPostId,
      })).body.result.media,
      null,
    );

    await sql`insert into school.discussion_moderation_holds (class_id, post_id, reason) values (${classA}, ${mediaPostId}, 'Synthetic media hold')`;
    equal(
      (await request(moderationRoute, teacher.token, classA, "remove", {
        postId: mediaPostId,
        reason: "privacy",
      })).status,
      200,
    );
    const removed = await fetch(mediaUrl, {
      headers: { ...auth(reporter.token), range: "bytes=0-11" },
    });
    equal(removed.status, 404);
    equal((await removed.arrayBuffer()).byteLength, 0);
    await sql`update school.class_memberships set revoked_at = now() where class_id = ${classA} and actor_id = ${learner.id}`;
    await sql`insert into school.class_memberships(class_id,actor_id,role,age_band)
      values (${classA},${learner.id},'student','18_plus')`;
    equal(
      (await request(moderationRoute, learner.token, classA, "delete", {
        postId: clear.id,
      })).status,
      404,
    );
    equal(
      (await request(moderationRoute, null, classA, "retain", {}, true)).body
        .derivativeCleanupScheduled,
      0,
    );
    const cleanupDuringHold = await mediaControl(mediaRoute, null, {
      action: "cleanup",
      limit: 50,
    }, true);
    equal(cleanupDuringHold.status, 200);
    await cleanupDuringHold.body?.cancel();
    const objectPrefix = `class-media/${mediaId}/`;
    const heldBytes = await storage.get(
      `${objectPrefix}playback`,
      playback.length,
    );
    ok(
      heldBytes,
      "The media cleanup worker removed bytes still protected by a school hold",
    );
    equal(await classMediaSha256(heldBytes), deliveryHash);
    await sql`delete from school.discussion_moderation_holds where class_id = ${classA} and post_id = ${mediaPostId}`;
    const scheduled = await request(
      moderationRoute,
      null,
      classA,
      "retain",
      {},
      true,
    );
    equal(scheduled.body.derivativeCleanupScheduled, 1);
    const [revocation] =
      await sql`select revoked_at from school.class_media_reservations where id = ${mediaId}`;
    equal(revocation.revoked_at instanceof Date, true);
    const cleanup = await mediaControl(mediaRoute, null, {
      action: "cleanup",
      limit: 50,
    }, true);
    equal(cleanup.status, 200);
    await cleanup.body?.cancel();
    const [reservationAfter] =
      await sql`select count(*)::int as total from school.class_media_reservations where id = ${mediaId}`;
    equal(reservationAfter.total, 0);
    const [objectsAfter] =
      await sql`select count(*)::int as total from storage.objects where bucket_id = ${CLASS_MEDIA_BUCKET} and name like ${
        objectPrefix + "%"
      }`;
    equal(objectsAfter.total, 0);
    mediaToClean = undefined;

    const expired = crypto.randomUUID();
    const held = crypto.randomUUID();
    for (const id of [expired, held]) {
      await sql`insert into school.discussion_posts (id, class_id, org_id, author_id, thread_id, payload)
        values (${id}, ${archived}, ${org}, ${teacher.id}, ${id}, ${
        sql.json({
          id,
          classId: archived,
          orgId: org,
          authorId: teacher.id,
          threadId: id,
          state: "published",
          text: "Synthetic archival post",
          media: null,
        })
      })`;
    }
    await sql`insert into school.discussion_moderation_holds (class_id, post_id, reason) values (${archived}, ${held}, 'Synthetic school hold')`;
    equal(
      (await request(moderationRoute, teacher.token, archived, "retain"))
        .status,
      401,
    );
    const retained = await request(
      moderationRoute,
      null,
      archived,
      "retain",
      {},
      true,
    );
    equal(retained.status, 200);
    equal(retained.body.removedRows, 1);
    const retainedIds =
      (await sql`select id from school.discussion_posts where class_id = ${archived}`)
        .map(({ id }) => id);
    deepStrictEqual(retainedIds, [held]);
    equal(
      (await request(moderationRoute, reporter.token, classA, "preview", {
        postId: root.id,
      })).status,
      200,
    );
    console.log(
      `Class moderation journey passed: A/B MFA scope, scan outcomes, report hiding, review, peer blocks, own deletion, fresh-grant denial and retention. Private playback SHA-256 ${deliveryHash}. Missing scanner and removed media returned zero bytes. Released hold led to deletion of all Storage variants.`,
    );
  } finally {
    await server.shutdown();
  }
} finally {
  if (mediaToClean) {
    await storage.remove(
      variants.map((variant) => `class-media/${mediaToClean}/${variant}`),
    );
    await sql`delete from school.class_media_reservations where id = ${mediaToClean} and class_id = ${classA}`;
  }
  await sql`delete from school.class_memberships where class_id in (${classA}, ${classB})`;
  await sql`delete from public.classrooms where id in (${classA}, ${classB}, ${archived})`;
  await sql`delete from school.orgs where id = ${org}`;
  for (const actor of ids) await admin.auth.admin.deleteUser(actor);
  await sql.end();
}
