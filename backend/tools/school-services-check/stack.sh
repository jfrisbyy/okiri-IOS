# Sourced by the local signed-in classroom runner, which owns the network, Auth, PostgreSQL and PostgREST.
school_migrations=(
  0048_school_organizations 0049_classrooms 0050_school_roster 0051_classroom_assignments_activity
  0052_class_discussion 0056_classroom_join_codes 0057_classroom_gradebook_delegation 0058_classroom_join_enrollment
  0059_native_classroom_directory 0060_class_discussion_controls 0062_class_social
  0066_school_staff_workspace_directory 0068_class_media_review
)

apply_school_migrations() {
  for migration in "${school_migrations[@]}"; do
    sql < "backend/migrations/$migration.sql"
  done
}

start_school_storage() {
  storage="okiri-school-storage-$$"
  # Storage performs its own tenant migrations on the same disposable database as Auth.
  sql -c "create schema storage; create role supabase_storage_admin login createrole password '$db_password';"
  sql -c "alter schema storage owner to supabase_storage_admin; grant create on database okiri to supabase_storage_admin;"
  sql -c "grant usage on schema storage to anon, authenticated, service_role;"
  sql -c "grant anon, authenticated, service_role to supabase_storage_admin with admin option;"
  sql -c "grant usage on schema auth to supabase_storage_admin;"
  docker run --detach --name "$storage" --network "$network" -p 127.0.0.1::5000 \
    -e ANON_KEY="$(jwt anon)" -e SERVICE_KEY="$(jwt service_role)" -e PGRST_JWT_SECRET="$jwt_secret" \
    -e POSTGREST_URL="http://$rest:3000" -e DATABASE_URL="postgres://supabase_storage_admin:${db_password}@${pg}:5432/okiri" \
    -e STORAGE_BACKEND=file -e FILE_STORAGE_BACKEND_PATH=/tmp/objects -e FILE_SIZE_LIMIT=52428800 \
    -e TENANT_ID=school-replay -e REGION=local -e GLOBAL_S3_BUCKET=school-replay \
    supabase/storage-api:v1.103.0 >/dev/null
  storage_port="$(docker port "$storage" 5000/tcp | cut -d: -f 2)"
  for _ in $(seq 1 90); do
    curl --noproxy '*' -fsS "http://127.0.0.1:$storage_port/status" >/dev/null 2>&1 && return
    [ "$(docker inspect -f '{{.State.Running}}' "$storage")" = true ] || break
    sleep 1
  done
  echo "Local Storage failed its readiness check." >&2
  return 1
}

# Restrict the digest to application state. Storage may update last_accessed_at after a read.
school_state() {
  sql < backend/tools/school-services-check/state.sql
}
