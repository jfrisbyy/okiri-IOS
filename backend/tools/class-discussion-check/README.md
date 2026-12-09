# Local class discussion check

The checked-in Edge entry is `backend/supabase/functions/class-discussion/index.ts`. The journey runs the same endpoint factory on a loopback HTTP server with a scanner fixture. It signs into local Supabase Auth as synthetic accounts, completes staff TOTP, and checks the persisted row and live S08/S10 grant decisions in Supabase PostgreSQL.

Use a disposable Supabase project with TOTP enrollment, TOTP verification and private Storage. Apply the migrations in the order used by `backend/tools/school-services-check/stack.sh`. The discussion check also runs the signed-in asynchronous poll, visible-send and messaging journey.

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

## Feed and teacher controls

The list response includes `role`, `className`, `grantId`, the effective `policy`, published `posts`, the viewer's recent held/declined `ownPosts`, their own `blockedMemberIds` and `nextCursor`. Requests accept a current `expectedGrantId` or `grantId`. Refresh the selected class on a 409 grant replacement. Send the returned cursor to load the next page. Pages contain up to 50 entries, with pinned announcements first and descending creation time within each group. Each post has a school-provisioned display name or a class-specific pseudonym.

A teacher can use `pin` with `postId` and `pinned`, or `mute` with a verified student `memberId` and a `day`, `term` or `off` duration. The `settings` action returns the teacher's configured policy and effective limits, including when the class feed is closed. The `controls` patch accepts `slowModeSeconds`, `hideRepliesUntilResponse`, `reactionsEnabled` and `showStudentReactionCounts` alongside the existing options. Submission retries retain the original draft ID. A fresh enrollment needs a new draft. The server releases hidden prompt replies after a published response from the current student grant.

List authorized library references with `items`. Compose a share with the selected `itemId` and `itemRevision`. The server resolves the school's exact class audience, language, allowed use and current revision again on read. Use a stable `operationId` to retry a compose request after interruption. Approval is provisioned through `school.discussion_library_items`. School limits and school identities are supplied through `school.discussion_school_policy` and `school.discussion_identities`.

## Authenticated media sequence

Use the same class session and origin thread throughout. For a new root, compose with
`{"v":1,"classId":"<A>","action":"compose","kind":"post","reserveMedia":"video"}`
and retain the returned draft as the thread ID. For a reply, use the existing published root's thread ID.
At `POST /functions/v1/class-media`, reserve with the class and thread IDs and
`input` containing `kind`, `contentType`, `byteLength`, and a short `description`.
Send the bytes with the matching type to `PUT /functions/v1/class-media?classId=<A>&threadId=<thread>&mediaId=<media>`.
In approval mode, the authorized teacher approves that upload in the same class.
Use `action:"finalize"` with the original IDs. A held response leaves the attachment unavailable.

For a cleared root, submit its original discussion draft with the media ID.
For a reply, compose the original draft with `kind:"reply"`, the published `parentId` and `reserveMedia`. Bind the media reservation to this draft and submit the original draft after finalization.
After publication, the authorized viewer can use
`GET /functions/v1/class-media?classId=<A>&threadId=<thread>&mediaId=<media>&variant=playback`
with the signed-in session and optional `Range` header. The viewer receives bytes through the authenticated endpoint.
Keep all pending state bound to the original workspace and account when switching classes.

## Media, moderation and export checks

Run the focused service tests from `backend/supabase/functions`.

```sh
deno test --frozen --allow-read \
  tests/class_discussion_test.ts tests/class_moderation_test.ts \
  tests/class_media_test.ts tests/class_export_test.ts
```

Provide `CLASS_MEDIA_LOCAL_STORAGE` for the optional local Storage case and grant Deno access to that environment variable, the loopback service and the synthetic files. For filesystem-backed export bytes, set `OKIRI_EXPORT_TEST_STORE` to a private disposable directory and grant Deno read and write access to it. The test uses synthetic role, scanner and export-job ports. The Storage case verifies a private playable derivative and authenticated denial of direct object access and signed-URL creation.

The progress CSV consumes S10's `readClassProgressDataset` row shape. A worker should call it with the stored job's actor, exact class, optional student and window. Persist only the snapshot returned after the provider's scoped confirmation and audit, with its original school and window. Keep discussion export metadata-only unless a separate school-record media grant is verified. The export implementation reauthorizes after enqueue and before delivery through the supplied grant and audit ports. The signed-in moderation queue uses the persisted discussion records and role grants. Production scanner and processor configuration is supplied by the school safety owner.
