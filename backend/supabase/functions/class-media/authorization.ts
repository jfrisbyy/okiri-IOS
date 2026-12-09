import {
  type ClassMediaAuthorization,
  type ClassMediaOrigin,
  type ClassMediaReservation,
  type ClassMediaSchoolProcessor,
  type ClassMediaScope,
} from "../_shared/class_media.ts";
import { DEFAULT_DISCUSSION_POLICY, type DiscussionPolicy, type DiscussionPost } from "../_shared/class_discussion.ts";
import type { MediaSql, PgClassMediaRepository } from "./repository.ts";

export type VerifiedMediaActor = { accountId: string; aal2: boolean };
type Grant = { grant_id: string; org_id: string; target_language: string; role: "student" | "teacher" | "co_teacher" };
type OriginSelector = Parameters<ClassMediaAuthorization["origin"]>[0];
type PublishedMedia = Parameters<ClassMediaAuthorization["mayView"]>[1];

async function grantFor(sql: MediaSql, actor: VerifiedMediaActor, classId: string): Promise<Grant | null> {
  await sql`select id from school.class_memberships where actor_id = ${actor.accountId}::uuid and class_id = ${classId}::uuid for share`;
  const rows = await sql<Grant[]>`
    select g.grant_id, g.org_id, g.target_language, g.role
    from school.roster_grants(${actor.accountId}::uuid, ${actor.aal2}, clock_timestamp()) g
    join public.classrooms c on c.id = g.class_id and c.organization_id = g.org_id
      and c.target_language = g.target_language and c.policy_revision::text = g.policy_revision
    where g.class_id = ${classId}::uuid and g.access = 'current' and g.role in ('student', 'teacher', 'co_teacher')
      and c.lifecycle_state = 'active' and c.lifecycle_effective_at <= clock_timestamp()
      and c.term_starts_at <= clock_timestamp() and clock_timestamp() < c.term_ends_at
  `;
  return rows.length === 1 ? rows[0] : null;
}

async function hasApproval(sql: MediaSql, media: OriginSelector): Promise<boolean> {
  const [approval] = await sql<{ approved_by: string; approved_grant_id: string }[]>`
    select approved_by, approved_grant_id from school.class_media_reservations where id = ${media.mediaId}::uuid
      and approved_source_sha256 = payload->>'sourceSha256'
  `;
  if (!approval) return false;
  // This checks the continuing roster authority of the recorded AAL2 staff approval.
  const approver = await grantFor(sql, { accountId: approval.approved_by, aal2: true }, media.classId);
  return !!approver && approver.grant_id === approval.approved_grant_id && approver.role !== "student";
}

export async function resolveMediaOrigin(
  sql: MediaSql,
  actor: VerifiedMediaActor,
  media: OriginSelector,
  checkApproval: boolean,
): Promise<ClassMediaOrigin | null> {
  const grant = await grantFor(sql, actor, media.classId);
  if (!grant || actor.accountId !== media.accountId) return null;
  const [thread] = await sql<{
    author_id: string;
    grant_id: string;
    state: string;
    locked: boolean;
    reserved_kind: string | null;
    attached_id: string | null;
  }[]>`
    select author_id, payload->>'grantId' as grant_id, payload->>'state' as state,
      (payload->>'locked') is distinct from 'false' as locked,
      payload->>'reservedMediaKind' as reserved_kind, payload->'media'->>'id' as attached_id
    from school.discussion_posts
    where id = ${media.threadId}::uuid and thread_id = id and parent_id is null
      and class_id = ${media.classId}::uuid and org_id = ${grant.org_id}::uuid
      and payload->>'state' in ('draft', 'held', 'published') and payload->>'language' = ${grant.target_language}
    for share
  `;
  if (!thread) return null;
  const ownsThread = thread.author_id === media.accountId && thread.grant_id === grant.grant_id;
  const rootContribution = ownsThread && (thread.attached_id === media.mediaId ||
    (thread.state === "draft" && thread.attached_id === null && thread.reserved_kind === media.kind));
  if (!rootContribution && thread.state !== "published") return null;
  const [settings] = await sql<{ policy: DiscussionPolicy }[]>`
    select policy from school.discussion_settings where class_id = ${media.classId}::uuid for share
  `;
  const policy = { ...DEFAULT_DISCUSSION_POLICY, ...settings?.policy };
  const mode = grant.role === "student" ? policy.studentPosting : "direct";
  const now = Date.now();
  const withinWindow = policy.postingWindow === null ||
    (now >= Date.parse(policy.postingWindow.opensAt) && now < Date.parse(policy.postingWindow.closesAt));
  const entryEnabled = rootContribution ? grant.role !== "student" || policy.studentsMayStart === true : policy.comments === true;
  const mayContribute = !thread.locked && policy.closed === false && entryEnabled && withinWindow;
  const typeEnabled = policy.allowedMedia?.[media.kind] === true;
  return {
    orgId: grant.org_id,
    language: grant.target_language,
    grantId: grant.grant_id,
    mode,
    approved: checkApproval && mayContribute && typeEnabled && mode === "approval" && await hasApproval(sql, media),
    mayContribute,
    typeEnabled,
  };
}

function sameGrant(origin: ClassMediaOrigin | null, media: PublishedMedia): boolean {
  return !!origin && origin.mayContribute && origin.typeEnabled && (origin.mode === "approval" || origin.mode === "direct") &&
    origin.orgId === media.orgId && origin.language === media.language && origin.grantId === media.grantId;
}

export async function mayViewClassMedia(sql: MediaSql, actor: VerifiedMediaActor, media: PublishedMedia): Promise<boolean> {
  const viewer = await grantFor(sql, actor, media.classId);
  if (!viewer || viewer.org_id !== media.orgId || viewer.target_language !== media.language) return false;
  const rows = await sql`
    select p.id from school.discussion_posts p
    join school.discussion_posts root on root.id = p.thread_id and root.id = root.thread_id and root.parent_id is null
      and root.class_id = p.class_id and root.org_id = p.org_id and root.payload->>'state' = 'published'
    where p.class_id = ${media.classId}::uuid and p.org_id = ${media.orgId}::uuid
      and p.thread_id = ${media.threadId}::uuid and p.author_id = ${media.accountId}::uuid
      and p.payload->>'state' = 'published' and p.payload->>'grantId' = ${media.grantId} and p.payload->>'language' = ${media.language}
      and p.payload->'media'->>'id' = ${media.mediaId} and p.payload->'media'->>'kind' = ${media.kind}
      and not exists (
        select 1 from school.discussion_blocks b where b.class_id = p.class_id and b.blocker_id = ${actor.accountId}::uuid
          and b.blocked_id in (p.author_id, root.author_id)
      )
    limit 1 for share of p, root
  `;
  return rows.length === 1;
}

export async function approveClassMedia(
  repository: PgClassMediaRepository,
  actor: VerifiedMediaActor,
  scope: ClassMediaScope,
  mediaId: string,
): Promise<boolean> {
  if (!actor.aal2) return false;
  return await repository.transact(mediaId, async (tx) => {
    const { row } = tx;
    if (
      !row || row.revokedAt !== undefined || row.state !== "reserved" || !row.sourceSha256 || row.expiresAt <= Date.now() ||
      row.classId !== scope.classId || row.threadId !== scope.threadId || row.accountId === actor.accountId
    ) return false;
    const sql = repository.database(tx);
    const teacher = await grantFor(sql, actor, row.classId);
    if (!teacher || teacher.role === "student" || teacher.org_id !== row.orgId || teacher.target_language !== row.language) return false;
    const origin = await resolveMediaOrigin(sql, { accountId: row.accountId, aal2: false }, row, false);
    if (!sameGrant(origin, row) || origin?.mode !== "approval") return false;
    await sql`update school.class_media_reservations set approved_by = ${actor.accountId}::uuid,
      approved_grant_id = ${teacher.grant_id}::uuid, approved_source_sha256 = ${row.sourceSha256}
      where id = ${mediaId}::uuid`;
    return true;
  });
}

/** Contribution and class-feed reference validation within the caller's discussion transaction. */
export async function readyClassMediaForDiscussion(
  sql: MediaSql,
  post: Readonly<DiscussionPost>,
  school?: Pick<ClassMediaSchoolProcessor, "check">,
): Promise<boolean> {
  if (!post.media || !school || (post.parentId ?? post.id) !== post.threadId) return false;
  const [stored] = await sql<{ payload: ClassMediaReservation }[]>`
    select payload from school.class_media_reservations where id::text = ${post.media.id} and revoked_at is null
      and class_id = ${post.classId}::uuid and org_id = ${post.orgId}::uuid and thread_id = ${post.threadId}::uuid
      and account_id = ${post.authorId}::uuid and grant_id::text = ${post.grantId}
      and payload->>'language' = ${post.language} and payload->>'kind' = ${post.media.kind} and payload->>'state' = 'ready'
    for share
  `;
  const row = stored?.payload;
  if (!row?.publication || !row.sourceSha256) return false;
  // The exact origin grant was issued to the authenticated submitter when they reserved the upload.
  const origin = { accountId: post.authorId, aal2: post.authorRole === "teacher" };
  if (!sameGrant(await resolveMediaOrigin(sql, origin, row, false), row)) return false;
  const { classId, threadId, mediaId, accountId, grantId, orgId, language, kind, sourceSha256 } = row;
  const check = { classId, threadId, mediaId, accountId, grantId, orgId, language, kind, sourceSha256, scanId: row.publication.scanId };
  const outcome = await school.check(check).catch(() => "hold");
  return outcome === "clear" && sameGrant(await resolveMediaOrigin(sql, origin, row, false), row);
}
