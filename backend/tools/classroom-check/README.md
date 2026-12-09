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

## Independent verification

These checks use this checkout and disposable services. The fixture in
`backend/tools/pg-check/classroom_authority_fixture.sql` models the enrollment
and audit boundary. The real product decisions remain in the classroom service
and migrations. Docker, Deno and Python 3 are used for the local runners. Set
`DENO_BIN` if Deno is outside PATH.

```sh
deno run --check --allow-net=127.0.0.1 --allow-run=python3 backend/tools/classroom-check/run_http_journey.ts
CLASSROOM_ACTIVITY_HTTP=1 bash backend/tools/pg-check/run_classroom_activity_check.sh
bash backend/tools/pg-check/run_classroom_progress_check.sh
bash backend/tools/pg-check/run_classroom_progress_check.sh --csv
bash backend/tools/classroom-check/run_signed_in_journey.sh
```

The loopback runner uses deterministic identity and policy. The activity and
progress runners exercise S10's PostgreSQL operations against a test-only
roster and audit collaborator. The signed-in runner uses disposable GoTrue,
PostgREST and PostgreSQL, with synthetic school records and scored evidence.
The CSV fixture compares the authorized S10 dataset with the dashboard.

## Session 10 verification receipt

Started at `54428cfdbf74b5d279b9a0f14a635efa1cc95d00`. The receipt
uses two synthetic French classes. Run the commands above against this revision
with the disposable stores. No production learner, school, or speech data is
needed.

The [signed-in classroom journey](signed-in-journey.md) records the assignment,
partial removal, restart, old-grant rejection, and dashboard and dataset
responses. The classroom lifecycle check can be repeated with
`PG_IMAGE=postgres:17 bash backend/tools/pg-check/run_classroom_check.sh`.

Run `bash backend/tools/pg-check/run_classroom_join_check.sh` for concurrent
claims, archive serialization, and replay. Run
`CLASSROOM_SIGNED_IN_CASE=joins bash backend/tools/classroom-check/run_signed_in_journey.sh`
to exercise the classroom-join handler over real local sign-in and PostgREST.
The [join request and response contract](join-code.md) shows
the client payloads and the provisionally modeled enrollment adapter.

Run `bash backend/tools/pg-check/run_classroom_gradebook_check.sh` for the
delegated-job SQL checks. The `--csv` progress check compares the normal
dashboard with the dataset from the delegated job. The worker changes the
original job, class, grant, subjects and time window one at a time and sees
each request denied. Concurrent retries reuse the audited snapshot. Revoking
the original staff grant blocks further generation and delivery.

The signed-in teacher authorizes a job using
`authorize_classroom_gradebook(p_job_id, p_staff_grant_id, p_class_id, p_student_id, p_from, p_until)`.
The database derives the subject set and returns the canonical binding. The
worker sends that unchanged to `generate_classroom_gradebook(p_binding)`.
The TypeScript consumer maps its snapshot to the same ordered row schema as
the dashboard. The caller checks `check_classroom_gradebook_delivery(p_binding)`
immediately before releasing an artifact. The worker uses a service credential
and the binding, with no retained staff bearer. The local CSV consumer
receives three rows, with the first two assignment grades `0` and `null`.
The injected second-subject audit failure yields no snapshot and leaves zero
committed audit rows for that attempt.

The enrollment database function named in the join contract and the background
CSV artifact store are explicit external boundaries. Independent checks use
local fixtures at those boundaries.

An additional local GoTrue/PostgREST gradebook run at `2185013` verified
recent TOTP authorization and exact authorization retry. A signed-in actor
could not invoke the service-only generation RPC. Two worker calls returned
the same three rows with one committed subject audit. Delivery was denied
before generation and after staff revocation. This run used the same branch
authority fixture and a local worker. No outside job storage was involved.
