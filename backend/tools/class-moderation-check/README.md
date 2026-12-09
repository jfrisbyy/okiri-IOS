# Classroom moderation check

Run against a disposable loopback Supabase project with the school roster, classroom, discussion, private media, and moderation migrations applied. The check signs in synthetic users, verifies staff MFA, and follows the HTTP handlers through private Supabase Storage. It removes its accounts and records when it finishes. The scanner and media processing verdicts are fixtures.

Set `SUPABASE_URL`, `SUPABASE_DB_URL`, `SUPABASE_SERVICE_ROLE_KEY` and `OKIRI_LOCAL_ANON_KEY` from the local project's status. Run from `backend/supabase/functions`.

```sh
deno run --config=deno.json --frozen --allow-net=127.0.0.1 --allow-env \
  --allow-read=tests/fixtures/class_media \
  ../../tools/class-moderation-check/journey.ts
```

The scheduler check uses a random secret scoped to the fixture process.
