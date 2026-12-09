import type postgres from "npm:postgres@3.4.7";
import type { FirstPartyClassScanner } from "../_shared/class_moderation_scan.ts";
import { scanClassModeration } from "../_shared/class_moderation_scan.ts";
import { isDiscussionMuted, resolveDiscussionItem } from "../class-discussion/policy.ts";

export type Tx = postgres.TransactionSql;
export type Body = Record<string, unknown>;
export class SocialError extends Error {
  constructor(public status: number, message: string) {
    super(message);
  }
}
export function deny(): never {
  throw new SocialError(404, "unavailable");
}
export function conflict(): never {
  throw new SocialError(409, "operation_conflict");
}
export function bad(): never {
  throw new SocialError(400, "invalid_request");
}
export function id(value: unknown): string {
  if (
    typeof value !== "string" ||
    !/^[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}$/i.test(value)
  ) bad();
  return value.toLowerCase();
}
export function string(value: unknown, max: number): string {
  if (
    typeof value !== "string" || !value.trim() || value.length > max ||
    value.includes("\u0000")
  ) bad();
  return value;
}
export function keys(body: Body, ...extra: string[]) {
  if (
    Object.keys(body).some((k) => !["v", "action", "classId", "grantId", ...extra].includes(k))
  ) bad();
}
export interface Scope {
  tx: Tx;
  classId: string;
  accountId: string;
  grantId: string;
  role: string;
  orgId: string;
  language: string;
  pollsAllowed: boolean;
  messagingAllowed: boolean;
  messagingEnabled: boolean;
  sharesAllowed: boolean;
  sharesMode: "off" | "staff" | "class";
  teenAllowed: boolean;
  attachments: boolean;
  writable: boolean;
  studentPosting: boolean;
  scanner?: FirstPartyClassScanner;
  safeguard?: (
    classId: string,
    text: string,
  ) => Promise<"clear" | "uncertain" | "blocked">;
}
export function teacher(s: Scope) {
  return s.role === "teacher" || s.role === "co_teacher";
}
export function staff(s: Scope) {
  return teacher(s) || s.role === "school_admin";
}

export async function writeAllowed(s: Scope) {
  if (
    !s.writable || s.role === "school_admin" ||
    (s.role === "student" &&
      await isDiscussionMuted(s.tx, s.classId, s.grantId))
  ) deny();
}
export async function authorization(
  tx: Tx,
  classId: string,
  accountId: string,
  aal2: boolean,
  grantId: string,
) {
  const rows = await tx`
    select c.id, c.organization_id, c.target_language, c.term_ends_at, grant_row.*,
      p.polls_allowed,p.messaging_allowed,p.shares_allowed,p.teen_social_allowed,p.parent_copies_allowed,p.item_attachments_allowed,
      st.messaging_enabled,st.shares_mode, ds.policy, ds_limits.limits
    from public.classrooms c
    join lateral (
      select g.role,g.age_band,g.grant_id,g.valid_until from school.roster_grants(${accountId},${aal2},clock_timestamp()) g
      where g.class_id=c.id and g.org_id=c.organization_id and g.target_language=c.target_language
        and g.policy_revision=c.policy_revision::text and g.access='current' and g.role in ('student','teacher','co_teacher')
      union all
      select 'school_admin',null,m.id,least(c.term_ends_at,m.valid_until) from school.org_memberships m
      where m.id=school.roster_record_grant(${accountId},${aal2},clock_timestamp(),'school_admin',c.id,c.organization_id)
    ) grant_row on grant_row.grant_id=${grantId}
    left join school.social_policy p on p.class_id=c.id
    left join school.social_settings st on st.class_id=c.id
    left join school.discussion_settings ds on ds.class_id=c.id
    left join school.discussion_school_policy ds_limits on ds_limits.org_id=c.organization_id
    where c.id=${classId} and c.lifecycle_state='active' and c.lifecycle_effective_at<=clock_timestamp()
      and c.term_starts_at<=clock_timestamp() and c.term_ends_at>clock_timestamp()
    and (grant_row.role<>'student' or grant_row.age_band='18_plus'
      or (grant_row.age_band='13_17' and p.teen_social_allowed))
  `;
  return rows.length === 1 ? rows[0] : null;
}
export async function recipient(s: Scope, studentId: string) {
  const rows = await s
    .tx`select g.grant_id, g.age_band, z.name as time_zone from
    school.roster_grants(${studentId},false,clock_timestamp()) g
    left join school.social_delivery_profiles p on p.grant_id=g.grant_id
    left join pg_timezone_names z on z.name=p.time_zone
    where g.class_id=${s.classId} and g.org_id=${s.orgId} and g.role='student' and g.access='current'
      and (g.age_band='18_plus' or (g.age_band='13_17' and ${s.teenAllowed}))`;
  if (rows.length !== 1) deny();
  return rows[0];
}
export async function scan(s: Scope, value: string, message: boolean) {
  const scan = await scanClassModeration(s.scanner, {
    classId: s.classId,
    text: value,
  });
  let result = scan.outcome;
  if (message && result !== "blocked") {
    const safeguarding = await s.safeguard?.(s.classId, value).catch(() => "uncertain");
    if (safeguarding === "blocked") result = "blocked";
    else if (safeguarding !== "clear") result = "uncertain";
  }
  return result === "clear" ? "published" : result === "blocked" ? "declined" : "held";
}
export async function audit(
  s: Scope,
  action: string,
  objectId: string | null = null,
) {
  await s
    .tx`insert into school.social_audit(class_id,grant_id,actor_id,action,object_id)
    values(${s.classId},${s.grantId},${s.accountId},${action},${objectId})`;
}
export async function item(s: Scope, itemId: string, revision: string) {
  return await resolveDiscussionItem(
    s.tx,
    s.classId,
    s.orgId,
    s.language,
    itemId,
    revision,
    "send",
  );
}
