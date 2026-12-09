#!/usr/bin/env bash
# These are distinct pinned files with the same numeric version. Apply by
# filename in the disposable integration check; use no hosted migration ledger.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../.." && pwd)"
container="okiri-combined-school-versions-$$"
docker run -d --rm --name "$container" -e POSTGRES_HOST_AUTH_METHOD=trust \
  -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 40); do
  docker exec "$container" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sql() { docker exec -i "$container" psql -XqAt -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"; }
apply() { sql < "$root/migrations/$1.sql"; }
sql < "$here/supabase_stubs.sql"
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages \
  0048_school_organizations 0049_classrooms 0050_school_roster 0051_classroom_assignments_activity \
  0056_classroom_join_codes; do
  apply "$migration"
done
apply_pair() {
  apply 0058_classroom_join_enrollment
  apply 0059_native_classroom_directory
}
enrollment() { sql < "$root/tools/school-services-check/enrollment_regression.sql"; }
digest() {
  sql <<'SQL'
select md5(coalesce(jsonb_agg(to_jsonb(row) order by id)::text, '[]'))
from school.class_memberships row;
select md5(coalesce(jsonb_agg(to_jsonb(row) order by id)::text, '[]'))
from public.classrooms row;
SQL
}
apply_pair
enrollment
sql < "$here/native_classroom_directory_check.sql"
before="$(digest)"
apply_pair
after="$(digest)"
test "$before" = "$after"
enrollment
sql <<'SQL'
set role authenticated;
set request.jwt.claim.sub = '10000000-0000-4000-8000-000000000001';
set request.jwt.claims = '{"aal":"aal2","is_anonymous":false}';
do $$
begin
  if (select array_agg(class_name order by class_name)
      from public.school_learner_workspace_directory()) is distinct from array['Reading Circle'] then
    raise exception 'populated replay changed the active class directory';
  end if;
end $$;
SQL
echo 'Both pinned 0058 operations passed on fresh and populated replay.'
