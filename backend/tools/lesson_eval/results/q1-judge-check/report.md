# Q1 judge check: did F3's Sonnet judge hold the bar?

Branch `claude/p24-lessons`, 9 December 2026, session Q1. Population: the 222 import files in
`backend/tools/lesson_import/items/fr-en/` (156 word packs, 66 micro lessons), each of which two independent Sonnet
subagent judges had passed under production's verdict rule (`ok`, score ≥ 0.8, no blocking issue code).

**Sample.** Stratified by item type, seed 20261209 (mulberry32 over the sorted file names), at least 20% and at least
10 per type: 32 of 156 word packs, 14 of 66 micro lessons. Ids: `sample.json`. **Judge rejections could not be sampled:**
F3 kept only the saved items; the run directory with the 58 unsaved needs and the 41 failed first attempts was not committed,
so the false-fail rate is not measurable from this branch.

**Method.** For each sampled item the exact production judge prompt (`lessonJudgePrompt(item, null)`, system and user
parts) was generated from the item file with the item's stored verdicts stripped; the session model judged each item
itself, reading the French, the keys, the hints and the intro against the prompt's checks, with no subagent and before
looking at Sonnet's verdict. Verdicts: `verdicts.json`.

**Agreement.**

| Type | Sampled | Sonnet pass / Q1 pass | Agree | False passes (Sonnet pass, Q1 fail) | False fails (Sonnet fail, Q1 pass) | Mean score Sonnet / Q1 |
|---|---|---|---|---|---|---|
| word_pack | 32 | 32 / 32 | 32 (100%) | 0 (0%) | not measurable | 0.853 / 0.881 |
| micro_lesson | 14 | 14 / 14 | 14 (100%) | 0 (0%) | not measurable | 0.862 / 0.887 |

**Gate.** False-pass rate 0% for both types, below the 5% limit: both types stand. No full re-judge was needed and
the type numbers in `docs/lesson-quality-report.md` §0.4 are unchanged. The import set (222 files) is unchanged;
the offline dry run was re-run and produced the identical report.

**Non-blocking notes from the re-judge** (not failures under production's rule; the funded judge would have merged
the alternatives into `accepted`, the offline pipeline did not get them):
- Fully correct typed answers missing from `accepted`: ml-common-adjectives q4 "Le film est bien."; ml-informal-messages
  q3 "mille fois", "bien", q4 "A+"; ml-present-irregular q4 "On est fatigué."; pack-b2-052 q3 "à l'intérieur",
  "là-dedans"; pack-b2-084 q3 "à l'intérieur".
- In 8 of the 32 packs the fill-blank sentence is the entry's example sentence verbatim (pack-b2-013, -018, -019, -022,
  -050, -064, -072 and the near-identical -063), so the question tests recall of the pack's own line, not transfer.
  The judge prompt does not call this a giveaway (entries are not the intro), so it is a writer-prompt note, not a verdict.
- Small wording notes: pack-b2-066 uses "compagnie" for a business (regional; metropolitan French says entreprise or
  société); pack-b2-054 glosses "régler le problème" as "settle the problem"; pack-b1-036's "Je perds mes clés." is bare.

**Caveats.** The re-judge is one reader of the same model family as the writer and the judges, so shared blind spots
are not ruled out; no French teacher has read the items. The seed and ids are recorded so the sample can be re-drawn.
