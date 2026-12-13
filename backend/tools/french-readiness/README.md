# French launch evidence

This report covers G04–G06 against [the Q1–Q6 criteria](../../../docs/roadmap-full.md#82-the-quality-gate-new-in-this-plan). It never decides to launch. Run from the repository root with Deno 2. The offline command reads the iOS Foundation bundle, the French concept map, the French-for-English import plan and all candidate files. It uses the importer's production checks. Missing database evidence is `null`.

```bash
d=backend/tools/french-readiness
deno run --no-config --cached-only --allow-read "$d/audit.ts" > /tmp/fr-local.json
```

## Local evidence on 12 December 2026

| Level | Concepts in map | Bundled skills | Usable probes | Testable practice items | Valid offline micro-lessons |
| --- | ---: | ---: | ---: | ---: | ---: |
| A1 | 52 | 48 | 144 | 588 | 38 |
| A2 | 40 | 32 | 96 | 385 | 28 |

The 117-skill, 351-probe, 1,426-item bundle also includes B1. In A1–A2, 12 concepts lack bundled practice. Three of those also lack an offline micro-lesson. Start with `dropped-ne-in-speech`, `relative-qui-que` and `relaying-the-main-point`. The plan excludes 12 pronunciation concepts from typed generation. These exclusions are separate from the 14 missing micro-lessons.

The [offline import dry run](../lesson_import/dry-run-report.md) validated 222 of 280 planned items. Of the 200 word packs, 91 in band 1 and 65 in band 2 validated. The first gaps are ordinals 49 and 3. Use `Q2.offline` for exact missing IDs. The [46-item review](../lesson_eval/results/q1-judge-check/report.md) falls short of Q3's independent 50-item sample. No import, deployment or hosted playback is established by these files.

## Rehearse the lesson lookup

Run from the repository root. The explicit offline mode leaves the service environment unread and exits nonzero for rejected files. These checks require no credentials.

```bash
d=backend/tools/french-readiness
deno run --no-config --cached-only --allow-read "$d/../lesson_import/import.ts" --offline
deno test --no-config --cached-only --allow-read "$d" "$d/../lesson_import/validate_test.ts"
```

On 13 December the production reader rebuilt all 222 candidates exactly. Validation requires both recorded judge passes, the combined minimum score and the complete issues list. Two recorded passes alone cannot establish reviewer independence. The tool cannot detect a rewritten answer that still passes shape checks and carries a stale verdict. Review the candidate revision alongside its original evaluation evidence.

`Q2.offline.guest` uses the production request parser, core-pack resolution and lesson lookup with an in-memory library and the 9 December teaching order. Guest lookups have no writer, profiler or source fetcher. They reused 222 of 280 needs at the planned level. The other 58 returned `no_shared_item`. The tests also exercise existing starter and pack slots, withdrawal of a lemma, duplicate reports, retirement and restoration from an in-memory copy. They establish no hosted behavior.

| Request | Reused | Follow-up |
| --- | ---: | --- |
| First 12 packs in frequency band 1 | 12 | Confirm a guest can open and answer one on device. |
| First 12 packs in frequency band 2 | 9 | Prioritize `pack-b2-003`, `pack-b2-010` and `pack-b2-011`. Verify the cursor on the signed device using the checks below. |
| All 200 pack IDs with an A1 or A2 learner level | 156 at each level | Inspect `pack-b1-014`. Question 2 names one extra entry outside the five-lemma map. Check its review card and word evidence. |
| The same 200 pack IDs at B1 | 0 | Both bands use A1. The lookup permits only adjacent levels. Supply appropriate judged content before claiming B1 pack coverage. |

On iOS the cursor now moves past a 404 with `no_shared_item` or `pack_not_found` and remembers the earliest hole to revisit after the band ends. It never marks an unavailable pack as consumed. A network failure, generic 404, malformed response or exhausted allowance leaves the learner at the unfilled place. [MicroPackTests](../../../ios/OkiriTests/MicroPackTests.swift) cover a missing pack followed by a restart and a successful later pack, a retry after an outage and old cursor decoding. In a signed guest session, repeat with the three real band 2 gaps and check that no missing word receives credit. The cursor cannot create coverage for a level with zero matching packs.

The [case report](../lesson_eval/results/import-fr-en/report.md) preserves final rejection codes. Among missing packs, 37 of 44 had level issues. Among missing micro-lessons, 10 of 14 had ambiguity. Counts use each failed case once per reason. Of the three concepts also missing bundled practice, `dropped-ne-in-speech` failed for wrong language and ambiguity, `relative-qui-que` for ambiguity, and `relaying-the-main-point` for a wrong key. The earlier round 1 and 2 payloads contained no exact replacements. Neither [stored rejection replay](../lesson_eval/results/replay-2026-12-08/) recorded a passing missing concept. Keep the original need, source and stable ID on any follow-up through the writer and both judges. The 12 pronunciation exclusions still need a separate approach.

For an authorized staging run capture the pre-run snapshot and the dry-run skips first. Confirm the target, approved scope, exact deployed functions, versions, pack order and lexicon. Keep the per-insert case and ID log private, including partial runs. Compare each inserted item and its verdict with the candidate and confirm an immediate repeat would skip it. Verify cold guest reuse, gap handling, rejection, reports and recovery. Rehearse rollback on only the IDs newly written by this run. A writer prefix also matches unrelated batches. No operation here grants O-LES1 or changes a deployment.

## Prepare the independent Q3 review

Use this only with an approved staging snapshot. The SQL samples from shared active and promoted A1–B1 French rows usable by English speakers, including target-only items. It includes all types and keeps old versions and low scores in scope. Confirm that this matches the release inventory. Keep the private export on a restricted machine, outside the repository. Draw once per recorded population and retain the seed and revision. The example assumes an already configured read-only staging service.

```bash
set -eo pipefail
umask 077
d=backend/tools/french-readiness
out=$(mktemp -d)
psql -XqAt -d 'service=okiri_staging_readonly' -f "$d/q3.sql" > "$out/population.json"
deno run --no-config --cached-only --allow-write="$out" "$d/q3.ts" "$out/private.json" \
  < "$out/population.json" > "$out/review.json"
sha256sum "$out/review.json"
```

The seed comes from PostgreSQL. The tool ranks distinct IDs by SHA-256 of the seed, a vertical bar and the ID. It takes the first 50 without replacement. A short or partial population, missing provenance or inconsistent payload stops preparation. For a sampled comprehension check supply authorized original source text by item ID in a private JSON object. Re-run only the Deno command on the same population with `--allow-read="$out/sources.json"` before the script name and `"$out/sources.json"` after the manifest argument. Each source must match the stored hash. Preserve the draw if source rights or evidence are missing.

Keep `private.json` and `population.json` from the reviewer. Match the review file hash to `reviewSha256` and compare the sampled writer and judge models to the proposed reviewer. Arrange an approved reviewer from a different model family. Only the numbered production prompts in `review.json` are for this review. They include the proposed answer keys for checking. No prompts are sent automatically.

Require a complete independent response for every number and a clear wrong-key finding or explicit confirmation for each item. Record the reviewer model, date and raw replies. Count each item with one or more wrong keys once. Two affected items fail the 50-item limit. Resolve uncertain or missing responses before scoring. This check alone cannot certify golden-set writer rates or word-form attestation. The local test uses candidate files to exercise packet assembly and supplies no Q3 verdict.

## Capture a dated snapshot

Use an authorized read-only PostgreSQL connection to a current catalogue with the feed, reliability, remote configuration and lesson schemas. Run once per launch country. The example uses a local libpq service name and US as the example region. The query uses one repeatable-read, read-only transaction. It aborts if row security would silently omit rows. The intermediate stream includes article text and internal identifiers. Keep the pipe local and save only the final report.

```bash
set -eo pipefail
d=backend/tools/french-readiness
audit_french() { deno run --no-config --cached-only --allow-read "$d/audit.ts" "$@"; }
region=US
params=$(audit_french --params "$region")
psql -XqAt -d 'service=okiri_readonly' -v params="$params" -f "$d/snapshot.sql" |
  audit_french --snapshot > "/tmp/fr-$region-$(date -u +%Y%m%dT%H%M%SZ).json"
```

Record the database source, revision, deployed functions and agreed player policy with the result. The UTC timestamp reflects query time. For a restored copy also record the original backup time. Freshness and activity windows use the database clock.

## Interpret the evidence

- **G04** groups stored videos by language, role, ingest source and status. It covers French audio and rows with French reverse subtitles. The 27-day refresh count includes rows at or past the 30-day cutoff. Compare all-language made-for-kids inventory with the guest feed result. Zero exposure can coexist with retained rows. Check refresh runs, every other source and a 48-hour withdrawal drill covering versions, caches, derivatives and distribution. Migration 0024 still requires separate owner approval.
- **Q6** separates raw ready rows, the deployed guest eligibility RPC with regional availability and reported failures, and a conservative subset with explicit public status, an explicit negative kids flag and French audio independent of transcripts. The RPC may allow an unknown kids flag. Reverse, follower-only, official-only videos and lessons receive no extra credit. The three starter counts use the app's A1/A2/B1 requests, no stretch, actual tagged band, a 45-second limit and topic spread from [the feed plan](../../../docs/feed-engine-build-plan.md#28-cold-start-and-the-first-session). Review starter quality separately.
- **Text supply** counts unique originals among unexpired French versions on the news, Discover and story paths, before sampling, topic caps and page quotas. It uses the feed card builders and contract checks. The 30-text and 150-total comparisons show candidate shortfalls. Verify publishing rights and taps on the release build. A tap or completion over the last seven complete UTC days can come from any country or build. Zero completions can also mean insufficient traffic. The 48 global hourly buckets include missing hours and failed retries. The schema lacks a French-specific playback probe, so global health alone cannot close Q6.
- **Q1** uses the same candidate denominator. An empty pool yields no percentage. Profiles need a loaded matching lexicon version and nonempty arrays. Each counted story needs a profile on every included version. In store mode or when the setting is absent, only in-app official video matches with a live eligible rights tier get profile credit. Beta mode counts existing profiles for measurement. Verify licence, approved player policy and a caption-independent level signal separately. A difficulty estimate alone receives no credit.
- **Q2** compares bundled skills, checked files and counts of shared, active or promoted French-for-English rows at the exact concept and level. Library counts check version, basic payload metadata, nonempty questions and recorded judge criteria. They do not certify each question or assume practice items are judged proof. Pack matching uses exact IDs from the checked-in plan. Recheck live lemma alignment, deployed versions of `lessons`, `lesson_starter` and `pack_pregen`, cold generation, reuse, rejection, reporting and recovery. Hold imports for O-LES1.
- **Q3–Q5** need separate writer, independent key review, lexicon attestation, voice round-trip and recognition evidence. The report lists the outstanding thresholds.

## Regression check

```bash
bash backend/tools/french-readiness/check.sh
```

Requires Docker with PostgreSQL 17, Python 3 and Deno. Uses the repository's Supabase test stubs, an isolated database and synthetic fixtures. It checks the empty pool, pre- and post-0073 exclusions, region and report rules, profiles, word taps, starter windows, duplicate text versions, smoke gaps and lesson verdicts. It skips held migrations. No hosted database settings are read.
