# Private classroom export

The Edge entry at `backend/supabase/functions/class-export/index.ts` accepts version 1 JSON over POST. User calls use a verified Supabase bearer, a selected classroom and fresh AAL2 TOTP. The route rechecks the saved class, roster, grant and data scope at generation and download. All artifacts are private and served through the authenticated route.

## Client sequence

- Send `{"v":1,"action":"request","requestId":"<nonce>","classId":"<A>","mode":"teacher","format":"progress_csv","scope":{"kind":"class"},"window":{"start":"<ISO instant>","end":"<ISO instant>"},"includeMedia":false}`. The receipt contains the job ID, state and expiration time.
- Send `{"v":1,"action":"generate","classId":"<A>","jobId":"<id>"}` with the originating actor's authenticated session to claim generation. A successful worker response reports `ready`. An exact retry reuses the original request, class, scope and artifact.
- Send the same class and job with `status`, `download` or `delete` as the action. A download returns a CSV or ZIP stream. A fresh TOTP challenge may be required for a later delivery.
- Use `school_admin` and `discussion_zip` for a school administrator's discussion export. A student scope carries a `studentId` and excludes classmates' rows and parent identifiers. An `incident` mode export requires the separately granted incident ID and exports only its associated records.
- Set `includeMedia` only on a school administrator's discussion export. The request requires the corresponding exact media grant and an owner-approved school processor. The archive carries the approved derivatives and stable attachment IDs. All routes use authenticated reads of private Storage.

The worker entry uses the signed-in actor because S10's progress audit RPC requires the original live JWT and a fresh TOTP claim. The implementation retains no user credential. Independent background CSV generation requires a delegated S10 worker confirmation that commits the same subject audits for an immutable job scope. When such a confirmation is available, run the same queue against the delegated worker after revoking the original role and check both the job state and the absence of any Storage object.

A trusted scheduler can send `{"v":1,"action":"sweep"}` with `x-okiri-export-worker-secret` to expire and remove artifacts and snapshots. An optional job ID limits the sweep to that job. Set the scheduler's cadence and `CLASS_EXPORT_WORKER_SECRET` when deploying. Artifacts expire after 24 hours and generation has a three-attempt limit. Terminal rows preserve idempotency for live accounts. Once the account is removed, a sweep disposes of its terminal job rows after cleaning up artifacts and snapshots. The separate school export audit retains access events for one year, subject to the scheduled bounded purge. S08 owns its underlying gradebook audit.

## Verification

Use a disposable local Supabase CLI project with Auth TOTP enabled. Apply 0002, 0003, 0004, and 0007, then 0048 and 0050 from S08 `9da8c1013c56924472624c730baf1d53ef3f6421` and 0049 and 0051 from S10 `ba0c713`, in numeric order. Apply the combined S11 migration 0052.

From the repository root:

```sh
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project>
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project> --media-fixture
cd backend/supabase/functions
deno check --frozen class-export/index.ts
deno test --frozen tests/class_export_test.ts
```

Both journeys use real local Auth, PostgreSQL and private Supabase Storage. The first invokes the default export processor configuration and verifies a media request is denied. The second seeds a synthetic scan receipt and injects a fixture that clears the exact local test image. It verifies the complete authenticated bundle against the private bytes, checks revoked upload exclusion, and revokes the remaining upload and its export grant. This fixture supplies a test decision. An owner-approved production processor and its live receipt contract are still required for a deployment to enable media exports.

The CSV uses the same S10 authorization, dated snapshot and committed subject-audit RPCs as classroom progress. S10 materializes its snapshot in PostgreSQL. Export generation then reads persisted rows in pages and streams CSV or ZIP to Storage. The ZIP uses stored entries and has the standard ZIP size and entry-count bounds.
