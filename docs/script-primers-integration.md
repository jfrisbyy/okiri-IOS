# Script primers (Codex C7): what is in the tree and what the app needs to teach one

Codex integration session, 9 December 2026 (`claude/p24-codex-integration`). **Nothing in the app reads a primer
yet, and no language was switched on.** This page says what was brought in, how it was checked, and what has to
exist before a learner can be taught from one.

## What was brought in

From `origin/codex/p24-scripts` @ `d94c2ea`, only the two primers that pass the package's strict qualification:

| Language | File | Units | Symbols | Drills | Review |
|---|---|---:|---:|---:|---|
| Russian (`ru`) | `content/scripts/ru/primer.json` + `SOURCE.md` | 6 | 33 | 72 | A and B resolved (`docs/codex/C7-reviews/ru-*.md`) |
| Modern Greek (`el`) | `content/scripts/el/primer.json` + `SOURCE.md` | 4 | 24 | 52 | A and B resolved (`docs/codex/C7-reviews/el-*.md`) |

Also `content/scripts/README.md` (the data contract), `content/scripts/tools/validate_primer.py` with its tests,
and `docs/codex/C7-REPORT.md` / `C7-PROGRESS.md`. **Left on the Codex branch:** ja, ko, zh (lexical holds),
ar and hi (reviews open), the Amharic survey, and the ja/zh helper scripts.

## Checks run here

```sh
python3 -B -m unittest discover -s content/scripts/tools/tests          # 9 tests
python3 content/scripts/tools/validate_primer.py content/scripts/ru/primer.json   # structural: 0 holds
python3 content/scripts/tools/validate_primer.py content/scripts/el/primer.json   # structural: 0 holds
```

Strict check against rebuilt word tables (the tables stay outside git):

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$W/cache" ru            # curl; urllib is refused by the proxy here
python3 -I backend/tools/lexicon/build_lexicon.py ru --out "$W/lex-ru" --dry-run --source-cache "$W/cache"
python3 content/scripts/tools/validate_primer.py content/scripts/ru/primer.json --lexicon "$W/lex-ru" --strict
```

Result for both languages: exit 0, `"holds": []`. The rebuilt `lemmas.tsv` and `forms.tsv` have the SHA-256
digests each `SOURCE.md` records (ru `78b66432…` / `3144af6a…`, el `aed04c22…` / `2d5eb418…`), so every example
word's claimed rank was checked against the same tables Codex used. Neither primer uses `a1-map` evidence, so no
frequency plan is needed.

**Not checked by anyone:** rendering on a device, audio (the primers describe future recordings; there are
none), handwriting, and learning outcomes. No native speaker has read either primer.

## What a primer is, and what the app's script course is

They are two different shapes, made independently.

**A primer** (`content/scripts/README.md`) is a flat authoring inventory:
- ordered **units** of four to eight **symbols**;
- per symbol: display `forms` (e.g. `["а", "А"]`), a name, a romanisation and its system, broad IPA, a hint,
  and two or three example words with meaning, reading and frequency evidence;
- per unit: two **drills** per symbol (`symbol-to-sound`, `sound-to-symbol`), each a prompt and **one answer,
  with no distractors**;
- per unit: one cumulative **reading** (a word, its reading and meaning, and the symbol tokens it is made of).

**The app's script course** is already on main (script line, session s05), as an engine with views that no
screen mounts yet:

| Piece | File | Role |
|---|---|---|
| Pack model | `ios/Okiri/Services/ScriptTeachingModels.swift` | `ScriptTeachingPack`: groups of units, concepts, items of kind `letter`, `confusable`, `trace`, `build`, `reveal`, `typed`, `gate`, and a milestone rule |
| Engine | `ScriptTeachingEngine.swift` | Admits a pack (reviewed revision or synthetic), validates it, picks the next item, grades a response, decides the milestone |
| Progress | `ScriptTeachingProgress.swift` | Per account, language, variety and revision |
| Session | `ScriptTeachingPresentation.swift` | One observable session shared by the feed and Learn |
| Views | `ios/Okiri/Views/ScriptTeachingUI.swift`, `ScriptTeachingTracePad.swift` | `ScriptTeachingFeedPage`, `ScriptTeachingLearnPanel`, `ScriptTeachingExercise`. Nothing outside the file references them |
| Audio | `ScriptTeachingAudioPlayer.swift` | Plays a reviewed local audio cue |
| Feed slot | `FeedModel.scriptTeachingCard`, `FeedRanker` (`scriptTeaching:`), `FeedItem.scriptTeaching` | At most one script card in a batch; the closure returns nil today |
| Reading gate | `AppStore.scriptTeachingMilestone` | Optional hook; with none set the milestone counts as met |
| Reading aid | `ScriptReadingAid.swift` | One reviewed reading bound to a source cue and a concept; shown while the concept is learning, faded when mastered, returned when slipping |
| Fixtures | `ios/OkiriTests/ScriptTeachingFixture.swift` | Synthetic Korean and Russian packs: the only packs that exist |

So: **the engine and views exist, the content and the host do not.** No reviewed `ScriptTeachingPack` is
bundled, nothing builds a `ScriptTeachingPresentation` in the app, and `ru` and `el` have no
`TargetLanguageConfig`.

## What the app needs in order to teach a primer

In dependency order. Items 1–3 are data and tooling and can be done on Linux; 4–7 need Xcode.

1. **A converter, primer → `ScriptTeachingPack`** (new tool, e.g. `content/scripts/tools/build_script_pack.py`,
   plus a bundled `ScriptPack.<code>.json` and a decoder; `ScriptTeachingPack` is not `Codable` today).
   The mapping, and what each side lacks:
   - unit → `ScriptTeachingGroup` with one `unitID` per symbol;
   - `symbol-to-sound` and `sound-to-symbol` drills → `letter` items. **The engine requires at least two
     choices on every recognition item** (`validItem`), and primer drills carry one answer. The converter has
     to generate distractors: from the same unit first, then earlier units, never a symbol with the same
     romanisation (Greek η, ι, υ all read *i*; ο and ω both *o*). This is a content decision that needs the
     same two-reader review the primers had, not only a script;
   - unit `reading` → a `build` or `typed` item (the tokens are exactly the tiles);
   - example words → `reveal` items and the `gateWords` of a gate, where the script has one;
   - **every item of a reviewed pack must carry a `reviewReference`** (`validItem`): use
     `content/scripts/<code>/primer.json@<sha256>#<drill>`.
2. **Concept ids.** Engine items point at curriculum concepts (`script-letters-familiar`,
   `script-letters-false-friends`, … in `docs/curriculum/ru.md` and `el.md`: 12 script concepts for Russian,
   14 for Greek). Primer units are ordered by teaching sequence (`ru-01` … `ru-06`, `el-01` … `el-04`) and do
   not name a concept. Someone has to assign each unit, or each symbol, to a concept. Russian's milestone rule
   (`.scriptConcepts`) needs at least one non-recognition A1 `script-…` concept in the pack. A primer covers the
   letter concepts only: typing, italics, capitals, loanwords (ru) and digraphs, accent, diaeresis, final-sigma
   typing (el) need items the primers do not have.
3. **A Greek grading rule.** `GraderLanguageRules.ScriptComparison` has `legacy`, `hangul`, `cyrillic`.
   `ScriptTeachingEngine.init` refuses a language whose rule is `legacy`, and `isValid` accepts only the
   Hangul and Cyrillic milestone shapes, so **Greek cannot start today**. It needs a `.greek` case: fold the
   tonos for letter identity but not for words, treat `σ`/`ς` by position, keep `ΐ`/`ϊ` distinct, and a
   milestone rule (`.scriptConcepts` fits). Spec: `docs/non-latin-foundation.md` §7, `docs/writing-systems.md`.
4. **A host.** One place that, for the active language, builds the engine and a `ScriptTeachingPresentation`
   (scope from the account, language, variety, activation and pack revision), puts it in the environment
   (`ScriptTeachingPresentationKey`), sets `FeedModel.scriptTeachingCard = { presentation.nextFeedCard() }` and
   `AppStore.scriptTeachingMilestone`, mounts `ScriptTeachingFeedPage` in the feed's page switch and
   `ScriptTeachingLearnPanel` in Learn, and tears all of it down on a language or account switch. These are
   hot files (`AppStore`, `FeedModel`, the feed views).
5. **Audio.** Every `symbol-to-sound` drill is a sound question. With no recordings the app can only show the
   romanisation, which the Russian primer's own `learner_note` says is a spelling aid, not a pronunciation.
   A reviewed pack's audio must be a local file with a word id (`validItem`). Until recordings exist, sound
   drills should be converted as romanisation choices and labelled as such, or left out.
6. **Tracing** (optional). The primers store links to stroke references only, by design (the Hershey Cyrillic
   data is plotting order, not handwriting order). `trace` items need a `StrokeAssetAdapter` asset per glyph
   (`StrokeTracing.swift`); without one the engine skips them and the Learn panel says so.
7. **The language itself.** A gated `TargetLanguageConfig` for `ru` and `el` with a script capability, a
   `CONFIG.gatedLanguages` block, an A1–A2 Foundation pack (`content/foundation/` has neither language), and the
   readiness gate R1–R7 (`docs/languages/pack-languages.md`). A script course alone does not make a language
   learnable.

## Where `ScriptReadingAid` fits

It does not consume a primer directly. An aid is a reviewed reading for one source cue, tied to one concept, and
its visibility follows that concept's mastery (`presentation(for:conceptId:in:)`). The primers feed it in two ways:

- **The fading rule needs the concept ids from step 2.** Once a unit's symbols belong to
  `script-letters-false-friends`, a cue that exercises those letters can show its reading until that concept is
  mastered.
- **The romanisation convention is settled per language** (`reading_system`: a BGN/PCGN-style learner aid for
  Russian, an ELOT 743-style transcription with stress marks for Greek), so aids written later use the system
  the learner met in the primer. The primer's unit readings and example words (word, reading, meaning) are
  ready-made first aids for items whose whole text is one of those words.

## Smallest useful next step

A Russian script pack end to end, because the engine already accepts Cyrillic: write the converter with
reviewed distractors, map the six units to the Russian letter concepts, load it as a synthetic-flagged pack in
`ScriptTeachingFixture`'s place, and run the existing script suites against real content. Greek follows once it
has a grading rule. Neither needs a new view.
