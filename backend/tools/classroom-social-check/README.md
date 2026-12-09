# Classroom social verification

The classroom feed mounts inside the selected class in `AppHomeView`.
Native social loads after the server verifies the current grant and the adult
class cohort. The existing learner directory still opens progress for its
authorized classes. Staff use MFA-backed teacher or co-teacher grants. The
staff browser entry is `/classroom-staff/`. It also uses the signed-in roster
and current server policy.

## Migration order

The candidate starts from school-services
`10a952afa645febe1a0c3537541061044e61a82d` and native reference
`76ed969b3183785b142bf8e4a137609aa10d99d3`. School's
`0058_classroom_join_enrollment.sql` keeps its version and contents.
Native's separate `0058_native_classroom_directory.sql` maps to
`0059_native_classroom_directory.sql` in this candidate with identical SQL.
Social applies `0060_class_discussion_controls.sql`,
`0062_class_social.sql`, `0066_school_staff_workspace_directory.sql` and
`0068_class_media_review.sql` after those two. The disposable runner
provisions Storage before the school migrations, then reapplies them against
populated state and compares the result. A hosted target's applied migration
ledger needs separate reconciliation before rollout.

## Rerun on the branch tip

From the repository root with Deno 2.9.6 and Docker:

```sh
CLASSROOM_SIGNED_IN_CASE=school-services bash backend/tools/classroom-check/run_signed_in_journey.sh
```

Add `CLASSROOM_STAFF_BROWSER=1` to run the staff browser against the same
disposable stack. `CLASSROOM_STAFF_SCREENSHOT` is the output PNG path.
`OKIRI_CHROMIUM` and `OKIRI_PLAYWRIGHT_PATH` select the browser binary and
Playwright package when they are outside their usual locations.
See [staff server setup](../../../web/classroom-staff/README.md).

From `backend/supabase/functions`:

```sh
deno test --frozen --allow-read \
  tests/class_discussion_test.ts tests/class_media_test.ts tests/class_moderation_test.ts \
  tests/class_export_test.ts tests/classroom_gradebook_test.ts tests/user_data_registry_test.ts
deno check --frozen class-discussion/index.ts class-media/index.ts class-moderation/index.ts \
  class-social/index.ts class-export/index.ts
```

## Feature checks

| Feature | Entry and observed local behavior | External verification |
| --- | --- | --- |
| Class entry and feed | GoTrue TOTP and `school_staff_workspace_directory` returned the current Class A teacher grant. AAL1 and the learner received no staff grants. The signed discussion journey exercised Class A pin, pagination, original wording, school display identity, replies, reaction visibility, mute, slow mode, thread locks, release after response, and access rejection after grant replacement. The Class B learner could list B and could neither read nor compose in A. | The normal native path needs a signed Xcode run from Home through the selected adult class and back to Personal. |
| Upload and playback | `class-media` reserved original drafts, retried one operation ID, recovered and cancelled pending items, held unscanned bytes, and allowed a short teacher video and student reply under a test-only processor. Classmate Range reads required their A grant and the applicable reply policy. Teacher removal and author deletion withheld bytes on the next request. Closed-class and expired grants affected the same routes. | School-approved processor receipts, real recorded input and native playback/captions need hosted and hardware checks. Missing scanner receipts leave uploads held. |
| Polls and sends | `class-social` created an independent asynchronous poll with two options. Duplicate ballots converged on one choice, another instance started empty, and results were withheld until close. The shelf omitted opted-out deliveries and withdrew shares when the approved school item revision lost eligibility. | School-provisioned library approval and instance-specific social permissions must be verified on the target. |
| School messages | Teacher initiation, student reply, disabled and foreign-class denial, quiet-hour queue, school-admin MFA, access audit, linked-parent policy, revision-bound item attachment and retention/hold ran against signed local sessions. Youth permissions used school-owned fixtures. | Verify the school relationship and quiet-hours provider and any approved family copy delivery. K–12 native social requires the Kids app. |
| Moderation and exports | Distinct reporters hid a thread, peer blocks scoped delivery, teacher removal and own deletion took effect, and retention preserved a hold before purging private variants. Signed exports rechecked scope, expiry and media rights. Audited CSV matched the dashboard including zero and missing grades. Incident ZIPs exposed counts and actions while redacting removed content and reporter identity. | Verify hosted school retention settings and the operator's production grants. |

The positive scanner receipts are synthetic. The local test uses real
PostgreSQL 17, GoTrue, PostgREST and private Storage. Nothing sends school
records to outside services during the replay.
