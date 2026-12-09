#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../../.."
deno_bin="$(readlink -f "$(command -v "${DENO_BIN:-deno}")")"
unset SUPABASE_SECRET_KEYS SUPABASE_PUBLISHABLE_KEYS
network="okiri-live-check-net-$$"
pg="okiri-live-check-pg-$$"
auth="okiri-live-check-auth-$$"
rest="okiri-live-check-rest-$$"
scratch="$(mktemp -d)"
gateway_pid=
cleanup() {
  if [ -n "$gateway_pid" ]; then kill "$gateway_pid" 2>/dev/null || true; fi
  docker rm -fv "$rest" "$auth" "$pg" >/dev/null 2>&1 || true
  docker network rm "$network" >/dev/null 2>&1 || true
  rm -f "$scratch/gateway_port"
  rmdir "$scratch"
}
trap cleanup EXIT
secret="$(python3 -c 'import secrets; print(secrets.token_urlsafe(48))')"
password="$(python3 -c 'import secrets; print(secrets.token_urlsafe(18))')"
jwt() {
  printf '%s' "$secret" | python3 -c '
import base64, hashlib, hmac, json, sys, time
def encode(raw): return base64.urlsafe_b64encode(raw).decode().rstrip("=")
secret = sys.stdin.buffer.read()
header = encode(b"{\"alg\":\"HS256\",\"typ\":\"JWT\"}")
payload = encode(json.dumps(dict(role=sys.argv[1], iss="supabase", exp=int(time.time())+3600)).encode())
msg = f"{header}.{payload}"
print(f"{msg}.{encode(hmac.digest(secret, msg.encode(), hashlib.sha256))}")
' "$1"
}
port() { docker port "$1" "$2/tcp" | cut -d: -f 2; }
http_ready() {
  for _ in $(seq 1 60); do
    curl --noproxy '*' -fsS "$1" >/dev/null 2>&1 && return
    sleep 1
  done
  echo "A disposable live-class service failed its readiness check." >&2
  return 1
}

docker network create "$network" >/dev/null
docker run -d --name "$pg" --network "$network" -p 127.0.0.1::5432 \
  -e POSTGRES_PASSWORD="$password" -e POSTGRES_DB=okiri postgres:17 >/dev/null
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
grant usage on schema auth, public to anon, authenticated, service_role;
create function auth.uid() returns uuid language sql stable as $$
  select (nullif(current_setting('request.jwt.claims', true), '')::jsonb->>'sub')::uuid
$$;
create function auth.jwt() returns jsonb language sql stable as $$
  select nullif(current_setting('request.jwt.claims', true), '')::jsonb
$$;
grant execute on function auth.uid(), auth.jwt() to anon, authenticated, service_role;
SQL
sql -c "alter role authenticator password '$password';" >/dev/null
docker run -d --name "$auth" --network "$network" -p 127.0.0.1::9999 \
  -e GOTRUE_API_HOST=0.0.0.0 -e GOTRUE_API_PORT=9999 \
  -e API_EXTERNAL_URL=http://127.0.0.1:9999 -e GOTRUE_SITE_URL=http://127.0.0.1:9999 \
  -e GOTRUE_DB_DRIVER=postgres -e GOTRUE_DB_NAMESPACE=auth \
  -e GOTRUE_DB_DATABASE_URL="postgres://postgres:$password@$pg:5432/okiri?search_path=auth&sslmode=disable" \
  -e GOTRUE_JWT_SECRET="$secret" -e GOTRUE_JWT_EXP=3600 -e GOTRUE_JWT_AUD=authenticated \
  -e GOTRUE_JWT_ADMIN_ROLES=service_role -e GOTRUE_JWT_DEFAULT_GROUP_NAME=authenticated \
  -e GOTRUE_EXTERNAL_EMAIL_ENABLED=true -e GOTRUE_MAILER_AUTOCONFIRM=true \
  -e GOTRUE_MFA_TOTP_ENROLL_ENABLED=true -e GOTRUE_MFA_TOTP_VERIFY_ENABLED=true \
  supabase/gotrue:v2.177.0 >/dev/null
auth_port="$(port "$auth" 9999)"
http_ready "http://127.0.0.1:$auth_port/health"
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages \
  0048_school_organizations 0049_classrooms 0050_school_roster 0051_classroom_assignments_activity; do
  sql < "backend/migrations/$migration.sql"
done
shopt -s nullglob
live_migrations=(backend/migrations/006[13579]_live*.sql)
if [ "${#live_migrations[@]}" -eq 0 ]; then
  echo "No Live Class migration found; integrate the database producer first." >&2
  exit 1
fi
for migration in "${live_migrations[@]}"; do sql < "$migration"; done

docker run -d --name "$rest" --network "$network" -p 127.0.0.1::3000 \
  -e PGRST_DB_URI="postgres://authenticator:$password@$pg:5432/okiri?sslmode=disable" \
  -e PGRST_JWT_SECRET="$secret" -e PGRST_DB_ANON_ROLE=anon -e PGRST_DB_SCHEMAS=public \
  postgrest/postgrest:v12.2.3 >/dev/null
rest_port="$(port "$rest" 3000)"
http_ready "http://127.0.0.1:$rest_port/"
python3 backend/tools/classroom-check/local_gateway.py "$auth_port" "$rest_port" "$scratch/gateway_port" &
gateway_pid=$!
for _ in $(seq 1 15); do
  if [ -s "$scratch/gateway_port" ]; then break; fi
  sleep 1
done
export SUPABASE_URL="http://127.0.0.1:$(cat "$scratch/gateway_port")"
export SUPABASE_DB_URL="postgres://postgres:$password@127.0.0.1:$(port "$pg" 5432)/okiri?sslmode=disable"
export SUPABASE_SERVICE_ROLE_KEY="$(jwt service_role)"
export SUPABASE_ANON_KEY="$(jwt anon)"
allowed_run="$deno_bin"
if [ -n "${LIVE_CLASS_BROWSER_RUNNER:-}" ]; then
  LIVE_CLASS_BROWSER_RUNNER="$(readlink -f "$LIVE_CLASS_BROWSER_RUNNER")"
  test -x "$LIVE_CLASS_BROWSER_RUNNER"
  export LIVE_CLASS_BROWSER_RUNNER
  allowed_run="$allowed_run,$LIVE_CLASS_BROWSER_RUNNER"
fi
cd backend/supabase/functions
"$deno_bin" run --check --frozen --allow-net=127.0.0.1 --allow-env --allow-run="$allowed_run" \
  ../../tools/live-class-check/journey.ts
