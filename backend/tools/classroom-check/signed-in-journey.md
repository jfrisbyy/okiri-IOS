# Signed-in classroom journey receipt

Run this check from the repository root.

```sh
bash backend/tools/classroom-check/run_signed_in_journey.sh
```

The fixture starts disposable GoTrue 2.177.0, PostgREST 12.2.3 and PostgreSQL 17. It uses the checked-in S10 classroom and progress migrations. A synthetic teacher signs in with TOTP. The same synthetic learner belongs to two French classrooms. Class A, `10000000-0000-4000-8000-0000000000a1`, blocks news. Class B, `10000000-0000-4000-8000-0000000000b1`, permits news. The organization and classes are seeded before the roster. Enrollment and audit authority use `backend/tools/pg-check/classroom_authority_fixture.sql`. Eligibility and activity evidence use local fixtures.

The harness sends the following requests with a verified bearer token. Assignment, grant and operation IDs are generated for that run. Each restart replaces the Deno service process while PostgreSQL keeps the records.

| Request or state change | Observed result |
| --- | --- |
| Signed-out `saveAssignment` for A | HTTP 401 |
| Teacher `saveAssignment` twice in A | HTTP 200 with `{"result":{"status":"created"}}` for each assignment |
| Learner `recordActivity` for partial A work, ungraded A work, and independent B work | HTTP 200 with `status: "credited"`. The partial attempt's trusted grade is 0 and its mastery is false despite higher client-supplied values. The ungraded completion returns null. |
| Restart, replay the original A operation | HTTP 200 with `status: "duplicate"` and the original receipt |
| Teacher `removeAssignment` after partial work, restart, replay A and B | Removal returns HTTP 200 with `{"result":{"status":"removed"}}`. A's removed assignment denies the original and a new operation with HTTP 403. B returns its original duplicate receipt. |
| Teacher `readDashboard` through `classroom-progress` and `readProgressDataset` through the classroom service, with the same UTC window and student | Both return HTTP 200 and the same ordered rows. A retained 35 seconds at grade 0 for removed work and 25 seconds at null grade for completed work. The total is 60 seconds, two attempts, one completion. PostgreSQL records two committed subject audits. |
| Revoke A, request `readClass`, then insert a new A grant | A initially returns HTTP 404. The new grant permits a fresh A read. Old queued activity and the same evidence relabelled with the replacement grant return HTTP 403. |
| Learner `readClass` and `readDashboard` in B after A re-enrollment | HTTP 200. B keeps its 75-second total. PostgreSQL has two credits under the original A grant and one under the B grant. No credit uses the replacement A grant. |

This check exercises normal S10 assignment, removal, credit and progress handlers plus PostgreSQL persistence and audit confirmation. GoTrue and PostgREST carry a real signed-in local session. The school authority and mastery evidence are fixtures. The export response is S10's authorized dataset.
