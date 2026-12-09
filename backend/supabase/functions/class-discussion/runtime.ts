import postgres from "npm:postgres@3.4.7";
import {
  DEFAULT_DISCUSSION_POLICY,
  type DiscussionPolicy,
  type DiscussionPost,
  type DiscussionRole,
  type DiscussionTransaction,
  handleClassDiscussion,
} from "../_shared/class_discussion.ts";
import type { ClassMediaSchoolProcessor } from "../_shared/class_media.ts";
import { type FirstPartyClassScanner, scanClassModeration } from "../_shared/class_moderation_scan.ts";
import { adminClient, callerUserId, json, requireSecret } from "../_shared/runtime.ts";

type Transaction = postgres.TransactionSql;

interface Grant {
  grant_id: string;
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
  /** Resolve the current catalogue decision for the entire class audience. */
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
    select g.grant_id, g.org_id, g.target_language, g.role, g.valid_until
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
                           'publishedAt', excluded.payload->'publishedAt',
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

function discussionTx(
  tx: Transaction,
  scope: { accountId: string; classId: string; orgId: string; grantId: string; language: string; role: DiscussionRole },
  policy: DiscussionPolicy,
  blockedAuthorIds: ReadonlySet<string>,
  options: DiscussionOptions,
): DiscussionTransaction {
  const { classId, orgId, accountId } = scope;
  const { media, scanner } = options;
  return {
    ...scope,
    policy,
    blockedAuthorIds,
    limits: {
      allowedMedia: { text: true, photo: !!(media && scanner?.checkPhoto), video: !!(media && scanner?.checkVideo && scanner.checkSpeech) },
      studentPosting: options.allowDirect ? "direct" : "approval",
    },
    async mediaAllowed(post) {
      if (!media || !post.media) return false;
      const [otherPost] = await tx`
        select id from school.discussion_posts where class_id = ${classId} and org_id = ${orgId}
          and payload->'media'->>'id' = ${post.media.id} and id <> ${post.id} limit 1
      `;
      return !otherPost && await media.approvedReference(tx, post, media.school);
    },
    itemAllowed: (post) => options.approvedItem?.(tx, post) ?? Promise.resolve(false),
    async memberRole(memberId, grantId) {
      if (memberId === accountId) return grantId === scope.grantId ? scope.role : null;
      if (!uuid(memberId)) return null;
      // Validate the student's current membership. A review cannot infer another staff member's MFA.
      return role((await grants(tx, memberId, false, classId)).find((grant) => grant.grant_id === grantId));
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
        on conflict (class_id, post_id, author_id) do update set reaction = excluded.reaction`;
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
                { accountId, classId, role: currentRole, orgId: grant.org_id, grantId: grant.grant_id, language: grant.target_language },
                { ...DEFAULT_DISCUSSION_POLICY, ...settings?.policy },
                new Set(blocks.map((block) => block.blocked_id)),
                options,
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
