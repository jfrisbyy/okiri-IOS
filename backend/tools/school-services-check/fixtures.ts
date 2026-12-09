import type postgres from "npm:postgres@3.4.7";

// Only the disposable replay invokes these fixtures, with users created by its local Auth service.
export async function seed(sql: postgres.Sql, users: { teacherId: string; learnerId: string }) {
  const classA = crypto.randomUUID(), classB = crypto.randomUUID();
  const orgA = crypto.randomUUID(), orgB = crypto.randomUUID();
  const teacherGrant = crypto.randomUUID(), learnerGrantB = crypto.randomUUID();
  await sql.begin(async (tx) => {
    await tx`insert into school.orgs (id, kind) values (${orgA}, 'school'), (${orgB}, 'school')`;
    await tx`insert into public.classrooms
      (id, organization_id, name, target_language, target_level, grade, term_starts_at, term_ends_at, lifecycle_state, lifecycle_effective_at)
      select id, org, label, 'fr', 'A1', 'higher_ed', current_date - 10, current_date + 10, 'active', current_date - 10
      from (values (${classA}::uuid, ${orgA}::uuid, 'Fixture A'), (${classB}::uuid, ${orgB}::uuid, 'Fixture B')) c(id, org, label)`;
    await tx`insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from) values
      (${teacherGrant}, ${classA}, ${users.teacherId}, 'teacher', null, current_date - 10),
      (${learnerGrantB}, ${classB}, ${users.learnerId}, 'student', '18_plus', current_date - 10)`;
  });
  return { classA, classB, teacherGrant, learnerGrantB };
}

export async function enableSyntheticAge(sql: postgres.Sql, learnerId: string) {
  await sql.begin(async (tx) => {
    await tx`create table if not exists school.replay_age_input (actor_id uuid primary key, age_tier text, revision text)`;
    await tx`revoke all on school.replay_age_input from public, anon, authenticated, service_role`;
    await tx`insert into school.replay_age_input values (${learnerId}, '18_plus', 'synthetic-v1')`;
    await tx`create or replace view school.personal_age_scope as select actor_id, age_tier, revision from school.replay_age_input`;
  });
}

export async function seedGrades(sql: postgres.Sql, ids: { classA: string; learnerId: string; grantId: string }) {
  const { classA, learnerId, grantId } = ids;
  const scoredId = crypto.randomUUID(), ungradedId = crypto.randomUUID();
  await sql.begin(async (tx) => {
    for (const [id, accuracy] of [[scoredId, 0], [ungradedId, null]] as const) {
      await tx`insert into public.classroom_assignments
        (id, class_id, target_kind, target_id, subject_kind, subject_id, starts_at, due_at, expires_at, pacing, allow_late)
        values (${id}, ${classA}, 'student', ${learnerId}, 'item', 'synthetic-item', current_date - 1, current_date + 1,
          current_date + 2, 'spread', true)`;
      await tx`insert into public.classroom_activity_ledger
        (class_id, student_id, grant_id, operation_id, evidence_id, assignment_id, target_language, item_id, activity_mode,
         attempted, completed, accuracy, mastered, active_seconds, occurred_at)
        values (${classA}, ${learnerId}, ${grantId}, gen_random_uuid(), gen_random_uuid(), ${id}, 'fr', 'synthetic-item',
          'review', true, false, ${accuracy}, false, 15, statement_timestamp())`;
    }
  });
  // The rollup uses an exclusive upper bound with millisecond resolution.
  const [window] = await sql<{ from: Date; until: Date }[]>`
    select current_date::timestamptz - interval '1 day' as "from", date_trunc('milliseconds', clock_timestamp()) as until
    from pg_sleep(0.005)`;
  return { scoredId, ungradedId, from: window.from.toISOString(), until: window.until.toISOString() };
}
