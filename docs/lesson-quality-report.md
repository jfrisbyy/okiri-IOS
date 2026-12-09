# Lesson quality report (session 6, 9 December 2026)

Branch `claude/p24-lessons`. Scope: lesson and micro-lesson generation end to end (prompts, `readGenerated`, rule checks, judge), and how content is tagged to concepts and levels. OpenRouter stays unfunded during the push, so **nothing was generated in production**. Quality was measured offline with Claude subagents as the writer and as the judge, each given the exact production prompts. Everything between writer and judge is the production code path.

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
  - Whether gpt-4o-mini's French passes the judge as often is **unmeasured**. The first funded run must be read from `lesson_rejections` (section 6).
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

1. **The writer model is unmeasured.** Before trusting a full starter or pack run, run about 20 needs with gpt-4o-mini once funded and compare against `results/r2`. If its judge pass rate is well below this one, choose a stronger `piece` writer (owner decision; cost).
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
