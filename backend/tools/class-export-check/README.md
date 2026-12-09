# Private classroom export

The Edge entry at `backend/supabase/functions/class-export/index.ts` accepts version 1 JSON over POST. User calls use a verified Supabase bearer, a selected classroom and fresh AAL2 TOTP. The route rechecks the saved class, roster, grant and data scope at generation and download. All artifacts are private and served through the authenticated route.

## Client sequence

- Send `{"v":1,"action":"request","requestId":"<nonce>","classId":"<A>","mode":"teacher","format":"progress_csv","scope":{"kind":"class"},"window":{"start":"<ISO instant>","end":"<ISO instant>"},"includeMedia":false}`. The receipt contains the job ID, state and expiration time.
- Send `{"v":1,"action":"generate","classId":"<A>","jobId":"<id>"}` with the originating actor's authenticated session to claim generation. A successful worker response reports `ready`. An exact retry reuses the original request, class, scope and artifact.
- Send the same class and job with `status`, `download` or `delete` as the action. A download returns a CSV or ZIP stream. A fresh TOTP challenge may be required for a later delivery.
- Use `school_admin` and `discussion_zip` for a school administrator's discussion export. A student scope carries a `studentId` and excludes classmates' rows and parent identifiers. An `incident` mode export requires current school-record authority as a teacher, co-teacher or school administrator and a separately granted incident ID. It exports only records explicitly associated with that incident.
- Set `includeMedia` only on a school administrator's discussion export. The request requires the corresponding exact media grant and an owner-approved school processor. The archive carries the approved derivatives and stable attachment IDs. All routes use authenticated reads of private Storage.

An incident ZIP includes a `moderation` object for each record. It contains the hold flag, report totals and reviewed totals grouped by reason, and moderation actions with timestamps. The requested date window selects posts and replies, with moderation activity included according to the school's current retention rules. Held or removed records omit body text and attachments. The same protection applies to replies when their root is hidden. Holds preserve eligible moderation metadata after its usual retention period. Export omits reporter identities, moderation actor identities and private hold reasons. Retention expiry, removal or release of a hold can invalidate an existing download before the storage sweep.

Incident jobs created before the staff-grant binding was added require a fresh signed-in request ID.

A progress request reserves its job ID before using the actor’s signed-in client to call `authorize_classroom_gradebook`. The private job stores the returned grant, actor, class, subject IDs, dates and expiration. Concurrent requests with the same account and request ID recover that job. If the request stops between reservation and attachment, retrying the request attaches the original authorization. A worker cannot claim the pending reservation. CSV jobs created before delegation was introduced need a new signed-in request ID for delivery.

A scheduler sends `{"v":1,"action":"work","jobId":"<id>"}` with `x-okiri-export-worker-secret`. Both the scheduler and signed-in generation paths call `generate_classroom_gradebook` with the stored authorization. Its transaction commits the gradebook snapshot and one school record audit per subject. A PostgreSQL advisory lock fences concurrent workers. After a crash the next worker reuses the same snapshot, removes the prior private stage and uploads to its own attempt key. The authenticated download calls `check_classroom_gradebook_delivery` before and after opening private Storage, then streams the CSV. It issues no reusable download URL.

Gradebook authorization and artifact delivery expire at the same database timestamp, 15 minutes after initial signed-in authorization. A retry retains that timestamp. Discussion artifacts have a 24-hour lifetime. Generation allows three attempts. A scheduler sends `{"v":1,"action":"sweep"}` with the same worker secret to clean expired artifacts and snapshots. An optional job ID narrows artifact cleanup to one job. An unfiltered sweep also clears expired gradebook delegations and purges expired school export access events.

## Verification

Use the combined school-services replay for the migration order and cross-service acceptance checks. For an already migrated disposable local Supabase project with Auth TOTP enabled, the standalone export journey exercises CSVs, discussion and incident exports, moderation removal, holds, revocation and expiry. The optional worker check exercises contention, an interrupted upload and a second worker replay against real gradebook SQL and private Storage. The media fixture supplies a synthetic scanner receipt for its local PNG and uses the ordinary authenticated media route before and after moderation removal.

```sh
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project>
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project> --delegated-fixture
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project> --media-fixture
cd backend/supabase/functions
deno check --frozen class-export/index.ts
deno test --frozen tests/class_export_test.ts tests/classroom_gradebook_test.ts
```
