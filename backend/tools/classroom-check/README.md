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
bash backend/tools/classroom-check/run_roster_journey.sh fc2d1a166a35bbfbbfdc666be75d33053341e58b
```

The disposable database applies the base language schema, S08 organization identity (0048), S10 lifecycle (0049), and S08 grants (0050). It verifies a two-class adult student, a B-only student, the A teacher and co-teacher with MFA, an expired substitute, a parent without a school grant, and a teen in A. During and after A archive, the exact A route is refused by the roster resolver and B remains available.

## Loopback service journey

Run the composed classroom HTTP service with synthetic session, roster, eligibility, ledger, and audit bindings:

```sh
deno run --check --allow-net=127.0.0.1 --allow-run=python3 backend/tools/classroom-check/run_http_journey.ts
```

The cases exercise class creation, a prerequisite-aware group assignment, French class policies, concurrent activity and a later retry, dashboard and dataset row parity, role denials, and archive. This harness uses a fixture clock and in-memory adapters. The pinned lifecycle and roster check above exercises the real database grant resolver separately.
