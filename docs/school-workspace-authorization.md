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

For signed-in HTTP verification against disposable GoTrue, PostgREST and PostgreSQL, run `python3 backend/tools/pg-check/run_school_scope_http_check.py --deno /path/to/deno`. The runner uses synthetic accounts, real local sign-in and TOTP, the published Edge entry point, and S10’s persisted rollups. Use `--roster-ref` and `--classroom-ref` to record a specific pair of commits.

The S10 join-code action needs to redeem against the same class lock as archive and create a fresh enrollment grant. Its current-route acceptance check should redeem a synthetic A code, verify the new grant ID, refuse the old queued A grant, preserve B, and reject a redemption while A is reconciling.

Session 10’s `0049_classrooms.sql` goes between 0048 and 0050. For the combined database check, apply Session 10’s branch in a disposable integration worktree and run `bash backend/tools/pg-check/run_school_classroom_bridge_check.sh`. The roster-only fixture can run with `bash backend/tools/pg-check/run_school_roster_check.sh`. Run `PG_IMAGE=postgres:17 bash backend/tools/pg-check/run_privacy_check.sh` for the separate Personal deletion and school audit retention check.

Session 9’s parent controls resolve through `KidsParentAuthority`. Map the requested workspace to the Main family ID and resolve the opaque child reference to its profile inside Kids. Verify current Main parent authority and Kids consent for that same pair before issuing a `kids-home` grant. The adapter needs a version that changes across unlock, unlink, and regrant, and trusted effective and expiry times. The family handler currently uses injected stores. See [family handler and cleanup](../backend/supabase/functions/family/README.md) for request examples and pending runtime dependencies.

If a release needs to roll back, withdraw routes from consumers and preserve the committed audit table and revoked grant identifiers. Re-resolve protected requests on return to service. Keep any Main child pointer marked for removal, finish its queued Kids cleanup with trusted worker authority, and never recreate the retired child reference. Do not roll back by replaying an earlier active membership or restoring an earlier seat state.
