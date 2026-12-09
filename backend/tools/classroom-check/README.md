# Synthetic classroom request runner

Start the candidate with disposable classroom rows and synthetic signed-in accounts. Run the same case file against each candidate to check response status, scoped fields, and the private, no-store header.

```sh
python3 backend/tools/classroom-check/run_journey.py http://127.0.0.1:8000/classroom journey.json
```

Supply each case's actor token in `OKIRI_CLASSROOM_JWT_<actor>` for the synthetic account signed into the candidate. An omitted actor makes an unauthenticated request. The runner prints the case name and status. Case files contain synthetic IDs and expectations.

A case declares `name`, `actor` when needed, `action`, `input`, `status`, and an `expect` JSON object. For example:

```json
[
  {
    "name": "signed-out class A",
    "action": "readClass",
    "input": { "classId": "10000000-0000-4000-8000-0000000000a1" },
    "status": 401,
    "expect": { "error": "unauthenticated" }
  }
]
```

Expected JSON objects match on listed fields. Expected arrays also match length and order. Within an input or expectation, `{"from":["step name","result","rows",0]}` reads the first row from an earlier response. Use the entire ordered row array to compare a dataset with its dashboard projection. Put cases inside a nested array to issue them concurrently, such as two submissions for the same stable operation ID. Each case in a concurrent group can refer to steps before that group.

Use two French classes with independent IDs and policies. Class A is `10000000-0000-4000-8000-0000000000a1` and blocks news. Class B is `10000000-0000-4000-8000-0000000000b1` and permits otherwise eligible news. Both use organization `10000000-0000-4000-8000-000000000010`. For a membership or service restart check, run the next case file after making that change in the disposable candidate and reuse the original operation ID.

The runner verifies HTTP responses from the supplied service. Verify device playback, Back, and relaunch in the iOS app and verify CSV serialization in the export service.

## Pinned lifecycle and roster check

From an S10 candidate containing migration 0049 and its classroom fixture:

```sh
git fetch origin refs/heads/codex/okiri-20261208/s08
bash backend/tools/classroom-check/run_roster_journey.sh 9da8c1013c56924472624c730baf1d53ef3f6421
```

The disposable database applies the base language schema, S08 organization identity (0048), S10 lifecycle (0049), and S08 grants (0050). It verifies a two-class adult student, a B-only student, the A teacher and co-teacher with MFA, an expired substitute, a parent without a school grant, and a teen in A. The authenticated scope RPC checks adult Personal, A and B independently, observes a new A revision after a policy update, and refuses adult Personal for the teen. It also refuses a B-only direct A link and a restored A route or queued A grant after enrollment revocation. During and after A archive, the roster resolver refuses A while B remains available.

## Loopback service journey

Run the composed classroom HTTP service with synthetic session, roster, eligibility, ledger, and audit bindings:

```sh
deno run --check --allow-net=127.0.0.1 --allow-run=python3 backend/tools/classroom-check/run_http_journey.ts
```

The cases exercise class creation, a prerequisite-aware group assignment, French class policies, concurrent activity and a later retry, dashboard and dataset row parity, role denials, and archive. This harness uses a fixture clock and in-memory adapters. The pinned lifecycle and roster check above exercises the real database grant resolver separately.

## PostgreSQL activity and progress checks

Fetch the S08 branch as above. Each check reads the pinned 0048 and 0050 migrations from Git and applies S10 0049 and 0051 in a disposable database.

```sh
CLASSROOM_ACTIVITY_HTTP=1 bash backend/tools/pg-check/run_classroom_activity_check.sh
bash backend/tools/pg-check/run_classroom_progress_check.sh
```

The activity check covers roster-authorized group assignment writes, concurrent credit, a PostgreSQL restart and replay with the original first grade, stale policy and group denial, and an overlapping grant revocation. Set `CLASSROOM_ACTIVITY_HTTP=1` to exercise the composed HTTP handler using a fixture login and synthetic item evidence with the real S08 grant and S10 ledger RPCs. The HTTP subcheck restarts the handler between submissions. The progress check covers the shared persisted rollups and S08's authenticated staff read/export audit. The date-filtered service and S11's CSV job can use the ordered typed dataset in `_shared/classroom_progress.ts` with a verified session and committed audit.

## Combined school eligibility and assignment check

Run this check from a disposable S10 worktree. Pin S09's evaluator and copy only its boundary module into that worktree.

```sh
git fetch origin refs/heads/codex/okiri-20261208/s09
git restore --source=fa490c5944e6ff08c8557364df0c9eb9d2aeb485 -- backend/supabase/functions/_shared/kids_eligibility.ts
deno test backend/tools/classroom-check/school_assignment_policy_test.ts
```

The fixture runs S09's decision for the same reviewed synthetic item through the S10 assignment selector and verifies both French class policies, a lower grade ceiling, the teen college tier, a district restriction, and a withdrawn item. The separate loopback and PostgreSQL checks cover the request adapter and signed-in roster grant. Production feed and discovery transport consume their own class-policy bindings.

## Dashboard and export CSV parity

Fetch the S08 and S11 producer objects, then run:

```sh
git fetch origin refs/heads/codex/okiri-20261208/s08 refs/heads/codex/okiri-20261208/s11
bash backend/tools/pg-check/run_classroom_progress_check.sh \
  9da8c1013c56924472624c730baf1d53ef3f6421 2836a42f2dc26db15277492831e4ff3330433e2a
```

The runner uses the normal dashboard request handler and S11's export request, worker, and download services against real PostgreSQL roster and progress functions. It compares ordered CSV cells with the dashboard for equivalent UTC and explicit-offset windows, verifies the committed S08 audits, and blocks re-download after A enrollment is revoked. The same student's B dashboard remains available. Actor verification and export persistence use synthetic adapters in this check.
