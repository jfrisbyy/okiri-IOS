# The shared lesson library (wave 2)

Generated lessons, packs and comprehension checks are kept in a shared library and reused (pass-3
notes, 8 December 2026: "Lessons are generated, not hand-built per language", "Reuse or
regenerate", "Comprehension checks on media", "Grading is lenient, with a note"). This page
describes what landed. Everything is keyed by target language and tested for French and the
synthetic `xx`.

## What it does

One request asks for one need and gets back one checked library item.

- **Item types:** micro lesson, full-lesson item set, word pack, phrase pack, scenario pack and
  comprehension check (2–3 tap questions on a clip window or an article version).
- **Reuse or regenerate.** Saved candidates of the same type and language are scored. The item
  with the best score is reused if it clears the threshold for its type; otherwise a new item is
  generated, checked, judged and saved for the next learner with the same need.
- **Fit terms:**
  - target: the concept; the word or phrase set (F1); a scenario pack's theme; or the comprehension
    check's source;
  - level: the same band, or one band away at a discount;
  - native language;
  - comprehensibility: the item's token counts per frequency band × the learner's P(known) per
    band. The phone sends this coverage profile, never its word list;
  - theme or interests;
  - not seen (a gate);
  - quality: the judge's score as a prior, then outcomes, plus a bonus once promoted.
- **Gates** rule a candidate out:
  - a wrong language or type;
  - a retired or seen item;
  - two or more bands away;
  - the wrong native language (a target-only item fits any native language from B2);
  - a personal item, for a shared tier;
  - a target match below the minimum for its type.
- **Checks before saving:**
  - **Rule checks** (`_shared/lesson_checks.ts`) make sure every question can be graded:
    - multiple choice has 3–4 distinct options and one key;
    - true/false has a statement and a truth value;
    - a fill-blank has exactly one blank, an answer the sentence does not print, alternatives with
      the answer's shape, close-enough forms that contain the answer, and a hint that does not give
      the answer away;
    - a translation has native-language text that does not contain the answer;
    - a lesson opens on a tap item and ends on typed recall;
    - a pack's drill uses only the pack's own entries;
    - a comprehension check is tap-only, asks the gist first, and is written in the learner's own
      language below B1 and in the target language from B1.
  - **The LLM judge** checks for correct, natural target language and one defensible answer per
    question. It can also add missing alternatives, and these go through the same rules.
  - Every failure is recorded in `lesson_rejections` as training data.
- **Entitlements.** Guest and free learners get shared items only: the best saved fit, or a
  generic variant made for everyone (concept, level and native language only). A pack built from
  one learner's own words is never generated for them. Paid learners (tier verified on the
  server) can get personal items, within a daily cap per learner.
- **Comprehension checks** are written from the server's own copy of the source: the shared level
  version for an article, or native captions cut to the window for a clip (Supadata, with a daily
  cap). They are keyed by source, the hash of that text, and level.
- **Outcomes** record completion, answers, correct and close-enough answers, retention and "this
  looks wrong" reports. They promote a variant or retire it. Any variant with three reports is
  retired at once.
- **The starter-set job** (`lesson_starter`) keeps one shared item per concept, type and native
  language. Its body carries the language's concept list, because the server holds no concept map.

All numbers are in `CONFIG.lessonLibrary` (`MARK: Lesson library`).

## Files

**Backend:**
- `_shared/lesson_contract.ts`: wire types and parsers.
- `_shared/lesson_checks.ts`: the rule checks and reading the model's reply.
- `_shared/lesson_fit.ts`: fit scoring.
- `_shared/lesson_quality.ts`: quality, promotion and retirement.
- `_shared/lesson_prompts.ts`: the generation and judge prompts.
- `_shared/lesson_library.ts`: the service, the in-memory ports and the starter job.
- `_shared/lesson_store.ts`: the Supabase store and source texts.
- `_shared/lesson_runtime.ts`: runtime wiring.
- `lessons/index.ts` and `lesson_starter/index.ts`: the Edge Functions.
- Tests: `tests/lesson_checks_test.ts` and `tests/lesson_library_test.ts`, with deterministic stubs
  in `tests/support/lesson_stub.ts`.

**Migration** `0016_lesson_library.sql` (for review). It is checked by
`backend/tools/pg-check/run_lesson_library_check.sh` on Postgres 17 and re-applies cleanly.

**Fixture:** `tests/fixtures/lessons/library_responses.json`. It is byte-identical to
`ios/FluentFrenchIOSTests/Fixtures/lessons/`, and a backend test checks that.

**Device:**
- `Models/LessonLibraryWire.swift`: wire types.
- `Services/LessonLibrary.swift`:
  - library items → the existing cards and their `GapItem`s;
  - `LenientGrading`;
  - request builders;
  - outcome counts;
  - `AppStore.adoptLibraryGaps`.
- `Services/LessonLibraryClient.swift`: the transport, the cache, and the ready comprehension
  checks behind FE-12's `FeedComprehensionCheckSource`.
- Tests: `LessonLibraryTests.swift`.

## Grading and evidence on the device

- **Typed recall from the library** becomes a `FeedTypedPrompt` and a `GapItem`. `AnswerGrader`
  grades it, and it is recorded through the real `FeedModel` path, so the mastery rule sees it
  exactly like a lesson answer.
- **Close enough.** After `AnswerGrader`, `LenientGrading` checks for a close-enough answer. It
  accepts either:
  - a listed close-enough form; or
  - the whole word around the blank, for example the whole word typed into a "___-y" blank.

  The answer becomes `AnswerVerdict.closeEnough(expected:)`. It counts as correct, is graded
  `.hard` like an accent slip, and the exact form is shown. `FeedProving.grade` uses it, so authored
  recall items get the same leniency.
- **Comprehension checks** show as micro-lesson cards with the id `ccheck:<content item id>:<level>`
  (`FeedFlow.comprehensionCheckIdPrefix`, kept apart from the meaning check's `check:<gap id>`). A
  check belongs to the item before it: when the feed drops it, it is never pooled as a micro
  lesson. Only a question about a word or phrase
  (role `word`) has a gap, so only that question gives recognition evidence. Gist and detail
  answers count the day and feed the item's outcome, and nothing else.

## Left for integration

- `FeedModel` does not call the client yet. The planner and composer packages decide when to
  fetch, then hand ready checks to `comprehensionChecks`.
- `LibraryPack` is the library's own pack card. FE-13's `MicroPack` (once it lands) should adopt
  it, or map from it.
