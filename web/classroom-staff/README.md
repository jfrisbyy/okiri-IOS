# Classroom staff

This separate staff app serves `/classroom-staff/`. It uses school sign-in and an
enrolled authenticator, then loads current staff class grants from
`school_staff_workspace_directory`. It keeps the bearer in memory and uses the
same class service routes as the app. Configure a staff-only host or mount the
handler next to an existing site. The public marketing build has no dependency
on this app.

Run the narrow staff server with Deno and the configured Supabase project URL
and public anonymous key. Use `CLASSROOM_EDGE_URL` only when the class functions
are served at a separate gateway, such as the disposable replay.

```sh
deno run --allow-env=SUPABASE_URL,SUPABASE_ANON_KEY,CLASSROOM_EDGE_URL,CLASSROOM_STAFF_PORT,CLASSROOM_STAFF_HOST \
  --allow-read=web/classroom-staff --allow-net web/classroom-staff/server.ts
```

The checkout's signed-in replay can run the browser against local GoTrue,
PostgREST and the class handlers. Supply Playwright and Chromium if their
default discovery paths are unavailable.

```sh
CLASSROOM_SIGNED_IN_CASE=school-services CLASSROOM_STAFF_BROWSER=1 \
  CLASSROOM_STAFF_SCREENSHOT=/tmp/classroom-staff.png \
  bash backend/tools/classroom-check/run_signed_in_journey.sh
```

The replay uses synthetic school accounts and a fixture text scanner. The
media scan remains unconfigured for the held-upload browser case. Use the
school-approved scanner integration for a hosted positive media check.
