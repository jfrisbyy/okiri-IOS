# Private classroom media journey

Use a disposable local Supabase instance with Auth, Postgres, and Storage. Apply
the current S08 organization and roster migrations, the S10 classroom lifecycle
migration, then the S11 discussion, moderation, and media migrations. The runner
requires loopback URLs and creates only synthetic identities and class records.
Run cleanup-sensitive journeys serially against a given fixture database.

```sh
SUPABASE_URL="$API_URL" SUPABASE_DB_URL="$DB_URL" \
SUPABASE_SERVICE_ROLE_KEY="$SERVICE_ROLE_KEY" OKIRI_LOCAL_ANON_KEY="$ANON_KEY" \
CLIP_POOL_CRON_SECRET=synthetic-media-cleanup \
deno run --allow-env --allow-net=127.0.0.1 \
  --allow-read=backend/supabase/functions/tests/fixtures/class_media \
  backend/tools/class-media-check/journey.ts
```

`API_URL`, `DB_URL`, `SERVICE_ROLE_KEY`, and `ANON_KEY` come from
`supabase status -o env` for the disposable instance. Run from the repository
root.

The test sends HTTP requests to the media and discussion handlers with real
Supabase sessions, including TOTP-verified staff. Its school processor clears
only the bundled PNG and MP4 fixtures under the synthetic class. It checks
absent, uncertain, and failed processing, staff approval, a student reply and a
staff root photo and video, exact retries and duplicate post references, current
membership, range playback, and revoked delivery. Bytes come from the private
Storage bucket. SHA-256 of the 1,050-byte H.264 playback fixture is
`09f0e1b9194b06c8ee4770b3870659030183960b3ae32472c5cff21426714379`.

The runtime returns an opaque reference and rendering metadata. A playback or
preview request supplies the reference's class, thread, media ID, and variant
with the current bearer token. Storage object paths and signed URLs are private
to the server. The production entry point requires an explicitly approved
school-side processor to clear media.

Reservations keep their original grant and account identity so the cleanup
action can locate private objects after linked data is revoked or deleted. The
trusted scheduler action removes a bounded batch of abandoned or expired objects
and associated reservation payloads. It also covers unposted ready assets after
their reservation expires and attached assets after the class retention window.
A live moderation hold or reported-copy deadline protects the objects from the
cleanup action while authenticated delivery can remain blocked.

For recurring cleanup, activate the approved school-side scheduler against the
deployed media function with its configured scheduler secret. The authorized
request is `POST /functions/v1/class-media` with `x-okiri-cron-secret`,
`Content-Type: application/json`, and body
`{"v":1,"action":"cleanup","limit":50}`. The handler caps each batch at 50 and
makes subsequent batches safe to retry.

An authenticated author can supply `input.draftId` and `input.operationId` when
reserving. An exact retry returns the original reservation. A changed manifest
with the same operation ID returns conflict. To recover after leaving the app,
POST `{v:1,action:"mine",classId}` to class-media. It returns only the current
grant's unsubmitted records, including their draft, thread and state. A
reservation whose bytes were interrupted still needs an upload. Retry finalize
on a processed or approved reservation, then submit its original draft. Cancel
with `{v:1,action:"cancel",classId,threadId,mediaId}` while it is unsubmitted.

Class teachers and co-teachers with current MFA can POST
`{v:1,action:"queue",classId}` to the same endpoint. Each returned item includes
the kind, description, media ID, draft ID (nullable for older clients), thread
ID and `awaiting_approval` state. Both lists return a nullable `nextCursor`,
which the next request supplies as `cursor`. Approval rechecks the live school
receipt for the immutable source. The student's normal submit then enters the
discussion review policy. Queue responses and playback use private,
non-cacheable authenticated requests.
