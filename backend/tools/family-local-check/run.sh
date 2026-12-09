#!/usr/bin/env bash
set -euo pipefail

repo=$(git rev-parse --show-toplevel)
consumer=${1:-fa490c5944e6ff08c8557364df0c9eb9d2aeb485}
scratch=$(mktemp -d)
name="okiri-family-check-${scratch##*.}"

cleanup() {
  docker rm -f "$name-auth" "$name-main" "$name-kids" >/dev/null 2>&1 || true
  docker network rm "$name" >/dev/null 2>&1 || true
  rm -rf "$scratch"
}
trap cleanup EXIT

docker network create "$name" >/dev/null
for store in main kids; do
  docker run -d --name "$name-$store" --network "$name" -p 127.0.0.1::5432 \
    -e POSTGRES_PASSWORD=disposable_family_checks postgres:17 >/dev/null
  for attempt in {1..45}; do
    docker exec "$name-$store" pg_isready -h 127.0.0.1 -U postgres -d postgres >/dev/null 2>&1 && break
    sleep 1
  done
  docker exec "$name-$store" pg_isready -h 127.0.0.1 -U postgres -d postgres >/dev/null
done

docker exec "$name-main" psql -U postgres -v ON_ERROR_STOP=1 -c 'create schema auth' >/dev/null
docker run -d --name "$name-auth" --network "$name" -p 127.0.0.1::9999 \
  -e "API_EXTERNAL_URL=http://$name-auth:9999" -e GOTRUE_SITE_URL=http://127.0.0.1 \
  -e GOTRUE_API_HOST=0.0.0.0 -e GOTRUE_API_PORT=9999 \
  -e GOTRUE_DB_DRIVER=postgres -e GOTRUE_DB_NAMESPACE=auth \
  -e "GOTRUE_DB_DATABASE_URL=postgres://postgres:disposable_family_checks@$name-main:5432/postgres?search_path=auth" \
  -e GOTRUE_JWT_SECRET=disposable-family-auth-secret-with-32-characters \
  -e GOTRUE_JWT_DEFAULT_GROUP_NAME=authenticated -e GOTRUE_JWT_AUD=authenticated \
  -e GOTRUE_EXTERNAL_EMAIL_ENABLED=true -e GOTRUE_MAILER_AUTOCONFIRM=true \
  supabase/gotrue:v2.177.0 >/dev/null

auth_origin="http://$(docker port "$name-auth" 9999/tcp)"
for attempt in {1..45}; do
  curl --fail --silent "$auth_origin/health" >/dev/null && break
  if [[ "$(docker inspect "$name-auth" --format '{{.State.Running}}')" != true ]]; then break; fi
  sleep 1
done
if ! curl --fail --silent "$auth_origin/health" >/dev/null; then
  docker logs "$name-auth"
  exit 1
fi

git -C "$repo" archive "$consumer" backend/supabase/functions/_shared |
  tar -xf - -C "$scratch"
export DENO_DIR="${DENO_DIR:-$scratch/deno}"
export LOCAL_FAMILY_AUTH="$auth_origin"
export LOCAL_FAMILY_MAIN="postgres://postgres:disposable_family_checks@$(docker port "$name-main" 5432/tcp)/postgres"
export LOCAL_FAMILY_KIDS="postgres://postgres:disposable_family_checks@$(docker port "$name-kids" 5432/tcp)/postgres"
export LOCAL_FAMILY_CONSUMER_ROOT="$scratch/backend/supabase/functions/_shared"
printf 'Family producer %s\nKids consumer %s\n' "$(git -C "$repo" rev-parse HEAD)" "$(git -C "$repo" rev-parse "$consumer")"
npx --yes --package=deno@2.9.6 deno run --check --no-config '--allow-env=LOCAL_FAMILY_*,PG*' \
  --allow-read="$LOCAL_FAMILY_CONSUMER_ROOT" --allow-net=127.0.0.1 "$repo/backend/tools/family-local-check/check.ts"
