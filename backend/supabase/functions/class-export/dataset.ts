import type postgres from "npm:postgres@3.4.7";
import {
  type ClassExportBinding,
  type ClassExportDiscussionRow,
  ClassExportError,
  type ClassExportIncidentModeration,
  type ClassExportJob,
  type ClassExportPorts,
  type ClassExportProgressRow,
  type ClassExportSnapshot,
} from "../_shared/class_export.ts";
import {
  type ClassMediaReservation,
  type ClassMediaSchoolProcessor,
  classMediaSha256,
  type ClassMediaStorage,
} from "../_shared/class_media.ts";
import type { Db } from "../_shared/runtime.ts";
import { canDeliverGradebook, readDelegatedProgress } from "./delegated.ts";

type Sql = postgres.Sql | postgres.TransactionSql;
const PAGE = 128;

interface Post {
  id: string;
  author_id: string;
  parent_id: string | null;
  created_at: Date;
  status: "live" | "held" | "removed";
  body: string | null;
  feed_retained: boolean;
  on_hold: boolean;
  preserve_moderation: boolean;
  moderation_cutoff: Date;
}

type PersistedRow = ClassExportProgressRow | ClassExportDiscussionRow;
type MediaScope = { school: Pick<ClassMediaSchoolProcessor, "check">; storage: ClassMediaStorage };

async function approvedAttachment(sql: Sql, scope: ClassExportBinding, postId: string, processor: MediaScope["school"]) {
  const student = scope.scope.kind === "student" ? scope.scope.studentId : null;
  const [found] = await sql<{ payload: ClassMediaReservation; grant_id: string }[]>`
    select m.payload, m.grant_id
    from school.class_media_reservations m
    join school.discussion_posts p on p.class_id = m.class_id and p.org_id = m.org_id
      and p.thread_id = m.thread_id and p.author_id = m.account_id
      and p.payload->>'grantId' = m.grant_id::text and p.payload->'media'->>'id' = m.id::text
      and p.payload->'media'->>'kind' = m.payload->>'kind'
    join school.discussion_posts root on root.id = p.thread_id and root.class_id = p.class_id and root.org_id = p.org_id
    join public.classrooms c on c.id = p.class_id and c.organization_id = p.org_id
    left join school.discussion_retention_settings retention on retention.class_id = c.id
    where p.id = ${postId} and p.class_id = ${scope.classId} and p.org_id = ${scope.schoolId}
      and (${student}::uuid is null or p.author_id = ${student}::uuid)
      and p.payload->>'language' = ${scope.targetLanguage} and p.payload->>'state' = 'published'
      and root.payload->>'state' = 'published' and root.payload->>'language' = ${scope.targetLanguage}
      and statement_timestamp() < c.term_ends_at + coalesce(retention.feed_days_after_term, 30) * interval '24 hours'
      and m.revoked_at is null and m.payload->>'state' = 'ready'
      and exists (
        select 1 from school.roster_grants(m.account_id, true, clock_timestamp()) g
        where g.grant_id = m.grant_id and g.class_id = m.class_id and g.org_id = m.org_id and g.access = 'current'
      )
  `;
  const media = found?.payload;
  if (!media?.publication?.scanId || !media.sourceSha256) return null;
  const { mediaId, accountId, classId, orgId, language, threadId, kind, sourceSha256 } = media;
  const scanId = media.publication.scanId;
  if (classId !== scope.classId || orgId !== scope.schoolId || language !== scope.targetLanguage) return null;
  const receipt = { mediaId, accountId, classId, orgId, language, threadId, kind, scanId, sourceSha256, grantId: found.grant_id };
  const scan = await processor.check(receipt)
    .catch(() => "hold");
  if (scan !== "clear") return null;
  const variant = kind === "photo" ? "display" : "playback";
  const asset = media.publication.assets[variant];
  if (!asset || !Number.isSafeInteger(asset.byteLength) || asset.byteLength <= 0 || asset.byteLength > 12 * 1_024 * 1_024) return null;
  return { media, variant, asset, scanId };
}

async function incidentModeration(sql: Sql, classId: string, post: Post): Promise<ClassExportIncidentModeration> {
  const cutoff = post.moderation_cutoff;
  const { id, on_hold: onHold, preserve_moderation: preserve } = post;
  const [{ reports, actions }] = await sql<Pick<ClassExportIncidentModeration, "reports" | "actions">[]>`
    select coalesce((
      select jsonb_agg(totals order by totals.reason) from (
        select reason, count(*) as total, count(reviewed_at) as reviewed
        from school.discussion_reports
        where class_id = ${classId} and post_id = ${id} and (${preserve} or created_at >= ${cutoff})
        group by reason
      ) totals
    ), '[]'::jsonb) as reports, coalesce((
      select jsonb_agg(jsonb_build_object('action', action, 'at', created_at) order by created_at, id)
      from school.discussion_moderation_audit
      where class_id = ${classId} and post_id = ${id} and (${preserve} or created_at >= ${cutoff})
    ), '[]'::jsonb) as actions
  `;
  return { onHold, reports, actions: actions.map(({ action, at }) => ({ action, at: new Date(at).toISOString() })) };
}

async function* liveDiscussion(sql: Sql, binding: ClassExportBinding, media?: MediaScope): AsyncGenerator<ClassExportDiscussionRow> {
  const student = binding.scope.kind === "student" ? binding.scope.studentId : null;
  const incident = binding.scope.kind === "incident" ? binding.scope.incidentId : null;
  let previous: string | null = null;
  while (true) {
    const posts: Post[] = await sql<Post[]>`
      select p.id, p.author_id, p.parent_id, p.created_at,
        case
          when not expiry.feed_retained or p.payload->>'state' = 'rejected' or root.payload->>'state' = 'rejected' then 'removed'
          when p.payload->>'state' = 'published' and root.payload->>'state' = 'published' then 'live'
          else 'held'
        end as status,
        case when expiry.feed_retained and p.payload->>'state' = 'published' and root.payload->>'state' = 'published' then p.payload->>'text' end as body,
        expiry.feed_retained, expiry.moderation_cutoff, h.post_id is not null as on_hold,
        h.post_id is not null or coalesce((p.payload->>'retainReportedUntil')::timestamptz > statement_timestamp(), false) as preserve_moderation
      from school.discussion_posts p
      join school.discussion_posts root on root.id = p.thread_id and root.class_id = p.class_id and root.org_id = p.org_id
      join public.classrooms c on c.id = p.class_id and c.organization_id = p.org_id
      left join school.discussion_retention_settings retention on retention.class_id = c.id
      left join school.discussion_moderation_holds h on h.class_id = p.class_id and h.post_id = p.id
        and (h.hold_until is null or h.hold_until > statement_timestamp()) and ${incident}::uuid is not null
      cross join lateral (
        select statement_timestamp() < c.term_ends_at + coalesce(retention.feed_days_after_term, 30) * interval '24 hours' as feed_retained,
          statement_timestamp() - coalesce(retention.moderation_days, 365) * interval '24 hours' as moderation_cutoff
      ) expiry
      where p.class_id = ${binding.classId} and p.org_id = ${binding.schoolId}
        and p.payload->>'language' = ${binding.targetLanguage} and root.payload->>'language' = ${binding.targetLanguage}
        and p.created_at >= ${binding.window.start} and p.created_at < ${binding.window.end}
        and p.payload->>'state' in ('published', 'held', 'rejected')
        and (${student}::uuid is null or p.author_id = ${student}::uuid)
        and (${incident}::uuid is null or exists (
          select 1 from school.class_export_incident_posts i
          where i.class_id = p.class_id and i.post_id = p.id and i.incident_id = ${incident}::uuid
        ))
        and (${previous}::uuid is null or p.id > ${previous}::uuid)
      order by p.id limit ${PAGE}
    `;
    for (const post of posts) {
      const moderation = incident ? await incidentModeration(sql, binding.classId, post) : undefined;
      if (!post.feed_retained && !post.preserve_moderation && !moderation?.reports.length && !moderation?.actions.length) continue;
      const attachment = post.status === "live" && media ? await approvedAttachment(sql, binding, post.id, media.school) : null;
      yield {
        id: post.id,
        authorId: post.author_id,
        schoolId: binding.schoolId,
        classId: binding.classId,
        targetLanguage: binding.targetLanguage,
        createdAt: post.created_at.toISOString(),
        kind: post.parent_id ? "reply" : "post",
        parentId: post.parent_id,
        status: post.status,
        ...(incident === null ? {} : { incidentId: incident, moderation }),
        body: post.body,
        attachments: attachment
          ? [{
            id: attachment.media.mediaId,
            status: "available",
            mediaType: attachment.asset.contentType,
            caption: attachment.media.captions.map((caption) => caption.text).join("\n") || undefined,
            description: attachment.media.description,
            sourceRevision: attachment.asset.sha256 + ":" + attachment.scanId,
          }]
          : [],
      };
    }
    if (posts.length < PAGE) return;
    previous = posts[posts.length - 1].id;
  }
}

async function* readRows<Row extends PersistedRow>(sql: Sql, snapshot: ClassExportSnapshot): AsyncGenerator<Row> {
  let previous = 0;
  while (true) {
    const rows: { row: Row; ordinal: number }[] = await sql<{ row: Row; ordinal: number }[]>`
      select r.row, r.ordinal from school.class_export_rows r
      join school.class_export_snapshots s on s.job_id = r.job_id
      where s.job_id = ${snapshot.jobId} and s.id = ${snapshot.id} and r.ordinal > ${previous}
      order by r.ordinal limit ${PAGE}
    `;
    for (const { row } of rows) yield row;
    if (rows.length < PAGE) return;
    previous = Number(rows[rows.length - 1].ordinal);
  }
}

function canonical(value: unknown): string {
  if (Array.isArray(value)) return "[" + value.map(canonical).join(",") + "]";
  if (value && typeof value === "object") {
    const entries = Object.entries(value).filter(([, field]) => field !== undefined).sort(([left], [right]) => left.localeCompare(right));
    return "{" + entries.map(([key, field]) => JSON.stringify(key) + ":" + canonical(field)).join(",") + "}";
  }
  return JSON.stringify(value);
}

export function exportDataset(
  sql: postgres.Sql,
  service: Db,
  now: () => Date,
  mediaScope?: MediaScope,
): ClassExportPorts["dataset"] {
  let confirmation: Awaited<ReturnType<typeof readDelegatedProgress>> | undefined;
  async function* source(tx: postgres.TransactionSql, job: ClassExportJob): AsyncGenerator<PersistedRow> {
    if (job.binding.format === "discussion_zip") {
      yield* liveDiscussion(tx, job.binding, mediaScope);
      return;
    }
    const progress = confirmation?.rows;
    if (!progress) throw new ClassExportError("forbidden");
    for (const row of progress) yield { row, schoolId: job.binding.schoolId, window: job.binding.window };
  }

  async function snapshot(job: ClassExportJob): Promise<ClassExportSnapshot> {
    const [existing] = await sql<{ id: string; confirmation_id: string | null }[]>`
        select id, confirmation_id from school.class_export_snapshots where job_id = ${job.id}
      `;
    if (existing) {
      const snapshot = { id: existing.id, jobId: job.id, binding: job.binding };
      if (confirmation) {
        if (existing.confirmation_id !== null && existing.confirmation_id !== confirmation.confirmationId) {
          throw new ClassExportError("forbidden");
        }
        // A signed-in attempt may have created this snapshot before a delegated retry.
        let index = 0;
        for await (const { row } of readRows<ClassExportProgressRow>(sql, snapshot)) {
          if (index >= confirmation.rows.length || canonical(row) !== canonical(confirmation.rows[index++])) {
            throw new ClassExportError("forbidden");
          }
        }
        if (index !== confirmation.rows.length) throw new ClassExportError("forbidden");
        if (existing.confirmation_id === null) {
          await sql`update school.class_export_snapshots set confirmation_id = ${confirmation.confirmationId}
              where job_id = ${job.id} and confirmation_id is null`;
        }
      }
      return snapshot;
    }
    const id = crypto.randomUUID();
    await sql.begin("isolation level repeatable read", async (tx) => {
      await tx`insert into school.class_export_snapshots (id, job_id, confirmation_id)
          values (${id}, ${job.id}, ${confirmation?.confirmationId ?? null})`;
      let ordinal = 0;
      let pending: PersistedRow[] = [];
      async function writePage() {
        await tx`
            insert into school.class_export_rows (job_id, ordinal, row)
            select ${job.id}::uuid, ${ordinal}::bigint + n, payload
            from jsonb_array_elements(${JSON.stringify(pending)}::text::jsonb) with ordinality as a(payload,n)
          `;
        ordinal += pending.length;
        pending = [];
      }
      for await (const row of source(tx, job)) {
        pending.push(row);
        if (pending.length === PAGE) await writePage();
      }
      if (pending.length) await writePage();
      if (now().getTime() >= Date.parse(job.expiresAt)) throw new ClassExportError("expired");
    });
    return { id, jobId: job.id, binding: job.binding };
  }

  return {
    snapshot,
    async prepare(job) {
      if (job.binding.format === "progress_csv") {
        confirmation = await readDelegatedProgress(service, job);
      }
      return await snapshot(job);
    },
    progress: (snapshot) => readRows<ClassExportProgressRow>(sql, snapshot),
    discussion: (snapshot) => readRows<ClassExportDiscussionRow>(sql, snapshot),
    async media(snapshot, recordId, attachmentId) {
      if (!mediaScope || snapshot.binding.mediaGrantId === null) return null;
      const approved = await approvedAttachment(sql, snapshot.binding, recordId, mediaScope.school);
      if (!approved || approved.media.mediaId !== attachmentId) return null;
      const [saved] = await sql<{ revision: string }[]>`
        select attachment.value->>'sourceRevision' as revision
        from school.class_export_rows r
        join school.class_export_snapshots s on s.job_id = r.job_id
        cross join lateral jsonb_array_elements(r.row->'attachments') as attachment(value)
        where s.job_id = ${snapshot.jobId} and s.id = ${snapshot.id}
          and r.row->>'id' = ${recordId} and attachment.value->>'id' = ${attachmentId}
      `;
      if (saved?.revision !== approved.asset.sha256 + ":" + approved.scanId) return null;
      const { asset, variant } = approved;
      const bytes = await mediaScope.storage.get("class-media/" + attachmentId + "/" + variant, asset.byteLength);
      if (!bytes || bytes.byteLength !== asset.byteLength || await classMediaSha256(bytes) !== asset.sha256) return null;
      return (async function* () {
        yield bytes;
      })();
    },
    async current(snapshot, job) {
      if (snapshot.binding.format === "progress_csv") {
        return await canDeliverGradebook(service, job);
      }
      const stored = readRows<ClassExportDiscussionRow>(sql, snapshot);
      try {
        for await (const row of liveDiscussion(sql, snapshot.binding, mediaScope)) {
          const original = await stored.next();
          if (original.done || canonical(original.value) !== canonical(row)) return false;
        }
        return (await stored.next()).done === true;
      } finally {
        await stored.return(undefined);
      }
    },
    async remove(job) {
      await sql`delete from school.class_export_snapshots where job_id = ${job.id}`;
    },
  };
}
