# School workspace authorization and record audits

## Request contract

A signed-in request to `POST /functions/v1/school-scope` supplies the desired workspace and target language. The function validates the session with Supabase Auth. It forwards that user’s JWT to PostgREST, which verifies the same credential and supplies `auth.uid()` and `auth.jwt()` to the database. JSON may specify a class, target, action and record subject. The server derives the actor, effective role, school, assurance level and grant at the time of each request.

```json
{"v":1,"action":"resolve","workspaceId":"a0000000-0000-4000-8000-00000000000a","targetLanguage":"fr"}
```

With the synthetic adult membership and active class A, the result has this shape. The dates and abbreviated revision illustrate the format.

```json
{
  "v":1,
  "actorId":"a0000000-0000-4000-8000-000000000001",
  "workspaceId":"a0000000-0000-4000-8000-00000000000a",
  "schoolId":"a0000000-0000-4000-8000-000000000000",
  "classId":"a0000000-0000-4000-8000-00000000000a",
  "grantId":"a0000000-0000-4000-8000-000000000101",
  "targetLanguage":"fr",
  "effectiveRole":"student",
  "ageTier":"18_plus",
  "validFrom":"2026-12-07T12:00:00+00:00",
  "validUntil":"2026-12-10T12:00:00+00:00",
  "revision":"857c6c…"
}
```

Use `workspaceId: "personal"` explicitly for Personal. Its role is `learner`, and its school, class, grant ID and validity dates are `null`. An independent class can also have `schoolId: null`. Validity timestamps are RFC 3339. Age tiers are `unknown`, `under_13`, `13_17` and `18_plus`. The school grant supplies the verified learner age tier. Personal age comes from a trusted, versioned account age source. If that provider has no usable answer, Personal resolves with `unknown`. An endpoint whose operation requires adulthood must pass `p_require_adult: true` in its own database call. The `requireAdult` request flag lets clients resolve an adult-only route before presenting it. Omitting the flag cannot grant access to a separate adult-only operation.

The revision includes the selected grant, validity and class policy revision. The class `grantId` identifies the exact enrollment or appointment. Queue class writes with their original grant ID and reauthorize that grant at replay so a newly issued membership cannot authorize an old write. The client captures a fresh local generation for every switch, route restore and identity change. While resolving a class route, hide protected data. Before applying a response to a view or a cache, match its actor, exact workspace and target to the active context, check the captured generation, and check the grant validity. Use the revision to invalidate data after a fresh policy or grant decision. Two visits to A with the same server revision still have different local generations. A delayed response from the first visit cannot apply after A → B → A. Treat stored state whose origin cannot be proven as ineligible for class use.

In a disposable Supabase project with the example fixtures, set `OKIRI_TEST_URL`, `OKIRI_TEST_ANON_KEY` and `OKIRI_TEST_USER_JWT` from that project and signed-in synthetic account.

```sh
curl --fail-with-body "$OKIRI_TEST_URL/functions/v1/school-scope" \
  -H "apikey: $OKIRI_TEST_ANON_KEY" \
  -H "Authorization: Bearer $OKIRI_TEST_USER_JWT" \
  -H "Content-Type: application/json" \
  --data '{"v":1,"action":"resolve","workspaceId":"a0000000-0000-4000-8000-00000000000a","targetLanguage":"fr"}'
```

Keep class replay bound to the operation’s captured `grantId`, role, actor, workspace and target. A new role or enrollment can authorize a fresh route, while a queued action using the old grant still fails `school_class_grant`. The first client context requires fresh resolution on restore and has no offline lease. Pass any future approved lease to the client separately from an ordinary server scope expiry.

The iOS selector can use `WorkspaceScopeClient.resolve(_:)` with the origin from the active ticket created by `WorkspaceContext.begin(_:requiring:grantID:)`. Apply the response through `WorkspaceContext.resolve(_:for:now:)` on that same ticket. A protected learner route can bind to `.student` and its original grant ID. The client rejects a different actor, class, target, role or bound grant and requires a fresh resolution after relaunch or sign-out. An open Personal response is fresh for five minutes in memory. This is a refresh limit, and grants no offline restore authority.

## Role and action matrix

| Effective authority | Resolve class workspace | Individual record read | Individual gradebook export |
| --- | --- | --- | --- |
| Learner in Personal | Personal only | Personal service | Personal service |
| Current student | Exact enrolled class | Own class record with `self_progress` | Denied |
| Teacher or co-teacher at AAL2 | Exact current class | Exact class during the permitted roster window with `instruction` | Same scope with fresh TOTP and `gradebook` |
| Substitute at AAL2 | Exact temporary class | Denied | Denied |
| School admin at AAL2 | Separate organization surface | Exact school and class with `educational_review` | Separate school export surface |
| District admin at AAL2 | Separate organization surface | Aggregate authority in roster contract | Separate district export surface |
| Support at AAL2 | Separate support surface | Exact time-limited break-glass grant with `support_case` | Separate school-request workflow |
| Parent or Kids user | Separate family or Kids backend | Separate consent and age policy | Separate family or Kids backend |

School and district exports, family access, aggregate readers, class management, assignment and messaging endpoints need their own resource checks. Scope resolution supplies context for those handlers. For an individual record, use `action: "read"` or `action: "export"` with `workspaceId`, `targetLanguage`, `subjectId` and the fixed `reason` from the matrix. For example, a teacher’s class-A export request is:

```json
{"v":1,"action":"export","workspaceId":"a0000000-0000-4000-8000-00000000000a","targetLanguage":"fr","subjectId":"a0000000-0000-4000-8000-000000000001","reason":"gradebook"}
```

The RPC returns the action, workspace, class, school, target, subject, effective role and `summaries`. Keep the export within that exact subject and class. A CSV formatter can use the committed result. An asynchronous download must authorize and audit again at disclosure using the recipient’s verified session. A recently verified TOTP step in signed JWT authentication-method details is required within five minutes of an export. A JWT refresh cannot supply that evidence. Support workflows keep case details in their existing case system. The log records the fixed reason code `support_case`.

## Failure and audit behavior

| HTTP status | Error | Handling |
| --- | --- | --- |
| 400 or 413 | `invalid_request` | Fix the explicit scope, action or reason before retrying |
| 401 | `authentication_required` | Re-establish the session |
| 403 | `scope_denied` | Clear the protected result and resolve any new route |
| 403 | `adult_required` | Apply age-appropriate routing |
| 403 | `reauthentication_required` | Complete the TOTP step and send a new request |
| 405 | `method_not_allowed` | Use POST |
| 503 | `audit_unavailable` | Withhold the record or export and allow a new attempt |
| 503 | `records_unavailable` | Withhold the result until the rollup provider is ready |
| 503 | `scope_unavailable` | Withhold the result and retry resolution when service recovers |

Every record call checks the actor’s current authority and the subject’s membership in the exact class, then inserts an audit row before querying school rollups. The audit and result share one committed transaction. The authenticated RPC rejects a request to roll back its transaction. Use commit-mode PostgREST for deployment. A failed insertion stops the operation before the database reads a rollup. The Edge function sends `Cache-Control: no-store` and returns public error codes. The protected audit table contains actor and subject IDs, school and class IDs, target language, action, fixed reason and server timestamp. App and service roles cannot browse, create or mutate audit rows directly. The school’s custodian handles audit access and approved retention through a separate operational workflow. Rollup payloads, message or transcript content, download links, and credentials have no audit columns.

Migration 0050 reads lifecycle state, term, school, target and policy revision from Session 10’s 0049 classroom table when both migrations are installed. It withholds K–12 classes and classes during archive reconciliation. The first production records integration supplies the protected `school.class_record_rollups` view and enables `school.class_record_rollups_ready()` in the same change. The view must project the stored `origin_class_id`, `subject_id`, `target_language` and allowed summary fields. Use only provably class-origin rollups. Personal activity and records from other classes contribute zero rows, even when the learner and target match. Until the provider is ready, the record RPC returns `records_unavailable`.

## Feed and discovery integration

Resolve in the consuming request using the caller’s JWT. A persisted selector, grant ID or prior successful response has no authority for a new request. Session 2 can pass the returned `workspaceId`, `targetLanguage`, `ageTier` and `revision` to its filtering policy. Include the class origin in candidate eligibility before ranking. The profile and personal preferences keep their own scope.

For Session 12, close over the validated requested selector per `searchCatalogue` call. The authority callback may use that selector to request a fresh decision. Only the resolver’s successful response builds `VerifiedAccess`. Retain Session 12’s checks before reading and before returning class results.

```ts
// `requested` is the validated, per-request catalogue selector.
const authorize = async (req: Request, language: string, signal: AbortSignal): Promise<VerifiedAccess | null> => {
  const workspaceId = requested.scope.kind === "class" ? requested.scope.id : "personal";
  // Wrapper for school_resolve_scope using a PostgREST client with this request's verified user JWT.
  const resolved = await resolveSchoolScope(req, { workspaceId, targetLanguage: language }, signal);
  if (!resolved) return null;
  const scope: CatalogueScope = resolved.workspaceId === "personal"
    ? { kind: "personal" }
    : { kind: "class", id: resolved.workspaceId };
  return { scope, language: resolved.targetLanguage, principalId: resolved.actorId };
};
```

Run `bash backend/tools/pg-check/run_school_audit_check.sh` for the PostgreSQL 17 fixture. It calls the authenticated RPC directly with Supabase claim stubs and real roster functions. It verifies the adult’s French Personal, A and B decisions, the B-only learner’s denial, a teen’s adult-route denial, and exact class rollups for teacher views and exports. In A the teacher’s read and export each return 6 minutes, with B’s 24 minutes and Personal’s 99 minutes excluded. The fixture checks the two corresponding audit rows and forces an audit failure before any further record access.

## Integration and rollback

### Enrollment from a verified redemption

Call `school.enroll_student(p_class uuid, p_school uuid, p_target text, p_actor uuid, p_operation uuid, p_age_band text) → uuid` as `service_role`, in the transaction that verifies and spends a join code. The redemption service supplies the verified account ID, the code’s exact class, school and target, the original operation UUID, and the trusted age band. Use `13_17` or `18_plus` for this adult-app classroom boundary. The checkout contains a provisional, test-only caller for this transaction. A hosted join-code route, verified code storage and the provider of eligibility and age evidence belong to their respective production owners.

The function locks the physical classroom row used by archive updates. First-time issuance requires an active higher-education or adult-programme class within its term, a valid school and an exact target. An already active matching enrollment remains the sole grant for its scope. The receipt binds actor and operation to class, school, target, age decision and grant ID. An exact retry returns the original ID, including after revocation or archive. A fresh operation after revocation issues a different ID. Authenticate and authorize each protected use with the captured grant, and treat the returned receipt as proof that the operation committed. Account deletion cascades to receipts and login grants. School record audits follow school retention.

| SQLSTATE | Result |
| --- | --- |
| `OK400` | Invalid enrollment inputs |
| `OK403` | Enrollment denied for the supplied scope, lifecycle, eligibility or actor |
| `OK409` | Actor and operation were already bound to different inputs |
| `OK503` | Classroom lifecycle relation unavailable |
| `42501` | Caller lacks permission |

### Independent acceptance receipt

Run from the S08 checkout containing these changes. Both Python runners use the same disposable classroom schema from `backend/tools/pg-check/school_classroom_local_fixture.sql`; the real 0050 projection resolves that schema and performs the checks.

| Runner | Exercised behavior and result |
| --- | --- |
| `python3 backend/tools/pg-check/run_school_enrollment_check.py` | PostgreSQL 17 service-role transaction. The synthetic French learner starts with B. Unprivileged, mismatched, underage, expired and K–12 inputs denied. A rollback left no enrollment or receipt. Concurrent A duplicates waited on the classroom lock and returned one grant after commit. Revoking A and issuing a fresh operation changed the grant ID, denied the old A write and preserved B. Archive won the row lock, denied new issuance and preserved the replay receipt. Login deletion removed grants and receipts. |
| `bash backend/tools/pg-check/run_school_roster_check.sh` | The roster-only PostgreSQL fixture confirmed unavailable enrollment before the classroom relation, scope and role boundaries, and stale grant denial across restart and re-enrollment. |
| `python3 backend/tools/pg-check/run_school_scope_http_check.py --deno /path/to/deno` | Disposable GoTrue sign-in and TOTP, PostgREST and the normal Deno Edge handler. Uses synthetic classroom rows, rollups and age decisions. Student and teacher disclosure wrote scoped subject audits. An asserted family relationship and age claim could not grant school-record access. |
| `backend/tools/family-local-check/run.sh` | GoTrue sign-in and the actual family and consent handlers against separate disposable Main and Kids PostgreSQL stores. Missing proof and pending or removing seats denied protected requests. Provisioning and unlink retries survived a restarted handler. Only the selected child was removed. The permitted parent retained the sibling's consent, scoped settings and aggregate records through a local Kids boundary fixture. |
| `node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests` | Branch-local TypeScript suite, including consent, provisioning, retryable revocation, school-scope request validation and scoped deletion coverage. |

For hosted acceptance, repeat redemption and archive through the deployed classroom route with an approved eligibility provider. Use a trusted Personal age source for adult-route verification. For Kids, bind approved Main and Kids persistence and verified parental confirmation delivery, then link and revoke on a native device. The local family path supplies synthetic proof and device credentials. School-record parent requests remain subject to the school’s authorized inspection or report workflow.

Session 9’s parent controls resolve through `KidsParentAuthority`. Map the requested workspace to the Main family ID and resolve the opaque child reference to its profile inside Kids. Verify current Main parent authority and Kids consent for that same pair before issuing a `kids-home` grant. The adapter needs a version that changes across unlock, unlink, and regrant, and trusted effective and expiry times. The family handler currently uses injected stores. See [family handler and cleanup](../backend/supabase/functions/family/README.md) for request examples and pending runtime dependencies.

If a release needs to roll back, withdraw routes from consumers and preserve the committed audit table and revoked grant identifiers. Re-resolve protected requests on return to service. Keep any Main child pointer marked for removal, finish its queued Kids cleanup with trusted worker authority, and never recreate the retired child reference. Do not roll back by replaying an earlier active membership or restoring an earlier seat state.
