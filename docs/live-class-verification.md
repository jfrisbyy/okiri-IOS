# Live class verification

## Database assembly

The Live Class candidate uses school-services
`10a952afa645febe1a0c3537541061044e61a82d` and the native-ui reference
`76ed969b3183785b142bf8e4a137609aa10d99d3`.

| Filename | Source | Operation |
| --- | --- | --- |
| `0058_classroom_join_enrollment.sql` | school-services | Bind a verified redemption to its original enrollment grant |
| `0058_native_classroom_directory.sql` | native-ui | List only the signed-in learner's eligible active class grants |
| `0061_live_class.sql` | Live Class | Live session, display pairing and round state |

The two pinned 0058 files are unchanged. The disposable stack applies them
by complete filename, after their school prerequisites and before 0061.
A hosted migration stream with a single numeric key needs its existing
migration ledger reconciled before release. This branch exercises an isolated
database and makes no hosted ledger changes. Even migration slots remain
available for classroom social.

```sh
bash backend/tools/pg-check/run_combined_school_versions_check.sh
```

PostgreSQL 17 verified both operations on a fresh database. It then replayed
the two files with populated classrooms, one archived class, a revoked grant
and its replacement. The classroom and grant digests stayed identical. The
directory returned the replacement grant's class and the enrollment replay
passed again.
