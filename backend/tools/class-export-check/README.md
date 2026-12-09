# Private classroom export

The Edge entry at `backend/supabase/functions/class-export/index.ts` accepts version 1 JSON over POST. User calls use a verified Supabase bearer, a selected classroom and fresh AAL2 TOTP. The route rechecks the saved class, roster, grant and data scope at generation and download. All artifacts are private and served through the authenticated route.

## Client sequence

- Send `{"v":1,"action":"request","requestId":"<nonce>","classId":"<A>","mode":"teacher","format":"progress_csv","scope":{"kind":"class"},"window":{"start":"<ISO instant>","end":"<ISO instant>"},"includeMedia":false}`. The receipt contains the job ID, state and expiration time.
- Send `{"v":1,"action":"generate","classId":"<A>","jobId":"<id>"}` with the originating actor's authenticated session to claim generation. A successful worker response reports `ready`. An exact retry reuses the original request, class, scope and artifact.
- Send the same class and job with `status`, `download` or `delete` as the action. A download returns a CSV or ZIP stream. A fresh TOTP challenge may be required for a later delivery.
- Use `school_admin` and `discussion_zip` for a school administrator's discussion export. A student scope carries a `studentId` and excludes classmates' rows and parent identifiers. An `incident` mode export requires the separately granted incident ID and exports only its associated records.
- Set `includeMedia` only on a school administrator's discussion export. The request requires the corresponding exact media grant and an owner-approved school processor. The archive carries the approved derivatives and stable attachment IDs. All routes use authenticated reads of private Storage.

The signed-in `generate` path uses the original live session and fresh TOTP to commit S10's subject audits. A scheduler can also send `{"v":1,"action":"work","jobId":"<id>"}` with the worker secret and without a user bearer token. This path only generates a teacher progress CSV. A trusted delegated audit adapter must be bound at the endpoint factory. Its `confirmAndRead` operation receives the persisted job ID and binding plus the exact subjects resolved from the current original grant. It must verify delegation for that job and commit the scoped rows with the subject audits, returning an immutable confirmation and its expiry. Repeating that job must identify the same confirmation and rows. The baseline entry returns 503 and leaves the job untouched when this adapter is unavailable.

One database claimant can generate, expire or delete a job at a time. A process loss releases its PostgreSQL advisory lock. A retry rechecks the original grant and the delegated confirmation, removes the prior private stage and recovers the same snapshot. Each attempt uploads to its own private object key. Only a committed ready job can serve its selected key after live authorization, and retries of a completed job produce no extra object. Existing ready jobs still read from their original object keys.

A trusted scheduler can send `{"v":1,"action":"sweep"}` with `x-okiri-export-worker-secret` to expire and remove artifacts and snapshots. An optional job ID limits the sweep to that job. Set the scheduler's cadence and `CLASS_EXPORT_WORKER_SECRET` when deploying. Artifacts expire after 24 hours and generation has a three-attempt limit. Terminal rows preserve idempotency for live accounts. Once the account is removed, a sweep disposes of its terminal job rows after cleaning up artifacts and snapshots. The separate school export audit retains access events for one year, subject to the scheduled bounded purge. S08 owns its underlying gradebook audit.

## Verification

Use a disposable local Supabase CLI project with Auth TOTP enabled. Apply 0002, 0003, 0004, and 0007, then 0048 and 0050 from S08 `9da8c1013c56924472624c730baf1d53ef3f6421` and 0049 and 0051 from S10 `ba0c713`, in numeric order. Apply the combined S11 migration 0052.

From the repository root:

```sh
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project>
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project> --media-fixture
python3 backend/tools/class-export-check/run_journey.py <disposable-supabase-cli-project> --delegated-fixture
cd backend/supabase/functions
deno check --frozen class-export/index.ts
deno test --frozen tests/class_export_test.ts
```

All journeys use real local Auth, PostgreSQL and private Supabase Storage. The default run verifies that an export of private media is denied without a processor. The media run injects a synthetic receipt for the exact local PNG, compares bundle bytes, and checks upload and export-grant revocation. An owner-approved production processor and its live receipt contract are required for media exports.

The delegated run uses a test-owned confirmation and subject audit stored in a disposable schema. It verifies the worker's unavailable path, wrong scope and expiry denials, one claimant, and recovery after a separate Deno worker exits immediately following the real Storage write. It compares the signed-in and delegated CSVs, including zero and ungraded results. Production delegation still requires a trusted S10 operation with the same binding and idempotence guarantees.

The CSV uses the same S10 authorization, dated snapshot and committed subject-audit RPCs as classroom progress. S10 materializes its snapshot in PostgreSQL. Export generation then reads persisted rows in pages and streams CSV or ZIP to Storage. The ZIP uses stored entries and has the standard ZIP size and entry-count bounds.

### Independent acceptance receipt

| Action and expected result | Result with disposable local services |
| --- | --- |
| Queue a Class A teacher export for one window. Start a worker without a user bearer. | With the delegated adapter absent, work returned 503, the job stayed queued, and work created no subject audit, snapshot or artifact. Signed-in generation remained available. |
| Supply no confirmation, an expired one, or one with a replaced job, actor, class, grant, subject set or window. | The worker withheld the artifact and snapshot. A simulated audit exception also produced no releasable data. |
| Race two worker calls. Exit the worker process immediately after uploading a private object, then run a fresh worker twice. | The active duplicate returned 409. The stage was private and the job was unavailable for download. Restart kept the snapshot and confirmation, removed attempt 1 and produced only attempt 2. Completion replay kept one ready object, one publication event and one fixture subject audit. |
| Download each authorized CSV. Compare a zero grade and an ungraded assignment. Revoke the original role before generation or after generation. | Signed-in and delegated CSVs matched byte for byte, with literal `0` and an empty grade cell. Revoked requests received no bytes. Expiry removed the snapshot and private object. |
| Submit a permitted reply with an overlapping retry, then change posting, lock, or membership while another submit is pending. | The signed-in discussion journey kept one published row and ID. The changed-policy submissions left their drafts and the published feed unchanged. The Class B-only learner could neither read nor compose in A. |
| Upload private media, exchange an absent, failed, stale, wrong-class or revoked scan decision, and restore a valid decision under current policy. | The signed-in media journey observed source-only quarantine and denied delivery on invalid authority. A valid synthetic receipt enabled 1,050-byte video playback with HTTP 206. Posting and lock changes kept the published text and withheld the attachment. Text-only export remained available. |

The discussion and media cases use the runners under `backend/tools/class-discussion-check` and `backend/tools/class-media-check`. Auth, TOTP, PostgreSQL, Storage and the worker exit are real local operations. The delegated subject audit and scan decisions are deterministic fixtures. Run the production-only checks against approved deployment configuration once the S10 delegated operation and school scan receipt provider are available.
