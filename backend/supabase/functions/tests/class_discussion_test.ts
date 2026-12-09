import { deepStrictEqual as assertEquals } from "node:assert/strict";
import {
  type ClassDiscussionDeps,
  DEFAULT_DISCUSSION_POLICY,
  type DiscussionLimits,
  type DiscussionPolicy,
  type DiscussionPost,
  type DiscussionReaction,
  type DiscussionRole,
  handleClassDiscussion,
} from "../_shared/class_discussion.ts";

function fixture() {
  const classes = new Map([
    ["A", {
      language: "fr",
      roles: new Map<string, DiscussionRole>([["teacher-a", "teacher"], ["student-ab", "student"], ["student-a", "student"]]),
      policy: { ...structuredClone(DEFAULT_DISCUSSION_POLICY), studentPosting: "direct", studentsMayStart: true } as DiscussionPolicy,
    }],
    ["B", {
      language: "es",
      roles: new Map<string, DiscussionRole>([["teacher-b", "teacher"], ["student-ab", "student"], ["student-b", "student"]]),
      policy: { ...structuredClone(DEFAULT_DISCUSSION_POLICY), studentPosting: "direct", studentsMayStart: true } as DiscussionPolicy,
    }],
  ]);
  const posts = new Map<string, DiscussionPost>();
  const reactions = new Map<string, DiscussionReaction>();
  const limits = new Map<string, DiscussionLimits>();
  const blocks = new Map<string, Set<string>>();
  const media = new Map<string, { classId: string; authorId: string; kind: string; revoked: boolean; threadId?: string }>([
    ["clip", { classId: "A", authorId: "student-ab", kind: "video", revoked: false }],
    ["reply-clip", { classId: "A", authorId: "student-ab", kind: "video", revoked: false }],
    ["picture", { classId: "A", authorId: "student-ab", kind: "photo", revoked: false }],
  ]);
  const accountIds = new Set([...classes.values()].flatMap((entry) => [...entry.roles.keys()]));
  let time = "2026-12-09T12:00:00.000Z";
  let lastId = 0;
  let verdict: "clear" | "uncertain" | "blocked" | "failure" = "clear";
  const deps: ClassDiscussionDeps = {
    userId: (req) => {
      const token = req.headers.get("authorization")?.replace(/^Bearer /, "");
      return Promise.resolve(token && accountIds.has(token) ? token : null);
    },
    withClass: async (accountId, classId, run) => {
      const room = classes.get(classId);
      const role = room?.roles.get(accountId);
      if (!room || !role) return null;
      return await run({
        accountId,
        orgId: "school",
        grantId: accountId,
        classId,
        role,
        language: room.language,
        policy: room.policy,
        limits: limits.get(classId),
        blockedAuthorIds: blocks.get(`${classId}/${accountId}`),
        memberRole: (id, grantId) => Promise.resolve(id === grantId ? room.roles.get(id) ?? null : null),
        getPost: (id) => {
          const post = posts.get(id);
          return Promise.resolve(post?.classId === classId ? structuredClone(post) : null);
        },
        listPosts: () =>
          Promise.resolve([...posts.values()].filter((post) => post.classId === classId).map((post) => structuredClone(post))),
        savePost: (post) => {
          assertEquals(post.classId, classId);
          posts.set(post.id, structuredClone(post));
          return Promise.resolve();
        },
        savePolicy: (policy) => {
          room.policy = structuredClone(policy);
          return Promise.resolve();
        },
        saveReaction: (reaction) => {
          assertEquals(reaction.classId, classId);
          reactions.set(`${classId}/${reaction.postId}/${reaction.authorId}`, structuredClone(reaction));
          return Promise.resolve();
        },
      });
    },
    now: () => new Date(time),
    newId: () => `post-${++lastId}`,
    scan: () =>
      verdict === "failure"
        ? Promise.reject(new Error("synthetic scanner outage"))
        : Promise.resolve({ outcome: verdict, missingChecks: [] }),
    mediaAllowed: (post) => {
      const ref = post.media && media.get(post.media.id);
      const reuse = [...posts.values()].some((existing) =>
        existing.id !== post.id && existing.classId === post.classId && existing.media?.id === post.media?.id
      );
      return Promise.resolve(
        !!ref && ref.classId === post.classId && ref.authorId === post.authorId && ref.kind === post.media?.kind && !ref.revoked &&
          !reuse && (ref.threadId === undefined || ref.threadId === post.threadId),
      );
    },
    itemAllowed: (post) => Promise.resolve(post.classId === "A" && post.itemId === "class-a-item"),
  };

  async function call(account: string, classId: string, action: string, fields: Record<string, unknown> = {}) {
    const response = await handleClassDiscussion(
      new Request("http://localhost/functions/v1/class-discussion", {
        method: "POST",
        headers: { authorization: `Bearer ${account}`, "content-type": "application/json" },
        body: JSON.stringify({ v: 1, classId, action, ...fields }),
      }),
      deps,
    );
    return {
      status: response.status,
      body: await response.json() as {
        error?: string;
        post?: DiscussionPost;
        posts?: DiscussionPost[];
        language?: string;
        policy?: DiscussionPolicy;
      },
    };
  }

  async function prompt() {
    const draft = await call("teacher-a", "A", "compose", { kind: "prompt", text: "Où habites-tu ?" });
    assertEquals(draft.status, 201);
    const post = await call("teacher-a", "A", "submit", { draftId: draft.body.post!.id });
    assertEquals(post.status, 200);
    return post.body.post!;
  }

  return {
    call,
    prompt,
    posts,
    reactions,
    limits,
    blocks,
    classes,
    media,
    setTime: (value: string) => time = value,
    setVerdict: (value: typeof verdict) => verdict = value,
  };
}

Deno.test("class discussion preserves the A reply across a B switch and rechecks origin controls", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  const draft = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "J’habite ici." });
  assertEquals(draft.status, 201);
  const draftId = draft.body.post!.id;

  assertEquals((await f.call("student-ab", "B", "list")).body.language, "es");
  assertEquals(await f.call("student-ab", "B", "submit", { draftId }), {
    status: 404,
    body: { v: 1, error: "post_not_found" },
  });
  assertEquals((await f.call("student-a", "A", "submit", { draftId })).body.error, "post_not_found");
  assertEquals((await f.call("teacher-b", "B", "publish", { postId: draftId })).body.error, "post_not_found");
  assertEquals((await f.call("student-b", "A", "list")).body.error, "class_not_found");
  assertEquals((await f.call("teacher-a", "A", "controls", { policy: { studentPosting: "off" } })).status, 200);
  assertEquals((await f.call("student-ab", "A", "submit", { draftId })).body.error, "student_posting_off");
  assertEquals((await f.call("teacher-a", "A", "controls", { policy: { studentPosting: "direct" } })).status, 200);
  assertEquals((await f.call("teacher-a", "A", "lock", { postId: prompt.id, locked: true })).status, 200);
  assertEquals((await f.call("student-ab", "A", "submit", { draftId })).body.error, "thread_locked");
  assertEquals(f.posts.get(draftId)?.state, "draft");
  assertEquals((await f.call("teacher-a", "A", "lock", { postId: prompt.id, locked: false })).status, 200);
  const published = await f.call("student-ab", "A", "submit", { draftId });
  assertEquals(published.status, 200);
  const row = f.posts.get(draftId)!;
  assertEquals([row.id, row.orgId, row.classId, row.authorId, row.parentId, row.threadId, row.language, row.state], [
    draftId,
    "school",
    "A",
    "student-ab",
    prompt.id,
    prompt.id,
    "fr",
    "published",
  ]);
  assertEquals(await f.call("student-ab", "A", "submit", { draftId }), published);
  assertEquals([...f.posts.values()].filter((post) => post.classId === "B"), []);

  f.classes.get("A")!.language = "de";
  assertEquals((await f.call("student-ab", "A", "list")).body.language, "de");
  assertEquals((await f.call("student-ab", "B", "list")).body.language, "es");
  const newDraft = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "Ich wohne hier." });
  assertEquals(newDraft.body.post?.language, "de");
  assertEquals(f.posts.get(draftId)?.language, "fr");
});

Deno.test("class discussion holds for approval and rechecks scanner, author membership and locks at publication", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  await f.call("teacher-a", "A", "controls", { policy: { studentPosting: "approval" } });
  const draft = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "À Lyon." });
  const id = draft.body.post!.id;
  const held = await f.call("student-ab", "A", "submit", { draftId: id });
  assertEquals([held.status, held.body.post?.state], [202, "held"]);
  assertEquals((await f.call("student-ab", "A", "list")).body.posts?.map((post) => post.id), [prompt.id]);
  assertEquals((await f.call("student-ab", "A", "queue")).status, 403);
  assertEquals((await f.call("teacher-a", "A", "queue")).body.posts?.map((post) => post.id), [id]);
  await f.call("teacher-a", "A", "lock", { postId: prompt.id, locked: true });
  assertEquals((await f.call("teacher-a", "A", "publish", { postId: id })).body.error, "thread_locked");
  await f.call("teacher-a", "A", "lock", { postId: prompt.id, locked: false });
  f.classes.get("A")!.roles.delete("student-ab");
  assertEquals((await f.call("teacher-a", "A", "publish", { postId: id })).body.error, "author_not_member");
  f.classes.get("A")!.roles.set("student-ab", "student");
  f.setVerdict("uncertain");
  assertEquals((await f.call("teacher-a", "A", "publish", { postId: id })).status, 202);
  f.setVerdict("clear");
  const published = await f.call("teacher-a", "A", "publish", { postId: id });
  assertEquals([published.status, published.body.post?.id, published.body.post?.authorId, published.body.post?.parentId], [
    200,
    id,
    "student-ab",
    prompt.id,
  ]);
  assertEquals(await f.call("teacher-a", "A", "publish", { postId: id }), published);
});

Deno.test("class discussion holds on scanner failure in direct mode and never publishes a blocked contribution", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  const draft = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "À Paris." });
  const id = draft.body.post!.id;
  f.setVerdict("failure");
  const held = await f.call("student-ab", "A", "submit", { draftId: id });
  assertEquals([held.status, held.body.post?.state], [202, "held"]);
  f.setVerdict("blocked");
  assertEquals((await f.call("teacher-a", "A", "publish", { postId: id })).body.error, "moderation_blocked");
  f.setVerdict("clear");
  assertEquals((await f.call("teacher-a", "A", "publish", { postId: id })).status, 422);
  assertEquals(f.posts.get(id)?.state, "rejected");
});

Deno.test("class discussion applies comments, closure visibility and exclusive server-time windows", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  const draft = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "À Rouen." });
  const id = draft.body.post!.id;
  const controls = (policy: Partial<DiscussionPolicy>) => f.call("teacher-a", "A", "controls", { policy });
  await controls({ studentsMayStart: false });
  assertEquals(
    (await f.call("student-ab", "A", "compose", { kind: "post", text: "Synthetic root" })).body.error,
    "student_threads_disabled",
  );
  await controls({ comments: false });
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: id })).body.error, "comments_off");
  assertEquals((await f.call("student-ab", "A", "controls", { policy: { comments: true } })).status, 403);
  await controls({ comments: true, closed: true, closedRead: "teachers" });
  assertEquals((await f.call("student-ab", "A", "list")).body.error, "class_closed");
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: id })).body.error, "class_closed");
  assertEquals((await f.call("teacher-a", "A", "list")).body.posts?.map((post) => post.id), [prompt.id]);
  await controls({ closedRead: "none" });
  assertEquals((await f.call("teacher-a", "A", "list")).body.error, "class_closed");
  await controls({ closedRead: "members" });
  assertEquals((await f.call("student-ab", "A", "list")).body.posts?.map((post) => post.id), [prompt.id]);

  const window = { opensAt: "2026-12-09T12:01:00Z", closesAt: "2026-12-09T12:02:00Z" };
  assertEquals((await controls({ closed: false, postingWindow: window })).status, 200);
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: id })).body.error, "outside_posting_window");
  f.setTime("2026-12-09T12:02:00Z");
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: id })).body.error, "outside_posting_window");
  f.setTime("2026-12-09T12:01:00Z");
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: id })).body.post?.publishedAt, "2026-12-09T12:01:00.000Z");
});

Deno.test("class discussion independently gates text, photo and video, withholds revoked media, and keeps stable threads", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  const video = { kind: "video", id: "clip" };
  const replyVideo = { kind: "video", id: "reply-clip" };
  const picture = { kind: "photo", id: "picture" };
  const compose = (data: Record<string, unknown>) => f.call("student-ab", "A", "compose", data);
  assertEquals((await compose({ kind: "post", media: video })).body.error, "media_disabled");
  await f.call("teacher-a", "A", "controls", { policy: { allowedMedia: { text: false, video: true } } });
  assertEquals((await compose({ kind: "post", media: picture })).body.error, "media_disabled");
  assertEquals((await compose({ kind: "post", text: "Bonjour", media: video })).body.error, "media_disabled");
  const root = await compose({ kind: "post", media: video });
  const reply = await compose({ kind: "reply", media: replyVideo, parentId: prompt.id });
  assertEquals((await compose({ kind: "reply", media: replyVideo, parentId: prompt.id })).body.error, "media_unavailable");
  assertEquals([root.body.post?.threadId, reply.body.post?.threadId], [root.body.post?.id, prompt.id]);
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: root.body.post!.id })).status, 200);
  f.media.get("clip")!.revoked = true;
  f.media.get("reply-clip")!.revoked = true;
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: reply.body.post!.id })).body.error, "media_unavailable");
  const published = (await f.call("student-a", "A", "list")).body.posts?.find((post) => post.id === root.body.post!.id);
  assertEquals(published?.media, null);
  assertEquals(f.posts.get(root.body.post!.id)?.media, video);
  await f.call("teacher-a", "A", "controls", { policy: { allowedMedia: { photo: true } } });
  const photo = await compose({ kind: "reply", media: picture, parentId: root.body.post!.id });
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: photo.body.post!.id })).body.post?.media, picture);
  assertEquals((await compose({ kind: "reply", media: picture, parentId: photo.body.post!.id })).body.error, "thread_not_found");
});

Deno.test("class discussion keeps reactions and whole-class item shares inside their class", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  const share = { kind: "share", itemId: "class-a-item" };
  assertEquals((await f.call("student-ab", "B", "compose", share)).body.error, "item_unavailable");
  assertEquals((await f.call("student-ab", "A", "compose", { ...share, recipientId: "student-a" })).status, 400);
  const draft = await f.call("student-ab", "A", "compose", share);
  const published = await f.call("student-ab", "A", "submit", { draftId: draft.body.post!.id });
  assertEquals(published.body.post?.itemId, "class-a-item");
  assertEquals((await f.call("student-a", "A", "list")).body.posts?.map((post) => post.id), [published.body.post!.id, prompt.id]);
  assertEquals((await f.call("student-b", "B", "list")).body.posts, []);
  assertEquals((await f.call("student-ab", "B", "react", { postId: prompt.id, reaction: "like" })).body.error, "post_not_found");
  assertEquals((await f.call("student-ab", "A", "react", { postId: prompt.id, reaction: "like" })).status, 200);
  assertEquals([...f.reactions.values()], [{ orgId: "school", classId: "A", postId: prompt.id, authorId: "student-ab", reaction: "like" }]);
  assertEquals((await f.call("invalid", "A", "list")).status, 401);
});

Deno.test("class discussion enforces organization scope and server limits independently of teacher controls", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  f.posts.set("foreign", { ...prompt, orgId: "other-school", id: "foreign", threadId: "foreign" });
  assertEquals((await f.call("student-ab", "A", "list")).body.posts?.map((post) => post.id), [prompt.id]);
  assertEquals((await f.call("teacher-a", "A", "lock", { postId: "foreign", locked: true })).body.error, "thread_not_found");
  assertEquals(
    (await f.call("student-ab", "A", "compose", { kind: "reply", parentId: "foreign", text: "Bonjour." })).body.error,
    "thread_not_found",
  );

  f.limits.set("A", { studentPosting: "approval", allowedMedia: { video: false } });
  await f.call("teacher-a", "A", "controls", { policy: { studentPosting: "direct", allowedMedia: { video: true } } });
  const draft = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "Bonjour." });
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: draft.body.post!.id })).status, 202);
  assertEquals(
    (await f.call("student-ab", "A", "compose", { kind: "post", media: { kind: "video", id: "clip" } })).body.error,
    "media_disabled",
  );
  f.limits.set("A", { closed: true, closedRead: "none" });
  await f.call("teacher-a", "A", "controls", { policy: { closed: false, closedRead: "members" } });
  assertEquals((await f.call("teacher-a", "A", "list")).body.error, "class_closed");
  assertEquals((await f.call("student-ab", "B", "list")).body.language, "es");
});

Deno.test("class discussion hides blocked and held threads and leaves reported review to moderation", async () => {
  const f = fixture();
  const prompt = await f.prompt();
  const reply = await f.call("student-ab", "A", "compose", { kind: "reply", parentId: prompt.id, text: "À Nice." });
  const replyId = reply.body.post!.id;
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: replyId })).status, 200);

  f.blocks.set("A/student-a", new Set(["student-ab"]));
  assertEquals((await f.call("student-a", "A", "list")).body.posts?.map((post) => post.id), [prompt.id]);
  assertEquals((await f.call("student-a", "A", "react", { postId: replyId, reaction: "like" })).status, 404);
  f.blocks.set("A/student-a", new Set(["teacher-a"]));
  assertEquals((await f.call("student-a", "A", "list")).body.posts, []);
  assertEquals((await f.call("student-a", "A", "react", { postId: replyId, reaction: "like" })).status, 404);
  assertEquals((await f.call("student-ab", "A", "list")).body.posts?.map((post) => post.id), [replyId, prompt.id]);

  f.posts.set(prompt.id, { ...prompt, state: "held", moderationReason: "reported" });
  assertEquals((await f.call("student-ab", "A", "list")).body.posts, []);
  assertEquals((await f.call("student-ab", "A", "submit", { draftId: replyId })).status, 404);
  assertEquals((await f.call("teacher-a", "A", "queue")).body.posts?.[0].moderationReason, "reported");
  assertEquals((await f.call("teacher-a", "A", "publish", { postId: prompt.id })).body.error, "moderation_review_required");
  assertEquals(f.posts.get(prompt.id)?.state, "held");
});

Deno.test("class discussion reserves a root video thread and attaches exactly one scoped media record on submit", async () => {
  const f = fixture();
  const compose = () => f.call("student-ab", "A", "compose", { kind: "post", reserveMedia: "video" });
  await f.call("teacher-a", "A", "controls", { policy: { studentPosting: "approval", studentsMayStart: true } });
  assertEquals((await compose()).body.error, "media_disabled");
  await f.call("teacher-a", "A", "controls", { policy: { allowedMedia: { video: true } } });
  const draft = await compose();
  assertEquals(draft.status, 201);
  const draftId = draft.body.post!.id;
  const row = f.posts.get(draftId)!;
  assertEquals([row.id, row.threadId, row.parentId, row.classId, row.grantId, row.authorId, row.reservedMediaKind, row.media, row.state], [
    draftId,
    draftId,
    null,
    "A",
    "student-ab",
    "student-ab",
    "video",
    null,
    "draft",
  ]);
  assertEquals((await f.call("student-ab", "A", "submit", { draftId })).body.error, "media_required");
  assertEquals((await f.call("student-ab", "B", "submit", { draftId, mediaId: "clip" })).status, 404);
  assertEquals((await f.call("student-a", "A", "submit", { draftId, mediaId: "clip" })).status, 404);
  f.media.get("clip")!.threadId = "wrong-thread";
  const submit = (mediaId = "clip") => f.call("student-ab", "A", "submit", { draftId, mediaId });
  assertEquals((await submit()).body.error, "media_unavailable");
  f.media.get("clip")!.threadId = draftId;
  await f.call("teacher-a", "A", "controls", { policy: { allowedMedia: { video: false } } });
  assertEquals((await submit()).body.error, "media_disabled");
  await f.call("teacher-a", "A", "controls", { policy: { allowedMedia: { video: true } } });
  const held = await submit();
  assertEquals([held.status, held.body.post?.id, held.body.post?.state], [202, draftId, "held"]);
  assertEquals((await f.call("student-a", "A", "list")).body.posts, []);
  assertEquals(await submit(), held);
  assertEquals((await submit("other-clip")).body.error, "media_origin_changed");

  const published = await f.call("teacher-a", "A", "publish", { postId: draftId });
  assertEquals([published.status, published.body.post?.id, published.body.post?.threadId, published.body.post?.authorId], [
    200,
    draftId,
    draftId,
    "student-ab",
  ]);
  assertEquals((await submit()).body.post, published.body.post);
  assertEquals(f.posts.get(draftId)?.media, { id: "clip", kind: "video" });

  const reply = await f.call("student-a", "A", "compose", { kind: "reply", parentId: draftId, text: "Merci pour la vidéo." });
  assertEquals([reply.status, reply.body.post?.threadId], [201, draftId]);
});

Deno.test("a single prompt can require a published response without changing visibility of the next prompt", async () => {
  const f = fixture();
  const hidden = await f.call("teacher-a", "A", "compose", { kind: "prompt", text: "Écrivez une phrase.", hideRepliesUntilResponse: true });
  const prompt = hidden.body.post!.id;
  await f.call("teacher-a", "A", "submit", { draftId: prompt });
  const open = await f.prompt();
  const reply = async (account: string, parentId: string) => {
    const draft = await f.call(account, "A", "compose", { kind: "reply", parentId, text: "  Ma réponse.  " });
    const post = await f.call(account, "A", "submit", { draftId: draft.body.post!.id });
    assertEquals(post.body.post?.text, "  Ma réponse.  ");
    return draft.body.post!.id;
  };
  const hiddenReply = await reply("student-ab", prompt);
  const publicReply = await reply("student-ab", open.id);
  const list = async () => (await f.call("student-a", "A", "list")).body.posts!.map((p) => p.id);
  assertEquals((await list()).includes(hiddenReply), false);
  assertEquals((await list()).includes(publicReply), true);
  assertEquals((await f.call("student-a", "A", "react", { postId: hiddenReply, reaction: "like" })).status, 404);
  await reply("student-a", prompt);
  assertEquals((await list()).includes(hiddenReply), true);
});
