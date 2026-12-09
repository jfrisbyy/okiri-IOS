# Local class discussion check

The checked-in Edge entry is `backend/supabase/functions/class-discussion/index.ts`. The journey runs the same endpoint factory on a loopback HTTP server with a scanner fixture. It signs into local Supabase Auth as synthetic accounts, completes staff TOTP, and checks the persisted row and live S08/S10 grant decisions in Supabase PostgreSQL.

Use a disposable Supabase project with TOTP enrollment and verification enabled. Load base migrations 0002, 0003, 0004 and 0007, then 0048 and 0050 from S08 at `9da8c1013c56924472624c730baf1d53ef3f6421` and 0049 from S10 at `21717586d4b9dab3c3b91c238e4b14707b3c839f`. Apply 0048, 0049, 0050 and this branch's 0052 in numeric order. Migration 0052 is a review candidate.

Set `SUPABASE_URL`, `SUPABASE_DB_URL`, `SUPABASE_SERVICE_ROLE_KEY` and `OKIRI_LOCAL_ANON_KEY` from this local project. Use `127.0.0.1` for both URLs. The runner creates random synthetic users and class records and removes them on completion.

```sh
cd backend/supabase/functions
deno check --frozen class-discussion/index.ts
deno test --frozen tests/class_discussion_test.ts
deno run --config=deno.json --frozen \
  --allow-net=127.0.0.1 --allow-env \
  ../../tools/class-discussion-check/journey.ts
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

A submission retry uses the original draft ID. The client should clear protected state whenever the active account or class changes and apply a response only when its originating account and class still match the active view. The server selects the account from the verified session and resolves current grants, class language and policy in the database. The candidate ships with conservative text limits and holds submissions until an approved first-party scanner is supplied. Media, production rollout and cross-service export authorization have separate validation requirements.
