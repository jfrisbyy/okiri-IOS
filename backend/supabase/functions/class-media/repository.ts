import type postgres from "npm:postgres@3.4.7";
import type { ClassMediaRepository, ClassMediaReservation, ClassMediaScope, ClassMediaTransaction } from "../_shared/class_media.ts";

export type MediaSql = postgres.TransactionSql;

export async function lockMediaClass(sql: MediaSql, classId: string): Promise<void> {
  // Match the discussion lock order: class settings before any contribution or reservation.
  await sql`select id from public.classrooms where id = ${classId}::uuid for share`;
}

export class PgClassMediaRepository implements ClassMediaRepository {
  private readonly handles = new WeakMap<ClassMediaTransaction, MediaSql>();

  constructor(private readonly sql: postgres.Sql, private readonly scope?: ClassMediaScope) {}

  database(tx: ClassMediaTransaction): MediaSql {
    const sql = this.handles.get(tx);
    if (!sql) throw new Error("Missing private media transaction");
    return sql;
  }

  async insert(row: ClassMediaReservation): Promise<void | ClassMediaReservation> {
    return await this.sql.begin(async (sql) => {
      const inserted = await sql`
        insert into school.class_media_reservations (id, class_id, org_id, thread_id, account_id, grant_id, expires_at, payload)
        values (${row.mediaId}::uuid, ${row.classId}::uuid, ${row.orgId}::uuid, ${row.threadId}::uuid, ${row.accountId}::uuid,
                ${row.grantId}::uuid, ${new Date(row.expiresAt)}, ${sql.json({ ...row })})
        on conflict do nothing returning id
      `;
      if (inserted.length) return;
      if (row.operationId) {
        const [original] = await sql<{ payload: ClassMediaReservation; revoked_at: Date | null }[]>`
          select payload, revoked_at from school.class_media_reservations
          where class_id=${row.classId} and account_id=${row.accountId} and grant_id=${row.grantId}
            and payload->>'operationId'=${row.operationId} for share
        `;
        if (original) return { ...original.payload, revokedAt: original.revoked_at?.getTime() };
      }
      throw new Error("Media reservation identity conflict");
    });
  }

  async transact<T>(mediaId: string, action: (tx: ClassMediaTransaction) => Promise<T>): Promise<T> {
    return await this.sql.begin(async (sql) => {
      await sql`set local lock_timeout = '3s'`;
      const [selected] = await sql<{ class_id: string }[]>`
        select class_id from school.class_media_reservations where id = ${mediaId}::uuid
          ${this.scope ? sql`and class_id = ${this.scope.classId}::uuid and thread_id = ${this.scope.threadId}::uuid` : sql``}
      `;
      if (selected) await lockMediaClass(sql, selected.class_id);
      const [stored] = selected
        ? await sql<{ payload: ClassMediaReservation; revoked_at: Date | null }[]>`
          select payload, coalesce(revoked_at, case when school.class_media_disposal_due(id, grant_id, class_id, org_id, thread_id,
            account_id, expires_at, statement_timestamp()) then statement_timestamp() end) as revoked_at
          from school.class_media_reservations where id = ${mediaId}::uuid for update
        `
        : [];
      const row = stored ? { ...stored.payload, revokedAt: stored.revoked_at?.getTime() } : null;
      const tx: ClassMediaTransaction = {
        row,
        async save(next) {
          if (!row || next.mediaId !== row.mediaId) throw new Error("Media reservation identity changed");
          await sql`update school.class_media_reservations set payload = ${sql.json({ ...next })} where id = ${mediaId}::uuid`;
        },
        async remove() {
          await sql`delete from school.class_media_reservations where id = ${mediaId}::uuid`;
        },
        async retainObjects() {
          if (!row) return true;
          const [decision] = await sql<{ retained: boolean }[]>`select school.discussion_media_retained(
            ${row.classId}::uuid, ${row.orgId}::uuid, ${mediaId}::uuid, clock_timestamp()) as retained`;
          return decision?.retained !== false;
        },
      };
      this.handles.set(tx, sql);
      try {
        return await action(tx);
      } finally {
        this.handles.delete(tx);
      }
    }) as T;
  }

  async cleanupCandidates(now: number, limit: number): Promise<string[]> {
    const rows = await this.sql<{ id: string }[]>`
      select id from school.class_media_reservations
      where (revoked_at is not null
        or (payload->>'state' <> 'ready' and expires_at <= ${new Date(now)})
        or (payload->>'state' <> 'reserved' and payload->>'originalRemoved' is distinct from 'true')
        or school.class_media_disposal_due(id, grant_id, class_id, org_id, thread_id, account_id, expires_at, ${new Date(now)}))
        and not school.discussion_media_retained(class_id, org_id, id, ${new Date(now)})
      order by expires_at, id limit ${limit}
    `;
    return rows.map(({ id }) => id);
  }
}

/** Revoke a published or held post's exact attachment within the moderation transaction. */
export async function revokeClassMediaForPost(
  sql: MediaSql,
  { classId, orgId, postId, mediaId }: { classId: string; orgId: string; postId: string; mediaId: string },
): Promise<boolean> {
  const [post] = await sql`
    select author_id, thread_id, payload->>'grantId' as grant_id, payload->'media'->>'kind' as kind
    from school.discussion_posts where id = ${postId}::uuid and class_id = ${classId}::uuid and org_id = ${orgId}::uuid
      and payload->'media'->>'id' = ${mediaId}
  `;
  if (!post) return false;
  const rows = await sql`
    update school.class_media_reservations set revoked_at = coalesce(revoked_at, clock_timestamp())
    where id = ${mediaId}::uuid and class_id = ${classId}::uuid and org_id = ${orgId}::uuid
      and thread_id = ${post.thread_id}::uuid and account_id = ${post.author_id}::uuid and grant_id::text = ${post.grant_id}
      and payload->>'kind' = ${post.kind}
    returning id
  `;
  if (rows.length === 1) return true;
  const [remaining] = await sql`select 1 from school.class_media_reservations where id = ${mediaId}::uuid`;
  return !remaining;
}
