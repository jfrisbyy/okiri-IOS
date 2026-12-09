#!/usr/bin/env bash
set -euo pipefail
helpers="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$helpers/../../.."
deno_bin="$(readlink -f "$(command -v "${DENO_BIN:-deno}")")"
unset SUPABASE_SECRET_KEYS SUPABASE_PUBLISHABLE_KEYS
network="okiri-classroom-signed-in-net-$$"
pg="okiri-classroom-signed-in-pg-$$"
auth="okiri-classroom-signed-in-auth-$$"
rest="okiri-classroom-signed-in-rest-$$"
proxy_pid=
storage=
run_dir="$(mktemp -d /tmp/okiri-classroom-signed-in-test.XXXXXX)"
cleanup() {
  if [ -n "$proxy_pid" ]; then kill "$proxy_pid" 2>/dev/null || true; fi
  if [ -n "$storage" ]; then docker rm -fv "$storage" >/dev/null 2>&1 || true; fi
  docker rm -fv "$rest" "$auth" "$pg" >/dev/null 2>&1 || true
  docker network rm "$network" >/dev/null 2>&1 || true
  rm -f "$run_dir/gateway_port" "$run_dir/state-before" "$run_dir/state-after"
  rmdir "$run_dir"
}
trap cleanup EXIT
jwt_secret="$(python3 -c 'import secrets; print(secrets.token_urlsafe(48))')"
db_password="$(python3 -c 'import secrets; print(secrets.token_urlsafe(16))')"
jwt() {
  python3 - "$jwt_secret" "$1" <<'PY'
import base64, hashlib, hmac, json, sys, time
def encode(data): return base64.urlsafe_b64encode(data).decode().rstrip("=")
header = encode(b'{"alg":"HS256","typ":"JWT"}')
payload = encode(json.dumps({"role": sys.argv[2], "iss": "supabase", "iat": int(time.time()), "exp": int(time.time()) + 3600}).encode())
message = f"{header}.{payload}"
signature = encode(hmac.digest(sys.argv[1].encode(), message.encode(), hashlib.sha256))
print(f"{message}.{signature}")
PY
}
docker network create "$network" >/dev/null
docker run --rm --detach --name "$pg" --network "$network" \
  -e POSTGRES_PASSWORD="$db_password" -e POSTGRES_DB=okiri \
  -p 127.0.0.1::5432 postgres:17 >/dev/null
for _ in $(seq 1 60); do
  docker exec "$pg" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sql() { docker exec -i "$pg" psql -v ON_ERROR_STOP=1 -XqAt -U postgres -d okiri "$@"; }
sql <<'SQL'
create role anon nologin;
create role authenticated nologin;
create role service_role nologin bypassrls;
create role authenticator noinherit login;
grant anon, authenticated, service_role to authenticator;
create schema auth;
grant usage on schema auth to anon, authenticated, service_role;
grant usage on schema public to anon, authenticated, service_role;
alter default privileges in schema public grant all on tables to service_role;
SQL
sql -c "alter role authenticator password '$db_password';" >/dev/null
docker run --detach --name "$auth" --network "$network" -p 127.0.0.1::9999 \
  -e GOTRUE_API_HOST=0.0.0.0 \
  -e GOTRUE_API_PORT=9999 \
  -e API_EXTERNAL_URL=http://127.0.0.1:9999 \
  -e GOTRUE_SITE_URL=http://127.0.0.1:9999 \
  -e GOTRUE_DB_DRIVER=postgres \
  -e GOTRUE_DB_NAMESPACE=auth \
  -e GOTRUE_DB_DATABASE_URL="postgres://postgres:${db_password}@${pg}:5432/okiri?search_path=auth&sslmode=disable" \
  -e GOTRUE_JWT_SECRET="$jwt_secret" \
  -e GOTRUE_JWT_EXP=3600 \
  -e GOTRUE_JWT_AUD=authenticated \
  -e GOTRUE_JWT_ADMIN_ROLES=service_role \
  -e GOTRUE_JWT_DEFAULT_GROUP_NAME=authenticated \
  -e GOTRUE_EXTERNAL_EMAIL_ENABLED=true \
  -e GOTRUE_MAILER_AUTOCONFIRM=true \
  -e GOTRUE_MFA_TOTP_ENROLL_ENABLED=true \
  -e GOTRUE_MFA_TOTP_VERIFY_ENABLED=true \
  supabase/gotrue:v2.177.0 >/dev/null
auth_port="$(docker port "$auth" 9999/tcp | cut -d: -f 2)"
pg_port="$(docker port "$pg" 5432/tcp | cut -d: -f 2)"
for _ in $(seq 1 60); do
  curl --noproxy '*' -sf "http://127.0.0.1:${auth_port}/health" >/dev/null && break
  if [ "$(docker inspect -f "{{.State.Running}}" "$auth")" != true ]; then break; fi
  sleep 1
done
curl --noproxy '*' -sf "http://127.0.0.1:${auth_port}/health" >/dev/null || {
  echo "Local GoTrue did not become ready." >&2; exit 1;
}
sql <<'SQL'
create or replace function auth.uid() returns uuid language sql stable as $$
  select (nullif(current_setting('request.jwt.claims', true), '')::jsonb->>'sub')::uuid
$$;
create or replace function auth.jwt() returns jsonb language sql stable as $$
  select nullif(current_setting('request.jwt.claims', true), '')::jsonb
$$;
grant execute on function auth.uid(), auth.jwt() to anon, authenticated, service_role;
SQL
for migration in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql; do
  sql < "backend/migrations/$migration"
done
if [[ "${CLASSROOM_SIGNED_IN_CASE:-journey}" = school-services ]]; then
  source backend/tools/school-services-check/stack.sh
  start_school_storage
  apply_school_migrations
  sql < backend/tools/school-services-check/enrollment_regression.sql
else
  sql -c "create schema school;"
  sql < backend/migrations/0049_classrooms.sql
  sql < backend/tools/pg-check/classroom_authority_fixture.sql
  sql < backend/migrations/0051_classroom_assignments_activity.sql
  exec_runner=backend/tools/classroom-check/run_signed_in_journey.ts
  runner_permissions=()
  case "${CLASSROOM_SIGNED_IN_CASE:-journey}" in
    journey) ;;
    joins)
      sql < backend/migrations/0056_classroom_join_codes.sql
      exec_runner=backend/tools/classroom-check/run_join_http.ts
      runner_permissions+=(--allow-read=backend/tools/pg-check/classroom_join_fixture.sql)
      ;;
    *) echo "Unknown disposable classroom acceptance case." >&2; exit 1 ;;
  esac
fi
docker run --detach --name "$rest" --network "$network" -p 127.0.0.1::3000 \
  -e PGRST_DB_URI="postgres://authenticator:${db_password}@${pg}:5432/okiri?sslmode=disable" \
  -e PGRST_JWT_SECRET="$jwt_secret" -e PGRST_DB_ANON_ROLE=anon -e PGRST_DB_SCHEMAS=public \
  postgrest/postgrest:v12.2.3 >/dev/null
rest_port="$(docker port "$rest" 3000/tcp | cut -d: -f 2)"
for _ in $(seq 1 45); do
  if curl --noproxy '*' -sf "http://127.0.0.1:${rest_port}/" >/dev/null; then break; fi
  sleep 1
done
curl --noproxy '*' -sf "http://127.0.0.1:${rest_port}/" >/dev/null
if [[ -n "$storage" ]]; then
  "$deno_bin" run --allow-net=127.0.0.1 --allow-write="$run_dir/gateway_port" backend/tools/school-services-check/gateway.ts \
    "$auth_port" "$rest_port" "$storage_port" "$run_dir/gateway_port" &
else
  python3 "$helpers/local_gateway.py" "$auth_port" "$rest_port" "$run_dir/gateway_port" &
fi
proxy_pid=$!
for _ in $(seq 1 15); do
  if [ -s "$run_dir/gateway_port" ]; then break; fi
  sleep 1
done
export SUPABASE_URL="http://127.0.0.1:$(cat "$run_dir/gateway_port")"
export SUPABASE_DB_URL="postgres://postgres:${db_password}@127.0.0.1:${pg_port}/okiri?sslmode=disable"
export SUPABASE_SERVICE_ROLE_KEY="$(jwt service_role)"
export SUPABASE_ANON_KEY="$(jwt anon)"
if [[ -n "$storage" ]]; then
  (
    cd backend/supabase/functions
    "$deno_bin" run --check --frozen --allow-net=127.0.0.1 --allow-env --allow-run="$deno_bin" ../../tools/school-services-check/journey.ts
  )
  # Exercise the pinned private-media entry with its scanner absent and its synthetic scanner fixture.
  OKIRI_LOCAL_ANON_KEY="$SUPABASE_ANON_KEY" CLIP_POOL_CRON_SECRET="$(python3 -c 'import secrets; print(secrets.token_hex(32))')" \
    "$deno_bin" run --config=backend/supabase/functions/deno.json --frozen --allow-env --allow-net=127.0.0.1 \
    --allow-read=backend/supabase/functions/tests/fixtures/class_media backend/tools/class-media-check/journey.ts
  export OKIRI_LOCAL_ANON_KEY="$SUPABASE_ANON_KEY"
  (
    cd backend/supabase/functions
    "$deno_bin" run --frozen --allow-env --allow-net=127.0.0.1 ../../tools/class-discussion-check/journey.ts
    "$deno_bin" run --frozen --allow-env --allow-net=127.0.0.1 \
      --allow-read=tests/fixtures/class_media ../../tools/class-moderation-check/journey.ts
    "$deno_bin" run --frozen --allow-env --allow-net=127.0.0.1 \
      --allow-read=tests/fixtures/class_media --allow-run="$deno_bin" ../../tools/class-export-check/journey.ts --media-fixture --delegated-fixture
    if [[ "${CLASSROOM_STAFF_BROWSER:-0}" == 1 ]]; then
      "$deno_bin" run --frozen --allow-env --allow-net=127.0.0.1 \
        --allow-read=../../../web/classroom-staff --allow-run=node ../../tools/classroom-social-check/staff_browser.ts
    fi
  )
  school_state > "$run_dir/state-before"
  apply_school_migrations
  school_state > "$run_dir/state-after"
  cmp "$run_dir/state-before" "$run_dir/state-after"
  echo "Populated migration replay preserved school records, audits, jobs and private object identities."
  exit 0
fi
"$deno_bin" run --check --no-lock --allow-net=127.0.0.1 \
  '--allow-env=SUPABASE_URL,SUPABASE_DB_URL,SUPABASE_SERVICE_ROLE_KEY,SUPABASE_ANON_KEY,SUPABASE_SECRET_KEYS,SUPABASE_PUBLISHABLE_KEYS,PG*' \
  --allow-run="$deno_bin" "${runner_permissions[@]}" "$exec_runner"
