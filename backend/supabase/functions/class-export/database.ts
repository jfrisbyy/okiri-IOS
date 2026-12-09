import type postgres from "npm:postgres@3.4.7";
import {
  type ClassExportAuthority,
  ClassExportError,
  type ClassExportJob,
  type ClassExportPorts,
  sameClassExportBinding,
} from "../_shared/class_export.ts";
import type { ClassroomGradebookActorDatabase } from "../_shared/classroom_gradebook.ts";
import { reserveGradebook } from "./delegated.ts";

type Sql = postgres.Sql;
type Authorization = Parameters<ClassExportPorts["authorize"]>[0];

export function exportJobs(sql: Sql, locks: Sql, actor: ClassroomGradebookActorDatabase | null): ClassExportPorts["jobs"] {
  return {
    lock: (id, run) =>
      locks.begin(async (tx) => {
        const [row] = await tx<{ acquired: boolean }[]>`
          select pg_try_advisory_xact_lock(hashtextextended('okiri.class-export:' || ${id}::text, 0)) as acquired
        `;
        if (!row.acquired) throw new ClassExportError("unavailable");
        return await run();
      }) as ReturnType<typeof run>,
    async create(job) {
      const progress = job.binding.format === "progress_csv";
      const reservation = progress ? { ...job, gradebook: null } : job;
      // Commit the winning ID first. A crash even after the actor RPC commits reuses this ID and its original expiry.
      const stored = await sql.begin(async (tx) => {
        await tx`
          insert into school.class_export_jobs (id, account_id, request_id, state, revision, expires_at, payload)
          values (${job.id}, ${job.binding.accountId}, ${job.requestId}, ${job.state}, ${job.revision},
                  ${job.expiresAt}, ${JSON.stringify(reservation)}::text::jsonb)
          on conflict (account_id, request_id) do nothing
        `;
        const [stored] = await tx<{ payload: ClassExportJob }[]>`
          select payload from school.class_export_jobs
          where account_id = ${job.binding.accountId} and request_id = ${job.requestId}
        `;
        return stored.payload;
      });
      if (!sameClassExportBinding(stored.binding, job.binding)) throw new ClassExportError("request_conflict");
      if (!progress || stored.state === "deleted" || stored.state === "expired") return stored;
      // A pre-delegation job has no signed authorization. Only new reservations are eligible.
      if (!actor || stored.gradebook === undefined) throw new ClassExportError("forbidden");
      const gradebook = await reserveGradebook(actor, stored);
      const binding = JSON.stringify(gradebook);
      const [attached] = await sql<{ payload: ClassExportJob }[]>`
        update school.class_export_jobs
        set expires_at = ${gradebook.expiresAt}, revision = revision + 1,
            payload = payload || jsonb_build_object('gradebook', ${binding}::text::jsonb,
                'expiresAt', ${gradebook.expiresAt}::text, 'revision', revision + 1)
        where id = ${stored.id} and state = 'queued' and payload->'gradebook' = 'null'::jsonb
          and expires_at > clock_timestamp() and ${gradebook.expiresAt}::timestamptz > clock_timestamp()
        returning payload
      `;
      if (attached) return attached.payload;
      const [existing] = await sql<{ payload: ClassExportJob }[]>`
        select payload from school.class_export_jobs
        where id = ${stored.id} and payload->'gradebook' = ${binding}::text::jsonb and expires_at > clock_timestamp()
      `;
      if (!existing) throw new ClassExportError("forbidden");
      return existing.payload;
    },
    async get(id) {
      const [row] = await sql<{ payload: ClassExportJob }[]>`
        select payload from school.class_export_jobs where id = ${id}
      `;
      return row?.payload ?? null;
    },
    async update(job, expectedRevision) {
      const rows = await sql`
        update school.class_export_jobs
        set state = ${job.state}, revision = ${job.revision}, payload = ${JSON.stringify(job)}::text::jsonb
        where id = ${job.id} and revision = ${expectedRevision}
          and payload->'binding' = ${JSON.stringify(job.binding)}::text::jsonb
          and payload->>'createdAt' = ${job.createdAt}
          and (${job.state} in ('deleted', 'expired') or
               payload->'gradebook' is not distinct from ${job.gradebook === undefined ? null : JSON.stringify(job.gradebook)}::text::jsonb)
          and (${job.state} <> 'ready' or expires_at > clock_timestamp())
        returning id
      `;
      return rows.length === 1;
    },
  };
}

export async function appendExportAudit(sql: Sql, event: Parameters<ClassExportPorts["audit"]>[0]) {
  await sql`
    insert into school.class_export_audit (actor_id, job_id, class_id, action, mode, scope, outcome)
    values (${event.actorId}, ${event.jobId}, ${event.classId}, ${event.action}, ${event.mode},
            ${sql.json({ ...event.scope })}, ${event.outcome})
  `;
}

interface ScopeGrant {
  school_id: string;
  target_language: string;
  grant_id: string;
  scope_revision: string;
  media_grant_id: string | null;
}

export async function authorizeExport(sql: Sql, input: Authorization): Promise<ClassExportAuthority | null> {
  const { accountId, classId, format, mode, scope, window, includeMedia, expected } = input;
  if ((mode === "teacher") !== (format === "progress_csv")) return null;
  const student = scope.kind === "student" ? scope.studentId : null;
  const incident = scope.kind === "incident" ? scope.incidentId : null;
  const expectedGrant = expected?.grantId ?? null;
  const expectedMedia = expected?.mediaGrantId ?? null;
  const at = new Date().toISOString();
  const [grant] = mode === "teacher"
    ? await sql<ScopeGrant[]>`
      select g.org_id as school_id, g.target_language, g.grant_id,
             scope.value->>'revision' as scope_revision, null::uuid as media_grant_id
      from school.roster_grants(${accountId}::uuid, true, ${at}::timestamptz) g
      cross join lateral (
        select public.resolve_classroom_progress_grant(
          ${accountId}::uuid, ${classId}::uuid, ${student}::uuid, true, true, true, ${at}::timestamptz
        ) as value
      ) scope
      where g.class_id = ${classId}::uuid and g.role in ('teacher', 'co_teacher')
        and scope.value->>'targetLanguage' = g.target_language
        and (scope.value->>'revision')::jsonb->>1 = g.grant_id::text
        and (${expectedGrant}::uuid is null or ${expectedGrant}::uuid = g.grant_id)
        and (scope.value->'studentIds') @> case when ${student}::uuid is null then '[]'::jsonb else jsonb_build_array(${student}::uuid) end
        and ${window.start}::timestamptz >= (scope.value->>'termStartsAt')::timestamptz
        and ${window.end}::timestamptz <= least(${at}::timestamptz, (scope.value->>'termEndsAt')::timestamptz)
      limit 1
    `
    : await sql<ScopeGrant[]>`
      select c.org_id as school_id, c.target_language,
             case when ${mode} = 'incident' then incident.grant_id else admin.grant_id end as grant_id,
             case when ${mode} = 'incident' then
               c.policy_revision || ':' || incident.records || ':' || incident_staff.grant_id::text
             else c.policy_revision || ':' end as scope_revision,
             case when ${includeMedia} then media.id else null end as media_grant_id
      from school.roster_record_classes(${at}::timestamptz) c
      left join lateral school.roster_record_grant(
        ${accountId}::uuid, true, ${at}::timestamptz, 'school_admin', c.class_id, c.org_id
      ) admin(grant_id) on true
      left join lateral (
        select coalesce(admin.grant_id, (
          select g.grant_id
          from school.roster_grants(${accountId}::uuid, true, ${at}::timestamptz) g
          where g.class_id = c.class_id and g.org_id = c.org_id and g.role in ('teacher', 'co_teacher')
          order by g.grant_id limit 1
        )) as grant_id
      ) incident_staff on ${mode} = 'incident'
      left join school.discussion_retention_settings retention on retention.class_id = c.class_id
      left join lateral (
        select g.id as grant_id, (
          select encode(sha256(convert_to(string_agg(p.post_id::text, ',' order by p.post_id), 'UTF8')), 'hex')
          from school.class_export_incident_posts p where p.class_id = c.class_id and p.incident_id = g.resource_id
        ) as records
        from school.class_export_extra_grants g
        where g.class_id = c.class_id and g.account_id = ${accountId} and g.kind = 'incident' and g.resource_id = ${incident}
          and g.revoked_at is null and g.valid_from <= ${at}::timestamptz and ${at}::timestamptz < g.valid_until
          and (${expectedGrant}::uuid is null or ${expectedGrant}::uuid = g.id)
        order by g.id limit 1
      ) incident on true
      left join lateral (
        select id from school.class_export_extra_grants g
        where g.class_id = c.class_id and g.account_id = ${accountId} and g.kind = 'media'
          and g.resource_id is not distinct from ${student}::uuid
          and g.revoked_at is null and g.valid_from <= ${at}::timestamptz and ${at}::timestamptz < g.valid_until
          and (${expectedMedia}::uuid is null or ${expectedMedia}::uuid = g.id)
        order by id limit 1
      ) media on true
      where c.class_id = ${classId} and c.org_id is not null
        and ${window.start}::timestamptz >= c.term_start and ${window.end}::timestamptz <= least(c.term_end, ${at}::timestamptz)
        and (
          (${mode} = 'incident' and incident.records is not null and incident_staff.grant_id is not null)
          or (${mode} = 'school_admin' and admin.grant_id is not null and
              ${at}::timestamptz < c.term_end + coalesce(retention.feed_days_after_term, 30) * interval '24 hours' and
              (${expectedGrant}::uuid is null or ${expectedGrant}::uuid = admin.grant_id))
        )
        and (not ${includeMedia} or media.id is not null)
        and (${student}::uuid is null or exists (
          select 1 from school.class_memberships m
          where m.class_id = c.class_id and m.actor_id = ${student} and m.role = 'student'
            and m.valid_from < ${window.end}::timestamptz
            and ${window.start}::timestamptz < least(m.valid_until, m.revoked_at, c.term_end)
        ))
      limit 1
    `;
  if (!grant) return null;
  return {
    accountId,
    schoolId: grant.school_id,
    classId,
    targetLanguage: grant.target_language,
    mode,
    scope,
    grantId: grant.grant_id,
    mediaGrantId: grant.media_grant_id,
    scopeRevision: grant.scope_revision,
  };
}
