# Classroom join codes

Use the signed-in caller’s bearer token with `POST /functions/v1/classroom-join`. Codes are single-use, scoped to a class and an intended learner, and stored as SHA-256 digests. Treat the code like a credential. Responses use `Cache-Control: private, no-store`.

| Action | Input fields | Successful result |
| --- | --- | --- |
| `issueJoinCode` | `classId`, `staffGrantId`, `intendedLearnerId`, `expiresAt` (RFC 3339) | `outcome: issued`, opaque 64-character hex `code`, `expiresAt` |
| `redeemJoinCode` | `classId`, `code`, stable UUID `operationId` | `outcome: enrolled` or `replayed`, `classId`, `grantId` |
| `revokeJoinCode` | `classId`, `staffGrantId`, `code` | `outcome: revoked` |

For example, the client can submit this synthetic redemption request and retain its operation ID when retrying.

```json
{
  "action": "redeemJoinCode",
  "input": {
    "classId": "10000000-0000-4000-8000-0000000000a1",
    "code": "0000000000000000000000000000000000000000000000000000000000000000",
    "operationId": "10000000-0000-4000-8000-000000000031"
  }
}
```

The successful response contains the original grant on both the first response and a retry with the same operation ID. A retry still requires that grant to be current in its original class. Re-enrolling the learner cannot revive the old operation.

```json
{
  "result": {
    "outcome": "replayed",
    "classId": "10000000-0000-4000-8000-0000000000a1",
    "grantId": "10000000-0000-4000-8000-000000000041"
  }
}
```

A missing enrollment authority returns `{"result":{"outcome":"authority_unavailable"}}` and leaves the code available for retry. A wrong learner, wrong class, expired unused code, revoked code, consumed code with a different operation, or revoked original enrollment returns `{"result":{"outcome":"invalid_code"}}`. The successful retry checks the committed enrollment rather than the issued code’s original expiry. Revocation applies to unused codes. The enrollment authority owns grant revocation.

With migrations 0050, 0056 and 0058 installed, redemption passes the original operation ID to `school.enroll_student` in the code-spending transaction. The adapter takes the school and target language from the locked classroom and the learner from the authenticated request. S08's personal scope resolver supplies the versioned age decision for that account. A new enrollment requires `13_17` or `18_plus`. Missing, conflicting or ineligible evidence returns `invalid_code` and leaves the code unspent. The default `school.personal_age_scope` view is empty until a trusted provider supplies evidence.

S08 keeps the original grant ID in its enrollment receipt after revocation. Redemption checks current roster authority on the specific grant before returning a successful replay. A fresh enrollment after revocation needs a new code and operation. It receives a new grant ID.

Issuance and code revocation require a current teacher or co-teacher grant and MFA. Issuance ends at the earliest of seven days, the staff grant deadline or the class term deadline. An unauthenticated call returns HTTP 401. Malformed inputs return HTTP 400 and denied staff mutations return HTTP 403. Domain outcomes are returned with HTTP 200. Service errors return HTTP 503.

## Verification

```sh
bash backend/tools/pg-check/run_classroom_join_check.sh
CLASSROOM_SIGNED_IN_CASE=joins bash backend/tools/classroom-check/run_signed_in_journey.sh
```

The PostgreSQL 17 check observed one enrollment and a matching replay under a real lock wait. It also verified that archive wins when it already holds the classroom row, stale replay leaves a replacement grant untouched, B remains usable, and replaying migration 0056 preserves the redemption record. Denied or incomplete adapters produced no grant, including an injected write before adapter denial.

The standalone S10 signed-in runner uses disposable GoTrue, PostgREST, PostgreSQL and the normal `classroom-join` HTTP handler. It first observes no A grant without an adapter. It then installs its test-only enrollment function and verifies parallel HTTP claims, stale A replay denial after re-enrollment and B’s unchanged grant. The combined school-services runner uses migration 0058 and the real S08 roster authority.

The private code row is deleted when either the issuing staff account or the
intended learner account is deleted. This does not delete a roster grant or
any earned classroom credit.
