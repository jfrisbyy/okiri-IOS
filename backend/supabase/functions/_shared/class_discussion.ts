// A classroom discussion request runs entirely inside an authenticated class transaction.
import { type ClassModerationCheck, classModerationDecision, type ClassModerationScan } from "./class_moderation_scan.ts";

export type DiscussionRole = "teacher" | "student";
export type DiscussionMediaKind = "photo" | "video";
export type DiscussionPostKind = "announcement" | "prompt" | "post" | "reply" | "share";

export interface DiscussionPolicy {
  studentPosting: "off" | "approval" | "direct";
  allowedMedia: { text: boolean; photo: boolean; video: boolean };
  comments: boolean;
  studentsMayStart: boolean;
  closed: boolean;
  closedRead: "members" | "teachers" | "none";
  postingWindow: { opensAt: string; closesAt: string } | null;
}

export type DiscussionLimits = Partial<Omit<DiscussionPolicy, "allowedMedia">> & {
  allowedMedia?: Partial<DiscussionPolicy["allowedMedia"]>;
};

export const DEFAULT_DISCUSSION_POLICY: Readonly<DiscussionPolicy> = {
  studentPosting: "approval",
  allowedMedia: { text: true, photo: false, video: false },
  comments: true,
  studentsMayStart: false,
  closed: false,
  closedRead: "members",
  postingWindow: null,
};

interface DiscussionContent {
  kind: DiscussionPostKind;
  text: string | null;
  media: { kind: DiscussionMediaKind; id: string } | null;
  itemId: string | null;
  parentId: string | null;
  reservedMediaKind?: DiscussionMediaKind;
}

export interface DiscussionPost extends DiscussionContent {
  id: string;
  orgId: string;
  classId: string;
  authorId: string;
  grantId: string;
  authorRole: DiscussionRole;
  language: string;
  threadId: string;
  state: "draft" | "held" | "published" | "rejected";
  locked: boolean;
  createdAt: string;
  publishedAt: string | null;
  moderationReason?:
    | ReturnType<typeof classModerationDecision>["reason"]
    | "reported"
    | "staff_approved"
    | "staff_removed"
    | "author_deleted"
    | "retention_expired"
    | null;
  missingChecks?: ClassModerationCheck[];
}

export interface DiscussionReaction {
  orgId: string;
  classId: string;
  postId: string;
  authorId: string;
  reaction: string | null;
}

export interface DiscussionTransaction {
  accountId: string;
  orgId: string;
  classId: string;
  role: DiscussionRole;
  grantId: string;
  language: string;
  policy: DiscussionPolicy;
  /** Trusted organization or lifecycle restrictions, independent of teacher settings. */
  limits?: DiscussionLimits;
  blockedAuthorIds?: ReadonlySet<string>;
  memberRole(accountId: string, grantId: string): Promise<DiscussionRole | null>;
  getPost(postId: string): Promise<DiscussionPost | null>;
  listPosts(): Promise<DiscussionPost[]>;
  savePost(post: DiscussionPost): Promise<void>;
  savePolicy(policy: DiscussionPolicy): Promise<void>;
  /** Check the current media grant inside the same verified class transaction as the post. */
  mediaAllowed?(post: Readonly<DiscussionPost>): Promise<boolean>;
  /** Confirm the item can be displayed to the class audience, including its applicable content limits. */
  itemAllowed?(post: Readonly<DiscussionPost>): Promise<boolean>;
  /** Upsert by (class, post, author); null removes an existing reaction. */
  saveReaction?(reaction: DiscussionReaction): Promise<void>;
}

export interface ClassDiscussionDeps {
  /** Resolve the authenticated account from the request. */
  userId(req: Request): Promise<string | null>;
  /**
   * Resolve current class membership, language and controls from the server. Return null if membership is absent.
   * The callback and writes must be serializable with grant, controls and post changes. Reads and writes must be
   * scoped to this organization and class, with globally unique post IDs and immutable org, class, parent and author IDs.
   */
  withClass<T>(accountId: string, classId: string, run: (tx: DiscussionTransaction) => Promise<T>): Promise<T | null>;
  now(): Date;
  newId(): string;
  scan(post: Readonly<DiscussionPost>): Promise<ClassModerationScan>;
  /** Check current authorization for an opaque media reference, bound to class, account and media kind. */
  mediaAllowed?(post: Readonly<DiscussionPost>): Promise<boolean>;
  /** Check that a shared item is available in this class. */
  itemAllowed?(post: Readonly<DiscussionPost>): Promise<boolean>;
}

type Action =
  | ({ action: "compose" } & DiscussionContent)
  | { action: "submit"; draftId: string; mediaId?: string }
  | { action: "publish"; postId: string }
  | { action: "list" | "queue" }
  | { action: "controls"; policy: DiscussionLimits }
  | { action: "lock"; postId: string; locked: boolean }
  | { action: "react"; postId: string; reaction: string | null };

type DiscussionRequest = Action & { classId: string };

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "POST, OPTIONS",
};
const MAX_BODY_BYTES = 8192;
const POST_KINDS = ["announcement", "prompt", "post", "reply", "share"] as const;
const REACTIONS = ["like", "celebrate", "thanks"] as const;
const POSTING_MODES = ["off", "approval", "direct"] as const;
const CLOSED_READ_MODES = ["none", "teachers", "members"] as const;

type DiscussionControls = Pick<DiscussionTransaction, "policy" | "limits">;

function respond(body: object, status = 200): Response {
  return new Response(JSON.stringify({ v: 1, ...body }), {
    status,
    headers: { ...CORS, "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });
}

function fail(error: string, status: number): Response {
  return respond({ error }, status);
}

function object(value: unknown): Record<string, unknown> | null {
  return value && typeof value === "object" && !Array.isArray(value) ? value as Record<string, unknown> : null;
}

function only(value: Record<string, unknown>, keys: readonly string[]): boolean {
  return Object.keys(value).every((key) => keys.includes(key));
}

function id(value: unknown): value is string {
  return typeof value === "string" && /^[A-Za-z0-9_-]{1,128}$/.test(value);
}

function choice<T extends string>(value: unknown, options: readonly T[]): value is T {
  return typeof value === "string" && options.includes(value as T);
}

function validWindow(value: unknown): value is DiscussionPolicy["postingWindow"] {
  if (value === null) return true;
  const window = object(value);
  const utc = (time: unknown): time is string =>
    typeof time === "string" && /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d{3})?Z$/.test(time) &&
    Number.isFinite(Date.parse(time)) && new Date(time).toISOString() === (time.length === 20 ? time.slice(0, -1) + ".000Z" : time);
  return window !== null && only(window, ["opensAt", "closesAt"]) && utc(window.opensAt) && utc(window.closesAt) &&
    Date.parse(window.opensAt) < Date.parse(window.closesAt);
}

function policyPatch(value: unknown): Extract<Action, { action: "controls" }>["policy"] | null {
  const patch = object(value);
  if (!patch || !only(patch, ["studentPosting", "allowedMedia", "comments", "studentsMayStart", "closed", "closedRead", "postingWindow"])) {
    return null;
  }
  if ("studentPosting" in patch && !choice(patch.studentPosting, POSTING_MODES)) return null;
  if ("closedRead" in patch && !choice(patch.closedRead, CLOSED_READ_MODES)) return null;
  if ("postingWindow" in patch && !validWindow(patch.postingWindow)) return null;
  if ("comments" in patch && typeof patch.comments !== "boolean") return null;
  if ("studentsMayStart" in patch && typeof patch.studentsMayStart !== "boolean") return null;
  if ("closed" in patch && typeof patch.closed !== "boolean") return null;
  if ("allowedMedia" in patch) {
    const media = object(patch.allowedMedia);
    if (!media || !only(media, ["text", "photo", "video"]) || Object.values(media).some((enabled) => typeof enabled !== "boolean")) {
      return null;
    }
  }
  return patch;
}

function validPolicy(policy: DiscussionPolicy): boolean {
  return !!policyPatch(policy) && Object.keys(policy).length === 7 && Object.keys(policy.allowedMedia).length === 3;
}

function content(body: Record<string, unknown>): DiscussionContent | null {
  if (!choice(body.kind, POST_KINDS)) return null;
  const { kind } = body;
  const text = typeof body.text === "string" ? body.text.trim() : null;
  if (body.text != null && (text === null || text.length > 4000)) return null;
  const media = object(body.media);
  if (body.media != null && (!media || !only(media, ["kind", "id"]) || !choice(media.kind, ["photo", "video"]) || !id(media.id))) {
    return null;
  }
  const reservedMediaKind = body.reserveMedia;
  if (
    reservedMediaKind !== undefined && (!choice(reservedMediaKind, ["photo", "video"]) || media || (kind !== "post" && kind !== "prompt"))
  ) {
    return null;
  }
  const parentId = body.parentId ?? null;
  const itemId = body.itemId ?? null;
  if (kind === "reply" ? !id(parentId) : parentId !== null) return null;
  if (kind === "share" ? !id(itemId) || media !== null : itemId !== null) return null;
  if (kind === "announcement" && (!text || media)) return null;
  if (!text && !media && !itemId && !reservedMediaKind) return null;
  return {
    kind,
    text: text || null,
    media: media as DiscussionContent["media"],
    parentId: parentId as string | null,
    itemId: itemId as string | null,
    reservedMediaKind,
  };
}

function parse(value: unknown): DiscussionRequest | null {
  const b = object(value);
  if (!b || b.v !== 1 || !id(b.classId)) return null;
  const common = { classId: b.classId };
  const keys = (...fields: string[]) => only(b, ["v", "classId", "action", ...fields]);
  switch (b.action) {
    case "compose": {
      const input = keys("kind", "text", "media", "parentId", "itemId", "reserveMedia") ? content(b) : null;
      return input && { ...common, ...input, action: b.action };
    }
    case "submit":
      return keys("draftId", "mediaId") && id(b.draftId) && (b.mediaId === undefined || id(b.mediaId))
        ? { ...common, action: b.action, draftId: b.draftId, mediaId: b.mediaId }
        : null;
    case "publish":
      return keys("postId") && id(b.postId) ? { ...common, action: b.action, postId: b.postId } : null;
    case "list":
    case "queue":
      return keys() ? { ...common, action: b.action } : null;
    case "controls": {
      const policy = keys("policy") ? policyPatch(b.policy) : null;
      return policy && { ...common, action: b.action, policy };
    }
    case "lock":
      return keys("postId", "locked") && id(b.postId) && typeof b.locked === "boolean"
        ? { ...common, action: b.action, postId: b.postId, locked: b.locked }
        : null;
    case "react":
      return keys("postId", "reaction") && id(b.postId) && (b.reaction === null || choice(b.reaction, REACTIONS))
        ? { ...common, action: b.action, postId: b.postId, reaction: b.reaction }
        : null;
    default:
      return null;
  }
}

async function readRequest(req: Request): Promise<DiscussionRequest | Response> {
  if (Number(req.headers.get("content-length")) > MAX_BODY_BYTES) return fail("body_too_large", 413);
  const reader = req.body?.getReader();
  if (!reader) return fail("invalid_request", 400);
  const decoder = new TextDecoder("utf-8", { fatal: true });
  let source = "";
  let bytes = 0;
  try {
    for (;;) {
      const { done, value } = await reader.read();
      if (done) break;
      bytes += value.byteLength;
      if (bytes > MAX_BODY_BYTES) {
        void reader.cancel().catch(() => {});
        return fail("body_too_large", 413);
      }
      source += decoder.decode(value, { stream: true });
    }
    const input = parse(JSON.parse(source + decoder.decode()));
    return input ?? fail("invalid_request", 400);
  } catch {
    return fail("invalid_request", 400);
  } finally {
    reader.releaseLock();
  }
}

function closed(tx: DiscussionControls): boolean {
  return tx.policy.closed || tx.limits?.closed === true;
}

function studentPosting(tx: DiscussionControls): DiscussionPolicy["studentPosting"] {
  return POSTING_MODES[
    Math.min(POSTING_MODES.indexOf(tx.policy.studentPosting), POSTING_MODES.indexOf(tx.limits?.studentPosting ?? "direct"))
  ];
}

function canRead(tx: DiscussionTransaction): boolean {
  if (!closed(tx)) return true;
  const rank = Math.min(CLOSED_READ_MODES.indexOf(tx.policy.closedRead), CLOSED_READ_MODES.indexOf(tx.limits?.closedRead ?? "members"));
  return rank === 2 || (rank === 1 && tx.role === "teacher");
}

async function getPost(tx: DiscussionTransaction, postId: string): Promise<DiscussionPost | null> {
  const post = await tx.getPost(postId);
  return post?.orgId === tx.orgId && post.classId === tx.classId && post.id === postId ? post : null;
}

function blocked(tx: DiscussionTransaction, post: DiscussionPost): boolean {
  return tx.blockedAuthorIds?.has(post.authorId) === true;
}

async function parentOf(tx: DiscussionTransaction, post: DiscussionContent, review = false): Promise<DiscussionPost | null> {
  if (!post.parentId) return null;
  const parent = await getPost(tx, post.parentId);
  return parent?.state === "published" && parent.parentId === null && parent.threadId === parent.id && (review || !blocked(tx, parent))
    ? parent
    : null;
}

function writingError(tx: DiscussionControls, role: DiscussionRole, now: Date): Response | null {
  if (closed(tx)) return fail("class_closed", 403);
  if (role === "student" && studentPosting(tx) === "off") return fail("student_posting_off", 403);
  if (!Number.isFinite(now.getTime())) return fail("discussion_unavailable", 503);
  const outsideWindow = [tx.policy.postingWindow, tx.limits?.postingWindow].some((window) =>
    window && (now.getTime() < Date.parse(window.opensAt) || now.getTime() >= Date.parse(window.closesAt))
  );
  if (outsideWindow) {
    return fail("outside_posting_window", 403);
  }
  return null;
}

export function discussionContributionError(
  tx: DiscussionControls,
  post: DiscussionContent,
  role: DiscussionRole,
  now: Date,
  parent: DiscussionPost | null,
): Response | null {
  const writing = writingError(tx, role, now);
  if (writing) return writing;
  if (role !== "teacher" && (post.kind === "announcement" || post.kind === "prompt")) return fail("teacher_required", 403);
  if (role === "student" && post.text && [...post.text].length > 280) return fail("text_too_long", 400);
  if (post.parentId && !parent) return fail("thread_not_found", 404);
  if (!parent && role === "student" && (!tx.policy.studentsMayStart || tx.limits?.studentsMayStart === false)) {
    return fail("student_threads_disabled", 403);
  }
  if (parent?.locked) return fail("thread_locked", 403);
  if (parent && (!tx.policy.comments || tx.limits?.comments === false)) return fail("comments_off", 403);
  const allows = (kind: keyof DiscussionPolicy["allowedMedia"]) =>
    tx.policy.allowedMedia[kind] && tx.limits?.allowedMedia?.[kind] !== false;
  const mediaKind = post.media?.kind ?? post.reservedMediaKind;
  if ((post.text && !allows("text")) || (mediaKind && !allows(mediaKind))) {
    return fail("media_disabled", 403);
  }
  return null;
}

function mediaAllowed(tx: DiscussionTransaction, deps: ClassDiscussionDeps, post: DiscussionPost): Promise<boolean> | undefined {
  return tx.mediaAllowed ? tx.mediaAllowed(post) : deps.mediaAllowed?.(post);
}

function itemAllowed(tx: DiscussionTransaction, deps: ClassDiscussionDeps, post: DiscussionPost): Promise<boolean> | undefined {
  return tx.itemAllowed ? tx.itemAllowed(post) : deps.itemAllowed?.(post);
}

async function referencesError(tx: DiscussionTransaction, deps: ClassDiscussionDeps, post: DiscussionPost): Promise<Response | null> {
  if (post.media && await mediaAllowed(tx, deps, post) !== true) return fail("media_unavailable", 403);
  if (post.itemId && await itemAllowed(tx, deps, post) !== true) return fail("item_unavailable", 403);
  return null;
}

async function visiblePost(
  tx: DiscussionTransaction,
  deps: ClassDiscussionDeps,
  post: DiscussionPost,
  reviewing = false,
): Promise<Omit<DiscussionPost, "grantId">> {
  // Keep school records intact when an upload or item grant is subsequently withdrawn.
  const media = post.media && await mediaAllowed(tx, deps, post) === true ? post.media : null;
  const itemId = post.itemId && await itemAllowed(tx, deps, post) === true ? post.itemId : null;
  const { grantId: _grantId, moderationReason, missingChecks, ...visible } = post;
  return { ...visible, media, itemId, ...(reviewing ? { moderationReason, missingChecks } : {}) };
}

async function compose(
  tx: DiscussionTransaction,
  request: Extract<Action, { action: "compose" }>,
  deps: ClassDiscussionDeps,
): Promise<Response> {
  const { kind, text, media, itemId, parentId, reservedMediaKind } = request;
  const parent = await parentOf(tx, request);
  const now = deps.now();
  const error = discussionContributionError(tx, request, tx.role, now, parent);
  if (error) return error;
  const id = deps.newId();
  const post: DiscussionPost = {
    kind,
    text,
    media,
    itemId,
    parentId,
    id,
    orgId: tx.orgId,
    classId: tx.classId,
    authorId: tx.accountId,
    grantId: tx.grantId,
    authorRole: tx.role,
    language: tx.language,
    threadId: parent?.threadId ?? id,
    state: "draft",
    locked: false,
    createdAt: now.toISOString(),
    publishedAt: null,
    moderationReason: null,
    missingChecks: [],
    ...(reservedMediaKind ? { reservedMediaKind } : {}),
  };
  const referenceError = await referencesError(tx, deps, post);
  if (referenceError) return referenceError;
  const updatedError = discussionContributionError(tx, post, tx.role, deps.now(), parent);
  if (updatedError) return updatedError;
  await tx.savePost(post);
  return respond({ post: await visiblePost(tx, deps, post) }, 201);
}

async function advance(
  tx: DiscussionTransaction,
  request: Extract<Action, { action: "submit" | "publish" }>,
  deps: ClassDiscussionDeps,
): Promise<Response> {
  const review = request.action === "publish";
  if (review && tx.role !== "teacher") return fail("teacher_required", 403);
  if (!canRead(tx)) return fail("class_closed", 403);
  const stored = await getPost(tx, review ? request.postId : request.draftId);
  if (!stored || (!review && (stored.authorId !== tx.accountId || stored.grantId !== tx.grantId))) return fail("post_not_found", 404);
  const mediaId = request.action === "submit" ? request.mediaId : undefined;
  if (mediaId && (!stored.reservedMediaKind || (stored.media && stored.media.id !== mediaId))) {
    return fail("media_origin_changed", 409);
  }
  const post = mediaId && stored.reservedMediaKind && !stored.media
    ? { ...stored, media: { kind: stored.reservedMediaKind, id: mediaId } }
    : stored;
  if (review && post.moderationReason === "reported") return fail("moderation_review_required", 409);
  if (post.state === "rejected") return fail("moderation_blocked", 422);
  if (post.state === "published" || (!review && post.state === "held")) {
    if (post.state === "published" && (blocked(tx, post) || (post.parentId && !await parentOf(tx, post)))) {
      return fail("post_not_found", 404);
    }
    return respond({ post: await visiblePost(tx, deps, post, post.moderationReason !== "reported") }, post.state === "held" ? 202 : 200);
  }
  if (post.language !== tx.language) return fail("stale_class_language", 409);
  if (review && post.state !== "held") return fail("post_not_held", 409);
  if (post.reservedMediaKind && !post.media) return fail("media_required", 409);

  const currentAuthorRole = review ? await tx.memberRole(post.authorId, post.grantId) : tx.role;
  if (!currentAuthorRole) return fail("author_not_member", 403);
  // A promotion does not lift student controls from a contribution drafted as a student.
  const authorRole = currentAuthorRole === "student" ? currentAuthorRole : post.authorRole;
  const parent = await parentOf(tx, post, review);
  const error = discussionContributionError(tx, post, authorRole, deps.now(), parent);
  if (error) return error;
  if (post.threadId !== (parent?.id ?? post.id)) return fail("thread_not_found", 404);
  const referenceError = await referencesError(tx, deps, post);
  if (referenceError) return referenceError;

  let verdict: ClassModerationScan;
  try {
    verdict = await deps.scan(post);
  } catch {
    verdict = { outcome: "uncertain", missingChecks: [] };
  }
  const currentReferenceError = await referencesError(tx, deps, post);
  if (currentReferenceError) return currentReferenceError;
  const now = deps.now();
  const updatedError = discussionContributionError(tx, post, authorRole, now, parent);
  if (updatedError) return updatedError;

  const mode = review || authorRole === "teacher" || studentPosting(tx) === "direct" ? "direct" : "approval";
  const { state, reason: moderationReason, missingChecks } = classModerationDecision(mode, verdict);
  if (state === "removed") {
    await tx.savePost({ ...post, state: "rejected", moderationReason, missingChecks });
    return fail("moderation_blocked", 422);
  }
  const publish = state === "live";
  const updated: DiscussionPost = {
    ...post,
    state: publish ? "published" : "held",
    publishedAt: publish ? now.toISOString() : post.publishedAt,
    moderationReason,
    missingChecks,
  };
  await tx.savePost(updated);
  return respond({ post: await visiblePost(tx, deps, updated, true) }, publish ? 200 : 202);
}

async function run(tx: DiscussionTransaction, request: DiscussionRequest, deps: ClassDiscussionDeps): Promise<Response> {
  switch (request.action) {
    case "compose":
      return await compose(tx, request, deps);
    case "submit":
    case "publish":
      return await advance(tx, request, deps);
    case "controls": {
      if (tx.role !== "teacher") return fail("teacher_required", 403);
      const policy = { ...tx.policy, ...request.policy, allowedMedia: { ...tx.policy.allowedMedia, ...request.policy.allowedMedia } };
      await tx.savePolicy(policy);
      return respond({ policy });
    }
    case "list":
    case "queue": {
      if (!canRead(tx)) return fail("class_closed", 403);
      if (request.action === "queue" && tx.role !== "teacher") return fail("teacher_required", 403);
      const reviewing = request.action === "queue";
      const state = reviewing ? "held" : "published";
      const scoped = (await tx.listPosts()).filter((post) =>
        post.orgId === tx.orgId && post.classId === tx.classId && post.state === state
      );
      const roots = new Set(
        scoped.filter((post) => post.parentId === null && post.threadId === post.id && !blocked(tx, post)).map((post) => post.id),
      );
      const posts = reviewing
        ? scoped
        : scoped.filter((post) =>
          !blocked(tx, post) && (post.parentId === null ? roots.has(post.id) : post.threadId === post.parentId && roots.has(post.parentId))
        );
      return respond({ language: tx.language, posts: await Promise.all(posts.map((post) => visiblePost(tx, deps, post, reviewing))) });
    }
    case "lock": {
      if (!canRead(tx)) return fail("class_closed", 403);
      if (tx.role !== "teacher") return fail("teacher_required", 403);
      const post = await getPost(tx, request.postId);
      if (!post || post.state !== "published" || post.parentId || post.threadId !== post.id) return fail("thread_not_found", 404);
      const updated = { ...post, locked: request.locked };
      await tx.savePost(updated);
      return respond({ post: await visiblePost(tx, deps, updated) });
    }
    case "react": {
      const error = writingError(tx, tx.role, deps.now());
      if (error) return error;
      const post = await getPost(tx, request.postId);
      if (!post || post.state !== "published" || blocked(tx, post)) return fail("post_not_found", 404);
      const parent = await parentOf(tx, post);
      if (post.parentId && !parent) return fail("thread_not_found", 404);
      if (post.locked || parent?.locked) return fail("thread_locked", 403);
      if (!tx.saveReaction) return fail("discussion_unavailable", 503);
      const reaction = { orgId: tx.orgId, classId: tx.classId, postId: post.id, authorId: tx.accountId, reaction: request.reaction };
      await tx.saveReaction(reaction);
      return respond({ reaction });
    }
  }
}

/** POST /functions/v1/class-discussion. Identity, roles, language, controls and time are server-owned. */
export async function handleClassDiscussion(req: Request, deps: ClassDiscussionDeps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return fail("method_not_allowed", 405);
  try {
    const accountId = await deps.userId(req);
    if (!accountId) return fail("sign_in_required", 401);
    const request = await readRequest(req);
    if (request instanceof Response) return request;
    const result = await deps.withClass(accountId, request.classId, (tx) => {
      if (
        tx.classId !== request.classId || tx.accountId !== accountId || !id(tx.orgId) || !id(tx.grantId) ||
        !choice(tx.role, ["teacher", "student"]) ||
        !tx.language?.trim() || !validPolicy(tx.policy) || (tx.limits !== undefined && !policyPatch(tx.limits))
      ) {
        return Promise.resolve(fail("discussion_unavailable", 503));
      }
      return run(tx, request, deps);
    });
    return result ?? fail("class_not_found", 404);
  } catch {
    return fail("discussion_unavailable", 503);
  }
}
