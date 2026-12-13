# Evidence for the French adult beta

Run from the checkout root. These queries return aggregates or content tags. Use a reviewed database copy or a read-only operator connection. They do not change flags, install functions, send messages or approve a release. Keep raw snapshots and small cohorts private. Record source, backup time if relevant, app build, region, deployed revisions, player configuration and UTC capture time. A local fixture cannot establish live readiness.

## Capture

The example uses a local libpq service name. Use an operator role with visibility across the relevant tables. An RLS-filtered result would undercount activity. The commands fail if a policy would silently filter rows. The full health query expects the catalogue through 0037 including reliability, captions, reverse and usage tables. A missing table or denied query means evidence is missing.

```bash
set -euo pipefail
umask 077
evidence=$(mktemp -d)
report_db() {
  PGOPTIONS='-c default_transaction_read_only=on -c row_security=off -c timezone=UTC' \
    psql -X -v ON_ERROR_STOP=1 -d 'service=okiri_readonly' "$@"
}
for report in health launch usage; do
  report_db --csv -f "backend/tools/beta/$report.sql" > "$evidence/$report.csv"
done
topics=backend/tools/topics
report_db -qAt -f "$topics/golden/export_golden_tags.sql" > "$evidence/tags.json"
printf 'Evidence directory %s\n' "$evidence"
deno run --allow-read "$topics/score_golden.ts" \
  "$topics/golden/topic_golden_fr_2026-12-10.json" "$evidence/tags.json" --release
```

- **Topics** pass only when all 100 reference videos are represented by tagger v2 and fewer than 25 heaviest tags are wrong. Exit 0 means pass, 1 means hold for the stated score and 2 means incomplete or invalid evidence. Treat any execution error as inconclusive. Review wrong IDs, off-topic weight and coarse tags. The previous tagger's 43/100 cannot score the current deployment.
- **Release switches** in the health report show only the eight public controls. A missing or malformed value is null. Check the approved configuration against the gateway response and the effective device state. Rollouts, store policy and cached settings can change what a client sees.
- **Health** counts complete green UTC hours in the previous 48, including empty hours in the denominator. One failed or incomplete run prevents that hour passing. Failures, incomplete runs and unverified provider balances also include the current hour. Recheck any in-flight run. Require 48 green hours, reconcile alerts and stale jobs, verify credit and hard caps directly, and run a separate French playback check. Unreadable balances can coexist with green checks. Inspect retained native, reverse and proxy tracks aged at least 30 days and both expired marker counts. A display filter does not remove a stored copy. Investigate every missing or exposed RPC against the features actually enabled. Presence flags are clues only. Compare function definitions, grants, configuration and deployed artifacts. A held optional RPC must stay unreachable from the release path.
- **Launch** groups each installation by its first retained French iOS session, version and guest state at entry. It reports the last 30 complete UTC cohort dates. Reinstalls, event expiry and missing telemetry affect attribution. Counts are unique installations. Frame time runs from session telemetry to the earliest frame that day, even if it arrived in a later session. Record cold launch, final language pick and actual moving playback separately on the phone. A displayed lookup requires the new `lookup_shown` event. A raw tap or a sign-in sheet does not qualify. Older builds cannot establish this measure. A return requires a session or a qualifying French activity on that calendar day. Unavailability alone cannot count. D1 and D7 stay blank until the whole day closes. Delayed recall counts the first recorded D1 answer on a D0 concept, correct on first try in recall or production, at least 12 hours after its last D0 answer. This is a proxy for recall. It cannot establish mastery or rule out off-app help.
- **Usage** covers 30 complete UTC days. It divides the single global TTS reservation counter by distinct installations with a session that day. Per-account and per-tier counters overlap. Missing counters or denominators give blank rates. The French subset is shown separately because service spend includes other traffic. Each LLM amount is estimated in millionths of a US dollar. Reservations can exceed successful calls. Reconcile bills, shared cache activity, active learners across devices and other traffic before assessing the 1,000-character limit. A global proxy cannot certify a French cohort.

Use the [French snapshot](../french-readiness/README.md) for regional supply, learner content and rights evidence. The [release checklist](../../../docs/launch-kit/phase-1.md) also needs Apple crash data, opt-in feedback, real playback and a dated owner decision.

## Local checks

```bash
bash backend/tools/pg-check/run_measurement_check.sh
bash backend/tools/pg-check/run_hq_check.sh
bash backend/tools/pg-check/run_hq_v11_check.sh
bash backend/tools/french-readiness/check.sh
deno test --allow-read --allow-write --allow-run=deno backend/tools/topics/score_golden_test.ts
bash backend/tools/beta/check-enrich.sh
```

PostgreSQL checks run on disposable PostgreSQL 17 containers. The last command uses Deno 2.5.6 and the frozen project lock. It bundles the tracked enrich handler twice with pinned npm dependencies external, compares bytes, imports it with a stub listener and checks OPTIONS (204) and missing or invalid scheduler authorization (403). On 13 December the bundle was 114,750 bytes, SHA-256 `ce7285dd04def6e69a3d1ebec8ca8240342d533b8d3072eb44cc203ff71f52c4`. Confirm the target runtime resolves dependencies, then prove a scheduled run and rollback in staging. This check makes no claim about the live loader or provider credentials.


## Caption retention review

[0074](../../migrations/0074_caption_retention.OWNER_APPROVAL_REQUIRED.sql) is held. The five expired
track and marker counts in the health report estimate rows eligible for removal now. The daily jobs
use the clock at execution, so new rows can cross the threshold before the next run. Before approval,
review those counts, backup handling, restore procedure and the actual job schedules and roles.
The script only replaces function definitions. On the next scheduled run, the proxy job at 05:37 UTC
and native and reverse job at 05:41 UTC would remove records aged at least 30 days, regardless of optional
re-fetch dates. Allow up to one daily cycle after expiry if jobs are healthy. Recheck immediately after
each job. The existing per-IP caption counter cleanup continues. This does not remove every video derivative,
handle immediate withdrawals, establish retention at third parties or activate the separate 0024 purge.
Use the [video trace](../video-rights/README.md) for an exact item. Rehearse on an approved copy first.
