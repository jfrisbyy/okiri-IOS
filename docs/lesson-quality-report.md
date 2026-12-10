# Lesson quality report (session 6, 9 December 2026)

Branch `claude/p24-lessons`. Scope: lesson and micro-lesson generation end to end (prompts, `readGenerated`, rule checks, judge), and how content is tagged to concepts and levels. OpenRouter stays unfunded during the push, so **nothing was generated in production**. Quality was measured offline with Claude subagents as the writer and as the judge, each given the exact production prompts. Everything between writer and judge is the production code path.

## 0. Update, evening of 9 December: the production writer measured, a writer recommendation, and an import ready for approval (roadmap §10.2 item 6)

**The decision for the owner, in three lines**

- **Do not fund a French lesson run on `openai/gpt-4o-mini`.** Its stored output now passes our rule checks 86% of the time, but an independent judge finds only 2–7% of those lessons publishable.
- **Recommended: Claude Sonnet 5.5 as the lesson writer and as the lesson judge**, for lessons only (news rewrites keep their model). About **$19 per 1,000 saved items**; all of French (every concept in five learner languages, every core pack in English) is about $70, once.
- **Decision O-LES1:** 222 French items written offline by this session's agents are ready to import (156 core packs of bands 1–2, 66 A1–A2 lessons, learner's language English). Nothing has been written to production.

### 0.1 The production writer, measured on everything it has ever written

All 366 rows of production's `lesson_rejections` (8 December, read with SELECT only) were replayed through the current reader and rule checks: `backend/tools/lesson_eval/eval.ts replay`, data in `backend/tools/lesson_eval/data/rejections_2026-12-08_all.json`, full tables in `backend/tools/lesson_eval/results/replay-2026-12-08/replay.md`.

- **Every row is the same kind of item:** a French A1 micro lesson, written by `openai/gpt-4o-mini` under prompt version 1, for three concepts. Production has never attempted any other item type, so for gpt-4o-mini there is nothing to report on packs or comprehension checks.
- **Rule checks: 0 of 366 passed when written; 316 of 366 (86%) pass now.**

| | Rows | Passed the rules on 8 Dec | Pass the rules now |
|---|---|---|---|
| micro_lesson (the only type) | 366 | 0 | 316 (86%) |
| concept: definite-articles | 140 | 0 | 120 (86%) |
| concept: indefinite-articles | 140 | 0 | 133 (95%) |
| concept: noun-gender | 86 | 0 | 63 (73%) |
| learner's language en / es / hi / pt / zh | 82 / 82 / 66 / 58 / 77 | 0 | 93% / 84% / 89% / 84% / 82% |

| Problem found on 8 Dec | Rows that had it | Of those, pass every rule now | Rows that still have it |
|---|---|---|---|
| the answer repeated in `accepted` | 319 | 281 (88%) | 0 |
| empty `prompt` | 275 | 240 (87%) | 4 |
| answer shown in the intro example | 219 | 187 (85%) | 24 |
| the answer repeated in `closeEnough` | 206 | 178 (86%) | 0 |
| empty `statement` | 190 | 171 (90%) | 1 |
| a "close enough" form without the answer | 71 | 64 (90%) | 0 |
| a hint that prints the answer | 24 | 22 (92%) | 0 |
| an `accepted` form that does not fit the blank | 18 | 12 (67%) | 0 |
| wrong number of questions / typed questions / no typed question last | 16 / 12 / 8 | 12 / 8 / 4 | 4 / 4 / 4 |
| translate answer printed in the question | 5 | 0 | 5 |
| typed answer longer than 6 words | 3 | 0 | 3 |
| unreadable reply | 1 | 0 | 1 |
| a fill-blank answer that doubles the next word (new rule) | – | – | 11 |

  The 50 rows that still fail were read by hand and fail for real reasons: a real giveaway in the intro, a one-question lesson, a translate question whose answer is printed, a nine-word "translate this rule" answer.
- **The judge: 1 of 61 (2%) of a stratified sample of the rule passes is publishable**, with a Sonnet judge given production's judge prompt and nothing else. A second panel of Sonnet judges passed 4 of the same 61 (7%). Reasons, in items: more than one right answer 56, off the concept 35, a wrong French form or key 22, cannot be graded 16. I read a sample of the verdicts and they hold: translate questions wrapped as "Translate 'the dog' to French", `accepted: ["La", "Les"]` on a blank whose answer is "Le", true/false keys the wrong way round.
- **What this does and does not show.**
  - It shows that the rule fixes work on the real writer's real output.
  - It shows that gpt-4o-mini's French A1 lessons, as written under prompt version 1, are almost never publishable.
  - It does **not** measure gpt-4o-mini under prompt version 2, which names every field and gives the concept's description. That needs about 20 funded calls (a few cents); the command is in 0.5.
  - The stored text is the item after reader version 1, not the raw reply, so a few empty fields may be that reader's doing.

### 0.2 One adapter, any writer

`backend/tools/lesson_eval/writers.ts`: a run names its writer and its judge as `offline:<label>` (a reply file written by another process: the Claude subagents of this push), `openrouter:<model>` (one OpenRouter call with production's temperature, token limit and JSON mode) or `stored:<label>` (the replay). Everything else (the prompts, the reader, the rule checks, the verdict rule, two attempts) is the same code for every writer. New commands in `eval.ts`: `init`, `write`, `judge-write`, `replay`, `replay-verdicts`, `compare`, `cost`.

**Pass rates per item type per writer** (the 25-need French golden set; judge: Sonnet, production's judge prompt only; `results/compare-writers.md`, per-case outcomes in `results/r3-haiku` and `results/r3-sonnet`):

| Writer | Stage | micro lesson | lesson set | word pack | phrase pack | scenario pack | comprehension check | All |
|---|---|---|---|---|---|---|---|---|
| gpt-4o-mini (stored, prompt v1) | rules, 1st try | 316/366 (86%) | – | – | – | – | – | |
| | judge, sample of the rule passes | 1/61 (2%) | – | – | – | – | – | |
| Claude Haiku | rules, 1st try | 12/13 | 2/2 | 3/3 | 2/2 | 2/2 | 3/3 | 24/25 |
| | saved, 1st try | 0/13 | 1/2 | 3/3 | 2/2 | 2/2 | 3/3 | 11/25 |
| | **saved within 2 tries** | **4/13** | 2/2 | 3/3 | 2/2 | 2/2 | 3/3 | **16/25 (64%)** |
| Claude Sonnet | rules, 1st try | 13/13 | 2/2 | 3/3 | 2/2 | 2/2 | 3/3 | 25/25 |
| | saved, 1st try | 8/13 | 1/2 | 3/3 | 1/2 | 2/2 | 3/3 | 18/25 |
| | **saved within 2 tries** | **11/13** | 1/2 | 3/3 | 1/2 | 2/2 | 3/3 | **21/25 (84%)** |

- **Micro lessons separate the writers; packs and comprehension checks do not.** Haiku wrote every pack and check correctly and failed most grammar lessons (ambiguous blanks, questions off the concept).
- **Sonnet at scale agrees with the golden set.** In the import run (0.4) Sonnet wrote 280 items: 272 passed the rules on the first try (97%), and 222 (79%) were saved within two tries by two judges who both had to pass each item.
- **Caveats.**
  - The Claude writers are subagents of this session (model aliases `haiku` and `sonnet`), not API calls with production's temperature and token limit.
  - 25 needs is a small set: one case is 4 points.
  - The judge is not exact. The same 25 Sonnet items passed 18 times under one panel of judges and 13 times under a panel told to look harder for second answers. In the import run the two judges disagreed on 47 of 272 first attempts (17%). This is finding 2 again, now with numbers.

### 0.3 Writer recommendation and cost

**Cost per 1,000 items** (`eval.ts cost`; measured sizes: writer prompt about 1,850 tokens, reply about 600, judge prompt about 1,250, verdict about 30; two attempts as production allows; list prices per million tokens in `writers.ts`: gpt-4o-mini $0.15 in / $0.60 out, Haiku 5.5 $0.10 / $0.50, Sonnet 5.5 $2 / $10, Opus 5.5 $4 / $20):

| Writer | Judge | Saved within 2 tries | USD per 1,000 needs | USD per 1,000 saved items |
|---|---|---|---|---|
| gpt-4o-mini | gpt-4o-mini | about 10% (from the replay; prompt v2 unmeasured) | 1.6 | about 16, and 9 needs in 10 end with no item |
| gpt-4o-mini | gpt-4o-mini | if it matched Sonnet (it does not today) | 1.1 | 1.3 |
| Haiku 5.5 | Haiku 5.5 | 64% | 0.9 | 1.5 |
| Haiku 5.5 | Sonnet 5.5 | 64% | 4.9 | 7.6 |
| **Sonnet 5.5** | **Sonnet 5.5** | **84%** | **16** | **19** |
| Sonnet 5.5 | Haiku 5.5 | 84% (Haiku as judge is unmeasured) | 13 | 15 |
| Opus 5.5 | Sonnet 5.5 | unmeasured (Sonnet's rates assumed) | 29 | 34 |

- These figures count the visible prompt and reply only. Claude 5 models reason before they answer and the reasoning is billed as output, so a real Sonnet run may cost up to two or three times the table; run it at low effort. OpenRouter adds its fee when credit is bought. Token counts are estimated at 3.6 characters per token; Hindi and Chinese lessons use more.
- **What the money buys.** Shared items are written once and served to every learner.
  - French starter set: 234 concepts × 5 learner languages = 1,170 lessons, about **$22** with Sonnet.
  - French core track: 12,000 lemmas in bands 1–7 = 2,400 packs per learner language, about **$46** per language.
  - Paying a tenth of that for a writer whose lessons are refused nine times in ten, or wrong when they slip through, saves about $65 and costs the product its lessons.

**Recommendation**

1. **Writer for lessons: Claude Sonnet 5.5.** It is the only writer measured that produces grammar lessons a judge accepts (11 of 13, against 4 of 13 for Haiku and about 1 in 50 for gpt-4o-mini's stored lessons).
2. **Judge for lessons: Claude Sonnet 5.5, and two passes for shared items.** A judge weaker than the writer cannot catch the writer's errors, and gpt-4o-mini has never been measured as a judge. In the import run two Sonnet judges disagreed on 17% of items, so one pass alone lets flawed items through.
3. **Cheaper option, if cost matters later:** Haiku 5.5 for packs and comprehension checks (12 of 12 here), Sonnet for micro lessons and lesson sets. It needs a model per item type, which is a small change.
4. **The switch is ready and off.** `CONFIG.lessonLibrary.generation.writerModel` and `judgeModel` (new, both `null` = today's behaviour) set the models for lessons only. To apply: set both to the OpenRouter id of Sonnet 5.5 (check the exact id on OpenRouter), raise `llm.estimatedMicroUsd.piece` to about 10,000 and `.judge` to about 3,000 (more if the model reasons at length) so the daily budget reserve matches; these two estimates are shared with Discover's `piece` and `judge` calls, so session 4 should check the daily LLM budget still fits, deploy `lessons`, `lesson_starter`, `pack_pregen`.
5. **Before any large run, spend a few cents:** the 25 golden needs on the chosen model through the adapter (0.5), to replace the stand-in numbers with real ones.

### 0.4 The import, prepared and not executed (decision O-LES1)

- **What is ready:** `backend/tools/lesson_import/items/fr-en/`, 222 files, one item each.
  - **156 of the 200 core packs of French bands 1–2** (band 1: 91 of 100, unbroken up to pack 49, which is the first 245 words; band 2: 65 of 100). The packs are cut by production's own `chunkTrack` from the live lexicon's teaching order.
  - **66 of the 80 A1–A2 concepts** as micro lessons. The 12 pronunciation concepts were left out on purpose (finding 3).
  - Learner's language: English, as `pack_pregen` is configured.
- **How each item got there:** production's prompt (version 2) → a Sonnet subagent as writer → production's reader and rule checks → **two independent Sonnet judges, both of which had to pass it** with production's verdict rule → at most one retry with the problems named. 181 passed on the first attempt, 41 on the second. I read nine of the saved items chosen at random: the French, the keys and the meanings were right in all nine.
- **What is not there:** 58 needs (44 packs, 14 concepts) that two attempts did not get past both judges. They are listed in the dry-run report and are left to the funded writer. Other learner languages are not covered.
- **Scripts:** `plan.ts` (the needs), `build.ts` (run → files), `validate.ts` (every rule again, the plan's pack, both verdicts, stable ids), `import.ts`.
  - **Offline dry run (done):** `backend/tools/lesson_import/dry-run-report.md`: 222 would be inserted, 0 refused.
  - **Live dry run (session 4, reads only):** `deno run --allow-read --allow-env --allow-net backend/tools/lesson_import/import.ts` with the service environment. It also checks that no id exists, that no need already has a shared item, and that every pack's lemmas are still the lexicon's.
  - **Execute (only after O-LES1):** the same with `--execute` and `LESSON_IMPORT_APPROVAL=O-LES1`. It profiles each item against the lexicon (`bandCounts`) and inserts through the store's own insert. Running it twice inserts nothing twice.
- **Finding and undoing:** every imported row has `writer_model` starting `offline:`. Rollback: `delete from lesson_library where writer_model like 'offline:%' and served = 0`, or set `status = 'retired'`.
- **Risks to weigh.** Writer and judges are the same model family, so they may share blind spots; the learner's "this looks wrong" report and the retirement rule (5 reports) apply as to any item. No item was read by a French teacher. Band 2 has gaps from pack 3 on: a guest meets a missing pack there until a funded run fills it.

### 0.5 Commands

```
EV="node --experimental-strip-types --no-warnings --import ./backend/tools/node-test-shim/hooks.mjs backend/tools/lesson_eval/eval.ts"
$EV replay /tmp/replay --sample 60                       # all stored rejections, before/after, judge prompts for a sample
$EV init /tmp/run --writer openrouter:openai/gpt-4o-mini --judge openrouter:<judge model>   # needs OPENROUTER_API_KEY
$EV prompts /tmp/run 1 && $EV write /tmp/run 1 && $EV check /tmp/run 1 && $EV judge-write /tmp/run 1 && $EV judge /tmp/run 1
$EV prompts /tmp/run 2 && …the same for attempt 2…; $EV report /tmp/run; $EV cost /tmp/run
$EV compare backend/tools/lesson_eval/results/replay-2026-12-08 backend/tools/lesson_eval/results/r3-haiku /tmp/run
```

Tests: `tests/lesson_writer_eval_test.ts` (the full replay at 316 of 366, the adapter and the cost formula, the import checks over all 222 files, the lesson-only model switch). Backend suite under the Node shim: 824 of 824. Deno was not available in this container, so `deno task check` was not re-run on these files.

## Q1 judge check

Session Q1 (9 December, late) re-judged a stratified sample of the 222 import items itself, with the exact production judge prompt and Sonnet's verdicts hidden, to check that F3's Sonnet subagent judges held the bar. Full write-up, sample ids, seed and verdicts: `backend/tools/lesson_eval/results/q1-judge-check/` (`report.md`, `sample.json`, `verdicts.json`).

- **Sample:** seed 20261209; 32 of 156 word packs and 14 of 66 micro lessons (at least 20% and at least 10 per type). Only passes could be sampled: the rejected attempts were not committed with the run, so the **false-fail rate is not measurable** on this branch.
- **Result:** agreement 46 of 46. False-pass rate (Sonnet passed, Q1 failed) **0% for word packs and 0% for micro lessons**, under the 5% gate, so **both types stand** and the numbers in §0.4 (156 packs, 66 lessons, 222 to insert) are unchanged. Scores: Sonnet mean 0.853 / 0.862 per type, Q1 mean 0.881 / 0.887.
- **Import set:** unchanged at 222 files; the offline dry run was re-run and gave the identical `dry-run-report.md`. Backend suite under the Node shim 824 of 824. The import was not run.
- **Notes that are not failures:** six items have fully correct typed answers missing from `accepted` (listed in the report; production would have merged them from the judge's `alternatives`, the offline pipeline did not); in 8 of 32 packs the fill-blank reuses the entry's example sentence verbatim, which the judge prompt does not forbid but the writer prompt should; three small wording notes (`compagnie`, "settle the problem", "Je perds mes clés.").
- **Caveats:** one re-judge, same model family as writer and judges; no French teacher yet. `docs/plan-24h.md` on this branch has no "Revision 2" or "Q1" section, so the brief in the Q1 kickoff was followed as written.

## 1. Summary

- **Root cause of the empty library (audit R2): confirmed and fixed.**
  - All 366 generations on 8 December failed on our side. 365 failed the rule checks and 1 was unreadable.
  - Prompt version 1 never said which field holds what for each question kind. The model put the true/false claim and the translate text in `prompt` instead of `statement`, and repeated the answer inside `accepted` and `closeEnough`.
  - The writer also saw only an opaque concept id such as `definite-articles`, never what the concept is.
- **After the fix:**
  - **Replay:** the stored 8 December rejections now pass the rule stage, **17 of 21** (was 0). The 4 still refused fail for real reasons.
  - **Judge on the replays:** with production's verdict rule, the judge refuses **all 19** of the replayed items that pass the rules. Several of them were wrong: wrong forms in `accepted`, lines in the wrong language, a translate answered in Spanish, a doubled word in a filled blank.
  - **Golden set:** 25 French needs covering every item type. **Every item passed the rule stage on the first try.** **22 of 25 ended up saved within production's 2 attempts** (round r2):

| Type | Cases | Rules, 1st try | Judge, 1st try | Saved within 2 tries |
|---|---|---|---|---|
| micro_lesson | 13 | 13/13 | 9/13 | 11/13 |
| lesson_set | 2 | 2/2 | 1/2 | 1/2 |
| word_pack (2 core-track, 1 personal) | 3 | 3/3 | 3/3 | 3/3 |
| phrase_pack | 2 | 2/2 | 2/2 | 2/2 |
| scenario_pack | 2 | 2/2 | 2/2 | 2/2 |
| comprehension_check (article, clip, target-only B1) | 3 | 3/3 | 2/3 | 3/3 |

  Round r1, with an earlier prompt and a judge without an anchored score scale, scored 19/22 on the first try. Per-case outcomes are in `backend/tools/lesson_eval/results/r{1,2}/report.md`.
- **The big caveat: the writer model.**
  - Production writes with `openai/gpt-4o-mini`; these numbers come from a much stronger writer.
  - The prompt fixes remove the mechanical failures for any model: every 8 December failure shape is now either told to the writer or repaired deterministically.
  - Whether gpt-4o-mini's French passes the judge as often was unmeasured when this section was written. **It has since been measured on the stored candidates: it does not (section 0.1).**
  - The writer model is an owner decision (audit §4.2).

## 2. What changed (all in backend `_shared/lesson_*`, except where noted)

**`lesson_prompts.ts`: prompt version 2** (`CONFIG.lessonLibrary.promptVersion` 1 → 2)

- **The exact fields of every question kind**, each with a placeholder-only JSON example. No target-language text is written; a test enforces this.
  - **tf:** `prompt` is the instruction line and `statement` is the claim.
  - **translate:** goes from the learner's language into the target, `statement` holds only the text to translate, and `prompt` is "".
  - **fill_blank:** exactly `_____`; the sentence and hint leave one right form; no doubled word once filled.
  - **mc:** the option count and the key.
- **Alternative-form rules spelled out.** `accepted` holds only *other* fully correct answers and never the answer itself. `closeEnough` holds only the answer plus a little more. Most questions have both empty.
- **The language of every field.** The learner's language for every line they read; the target language only for the forms being taught.
- **The concept brief.** The concept's name, description, category and map level come from the course map (see below), plus guidance by category:
  - **Choice concepts** (tense choice, tu/vous, savoir/connaître): no hint or translation may decide the choice.
  - **Pronunciation concepts:** tested through writing only, never by drifting to another rule.
- **The intro must not give answers away**, in the rule, the example or the common mistake.
- **A self-check list**, and retries name the failed codes.
- **The judge:**
  - checks the language of each line, the concept, the direction of translate questions, the filled-in fill-blank sentence and giveaways;
  - has two new blocking codes, `off_concept` and `wrong_language` (added to `CONFIG.lessonLibrary.judge.blockingIssues`);
  - uses a **score scale anchored to the 0.8 pass bar**. Without it, judges answered "ok, no issues, 0.78", which production then refuses.

**`lesson_checks.ts`: deterministic repairs in `readGenerated`**

Each repair only moves a string the model wrote or drops something the rules would reject anyway. None writes text; a test proves it on the replay.
- A tf claim or translate text found in `prompt` moves to `statement`.
- `___` (three or more underscores) becomes the blank token.
- `accepted` and `closeEnough` lose:
  - the answer itself;
  - repeats;
  - accent-only variants of the answer;
  - fill-blank forms with a different word count;
  - "close enough" forms that do not contain the answer.
- A hint that prints the answer is dropped.
- Questions are fitted to the type's shape: surplus questions are dropped, and a lesson's tap questions are put before its typed ones.
- A pack drill question's `targets` are restricted to the pack's entry forms, or read off the question when the model named none.

**`lesson_checks.ts`: rule changes**

- `prompt` is now optional for translate and tf. The app shows its own instruction for translate. For tf, an iOS fallback "True or false?" was added in `LessonLibrary.swift` (one line, with a test).
- **The intro-example rule.** A one-word fill-blank answer counts only together with the word next to its blank. Before, an article lesson could never pass, because any example of the rule contains "le" or "la". This rule caused 226 of the rejections.
- **New rule `fill_blank_answer_repeats_next_word`.** A multi-word answer whose last word doubles the word after the blank ("_____ est …" answered "C'est"; "J'ai _____ ami" answered "un ami").

**Concept briefs: `concept_briefs.json` / `concept_briefs.ts`** (new)

- `backend/tools/concept_briefs/build.py` copies every concept's name, level, category and description verbatim from the maps: `ConceptTaxonomy.swift` for French and `docs/curriculum/<code>.md` for the 48 others. That is 10,257 concepts in 49 languages, 1.6 MB.
- Config codes `pt` and `no` resolve to the `pt-BR` and `nb` maps.
- **Re-run the builder after any map change** (sessions 7 and 8 are rewriting maps). Check mode: `python3 backend/tools/concept_briefs/build.py --check`.

**`lesson_library.ts`**

- **A signed-in need whose concept id is not in its language's map** now gets `unknown_concept` (404 in `lessons/index.ts`, a one-line edit) instead of a lesson guessed from the slug.
  - Guests still get `no_shared_item` (H3).
  - The starter job lists such ids in `stats.unknownConcepts` and skips them.
- `parseJudge` is exported for the evaluation.

## 3. Tests

- **Backend:** 665/665 under the Node shim (652 before).
  - New file `tests/lesson_replay_test.ts` covers the replay, the no-text-written proof, each repair, the intro rule, the doubled-word rule, the concept briefs and the prompt's field contract.
  - The old tests were updated where they relied on version-1 behaviour: the reorder is now a repair, and concept ids must be in the map.
- **`deno task check`:** only the 3 pre-existing `BufferSource` errors remain (session 4's item). The new files type-check.
- **iOS harness:** 1623/1623 (1622 before), including `aTrueFalseQuestionWithAnEmptyLineGetsTheAppsOwnLine`.

## 4. The evaluation harness (`backend/tools/lesson_eval/`)

**`golden.json`: 25 French needs**

- **13 micro lessons:** A1–B2 grammar, two choice concepts, liaison (pronunciation), tu/vous, dropped *ne* (register), savoir/connaître, *en*/*y*.
- **2 lesson sets.**
- **3 word packs:** the real core-track packs `core:fr:1.2.3.4.5` and a band-2 pack, with the lexicon's lemmas, plus a personal pack.
- **2 phrase packs and 2 scenario packs.**
- **3 comprehension checks** on real production sources: the A2 level version of original 846d5d2e, and the native captions of video eBY-a6BPy6Y at A2 and at B1, target-only.
- **Learner languages:** en, es, pt, hi, zh, ar.

**`eval.ts`**
- `prompts`: the exact `generationPrompt`, using `itemNativeLanguage` and the core-pack need exactly as `getCorePackItem` builds it.
- `check`: `extractJson` → `readGenerated` → `itemProblems` plus `corePackProblems`, then `lessonJudgePrompt`.
- `judge`: `parseJudge` plus `mergeAlternatives`.
- `report`.
- `replay-judge`: the 8 December items as negatives.

**Writers and judges** are separate subagents, run through workflows. They were told to read only the prompt file.

## 5. Findings that remain (ranked)

1. **The writer model.** Measured in section 0: gpt-4o-mini's stored lessons pass the rules 86% of the time and the judge 2–7% of the time; the recommendation is Sonnet 5.5 for lessons (section 0.3). Still open: gpt-4o-mini under prompt version 2 (about 20 funded calls).
2. **Judges disagree.** Two independent judges given the same 25 items disagreed on 5, and each time the stricter one was right: "une" also fits a blank, a common-mistake line gives answers away, an `accepted` form contradicts the lesson. One judge pass therefore lets some flawed items through.
   - Recommendation: for shared items (the starter and core packs, served to everyone), require **two judge passes**, or a judge model stronger than the writer.
   - The learner "this looks wrong" report and the retirement rules (`variants.retireReports` 5) are the backstop.
3. **Pronunciation concepts in text lessons.** Liaison failed in every round: a typed question cannot test a sound.
   - Recommendation (owner or engine decision): exempt pronunciation-category concepts from the typed-recall rule of micro lessons, or teach them only through Speak items. Until then, expect most of them to fail generation, which spends 2 LLM calls each. The starter job should not list pronunciation concepts.
4. **Comprehension sources above the need's level.** A2 checks on a news clip full of legal and medical vocabulary were judged too hard on the first attempt.
   - Recommendation: the server should refuse a check whose source band profile sits well above the level (see the tagging section).
5. **Intro giveaways of a single conjugated form** (`aurions` in "nous aurions perdu") are left to the judge.
   - The rule cannot tell a content form from an article without a per-language word list.
6. **App copy.** `FeedCardFlows.typedInstruction` hard-codes "Type it in French". This is wrong for every other target language once one is wired. It is a hot-adjacent iOS file, so it is not changed here.
7. **Observability (audit R3, session 4).** `generateItem` still swallows an LLM error as `llm_error` without a rejection row.

## 6. After OpenRouter is funded (for session 4, the deployer)

1. **Deploy:** `lessons`, `lesson_starter` and `pack_pregen` (prompt v2; no migration).
2. **Run `lesson_starter`** for fr with a small plan first, for example the 8 A1 grammar concepts × en, then read the results:
   - `select stage, problems from lesson_rejections where prompt_version = 2`;
   - `select count(*) from lesson_library`.

   Expected: almost no `rules` rejections. The judge stage tells the writer model's real quality.
3. **Run `pack_pregen`** for fr bands 1–2. Each core pack is a `word_pack` that must teach every lemma (`pack:missing_lemma:*` lists any that are missing).

## 7. Content → concept and level tagging

The full audit, with production numbers, is in `docs/lesson-quality-report-tagging.md`. It was done by a subagent with read-only SQL.

- **No video, news item or Discover item carries a concept tag**, by design in v1 (`docs/feed-engine-build-plan.md`). Content reaches a concept only when a learner saves a word from it: the device's `ConceptTagger` / `HeuristicTagger` tags the saved word.
  - Its 48 trigger ids and 14 part-of-speech ids all exist in the 234-id French taxonomy.
  - The tagger is French-only.
  - There are no production rows to measure yet, because `gap_items` and `lesson_library` are empty.
  - The lesson side now refuses unmapped ids (`unknown_concept`), so a wrong id can no longer reach generation.
- **Levels are heuristic and unmeasured.**
  - **Videos:** of 188 ready French videos, 151 have a band, all from the long-word proxy, because no video has a lexicon profile while `lexiconVersion` is null (session 4 has since set it to 1 on the trunk). **37 (20%) have no band**, and both the SQL pool filter and the device score let unrated videos beat rated ones one band away.
  - **News and Discover level versions:** 139 exist (A1 60, A2 79, none at B1 or above), none lexicon-profiled.
    - 47% of the A1 versions break the A1 sentence-length limit, which is only a soft check.
    - A1 and A2 versions cannot be told apart on long-word share.
    - One A1 version keeps an English word in the French text.
- **Fixed** (`_shared/difficulty.ts`, `difficulty.version` 1 → 2, 3 new tests):
  - Elided clitics no longer make a common word count as "long".
  - Silence between caption lines no longer reads as slow speech; for example, a cooking video rated A1 at 0.43 words/s.
  - Existing rows keep their band until they are re-enriched.
- **Left for other owners:**
  - The unrated-video handling (backend pool and feed score). It was not changed because it would move the feed simulation results, so it goes to session 5 (engine).
  - A hard level check for A1/A2 level versions (sentence length, lexicon coverage, off-language words).
  - Re-calibrating the band cut points once lexicon profiles exist.
  - Captions that are on-screen text rather than speech.
  - A concept tagger for languages other than French.
  - From the lesson evaluation: a comprehension check should not be generated when its source's band profile sits well above the need's level (finding 4 above).
