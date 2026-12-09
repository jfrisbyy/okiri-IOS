import postgres from "npm:postgres@3.4.7";
import {
  DEFAULT_DISCUSSION_POLICY,
  discussionContributionError,
  type DiscussionPolicy,
  type DiscussionPost,
  effectiveDiscussionPolicy,
} from "../_shared/class_discussion.ts";
import type { ClassMediaSchoolProcessor } from "../_shared/class_media.ts";
import {
  type ClassModerationCheck,
  type ClassModerationReport,
  type ClassModerationRow,
  type ClassModerationTx,
  type FirstPartyClassScanner,
  requiredClassModerationChecks,
} from "../_shared/class_moderation.ts";
import { adminClient, callerUserId, requireSecret } from "../_shared/runtime.ts";
import { approvedDiscussionItem, isDiscussionMuted, readDiscussionLimits, viewerMaySeeReplies } from "../class-discussion/policy.ts";
import { readyClassMediaForDiscussion } from "../class-media/authorization.ts";
import { revokeClassMediaForPost } from "../class-media/repository.ts";
import { createClassModerationHandler, moderationUuid } from "./handler.ts";

type Transaction = postgres.TransactionSql;

type StoredPost = DiscussionPost & {
  moderationReason?: ClassModerationRow["reason"];
  missingChecks?: ClassModerationCheck[];
  retainReportedUntil?: string;
};

interface StoredGrant {
  grant_id: string;
  org_id: string;
  target_language: string;
  role: "student" | "teacher" | "co_teacher";
  valid_until: Date;
}

interface ClassScope {
  id: string;
  organization_id: string;
  term_ends_at: Date;
  policy: DiscussionPolicy | null;
  feed_days_after_term: number | null;
  moderation_days: number | null;
}

interface PostRow {
  payload: StoredPost;
  reports: ClassModerationReport[];
  hold: ClassModerationRow["hold"];
}

export interface ClassModerationRuntime {
  databaseUrl?: string;
  scanner?: FirstPartyClassScanner;
  allowDirect?: boolean;
  /** Media stays unavailable unless an approved school-side checker verifies the stored receipt. */
  mediaSchool?: Pick<ClassMediaSchoolProcessor, "check">;
}

function hasVerifiedAssurance(req: Request, verifiedId: string): boolean {
  try {
    const payload = req.headers.get("authorization")?.trim().split(".")[1];
    if (!payload) return false;
    const base64 = payload.replaceAll("-", "+").replaceAll("_", "/");
    const claims = JSON.parse(atob(base64.padEnd(Math.ceil(base64.length / 4) * 4, "=")));
    return claims.sub === verifiedId && claims.aal === "aal2";
  } catch {
    return false;
  }
}

function retentionAuthorized(req: Request): boolean {
  const expected = Deno.env.get("CLASS_MODERATION_CRON_SECRET")?.trim();
  const supplied = req.headers.get("x-okiri-cron-secret")?.trim();
  if (!expected || !supplied) return false;
  const encoder = new TextEncoder();
  const a = encoder.encode(expected);
  const b = encoder.encode(supplied);
  let difference = a.length ^ b.length;
  for (let i = 0; i < Math.max(a.length, b.length); i++) difference |= (a[i] ?? 0) ^ (b[i] ?? 0);
  return difference === 0;
}

function scopeGrants(tx: Transaction, classId: string, accountId: string, aal2: boolean) {
  return tx<StoredGrant[]>`
    select g.grant_id, g.org_id, g.target_language, g.role, g.valid_until
    from school.roster_grants(${accountId}::uuid, ${aal2}, clock_timestamp()) g
    join public.classrooms c on c.id = g.class_id and c.organization_id = g.org_id
      and c.target_language = g.target_language and c.policy_revision::text = g.policy_revision
    where g.class_id = ${classId} and g.access = 'current' and g.role in ('student', 'teacher', 'co_teacher')
      and c.lifecycle_state = 'active' and c.lifecycle_effective_at <= clock_timestamp()
      and c.term_starts_at <= clock_timestamp() and clock_timestamp() < c.term_ends_at
  `;
}

async function lockClass(tx: Transaction, classId: string) {
  await tx`set local lock_timeout = '3s'`;
  return (await tx<{ id: string }[]>`select id from public.classrooms where id = ${classId} for no key update`).length === 1;
}

async function serializable<T>(db: postgres.Sql, run: (tx: Transaction) => Promise<T>): Promise<T> {
  for (let attempt = 0;; attempt++) {
    try {
      return await db.begin("isolation level serializable", run) as T;
    } catch (error) {
      if (attempt >= 2 || !(error instanceof postgres.PostgresError) || error.code !== "40001") throw error;
    }
  }
}

function posts(tx: Transaction, scope: ClassScope, id?: string, includeDrafts = false) {
  return tx<PostRow[]>`
    select p.payload,
      case when h.post_id is not null then jsonb_build_object('until', h.hold_until) end as hold,
      coalesce((
        select jsonb_agg(jsonb_build_object('reporterId', r.reporter_id, 'reason', r.reason,
          'createdAt', r.created_at, 'reviewedAt', r.reviewed_at) order by r.created_at, r.reporter_id)
        from school.discussion_reports r where r.class_id = p.class_id and r.post_id = p.id
      ), '[]'::jsonb) as reports
    from school.discussion_posts p
    left join school.discussion_moderation_holds h on h.class_id = p.class_id and h.post_id = p.id
    where p.class_id = ${scope.id} and p.org_id = ${scope.organization_id}
      ${includeDrafts ? tx`` : tx`and p.payload->>'state' <> 'draft'`}
      ${id ? tx`and p.id = ${id}` : tx``}
    order by p.created_at, p.id
  `;
}

function record({ payload, reports, hold }: PostRow): ClassModerationRow {
  const { id, classId, authorId, parentId, text, media, retainReportedUntil, state, moderationReason, missingChecks } = payload;
  return {
    id,
    classId,
    authorId,
    authorGrantId: payload.grantId,
    parentId,
    text,
    description: payload.description,
    media,
    state: state === "published" ? "live" : state === "rejected" ? "removed" : "held",
    reason: moderationReason ?? (state === "published" ? "cleared" : state === "rejected" ? "check_rejected" : "check_unavailable"),
    // Older held records have no scan receipt. Treat their required checks as missing until rescanned.
    missingChecks: missingChecks ?? (state === "held" ? requiredClassModerationChecks(payload) : []),
    reports,
    hold: hold ?? undefined,
    retainReportedUntil,
    // The media repository owns physical object keys and never exposes them in a discussion row.
    derivativeIds: [],
  };
}

async function saveRecord(tx: Transaction, scope: ClassScope, row: ClassModerationRow) {
  const state = row.state === "live" ? "published" : row.state === "removed" ? "rejected" : "held";
  const [updated] = await tx<{ id: string }[]>`
    update school.discussion_posts p set payload = p.payload || jsonb_build_object(
      'state', ${state}::text,
      'moderationReason', ${row.reason}::text,
      'missingChecks', ${tx.json(row.missingChecks)},
      'retainReportedUntil', ${row.retainReportedUntil ?? null}::text,
      'text', ${row.text}::text,
      'description', ${row.description ?? null}::text,
      'media', ${tx.json(row.media)},
      'publishedAt', case when ${state}::text = 'published' and p.payload->>'publishedAt' is null
        then to_jsonb(statement_timestamp()) else coalesce(p.payload->'publishedAt', 'null'::jsonb) end
    ) where p.class_id = ${scope.id} and p.org_id = ${scope.organization_id} and p.id = ${row.id}
      and p.class_id = ${row.classId} and p.author_id = ${row.authorId}
    returning p.id
  `;
  if (!updated) throw new Error("Moderation record scope changed");
  for (const report of row.reports) {
    await tx`insert into school.discussion_reports (class_id, post_id, reporter_id, reason, created_at, reviewed_at)
      values (${row.classId}, ${row.id}, ${report.reporterId}, ${report.reason}, ${report.createdAt}, ${report.reviewedAt})
      on conflict (class_id, post_id, reporter_id) do update set reviewed_at = excluded.reviewed_at
      where school.discussion_reports.reviewed_at is null and excluded.reviewed_at is not null`;
  }
}

async function moderatorTx(
  tx: Transaction,
  options: ClassModerationRuntime,
  scope: ClassScope,
  accountId: string,
  grant: StoredGrant | undefined,
): Promise<ClassModerationTx> {
  const classId = scope.id;
  const orgId = scope.organization_id;
  const role = grant?.role === "co_teacher" ? "coTeacher" : grant?.role ?? "other";
  const controls = { ...DEFAULT_DISCUSSION_POLICY, ...scope.policy };
  const effective = effectiveDiscussionPolicy(controls, grant ? await readDiscussionLimits(tx, classId, orgId, grant.grant_id) : {});
  const canRead = !!grant &&
    (!effective.closed || effective.closedRead === "members" || (effective.closedRead === "teachers" && role !== "student"));
  return {
    grant: { accountId, classId, grantId: grant?.grant_id, memberId: accountId, role, canRead, canExport: false, canRetain: !grant },
    policy: {
      termEndsAt: scope.term_ends_at.toISOString(),
      feedDaysAfterTerm: scope.feed_days_after_term ?? undefined,
      moderationDays: scope.moderation_days ?? undefined,
    },
    async get(id) {
      const [post] = await posts(tx, scope, id);
      if (!post) return null;
      if (
        role === "student" && post.payload.parentId && post.payload.authorId !== accountId && grant &&
        !await viewerMaySeeReplies(tx, classId, post.payload.threadId, accountId, grant.grant_id)
      ) return null;
      return record(post);
    },
    async list() {
      return (await posts(tx, scope, undefined, !grant)).map(record);
    },
    put: (row) => saveRecord(tx, scope, row),
    async canApprove(row) {
      if (!canRead || !grant) return false;
      const [stored] = await posts(tx, scope, row.id);
      if (!stored || stored.payload.language !== grant.target_language) return false;
      const post = stored.payload;
      // This resolves the author's role at review time. The reviewer alone authenticates and supplies MFA.
      const author = (await scopeGrants(tx, classId, post.authorId, post.authorRole === "teacher"))
        .find((candidate) => candidate.grant_id === post.grantId);
      if (!author) return false;
      let parent: DiscussionPost | null = null;
      if (post.parentId) {
        const [root] = await posts(tx, scope, post.parentId);
        if (!root || root.payload.state !== "published" || root.payload.parentId !== null || root.payload.id !== post.threadId) {
          return false;
        }
        parent = root.payload;
      }
      if (post.media && !await readyClassMediaForDiscussion(tx, post, options.mediaSchool)) return false;
      if (post.itemId && !await approvedDiscussionItem(tx, post)) return false;
      if (author.role === "student" && await isDiscussionMuted(tx, classId, author.grant_id)) return false;
      const limits = await readDiscussionLimits(tx, classId, orgId, author.grant_id);
      const error = discussionContributionError(
        { policy: controls, limits },
        post,
        author.role === "student" ? "student" : post.authorRole,
        new Date(),
        parent,
      );
      return error === null;
    },
    async mediaAvailable(row) {
      if (!row.media || !options.mediaSchool) return false;
      const [stored] = await posts(tx, scope, row.id);
      return !!stored && await readyClassMediaForDiscussion(tx, stored.payload, options.mediaSchool);
    },
    async isStudent(memberId) {
      if (!moderationUuid(memberId)) return false;
      return (await scopeGrants(tx, classId, memberId, false)).some((member) => member.role === "student");
    },
    async blocks() {
      return await tx<{ blockerId: string; blockedId: string }[]>`
        select blocker_id as "blockerId", blocked_id as "blockedId" from school.discussion_blocks
        where class_id = ${classId} ${role === "student" ? tx`and blocker_id = ${accountId}` : tx``}
      `;
    },
    async setBlock(blockerId, blockedId, blocked) {
      if (blocked) {
        await tx`insert into school.discussion_blocks (class_id, blocker_id, blocked_id)
          values (${classId}, ${blockerId}, ${blockedId}) on conflict do nothing`;
      } else {
        await tx`delete from school.discussion_blocks where class_id = ${classId} and blocker_id = ${blockerId} and blocked_id = ${blockedId}`;
      }
    },
    async audit(entry) {
      await tx`insert into school.discussion_moderation_audit (class_id, post_id, actor_id, action, reason, created_at)
        values (${classId}, ${entry.itemId}, ${entry.actorId}, ${entry.action}, ${entry.reason}, ${entry.at})`;
    },
    async pruneAudit(before, preserveItemIds) {
      await tx`delete from school.discussion_reports
        where class_id = ${classId} and created_at < ${before} and not(post_id = any(${preserveItemIds}::uuid[]))`;
      await tx`delete from school.discussion_moderation_audit
        where class_id = ${classId} and created_at < ${before} and not(post_id = any(${preserveItemIds}::uuid[]))`;
    },
    async deleteDerivatives(postId, media) {
      if (!media) return;
      if (!await revokeClassMediaForPost(tx, { classId, orgId, postId, mediaId: media.id })) {
        throw new Error("Private media cleanup scope changed");
      }
    },
  };
}

/** Authenticated moderation and operator-only retention for the same rows used by class-discussion. */
export function createModerationEndpoint(options: ClassModerationRuntime = {}) {
  let sql: postgres.Sql | undefined;
  const db = () =>
    sql ??= postgres(options.databaseUrl ?? requireSecret("SUPABASE_DB_URL"), {
      max: 3,
      prepare: false,
      connect_timeout: 5,
      idle_timeout: 20,
    });

  return (req: Request) => {
    let aal2 = false;
    return createClassModerationHandler({
      now: () => new Date(),
      scanner: options.scanner,
      retentionAuthorized,
      async userId(request) {
        if (!request.headers.has("authorization")) return null;
        const accountId = await callerUserId(request, adminClient());
        aal2 = !!accountId && hasVerifiedAssurance(request, accountId);
        return accountId;
      },
      async withClass(accountId, classId, run) {
        const worker = accountId === "retention-worker" && retentionAuthorized(req);
        if (!worker && !moderationUuid(accountId)) return null;
        return await serializable(db(), async (tx) => {
          if (!worker && (await scopeGrants(tx, classId, accountId, aal2)).length !== 1) return null;
          if (!await lockClass(tx, classId)) return null;
          let grant: StoredGrant | undefined;
          if (!worker) {
            await tx`select id from school.class_memberships where class_id = ${classId} for share`;
            const grants = await scopeGrants(tx, classId, accountId, aal2);
            if (grants.length !== 1) return null;
            [grant] = grants;
          }
          const [scope] = await tx<ClassScope[]>`
            select c.id, c.organization_id, c.term_ends_at, s.policy, r.feed_days_after_term, r.moderation_days
            from public.classrooms c
            left join school.discussion_settings s on s.class_id = c.id
            left join school.discussion_retention_settings r on r.class_id = c.id
            where c.id = ${classId}
          `;
          if (!scope || (grant && scope.organization_id !== grant.org_id)) return null;
          const result = await run(await moderatorTx(tx, options, scope, accountId, grant));
          if (grant && Date.now() >= grant.valid_until.getTime()) throw new Error("Moderation grant expired");
          return result;
        });
      },
      async purgeEmpty(classId) {
        if (!retentionAuthorized(req)) return 0;
        return await serializable(db(), async (tx) => {
          if (!await lockClass(tx, classId)) return 0;
          await tx`select school.purge_class_social(${classId}::uuid)`;
          async function prune(replies: boolean) {
            return (await tx`delete from school.discussion_posts p using public.classrooms c where p.class_id = ${classId}
              and c.id = p.class_id and c.organization_id = p.org_id
              and p.payload->>'state' = 'rejected' and p.payload->>'text' is null and p.payload->>'media' is null
              and coalesce((p.payload->>'retainReportedUntil')::timestamptz <= clock_timestamp(), true)
              and not exists(select 1 from school.discussion_moderation_holds h where h.class_id = p.class_id and h.post_id = p.id
                and (h.hold_until is null or h.hold_until > clock_timestamp()))
              ${
              replies ? tx`and p.parent_id is not null` : tx`and p.parent_id is null
                and not exists(select 1 from school.discussion_posts child where child.class_id = p.class_id and child.parent_id = p.id)`
            }
              returning p.id`).length;
          }
          return await prune(true) + await prune(false);
        });
      },
    })(req);
  };
}
