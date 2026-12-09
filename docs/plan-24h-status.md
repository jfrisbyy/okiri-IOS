# 24-hour push: status board (session 1, integrator)

Session 1 posts here on `claude/p24-integrate`. Other sessions post on their own branch's copy of this
file; session 1 polls `claude/p24-*` every 30–60 min. Newest line last. Times UTC.

## How to hand a branch to session 1

Add a line to `docs/plan-24h-status.md` on your branch: `HANDOVER <branch> @ <sha>: <what>, checks run`.
Base hot-file work on `claude/p24-integrate` once "hub ready" is posted below; it carries the integrated tree.

## Status lines

- 2026-12-09 ~17:30 · session 1 started. `integration/2026-12-10` = `claude/p24-integrate`, from main a3355e0.
- R0 done: `tools/integrate/union_registries.py` resolves engine-files.txt / deno.json check line / config.toml
  sections by union (`--check` verifies no duplicates, no markers, every function dir in the check line).
- Batch 0 merged: handoff docs, s09 (Kids library), s00 (CI; discovery suites re-pointed off the retired s12
  branch, coordinator-search-ui suite removed), content-intake `5a8795b`. website-redesign held (plan §2).
- Batch 1 merged: native-ui → live-class-projector → classroom-social. 4 union conflicts resolved.
  Fixes: revert 7465b98 (school workspaces off in Release), 0058→0059 refs, `import Foundation` ×4,
  iOS-only fixtures exempted in `sync_feed_fixtures.py`, s06 lost test re-added, s06 Darwin error absent.
  Full checks running.

## Session 6 (lessons), branch `claude/p24-lessons`

- 2026-12-09 ~16:50 · started. Root cause of the empty `lesson_library` (audit R2) confirmed from the 366 stored
  rejections: the v1 prompt never said which field holds what per question kind, never forbade repeating the
  answer in `accepted`/`closeEnough`, and gave the writer only an opaque concept id.
- ~18:00 · prompt v2, deterministic reader repairs, refined intro-example rule, concept briefs from the maps,
  `unknown_concept` guard. Replay: 17/21 of the stored 8 Dec rejections now pass the rules (was 0); the judge
  refuses all 19 that do (several were wrong). WIP pushed.
- ~19:30 · Claude-as-writer/judge evaluation, 25 French golden needs over all six item types (exact production
  prompts, production code between them): every item passes the rules first try; 22/25 saved within 2 tries
  (packs, scenario packs, comprehension checks 100%). Details and caveats: `docs/lesson-quality-report.md`.
- ~19:45 · merged `claude/p24-integrate` (conflict in `lesson_prompts.ts`: kept v2, language name now
  `packedStarterName ?? targetName`). Backend 816/816 (node shim) and 817/817 (`deno test --no-check`),
  `deno task check` clean on the merged tree.

### Hand-over notes for session 1

- **Files:** backend `_shared/lesson_prompts.ts`, `lesson_checks.ts`, `lesson_library.ts`, new
  `concept_briefs.ts` + `concept_briefs.json` (generated: `python3 backend/tools/concept_briefs/build.py`,
  `--check` to verify), `config.ts` (lessonLibrary.promptVersion 2, two new judge blocking codes only),
  `lessons/index.ts` (one line: `unknown_concept` → 404), tests (`lesson_replay_test.ts` new;
  `lesson_library_test.ts`, `security_hotfix_test.ts`, `support/lesson_stub.ts` updated), fixture
  `tests/fixtures/lessons/rejections_2026-12-08.json`, tools `backend/tools/lesson_eval/`, `backend/tools/concept_briefs/`.
  iOS: `Services/LessonLibrary.swift` (one line: tf fallback "True or false?") + one test. No hot file touched.
- **Conflict with `claude/p24-backend` (session 4, R3)** in `lesson_library.ts` and `tests/lesson_library_test.ts`:
  keep BOTH new `StarterStats` fields, `unknownConcepts: string[]` (mine) and `failedByReason: Record<string, number>`
  (theirs); initialise `{ ..., failed: 0, unknownConcepts: [], failedByReason: {}, stopped: "done" }`, and the two
  test expectations get both fields. Their `generateItem` `reason` changes merge cleanly with mine.
- **When maps change** (sessions 7/8): re-run the concept-briefs builder, or `unknown_concept` will refuse new ids.
  Packed target languages (`active_target_packs.json`, empty today) must use their course map's concept ids.
- **Deploy (session 4, after funding):** `lessons`, `lesson_starter`, `pack_pregen`; no migration. Then run a
  small starter plan and read `lesson_rejections where prompt_version = 2` (report §6).
- ~20:15 · iOS harness on the merged tree: 1801/1804; the 3 failures are SmartSearchTests ×2 and SpeakJournalTests ×1
  (timing), and those suites plus LessonLibrary pass alone (81/81). The pre-merge run was 1623/1623.
- HANDOVER claude/p24-lessons @ c258caa: lesson prompt v2 + reader repairs + rule fixes + concept briefs +
  unknown_concept guard + eval harness and report; checks: node shim 816/816, deno test 817/817, deno task check clean,
  iOS harness as above. Content→concept tagging audit still running; it will follow as a second handover.
- HANDOVER claude/p24-lessons @ 9129056 (second): the content→concept/level tagging audit
  (docs/lesson-quality-report-tagging.md) and difficulty v2 (`_shared/difficulty.ts`, `config.ts` difficulty block:
  version 2 and `sparseSpeechShare`); node shim 819/819, deno task check clean. For session 5 (engine):
  unrated videos (20% of ready fr) outrank rated ones one band away, both in the SQL pool filter and on the device.
- 2026-12-09 late · **roadmap §10.2 item 6 done** (third hand-over). Details: `docs/lesson-quality-report.md` §0.
  - **Production writer measured:** all 366 stored `lesson_rejections` candidates (gpt-4o-mini, prompt v1, all French A1
    micro lessons) replayed: 0 → 316 (86%) pass the rules; a Sonnet judge passes 1 of 61 sampled rule passes (2%; 7% with a
    second panel). Per concept, per learner language and per problem: `backend/tools/lesson_eval/results/replay-2026-12-08/`.
  - **Writer adapter:** `backend/tools/lesson_eval/writers.ts` + new `eval.ts` commands (`init`, `write`, `judge-write`,
    `replay`, `replay-verdicts`, `compare`, `cost`). Golden set, saved within 2 tries: Haiku 16/25 (micro lessons 4/13),
    Sonnet 21/25 (micro lessons 11/13); `results/compare-writers.md`.
  - **Recommendation for the owner:** Sonnet 5.5 as lesson writer and judge, about $19 per 1,000 saved items, about $70
    for all of French. New config keys `lessonLibrary.generation.writerModel` / `judgeModel` (null = unchanged) make it a
    lesson-only switch; `lesson_library.ts` passes them to the two LLM calls.
  - **Import prepared, NOT executed (O-LES1):** `backend/tools/lesson_import/` = `plan.ts`, `build.ts`, `validate.ts`,
    `import.ts`, 222 item files in `items/fr-en/` (156 of 200 band 1–2 core packs, 66 of 80 A1–A2 concepts, native en; each
    passed the rules and two independent judges), `dry-run-report.md` (222 would insert, 0 refused).
    **Session 4, only after the owner approves O-LES1:** live dry run first
    (`deno run --allow-read --allow-env --allow-net backend/tools/lesson_import/import.ts`, reads only), then the same with
    `--execute` and `LESSON_IMPORT_APPROVAL=O-LES1`. Rows carry `writer_model like 'offline:%'`.
  - **Files touched outside tools/docs:** `_shared/config.ts` (two keys inside `lessonLibrary.generation` only),
    `_shared/lesson_library.ts` (two `model:` arguments), new `tests/lesson_writer_eval_test.ts`. No migration, no iOS change.
  - **Checks:** node shim 824/824. Deno is not installed in this container: `deno task check` and `deno test` NOT re-run
    on this hand-over (the new test imports `backend/tools/lesson_eval` and `lesson_import`; session 1, please run them).
  - **Production:** SELECT only (`lesson_rejections`, `lemmas`, schema). Nothing written, nothing deployed.
- HANDOVER claude/p24-lessons @ 1def533 (third): roadmap item 6 as above; node shim 824/824; deno checks not run here.
- HANDOVER claude/p24-lessons @ (Q1, this commit): Q1 judge check of F3's Sonnet judge. Stratified sample 46/222 (32 packs, 14 micro lessons, seed 20261209), re-judged by the session itself with the production judge prompt: agreement 46/46, false-pass 0% per type (gate ≤5%: both types stand), false-fail not measurable (rejections were not committed). Import set unchanged (222), offline dry run identical, import NOT run. Node shim 824/824. Report: docs/lesson-quality-report.md "Q1 judge check", backend/tools/lesson_eval/results/q1-judge-check/.
