# School enrollment and private gradebook replay

**Verified implementation** `f97b8dc658aa53507ad544079fca1375393b6778` on `codex/okiri-20261209/school-services`.

Run at the repository root with Docker, Bash, Python 3, curl and Deno 2.9.6 on PATH. The command creates disposable loopback services and private buckets, generates its own credentials and removes the containers at exit.

```sh
CLASSROOM_SIGNED_IN_CASE=school-services bash backend/tools/classroom-check/run_signed_in_journey.sh
```

The replay used PostgreSQL 17, GoTrue v2.177.0, PostgREST v12.2.3 and Supabase Storage v1.103.0. Deno served the production join, dashboard and export handlers over local HTTP. GoTrue issued the learner and teacher sessions and verified the teacher's TOTP. The runner generated synthetic school records. Its SQL controls seeded assignments, applied revocations and advanced one delegation to expiry.

## Inputs and apply order

| Publisher | Pinned commit | Component |
| --- | --- | --- |
| S10 | `37d68d21e330800c93e37d8d9259e0d717f81e32` | Base, signed-in join, classroom lifecycle, dashboard and gradebook delegation |
| S08 | `d6a8a6e0716b7b4dcc19e1f45f68f0b811c27088` | Organization, roster, age-scope interface and subject audit |
| S11 | `ba061380b4a8c2626f973014ede510c00e514c2f` | Private Storage, media and export worker |

Apply the school migrations in the order **0048, 0049, 0050, 0051, 0052, 0056, 0057, 0058**. The standalone database first runs prerequisites 0002, 0003, 0004 and 0007. Storage installs its schema before 0052 creates the private buckets. The replay compares complete rows in school and public classroom tables and the identities of private export objects before and after reapplying the school migrations. The comparison passed with existing receipts, revoked and current grants, populated snapshots and audits.

## Observed results

| Check | Result on the verified implementation |
| --- | --- |
| Enrollment | Missing age authority left the original code unspent and created zero receipts or memberships. With a versioned synthetic age decision, two concurrent operations for one signed-in learner produced one enrollment. Retrying the winner returned the same grant. Revocation invalidated that replay. A fresh code and operation produced a different grant. Archiving A denied further redemption and preserved the exact Class B grant in a different school. |
| Historical receipt | The rollback-only SQL regression also denied conflicting, unversioned and under-13 evidence. An older S08 receipt could still identify its historical grant. Presenting its operation on a fresh code failed, and a new operation could enroll. |
| Signed export | Password-only staff received HTTP 403. A service request to generate with an unreserved binding returned no records. Fresh signed-in staff authorization bound the job, original staff grant, learner set, class, target, date range and deadline. |
| Crash and audit | A worker subprocess exited immediately after its first private upload. The signed-in download route withheld the unfinished artifact. The next worker reused the reservation and snapshot, removed attempt 1 and published attempt 2. A further retry left one private object, one publication and one gradebook audit for the subject. The dashboard had its own instruction-read audit. |
| Delivery | The teacher downloaded **846 CSV bytes**, byte-for-byte equal to the audited dashboard projection. A scored zero and an ungraded attempt remained distinct. The response streamed with `private, no-store`. Direct teacher access and a request to mint a signed Storage URL both failed. |
| Access lifetime | The original SQL authorization expires **15 minutes after reservation**, to millisecond precision. Retrying preserved the exact deadline. Each download requires the current grant and AAL2 with a TOTP step within the preceding five minutes. The endpoint issues **no reusable download URL or token**. For a second generated job, the fixture elapsed only its SQL delegation while the artifact still existed. That download and a subsequent download after staff revocation each returned HTTP 403. |
| School uploads | The ordinary media handler held uploads without scanner approval. The local private-media journey also verified failure, stale and revoked evidence, and byte delivery for separately approved synthetic media. Gradebook CSV generation succeeded with the production scanner option absent. |

Deno's frozen type check passed for the seven school entry points. The focused native Deno suite passed 66 tests. The repository's Node CI runner passed 713 tests. The full native Deno suite could not fetch the locked JSR assertion package from this runner.

## External checks

- The trusted identity or age provider owner must supply a real versioned decision through `school.personal_age_scope`. The remaining positive check is to redeem a fresh learner-bound code with that provider and verify the resulting current grant. The published default age projection is empty.
- The school scanner owner must supply an approved processor to check release of a real school upload through its approval and delivery path. The test processor recognizes only bundled synthetic assets.
- Hosted gateway, scheduler and Storage configuration require a separately authorized staging smoke test. All service traffic recorded here was local. The grant checks govern the application's gradebook endpoint. Supabase service credentials and database administration remain privileged.
