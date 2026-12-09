#!/bin/bash
# Run the scope and audit contract against real roster migrations on a throwaway PostgreSQL 17.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
migrations="${ROSTER_MIGRATIONS_DIR:-$here/../../migrations}"
container="okiri-pg-school-audit-$$"

docker run -d --rm --name "$container" -e POSTGRES_PASSWORD=check postgres:17 >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  if docker exec "$container" pg_isready -h 127.0.0.1 -U postgres >/dev/null 2>&1; then break; fi
  sleep 1
done
psql_run() { docker exec -i "$container" psql -v ON_ERROR_STOP=1 -XqAt -U postgres; }
psql_run < "$here/supabase_stubs.sql"
psql_run < "$migrations/0048_school_organizations.sql"
psql_run < "$migrations/0050_school_roster.sql"
psql_run < "$here/school_audit_check.sql" | sed '/^$/d'
