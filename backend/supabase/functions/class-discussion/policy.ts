import type postgres from "npm:postgres@3.4.7";
import { type DiscussionLimits, type DiscussionPost, validDiscussionLimits } from "../_shared/class_discussion.ts";

type Tx = postgres.TransactionSql;

/** The school supplies limits and library approvals through its trusted provisioning path. */
export async function readDiscussionLimits(tx: Tx, classId: string, orgId: string, grantId: string): Promise<DiscussionLimits> {
  const [row] = await tx`
    select c.grade, g.age_band, g.role, coalesce(s.limits, '{}'::jsonb) as limits
    from public.classrooms c join school.class_memberships g on g.class_id=c.id
    left join school.discussion_school_policy s on s.org_id=c.organization_id
    where c.id=${classId} and c.organization_id=${orgId} and g.id=${grantId}
  `;
  if (!row || !validDiscussionLimits(row.limits)) throw new Error("Class discussion policy unavailable");
  const limits: DiscussionLimits = row.limits;
  if (row.role !== "student") return limits;
  if (!["13_17", "18_plus"].includes(row.age_band)) {
    return { ...limits, studentPosting: "off", reactionsEnabled: false, allowedMedia: { text: false, photo: false, video: false } };
  }
  if (row.age_band === "18_plus" && ["higher_ed", "adult_programme"].includes(row.grade)) return limits;
  return { ...limits, allowedMedia: { ...limits.allowedMedia, photo: false, video: false } };
}

export async function isDiscussionMuted(tx: Tx, classId: string, grantId: string): Promise<boolean> {
  const rows = await tx`select 1 from school.discussion_mutes where class_id=${classId} and grant_id=${grantId}
    and clock_timestamp()<expires_at`;
  return rows.length > 0;
}

/** A published, currently visible response under this enrollment unlocks the other prompt replies. */
export async function viewerMaySeeReplies(tx: Tx, classId: string, threadId: string, viewerId: string, grantId: string): Promise<boolean> {
  const [row] = await tx`select case when root.payload->>'kind'='prompt' and
    (coalesce(s.policy->>'hideRepliesUntilResponse','false')='true' or coalesce(o.limits->>'hideRepliesUntilResponse','false')='true'
      or coalesce(root.payload->>'hideRepliesUntilResponse','false')='true')
    then exists(select 1 from school.discussion_posts r where r.class_id=root.class_id and r.parent_id=root.id
      and r.author_id=${viewerId} and r.payload->>'grantId'=${grantId} and r.payload->>'state'='published') else true end as visible
    from school.discussion_posts root left join school.discussion_settings s on s.class_id=root.class_id
    left join school.discussion_school_policy o on o.org_id=root.org_id
    where root.id=${threadId} and root.class_id=${classId} and root.parent_id is null and root.payload->>'state'='published'`;
  return row?.visible === true;
}

export interface DiscussionItem {
  itemId: string;
  revision: string;
  title: string;
}
export async function resolveDiscussionItem(
  tx: Tx,
  classId: string,
  orgId: string,
  language: string,
  itemId: string,
  revision: string,
  use: "discussion" | "send",
): Promise<DiscussionItem | null> {
  const [item] = await tx<DiscussionItem[]>`select i.item_id as "itemId", i.revision, i.title from school.discussion_library_items i
    join public.classrooms c on c.id=i.class_id and c.organization_id=i.org_id and c.target_language=i.language
    where i.class_id=${classId} and i.org_id=${orgId} and i.language=${language} and i.item_id=${itemId}
      and i.revision=${revision} and ${use}=any(i.allowed_uses) and i.withdrawn_at is null for share of i`;
  return item ?? null;
}

export async function approvedDiscussionItem(tx: Tx, post: Readonly<DiscussionPost>): Promise<boolean> {
  if (!post.itemId || !post.itemRevision) return false;
  return !!await resolveDiscussionItem(tx, post.classId, post.orgId, post.language, post.itemId, post.itemRevision, "discussion");
}
