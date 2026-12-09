import postgres from "npm:postgres@3.4.7";
import {
  DEFAULT_DISCUSSION_POLICY,
  type DiscussionLimits,
  type DiscussionPolicy,
  type DiscussionPost,
  type DiscussionRole,
  type DiscussionTransaction,
  effectiveDiscussionPolicy,
  handleClassDiscussion,
} from "../_shared/class_discussion.ts";
import {
  approvedDiscussionItem,
  type DiscussionItem,
  isDiscussionMuted,
  readDiscussionLimits,
  resolveDiscussionItem,
  viewerMaySeeReplies,
} from "./policy.ts";
import type { ClassMediaSchoolProcessor } from "../_shared/class_media.ts";
import { type FirstPartyClassScanner, scanClassModeration } from "../_shared/class_moderation_scan.ts";
import { adminClient, callerUserId, json, requireSecret } from "../_shared/runtime.ts";

type Transaction = postgres.TransactionSql;

interface Grant {
  grant_id: string;
  class_name: string;
  org_id: string;
  target_language: string;
  role: string;
  valid_until: Date;
}

type ClassMediaApproval = Pick<ClassMediaSchoolProcessor, "check">;

interface DiscussionOptions {
  scanner?: FirstPartyClassScanner;
  allowDirect?: boolean;
  media?: {
    school: ClassMediaApproval;
    approvedReference(tx: Transaction, post: Readonly<DiscussionPost>, school: ClassMediaApproval): Promise<boolean>;
  };
  /** Optional additional restrictions supplied by the school catalogue provider. */
  approvedItem?(tx: Transaction, post: Readonly<DiscussionPost>): Promise<boolean>;
}

function uuid(s: string): boolean {
  return /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/.test(s);
}

function role(grant: Grant | undefined): DiscussionRole | null {
  switch (grant?.role) {
    case "teacher":
    case "co_teacher":
      return "teacher";
    case "student":
      return "student";
    default:
      return null;
  }
}

function hasVerifiedAssurance(req: Request, verifiedId: string): boolean {
  // Use claims only after Supabase Auth has verified this same token via getUser.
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

async function grants(tx: Transaction, actorId: string, aal2: boolean, classId: string): Promise<Grant[]> {
  return await tx<Grant[]>`
    select g.grant_id, g.org_id, g.target_language, g.role, g.valid_until, c.name as class_name
    from school.roster_grants(${actorId}::uuid, ${aal2}, clock_timestamp()) g
    join public.classrooms c on c.id = g.class_id
      and c.organization_id = g.org_id
      and c.target_language = g.target_language
      and c.policy_revision::text = g.policy_revision
    where g.class_id = ${classId}::uuid and g.access = 'current'
      and c.lifecycle_state = 'active'
      and c.lifecycle_effective_at <= clock_timestamp()
      and c.term_starts_at <= clock_timestamp() and clock_timestamp() < c.term_ends_at
  `;
}

function savePost(tx: Transaction, post: DiscussionPost) {
  return tx`
    insert into school.discussion_posts (id, class_id, org_id, author_id, thread_id, parent_id, created_at, payload)
    values (${post.id}, ${post.classId}, ${post.orgId}, ${post.authorId}, ${post.threadId}, ${post.parentId},
            ${post.createdAt}, ${tx.json({ ...post })})
    on conflict (id) do update
      set payload = school.discussion_posts.payload ||
        jsonb_build_object('state', excluded.payload->'state', 'locked', excluded.payload->'locked',
                           'publishedAt', excluded.payload->'publishedAt', 'submittedAt', excluded.payload->'submittedAt', 'pinned', excluded.payload->'pinned',
                           'moderationReason', excluded.payload->'moderationReason', 'missingChecks', excluded.payload->'missingChecks',
                           'media', excluded.payload->'media')
      where school.discussion_posts.class_id = excluded.class_id
        and school.discussion_posts.org_id = excluded.org_id
        and school.discussion_posts.author_id = excluded.author_id
        and school.discussion_posts.thread_id = excluded.thread_id
        and school.discussion_posts.parent_id is not distinct from excluded.parent_id
        and (school.discussion_posts.payload->'media' is not distinct from excluded.payload->'media'
          or (school.discussion_posts.payload->>'state' = 'draft' and school.discussion_posts.payload->>'media' is null
            and school.discussion_posts.payload->>'reservedMediaKind' = excluded.payload->'media'->>'kind'))
    returning id
  `;
}

function runtimeLimits(limits: DiscussionLimits, options: DiscussionOptions): DiscussionLimits {
  return {
    ...limits,
    allowedMedia: {
      text: limits.allowedMedia?.text !== false,
      photo: limits.allowedMedia?.photo !== false,
      video: limits.allowedMedia?.video !== false,
    },
    studentPosting: limits.studentPosting === "off" || limits.studentPosting === "approval"
      ? limits.studentPosting
      : options.allowDirect === false
      ? "approval"
      : "direct",
  };
}

function discussionTx(
  tx: Transaction,
  scope: { accountId: string; classId: string; orgId: string; grantId: string; language: string; role: DiscussionRole; className: string },
  policy: DiscussionPolicy,
  blockedAuthorIds: ReadonlySet<string>,
  options: DiscussionOptions,
  limits: DiscussionLimits,
): DiscussionTransaction {
  const { classId, orgId, accountId } = scope;
  const { media } = options;
  return {
    ...scope,
    policy,
    blockedAuthorIds,
    limits,
    authorLimits: async (grantId) => runtimeLimits(await readDiscussionLimits(tx, classId, orgId, grantId), options),
    muted: (grantId) => isDiscussionMuted(tx, classId, grantId),
    maySeeReplies: (threadId) => viewerMaySeeReplies(tx, classId, threadId, accountId, scope.grantId),
    async itemTitle(post) {
      if (!post.itemRevision || !post.itemId) return null;
      return (await resolveDiscussionItem(tx, classId, orgId, scope.language, post.itemId, post.itemRevision, "discussion"))?.title ?? null;
    },
    async listItems() {
      return await tx<DiscussionItem[]>`select item_id as "itemId",revision,title from school.discussion_library_items
        where class_id=${classId} and org_id=${orgId} and language=${scope.language} and withdrawn_at is null and 'discussion'=any(allowed_uses)
        order by title,item_id limit 100`;
    },
    async setMute(memberId, duration) {
      if (!uuid(memberId)) return false;
      const members = (await grants(tx, memberId, false, classId)).filter((g) => g.role === "student");
      if (members.length !== 1) return false;
      const grantId = members[0].grant_id;
      if (duration === "off") {
        await tx`delete from school.discussion_mutes where class_id=${classId} and grant_id=${grantId}`;
        return true;
      }
      await tx`insert into school.discussion_mutes (class_id,grant_id,expires_at)
        select id,${grantId},least(term_ends_at,
          case when ${duration}='day' then clock_timestamp()+interval '1 day' else term_ends_at end)
        from public.classrooms where id=${classId}
        on conflict(grant_id) do update set expires_at=excluded.expires_at
        where school.discussion_mutes.class_id=excluded.class_id`;
      return true;
    },
    async findOperation(operationId) {
      const [row] = await tx`select payload from school.discussion_posts where class_id=${classId} and org_id=${orgId}
        and author_id=${accountId} and payload->>'grantId'=${scope.grantId} and payload->>'operationId'=${operationId}`;
      return row?.payload ?? null;
    },
    async lastSubmission(grantId) {
      const [row] = await tx`select max(coalesce(payload->>'submittedAt',payload->>'createdAt')) as last from school.discussion_posts
        where class_id=${classId} and org_id=${orgId} and payload->>'grantId'=${grantId} and payload->>'state'<>'draft'`;
      return row?.last ?? null;
    },
    async ownPosts() {
      const rows = await tx<{ payload: DiscussionPost }[]>`select p.payload from school.discussion_posts p
        where p.class_id=${classId} and p.org_id=${orgId} and p.author_id=${accountId} and p.payload->>'grantId'=${scope.grantId}
          and p.payload->>'state' in ('held','rejected') and (p.parent_id is null or exists(select 1 from school.discussion_posts root
            where root.id=p.parent_id and root.class_id=p.class_id and root.payload->>'state'='published' and not exists(
              select 1 from school.discussion_blocks b where b.class_id=p.class_id and b.blocker_id=${accountId} and b.blocked_id=root.author_id)))
        order by p.created_at desc,p.id desc limit 30`;
      return rows.map((r) => r.payload);
    },
    async presentation(post, counts) {
      const [row] = await tx`select coalesce((select display_name from school.discussion_identities
        where class_id=${classId} and actor_id=${post.authorId}), ${post.authorRole === "teacher" ? "Teacher" : "Classmate"} || ' ' ||
        upper(substr(md5(${classId}::text || ':' || ${post.authorId}::text),1,6))) as name,
        (select reaction from school.discussion_reactions where class_id=${classId} and post_id=${post.id} and author_id=${accountId}) as mine,
        case when ${counts} then (select jsonb_build_object('like',count(*) filter(where reaction='like'),'thanks',count(*) filter(where reaction='thanks'),
          'celebrate',count(*) filter(where reaction='celebrate')) from school.discussion_reactions where class_id=${classId} and post_id=${post.id})
          end as counts`;
      return { authorDisplayName: row.name, myReaction: row.mine, reactionCounts: row.counts };
    },
    async listPage(limit, cursor) {
      if (cursor && !uuid(cursor.id)) return [];
      const hide = effectiveDiscussionPolicy(policy, limits).hideRepliesUntilResponse === true;
      const rows = await tx<{ payload: DiscussionPost }[]>`select p.payload from school.discussion_posts p
        join school.discussion_posts root on root.id=p.thread_id and root.class_id=p.class_id and root.org_id=p.org_id
          and root.parent_id is null and root.payload->>'state'='published'
        where p.class_id=${classId} and p.org_id=${orgId} and p.payload->>'state'='published'
          and not exists(select 1 from school.discussion_blocks b where b.class_id=p.class_id and b.blocker_id=${accountId} and b.blocked_id in (p.author_id,root.author_id))
          and (${scope.role !== "student"} or (not ${hide} and coalesce(root.payload->>'hideRepliesUntilResponse','false')<>'true')
            or p.parent_id is null or root.payload->>'kind'<>'prompt' or exists(select 1 from school.discussion_posts own
            where own.class_id=p.class_id and own.parent_id=p.parent_id and own.author_id=${accountId} and own.payload->>'grantId'=${scope.grantId}
              and own.payload->>'state'='published'))
          ${
        cursor
          ? tx`and (coalesce(p.payload->>'pinned','false'),p.created_at,p.id)<(${
            String(cursor.pinned)
          },${cursor.createdAt}::timestamptz,${cursor.id}::uuid)`
          : tx``
      }
        order by coalesce(p.payload->>'pinned','false') desc,p.created_at desc,p.id desc limit ${limit}`;
      return rows.map((r) => r.payload);
    },
    async mediaAllowed(post) {
      if (!media || !post.media) return false;
      const [otherPost] = await tx`
        select id from school.discussion_posts where class_id = ${classId} and org_id = ${orgId}
          and payload->'media'->>'id' = ${post.media.id} and id <> ${post.id} limit 1
      `;
      return !otherPost && await media.approvedReference(tx, post, media.school);
    },
    async itemAllowed(post) {
      return await approvedDiscussionItem(tx, post) && (options.approvedItem ? await options.approvedItem(tx, post) : true);
    },
    async memberRole(memberId, grantId) {
      if (memberId === accountId) return grantId === scope.grantId ? scope.role : null;
      if (!uuid(memberId)) return null;
      // Recheck the existing author grant. Staff had to pass MFA when composing this immutable draft.
      // This lookup cannot authenticate a request or perform an action on behalf of the original author.
      return role((await grants(tx, memberId, true, classId)).find((grant) => grant.grant_id === grantId));
    },
    async getPost(postId) {
      if (!uuid(postId)) return null;
      const [post] = await tx<{ payload: DiscussionPost }[]>`
        select payload from school.discussion_posts where class_id = ${classId} and org_id = ${orgId} and id = ${postId}
      `;
      return post?.payload ?? null;
    },
    async listPosts() {
      const rows = await tx<{ payload: DiscussionPost }[]>`
        select payload from school.discussion_posts where class_id = ${classId} and org_id = ${orgId}
          and payload->>'state' in ('held', 'published')
        order by created_at desc, id desc
      `;
      return rows.map((row) => row.payload);
    },
    async savePost(post) {
      if (post.classId !== classId || post.orgId !== orgId || !(await savePost(tx, post)).length) {
        throw new Error("Discussion origin changed");
      }
    },
    async savePolicy(next) {
      await tx`
        insert into school.discussion_settings (class_id, policy) values (${classId}, ${tx.json({ ...next })})
        on conflict (class_id) do update set policy = excluded.policy
      `;
    },
    async saveReaction(reaction) {
      if (reaction.orgId !== orgId || reaction.classId !== classId || reaction.authorId !== accountId) {
        throw new Error("Reaction origin changed");
      }
      if (reaction.reaction === null) {
        await tx`delete from school.discussion_reactions where class_id = ${classId} and post_id = ${reaction.postId}
          and author_id = ${accountId}`;
        return;
      }
      await tx`insert into school.discussion_reactions (class_id, post_id, author_id, reaction)
        values (${classId}, ${reaction.postId}, ${accountId}, ${reaction.reaction})
        on conflict (class_id, post_id, author_id) do update set reaction = excluded.reaction
        where school.discussion_reactions.reaction is distinct from excluded.reaction`;
    },
  };
}

export function createDiscussionEndpoint(options: DiscussionOptions = {}) {
  let sql: postgres.Sql | undefined;

  return async (req: Request): Promise<Response> => {
    try {
      let aal2 = false;
      return await handleClassDiscussion(req, {
        async userId(request) {
          if (!request.headers.has("authorization")) return null;
          const accountId = await callerUserId(request, adminClient());
          aal2 = !!accountId && hasVerifiedAssurance(request, accountId);
          return accountId;
        },
        now: () => new Date(),
        newId: () => crypto.randomUUID(),
        scan: (post) => scanClassModeration(options.scanner, post),
        async withClass(accountId, classId, run) {
          if (!uuid(accountId) || !uuid(classId)) return null;
          sql ??= postgres(requireSecret("SUPABASE_DB_URL"), {
            max: 3,
            prepare: false,
            connect_timeout: 5,
            idle_timeout: 20,
          });
          try {
            return await sql.begin("isolation level serializable", async (tx) => {
              await tx`set local lock_timeout = '3s'`;
              // Reject ungranted selectors before acquiring any class-wide lock.
              const beforeLock = await grants(tx, accountId, aal2, classId);
              if (beforeLock.length !== 1 || !role(beforeLock[0])) return null;
              await tx`select id from public.classrooms where id = ${classId} for no key update`;
              await tx`select id from school.class_memberships where class_id = ${classId} for share`;
              const [grant] = await grants(tx, accountId, aal2, classId);
              const currentRole = role(grant);
              if (!currentRole) return null;
              const [settings] = await tx<{ policy: DiscussionPolicy }[]>`
                select policy from school.discussion_settings where class_id = ${classId}
              `;
              const blocks = await tx<{ blocked_id: string }[]>`
                select blocked_id from school.discussion_blocks where class_id = ${classId} and blocker_id = ${accountId}
              `;
              const result = await run(discussionTx(
                tx,
                {
                  accountId,
                  classId,
                  role: currentRole,
                  orgId: grant.org_id,
                  grantId: grant.grant_id,
                  language: grant.target_language,
                  className: grant.class_name,
                },
                { ...DEFAULT_DISCUSSION_POLICY, ...settings?.policy },
                new Set(blocks.map((block) => block.blocked_id)),
                options,
                runtimeLimits(await readDiscussionLimits(tx, classId, grant.org_id, grant.grant_id), options),
              ));
              if (Date.now() >= grant.valid_until.getTime()) throw new Error("Discussion grant expired");
              return result;
            }) as Awaited<ReturnType<typeof run>> | null;
          } catch {
            // Leave a transient transaction failure to the caller. The uncommitted operation rolled back.
            throw new Error("Discussion transaction unavailable");
          }
        },
      });
    } catch {
      return json({ v: 1, error: "discussion_unavailable" }, 503, { "cache-control": "no-store" });
    }
  };
}
