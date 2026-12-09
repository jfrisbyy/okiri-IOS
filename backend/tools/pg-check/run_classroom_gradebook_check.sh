#!/bin/bash
# Runs the production gradebook RPCs with the local school boundary fixture.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
migrations="$(cd "$here/../../migrations" && pwd)"
image="${PG_IMAGE:-postgres:17}"
name="okiri-classroom-gradebook-$$"
authority_fixture="${OKIRI_SCHOOL_AUTHORITY_FIXTURE:-$here/classroom_authority_fixture.sql}"

docker run --rm -d --name "$name" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "$image" >/dev/null
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT
for attempt in $(seq 1 45); do
  if docker exec "$name" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done
psql_check() { docker exec -i "$name" psql -v ON_ERROR_STOP=1 -XqAt -U postgres -d okiri "$@"; }
psql_check < "$here/supabase_stubs.sql"
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages; do
  psql_check < "$migrations/$migration.sql"
done
psql_check -c 'create schema school'
psql_check < "$migrations/0049_classrooms.sql"
psql_check < "$authority_fixture"
for migration in 0051_classroom_assignments_activity 0057_classroom_gradebook_delegation; do
  psql_check < "$migrations/$migration.sql"
done
psql_check -v seed_classroom_export=1 < "$here/classroom_progress_fixture.sql"
psql_check < "$here/classroom_gradebook_check.sql"
echo "pg-check: classroom gradebook delegation passed with local authority fixture"

# Reapply the migration over already audited jobs and privacy tombstones.
psql_check < "$migrations/0057_classroom_gradebook_delegation.sql"
psql_check <<'SQL'
do $$
begin
  if (select count(*) from school.classroom_gradebook_delegations) <> 3
    or (select count(snapshot) from school.classroom_gradebook_delegations) <> 2
    or (select count(*) from school.data_access_log) <> 4
  then raise exception 'gradebook migration replay changed saved state'; end if;
end;
$$;
SQL
echo "pg-check: gradebook migration replay preserved audits, snapshots, and tombstone"

# Exercise simultaneous calls from separate worker connections with the same job.
binding="$(psql_check <<'SQL'
set role authenticated;
select set_config('request.jwt.claim.sub', '25000000-0000-4000-8000-000000000002', false) \gset
select set_config('request.jwt.claims', jsonb_build_object(
  'aal','aal2','is_anonymous',false,'amr',jsonb_build_array(jsonb_build_object(
    'method','totp','timestamp',extract(epoch from statement_timestamp() - interval '1 minute')
  ))
)::text, false) \gset
select public.authorize_classroom_gradebook(
  '26000000-0000-4000-8000-000000000004', '25000000-0000-4000-8000-00000000001b',
  '10000000-0000-4000-8000-0000000000a1', null, current_date - 7, current_date - 2
);
SQL
)"
[[ -n "$binding" ]]
run_dir="$(mktemp -d)"
trap 'docker rm -f "$name" >/dev/null 2>&1 || true; rm -rf "$run_dir"' EXIT
generate() {
  psql_check -v job_binding="$binding" <<'SQL'
set role service_role;
select public.generate_classroom_gradebook(:'job_binding');
SQL
}
generate > "$run_dir/first.json" &
first_worker=$!
generate > "$run_dir/second.json" &
second_worker=$!
wait "$first_worker"
wait "$second_worker"
[[ -s "$run_dir/first.json" && -s "$run_dir/second.json" ]]
cmp "$run_dir/first.json" "$run_dir/second.json"
[[ "$(psql_check -c 'select count(*) from school.data_access_log')" == 5 ]]
echo "pg-check: two worker connections returned the same gradebook with exactly one extra subject audit"
