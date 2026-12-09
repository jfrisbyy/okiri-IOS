import type postgres from "npm:postgres@3.4.7";
import {
  type ClassExportBinding,
  type ClassExportDiscussionRow,
  ClassExportError,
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
import { readAuditedProgress } from "./progress.ts";
import { type DelegatedProgress, type DelegatedProgressConfirmation, readDelegatedProgress } from "./delegated.ts";

type Sql = postgres.Sql | postgres.TransactionSql;
const PAGE = 128;

interface Post {
  id: string;
  author_id: string;
  parent_id: string | null;
  created_at: Date;
  status: "live" | "held" | "removed";
  body: string | null;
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
    join school.discussion_posts root on root.id = p.thread_id and root.class_id = p.class_id
    where p.id = ${postId} and p.class_id = ${scope.classId} and p.org_id = ${scope.schoolId}
      and (${student}::uuid is null or p.author_id = ${student}::uuid)
      and p.payload->>'language' = ${scope.targetLanguage} and p.payload->>'state' = 'published'
      and root.payload->>'state' = 'published'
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

async function* liveDiscussion(sql: Sql, binding: ClassExportBinding, media?: MediaScope): AsyncGenerator<ClassExportDiscussionRow> {
  const student = binding.scope.kind === "student" ? binding.scope.studentId : null;
  const incident = binding.scope.kind === "incident" ? binding.scope.incidentId : null;
  let previous: string | null = null;
  while (true) {
    const posts: Post[] = await sql<Post[]>`
      select p.id, p.author_id, p.parent_id, p.created_at,
        case
          when p.payload->>'state' = 'rejected' then 'removed'
          when p.payload->>'state' = 'published' and root.payload->>'state' = 'published' then 'live'
          else 'held'
        end as status,
        case when p.payload->>'state' = 'published' and root.payload->>'state' = 'published' then p.payload->>'text' end as body
      from school.discussion_posts p
      join school.discussion_posts root on root.id = p.thread_id and root.class_id = p.class_id
      where p.class_id = ${binding.classId} and p.org_id = ${binding.schoolId}
        and p.payload->>'language' = ${binding.targetLanguage}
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
        ...(incident === null ? {} : { incidentId: incident }),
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
  actor: Db | null,
  now: () => Date,
  mediaScope?: MediaScope,
  delegated?: DelegatedProgress,
): ClassExportPorts["dataset"] {
  let confirmation: DelegatedProgressConfirmation | undefined;
  async function* source(tx: postgres.TransactionSql, job: ClassExportJob): AsyncGenerator<PersistedRow> {
    if (job.binding.format === "discussion_zip") {
      yield* liveDiscussion(tx, job.binding, mediaScope);
      return;
    }
    const progress = confirmation?.rows ?? (actor ? await readAuditedProgress(service, actor, job.binding, now()) : null);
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
    prepare: delegated
      ? async (job) => {
        confirmation = await readDelegatedProgress(service, delegated, job, now);
        return await snapshot(job);
      }
      : undefined,
    progress: (snapshot) => readRows<ClassExportProgressRow>(sql, snapshot),
    discussion: (snapshot) => readRows<ClassExportDiscussionRow>(sql, snapshot),
    async media(snapshot, recordId, attachmentId) {
      if (!mediaScope || snapshot.binding.mediaGrantId === null) return null;
      const approved = await approvedAttachment(sql, snapshot.binding, recordId, mediaScope.school);
      if (!approved || approved.media.mediaId !== attachmentId) return null;
      const { asset, variant } = approved;
      const bytes = await mediaScope.storage.get("class-media/" + attachmentId + "/" + variant, asset.byteLength);
      if (!bytes || bytes.byteLength !== asset.byteLength || await classMediaSha256(bytes) !== asset.sha256) return null;
      return (async function* () {
        yield bytes;
      })();
    },
    async current(snapshot) {
      if (snapshot.binding.format === "progress_csv") {
        return !delegated || !!confirmation && now().getTime() < Date.parse(confirmation.expiresAt);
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
