# Local class discussion check

The checked-in Edge entry is `backend/supabase/functions/class-discussion/index.ts`. The journey runs the same endpoint factory on a loopback HTTP server with a scanner fixture. It signs into local Supabase Auth as synthetic accounts, completes staff TOTP, and checks the persisted row and live S08/S10 grant decisions in Supabase PostgreSQL.

Use a disposable Supabase project with TOTP enrollment and verification enabled. Load base migrations 0002, 0003, 0004 and 0007, then 0048 and 0050 from S08 at `9da8c1013c56924472624c730baf1d53ef3f6421`, 0049 and 0051 from S10 at `2b90014c76dad17fa475a896204446a895cdbfc1`, and this branch’s discussion and moderation migrations. Apply the migrations in numeric order in the disposable project.

Set `SUPABASE_URL`, `SUPABASE_DB_URL`, `SUPABASE_SERVICE_ROLE_KEY` and `OKIRI_LOCAL_ANON_KEY` from this local project. Use `127.0.0.1` for both URLs. The runner creates random synthetic users and class records and removes them on completion.

```sh
cd backend/supabase/functions
deno check --frozen class-discussion/index.ts
deno test --frozen tests/class_discussion_test.ts
deno run --config=deno.json --frozen \
  --allow-net=127.0.0.1 --allow-env \
  ../../tools/class-discussion-check/journey.ts
```

When using a running disposable Supabase CLI project, the wrapper reads its local configuration and passes the credentials directly to the journey process. With `--check-entry`, it also runs the checked-in default entry in a separate loopback Deno process. The absence-of-scanner case uses that entry, and the positive case uses the same runtime with a synthetic scanner.

```sh
python3 backend/tools/class-discussion-check/run_journey.py /path/to/local/project --check-entry
```

## Authenticated client sequence

Send JSON with `Content-Type: application/json` and `Authorization: Bearer <caller session>` to `POST /functions/v1/class-discussion`. For an Edge gateway, also supply the project's public API key as `apikey`.

| Actor | Body | Result in the local journey |
| --- | --- | --- |
| A teacher at AAL2 | `{"v":1,"classId":"<A>","action":"compose","kind":"prompt","text":"Synthetic classroom prompt"}` | 201 with `post.id` |
| Same teacher | `{"v":1,"classId":"<A>","action":"submit","draftId":"<prompt>"}` | 200, published after the synthetic scan clears |
| A student | `{"v":1,"classId":"<A>","action":"compose","kind":"reply","parentId":"<prompt>","text":"Synthetic classroom reply"}` | 201 with the reply draft |
| Same student, A selected | `{"v":1,"classId":"<A>","action":"submit","draftId":"<reply>"}` | 200, published in the journey's direct setting |
| Same student, B selected | `{"v":1,"classId":"<B>","action":"submit","draftId":"<reply>"}` | 404, original draft stays bound to A |
| A student | `{"v":1,"classId":"<A>","action":"list"}` | 200 with A's language and published prompt and reply |
| B-only student or revoked A student | Same A list request | 404 |

A submission retry uses the original draft ID. The client should clear protected state whenever the active account or class changes and apply a response only when its originating account and class still match the active view. The server selects the account from the verified session and resolves current grants, class language and policy in the database. A replacement enrollment permits a fresh route and refuses replay of a draft bound to the revoked grant. The candidate ships with conservative text limits and holds submissions until an approved first-party scanner is supplied. Media, production rollout and cross-service export authorization have separate validation requirements.

## Media, moderation and export checks

Run the focused service tests from `backend/supabase/functions`.

```sh
deno test --frozen --allow-read \
  tests/class_discussion_test.ts tests/class_moderation_test.ts \
  tests/class_media_test.ts tests/class_export_test.ts
```

Provide `CLASS_MEDIA_LOCAL_STORAGE` for the optional local Storage case and grant Deno access to that environment variable, the loopback service and the synthetic files. For filesystem-backed export bytes, set `OKIRI_EXPORT_TEST_STORE` to a private disposable directory and grant Deno read and write access to it. The test uses synthetic role, scanner and export-job ports. The Storage case verifies a private playable derivative and authenticated denial of direct object access and signed-URL creation.

The progress CSV consumes S10's `readClassProgressDataset` row shape. A worker should call it with the stored job's actor, exact class, optional student and window. Persist only the snapshot returned after the provider's scoped confirmation and audit, with its original school and window. Keep discussion export metadata-only unless a separate school-record media grant is verified. The export implementation reauthorizes after enqueue and before delivery through the supplied grant and audit ports. The production worker, school moderation queue, byte delivery and export job store still require their runtime adapters.
