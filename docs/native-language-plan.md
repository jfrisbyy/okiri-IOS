# Native-language plan: Okiri for learners whose own language is any of the launch-15
> **Owner update, 8 December 2026:** launch with 5 native languages: English, Spanish, Mandarin
> (Simplified), Hindi and Portuguese (Brazilian). None of them is right-to-left, so RTL work is
> deferred. The app follows the phone language. Translation is by AI only: no paid human review
> and no human engineers. Read the review costs and engineer-month sizes below in that light.

Status: plan, written 7 December 2026, from a read-only audit of `ios/FluentFrenchIOS/`.
Decision it implements: `docs/redesign-pass3-notes.md`, "Decided (8 December 2026): language scope,
switches, discover agent". A learner's own language may be English, Mandarin Chinese, Hindi,
Spanish, French, Arabic, Bengali, Portuguese, Russian, Urdu, Indonesian, German, Japanese, Turkish
or Vietnamese. They get the full app in that language: interface; explanations, glosses,
translations, Kiri and recaps; right-to-left (RTL) layout for Arabic and Urdu. English is not a
pivot. Target languages stay Latin-script for now.

All file:line references are to `ios/FluentFrenchIOS/` and were true on the audit date; other
agents are editing, so re-grep before acting on a line number.

Terminology: "native" means the learner's own language (`LanguagePair.native`); "target" means the
language being learned. Today target is always French, and the code says `french`/`english` where
it means target/native. That naming debt is part of this work.

---

## 0. Summary in numbers

| Area | Count | Where |
|---|---|---|
| Hard-coded UI strings in Views/ + Components/ | about 1,180 string literals; 317 lines are direct `Text/Label/Button/navigationTitle/...("literal")`; 286 lines interpolate (`"\(n) cards"`); about 250 are accessibility labels/hints | 41 files, table in 1.1 |
| Strings already localised | 0. No `.xcstrings`, `.strings` or `.lproj`; `String(localized:)`/`LocalizedStringKey` never used (`project.pbxproj:196` `developmentRegion = en`) | whole app |
| Copy types (engine copy) | `HomeCopy` ~93, `LessonCopy` ~50, `ReadinessCopy` ~24, `OnboardingCopy` ~22, `LibraryCopy` ~35, `VideoFeedCopy`+`TranscriptCopy` ~51 string literals, plus `TalkSupport` ~17, `AssessmentService` ~49, `ConceptSelector` ~23, `FeedCardFlows` ~19, `LearnHome` ~13, `FeedRanker` reasons ~7 | Services/, Models/Readiness.swift |
| Concept taxonomy | 234 `c(...)` entries, each with an English name and description | Models/ConceptTaxonomy.swift |
| Bundled English content in `FoundationContent.json` | 82 skills; 998 items, 246 probes, 319 teaching examples, 212 contrasts. About 7,200 English strings, about 55,600 English words, 762 KB file | Resources/FoundationContent.json |
| Other bundled English data | ResourcesData (idioms, pronunciation tips, tenses: 183 hits, 132 `englishTranslation`/`exampleTranslation` uses overall), ListeningData, ConverseScenario, ScenarioGuide, SampleData, SpeakingPrompts, ReadingContent | Models/ |
| LLM prompts that assume an English learner | 11 system prompts in 9 services, plus 1 user prompt | 3.4 |
| Persisted data that stores English | `GapItem.englishTranslation/exampleTranslation/explanation` (301 references to `englishTranslation|exampleTranslation` in 24 files), `TranslationCache` direction `fr-en`, `ProgressSnapshot` | 2.3 |
| English-pivot grading code | `AnswerGrader.englishDeterminers`, hint-leak check, `LessonQuestionParser` "Translate to French:" | 1.6 |
| Direction-sensitive icons that will not flip by themselves | 29 `chevron.left/right`, `arrow.left/right` uses | 1.9 |
| Existing tests touching language | `AppEntryTests`, `AnswerGraderTests`, etc.; nothing for locale or RTL | FluentFrenchIOSTests/ |

The honest size: this is a cross-cutting product change, not a feature. The UI string work is large but mechanical.
The content work is cheap in money and expensive in quality control. The hard parts are the data model
(English is baked into saved cards), grading (English determiners), bidirectional text, and phonetic
respelling, which cannot be machine-translated.

---

## 1. Audit

### 1.1 Hard-coded UI strings (Views/ and Components/)

There is no localisation infrastructure at all. Every literal is English. Approach to extraction is in 2.2.

Counts below are the broader metric (every string literal that looks like prose: 3+ letters, with a
space or a capital start, excluding SF Symbol names and storage keys). The narrower figure
(direct `Text/Label/Button/...` literal calls) is in the second column.

| File | Prose literals | Direct view-call literals | a11y labels/hints |
|---|---:|---:|---:|
| Views/ProfileView.swift | 105 | 40 | 23 |
| Views/SpeakView.swift | 68 | 35 | 9 |
| Views/ConverseView.swift | 68 | 30 | 18 |
| Views/DeckView.swift | 67 | 28 | 30 |
| Views/ListenView.swift | 58 | 23 | 16 |
| Views/AssessmentView.swift | 55 | 13 | 12 |
| Views/ReadView.swift | 51 | 32 | 17 |
| Views/ScenariosView.swift | 51 | 27 | 12 |
| Views/LearnView.swift | 43 | 24 | 18 |
| Components/SharedComponents.swift | 42 | 21 | 20 |
| Views/FeedSheets.swift | 39 | 27 | 8 |
| Views/RetentionView.swift | 35 | 16 | 7 |
| Views/WatchPlayerView.swift | about 30 | 20 | 18 |
| Views/FeedCards.swift | about 28 | 20 | 12 |
| Views/ContentScreens.swift | about 25 | 16 | 8 |
| Views/AccentView.swift | about 22 | 16 | 13 |
| Views/WatchView.swift, SwipeReviewView, TranslatorView, IdiomsView, TodayCard, Lesson/* (8 files), FeedPracticeCards, WelcomeView, DiagnosticsView, FeedView, GapsView, HomeView, TensesView, PreferencesView, GapCardView, KiriView, LanguagePickView, AccountPromptSheet, GlassComponents, YouTubeEmbedView, PlacementChoiceView | 1 to 13 each | | |
| RootView, AppHomeView, LessonViewModel | 0 | | |

Notes that change the extraction approach:

- **Interpolated and plural strings** (286 lines) need a catalog format with plural rules. English
  has two plural forms; Russian has four (one/few/many/other), Arabic six, Mandarin/Japanese/
  Vietnamese/Indonesian/Turkish one. Example: `Text("\(count) cards due")` becomes a
  String Catalog key with `%lld` variations, never `count == 1 ? "card" : "cards"`.
  Grep for `== 1 ?` and `"s"` suffix hacks and treat each as a plural key. Examples:
  `Models/WatchCatalog.swift:46-49` (`"%.1fM views"`, `"\(views / 1_000)K views"`),
  `Components/GapCardView.swift:284-285` (`"%.1fd"`, `"%.1f days"`),
  `Views/ProfileView.swift:845` ("`\(active) of 7 days practised`").
- **Strings built outside views** (helpers taking `String` parameters, such as `infoRow("signpost...", "Routes you to...")`
  at `Views/AssessmentView.swift:106`, `GlassCircleButton(accessibilityLabel: "Previous prompt")`
  at `Views/SpeakView.swift:469,485`) are not caught by `Text(...)` grep. The helper parameter type
  must change from `String` to `LocalizedStringResource`/`LocalizedStringKey`, or the call site
  wraps with `String(localized:)`. List of helpers to retype: `GlassCircleButton`, `infoRow`,
  `detailRow` (`LessonCompleteStage.swift:317`), `levelOption` (`FeedSheets.swift:253`), `navButton`
  (`AccentView.swift:374,377`), `memoryStat` (`GapCardView.swift:284`), and the shared pills and
  buttons in `SharedComponents.swift` and `GlassComponents.swift`.
- **Dynamic content that is not UI** (French words, the learner's own text, names) must stay out of
  the catalog. Wrap with `Text(verbatim:)`.
- **Wording that is a pun or a brand voice** (Kiri lines in `HomeCopy`) is not translation work; see 2.7.

### 1.2 English in engine copy

All of these are `static let`/`static func` returning English `String`, consumed by views. Their
natural destination is the same String Catalog (via `String(localized:)`/`LocalizedStringResource`),
keyed by stable identifiers, because they have the same plural and interpolation problems.

- `HomeCopy` (Services/HomeCopy.swift:18, about 93 literals): Kiri speech, daily-plan lines,
  `profileLearningLine` at :407-411 (`"Learning \(language) · \(level.rawValue) · Foundation"`). The
  language name is English here; in the catalog it must be the *localised* name of the target
  language (see 1.8).
- `LessonCopy` (Services/LessonCopy.swift:42, about 50): pills, completion actions (:274-302). Also
  `LessonSession.swift:819` formats a multiplier with `String(format: "%.1f")`.
- `ReadinessCopy` (Models/Readiness.swift:48, about 24).
- `OnboardingCopy` (Services/AppEntry.swift:125-170, about 22): `nativeTitle = "What's your language?"`
  (:155) and the whole onboarding. Note: onboarding's first screen is where the learner chooses the
  native language, so this screen must be shown in the *device* language (see 2.1).
- `LibraryCopy` (Services/LibraryModel.swift:486, about 35).
- `VideoFeedCopy` (Services/MediaSupport.swift:112) and `TranscriptCopy` (:155): includes
  provenance notices ("machine translation", :401-409).
- Not named "Copy" but the same thing: `AssessmentService.swift` (about 49; the placement test has
  English stems and options at :639, :716, :746), `ConceptSelector.swift:46` (the concept
  `explanation` is plain English), `TalkSupport.swift` (about 17), `FeedCardFlows.swift` (about 19),
  `LearnHome.swift:55` (`"Learning \(language) · \(level.rawValue)"`), `FeedRanker.swift:64-77`
  (`FeedReason.line`: `"Fresh in \(language.displayName) news"`, `"Trending in \(language.regionName) right now"`),
  `LessonScheduler.swift` (19 refs to `englishTranslation|exampleTranslation`), `CloudSync.swift` (user-visible
  sync errors), `AppStore.swift` (8).
- Enum labels returned as English: `AppLanguage.label` (Models/LanguagePair.swift:19),
  `LanguageAvailability.badge` ("Coming soon", :62), `IdiomCategory.label` (ResourcesData.swift:18),
  `FeedItem.swift:43,103,172` ("English label for ..." doc comments: these are label properties on
  feed enums), `GapCategory`/`GapDifficulty` labels in Models.swift.
- `ConceptTaxonomy.swift`: 234 concept `name` + `description` strings in English (for example
  `c("group-task-language", "Working on a task together", ...)` at :253). These are shown in the UI
  and are also fed to LLM prompts as `\($0.id) | \($0.name)` (`ConceptTagger.swift:42`). Treat names and
  descriptions as content (2.3), not UI strings: keep `id` as the key, move `name`/`description`
  to per-language overlay files, and keep the English name in the prompt (the model reads English
  fine; only the learner-facing text needs translating).

### 1.3 English in bundled data

`Resources/FoundationContent.json` (v2, 82 skills). The French is authored; the English is the
*meaning layer*. Fields that hold English (per skill unless stated):

| Path | Count | What it is |
|---|---:|---|
| `teaching.rule` | 82 | Paragraph explaining the rule, English prose with French examples inline |
| `teaching.commonMistake` | 82 | Explains the mistake an *English speaker* makes ("English speakers say 'je suis faim' because English uses 'to be'") |
| `teaching.examples[].en`, `.note` | 319 + 319 | Gloss and note |
| `teaching.contrast[].en`, `.note` | 212 + 212 | Gloss and note |
| `items[].en` | 998 | Card gloss |
| `items[].exEn` | 998 | Example translation |
| `items[].note` | 998 | Usage note (English prose) |
| `items[].diff` | 998 | Difficulty tag (`easy`...). Not English text; keep in base |
| `probes[].en`, `.exEn` | 246 + 246 | Gloss and example translation |
| `probes[].options` | 246 x 3 | Distractor *meanings*, English words |
| `probes[].ask` | 28 | Question prompt, English |

Not English and stays in the base file: `id`, `fr`, `ex`, `blank`, `alts`, `testable`, `diff`,
`category`. Careful: **`alts` are French spellings accepted by the grader** (`AnswerGrader.swift:213`),
not translations, so they stay.

Two native-language leaks inside "English" fields that translation alone does not fix:

1. `commonMistake` and many `note`s are about the *English speaker's* error. A Spanish or Russian
   speaker makes different errors (Spanish: gender and article agreement mostly shared; Russian: no
   articles at all; Japanese: no gender). A translated "English speakers say..." is wrong. These need
   a per-language-family rewrite, not translation (2.3).
2. `rule` often explains by contrast with English ("French keeps 'the' where English drops it"). For
   languages without articles that sentence is meaningless.

Other bundled English:

- `Models/ResourcesData.swift` (458 lines): `IdiomItem` has `literal`, `meaning`, `example`,
  `exampleTranslation` (:50-55, :356-367); `PronunciationWord.translation` and `audioHint` (:285,
  :304: `"Like English \"too\""`); `tips` arrays (:301, :325) compare French sounds to English
  sounds ("the French u doesn't exist in English"). The English comparisons are native-language-
  specific; they must be re-authored per language family, not translated.
- `Models/ListeningData.swift:41-49` (`english`, `titleEnglish`), `Models/ConverseScenario.swift:21-30`
  (`greetingEnglish`, `starterPhraseEnglish`, `titleEnglish`-style fields, 23 hits),
  `Models/ScenarioGuide.swift:19-26` (`english`), `Models/SampleData.swift` (25), `Models/ReadingContent.swift` (13),
  `Models/SpeakingPrompts.swift` (20), `Models/FoundationCurriculum.swift` (14 literals).
  `GapItem` (Models/Models.swift:131-137) is the saved-card shape: `englishTranslation`,
  `exampleTranslation`, `explanation`, `pronunciation` (the last is an English-readable respelling,
  see 1.4).
- Backend and feed payloads (`Models/FeedWireV2.swift`, `FeedItem.swift:252,280,302`) carry
  `english` fields for meanings and say-it cards. The feed server must be given the native code and
  return glosses in it (2.3, 2.6).
- Quality note: the rest of Foundation content is validated by `ios/tools/validate_foundation_content.py`
  and `foundation_lint.py`. These must become per-language aware (2.3).

### 1.4 LLM prompts that assume an English-speaking learner

Every prompt below says "English speaker", "English translation", "plain English", or produces
`english` JSON keys. All use OpenRouter `openai/gpt-4o-mini` (hard-coded in 5 places:
`ConverseService.swift:61`, `LessonService.swift:158,202`, `ConceptTagger.swift:71`,
`TranslationService.swift:146`, `TranscriptService.swift:324`).

| # | File:line | What assumes English |
|---|---|---|
| 1 | `TranslationService.swift:42-59` (word lookup) | "French dictionary for English speakers"; keys `translation`, `explanation` "plain-English", `exampleTranslation`; `otherMeanings` "English senses"; **`pronunciation`: "plain English-readable syllables ... re-nou-VELLE-ah-bel"**; `glossDirection = "fr-en"` (:23) keys the cache |
| 2 | `TranslationService.swift:110` (sentence translate) | `"\(source.englishName)→\(target.englishName) translator"` built from a 2-case enum `TranslationLanguage { english, french }` (:268-273) |
| 3 | `ConverseService.swift:115-124` (role-play tutor) | "English-speaking learner"; JSON `english`, "SHORT, kind English note", `correctedEnglish` |
| 4 | `ConverseService.swift:149-153` (hint) | "English speaker"; JSON `english` |
| 5 | `LessonService.swift:141-` (question writer) | "for an English speaker"; "answer is the correct English meaning; options has N plausible English choices"; `translation` kind |
| 6 | `LessonService.swift:196-200` (concept explainer) | "plain-English sentences" |
| 7 | `SpeakFeedbackService.swift:26-33` | "English speaker"; `correctedEnglish`, `naturalEnglish`, note "in English" |
| 8 | `ScenariosService.swift:29` | one-line JSON: `"english"`, `"questionEnglish"`, `"answerEnglish"` keys; "French language survival guide" |
| 9 | `TranscriptService.swift:318-320` | user prompt "Translate each numbered subtitle line below into French": this is *source to French* for captions that are not French; the source can be any language, so only the pivot/"English transcript" assumption is the issue (:95-97, :165, :169 fetch `lang: "en"` captions as the fallback) |
| 10 | `SceneJudge.swift:197` | Judging prompt is language-neutral except "learner of French"; fine once target is parameterised, no native language needed |
| 11 | `ConceptTagger.swift:45-` | System prompt neutral; the user message passes `english: "\(gap.englishTranslation)"` (:~60). Native gloss is fine for the model but name the field `gloss` |

Other prompt-adjacent points:

- JSON key names (`english`, `correctedEnglish`) are decoded by DTOs (`GlossDTO` at
  `TranslationService.swift:276`, `ConverseReply`, `SpeakFeedback`). Rename to `gloss`,
  `correctedGloss`, etc. once, and keep a decode alias for cached/old payloads.
- `TranslationCache` fingerprint includes `direction` (`TranslationCache.swift:35`), so the shared
  cloud cache already separates `fr-en` from `fr-hi`. Only the constant at
  `TranslationService.swift:23` has to become `"\(target)-\(native)"`.
- Transcript fallback chain assumes English captions are the universal source
  (`TranscriptService.swift:95-97,165-169`). That can stay (YouTube English auto-captions are
  plentiful), but the result's `TranscriptLanguage` enum has only `.french`/`.english`
  (`MediaSupport.swift:342-353`), and `.english` is used to mean "the line is not in the target
  language yet" (:481, :511, :529; `allowsWordLookup` at :429). Rename to `.target` / `.other`.
  The *displayed* translation under captions must come in the learner's language (a second
  LLM pass, as today, with native instead of English).

### 1.5 TTS and STT locale assumptions

TTS (speaks the *target* language; the native language is only spoken if we later read glosses aloud):

- `FrenchSpeech.swift:26,41-46`: `speak()` hard-codes `"fr-FR"`; `speakAny(language:)` takes a BCP-47
  tag. The target config already carries `ttsLocale: "fr-FR"` (`TargetLanguageConfig.swift:248`) but
  no caller outside the config reads it (grep shows `ttsLocale`/`asrLocale` unused elsewhere).
- `DialoguePlayer.swift:54-56`: filters voices with `hasPrefix("fr")`, falls back to `"fr-FR"`.
- `ElevenLabsTTS.swift:218`: `fallbackLanguage: String = "fr-FR"`; model `eleven_multilingual_v2`
  at :139; voice IDs chosen for French (:18-19). The target-language work in
  `docs/language-expansion.md` owns per-target routing; the native-language work adds nothing
  here **except** where we want Kiri's explanations spoken (not planned for v1; see 2.7).
- `TranslationService.swift:271`: `bcp47` of `TranslationLanguage` is `en-US` or `fr-FR`; if the
  translator reads the translation aloud it needs the native locale.

STT (listens to the learner speaking the *target* language, plus code-switch into native):

- `SpeakView.swift:924`, `ConverseView.swift:792`, `FeedSheets.swift:575`:
  `recorder.stopAndTranscribe(language: "fra")` (ISO 639-3, French). `SpeechToText.swift:20,33`
  (ElevenLabs `scribe_v1`, field `language_code`). Today's three call sites are French-only,
  so they are a *target* issue, but the code-switch decision (words in the learner's own language)
  requires ASR to be told the **native** language too, or to run with automatic detection plus a
  two-language hint. Add `LanguageContext { target, native }` and pass both; the engine for
  per-language routing is already in `docs/language-expansion.md` section 2.
- For the native languages ASR quality is not the problem (all 15 are well-served by
  ElevenLabs/Whisper-class models); the issue is Arabic and Urdu dialect variation if the
  learner speaks their own language to ask for help. Use MSA (`ar`) and standard Urdu (`ur`) and accept
  that colloquial speech degrades.

### 1.6 AnswerGrader translation answers in English

The grader mostly works on French answers (typed French), so it survives. The English
assumptions are the *decision inputs about the gloss*:

- `AnswerGrader.swift:384-390`: `englishDeterminers` set ("the", "a", "an", "some", ...) decides
  whether the typed French must include an article (`glossCarriesDeterminer`, :353-381). The logic:
  "if the English gloss says 'the train', the typed answer must be 'le train'; if the gloss is bare
  'train', the article is optional." This is native-language-specific. For languages without articles
  (Mandarin, Japanese, Russian, Turkish, Hindi, Bengali, Urdu, Indonesian, Vietnamese) the gloss never
  carries a determiner, so the rule would always say "article optional". For Spanish, French, Portuguese,
  German, Arabic ("al-") the gloss does carry articles and the rule differs in each.
  **Fix: do not infer from the gloss at runtime.** Compute `articleRequired` once at authoring time
  from the English (where the rule already works) and store it on the item in the base file, language-
  independent. The runtime function then reads the flag. Only items authored later without an English
  source need a hand flag.
- `AnswerGrader.swift:392-402`: hint-leak check ("a fill-blank's hint ... would hand the learner the
  answer", whole-word, accent-folded match of the French form inside the English hint, for example
  "thé" inside "the tea"). With a native gloss in Latin script (es, pt, de, tr, id, vi, fr) a leak of a
  French word inside the gloss is still possible and the check applies unchanged; for non-Latin scripts
  it is vacuous. Keep, but run it on each language's overlay in the validator (offline), not only at
  runtime.
- `LessonQuestionParser.swift:335`: prompt literal `"Translate to French:"` (and :309, :325 build the
  translation question from `gap.englishTranslation`). The prompt becomes a catalog string with the
  target-language name substituted: "Translate to %@:" with the *localised* target name.
- `AnswerGrader.swift:470`, `SentenceExtractor.swift:148`: `folding(options:[.diacriticInsensitive,.caseInsensitive], locale: nil)`:
  these operate on French and are fine, but must be **target**-aware when target changes (Turkish dotless i
  breaks `lowercased()` with a nil locale). Out of scope here; note for the target-language work.
- Translation direction on the typing keyboard: for a learner whose keyboard is Arabic/Hindi/Cyrillic, typing
  a French answer needs a keyboard switch. Set `.keyboardType`/`.textContentType` where
  possible, show a one-line hint ("Switch to your French keyboard"), and make multiple choice the default
  question kind for those learners until a French keyboard is detected
  (`UITextInputMode.activeInputModes`).

### 1.7 AppLanguage and LanguagePair models

- `AppLanguage` (`Models/LanguagePair.swift:15`) lists six cases: english, french, spanish, german,
  italian, portuguese. It is both the "native" and the "target" type. Missing launch-15 members:
  Mandarin, Hindi, Arabic, Bengali, Russian, Urdu, Indonesian, Japanese, Turkish, Vietnamese.
  Italian is not on the native list (it is a target only). One enum for both roles worked while only
  English to French existed; the roles now diverge (native set includes non-Latin scripts; target set
  is Latin-script). Split: `NativeLanguage` (15) and keep `AppLanguage` for targets, or keep one enum with
  `isNativeCapable`/`isTargetCapable`.
- `label` (:19) is an English name. The picker must show each language **in its own name (endonym)**
  ("हिन्दी", "العربية", "中文") because a learner who cannot read the current UI language must still find
  theirs. Use `Locale(identifier:).localizedString(forLanguageCode:)` with the language's own locale for the
  endonym, and the current UI locale for the secondary label. Mandarin needs the script choice
  (Simplified `zh-Hans` as the default; Traditional `zh-Hant` is the open question, 6).
- `flag` (:30): flag emoji misrepresents languages (Spanish is not Spain, Arabic has no flag, English
  as 🇬🇧). Drop flags for native choices or use neutral glyphs.
- `code` (:42) is two-letter ISO 639-1 and is the key to `TargetLanguageConfig` and every
  language-keyed store (`LanguageKeyed.swift`). Fine for most; Chinese, Portuguese (pt-BR vs pt-PT) and
  Arabic (MSA vs dialect) need a **locale identifier**, not a bare code: `zh-Hans`, `pt-BR`, `ar`.
- `LanguagePair.availableNative = [.english]` (:92) is the gate; `isSupported` (:100-102) rejects any
  other native; `nativeOptions` (:106) orders available first, then "Coming soon" (:62). With 15
  available, the "Coming soon" row for native disappears; keep it for targets only.
  `LanguagePair.default = englishToFrench` (:87-89) is the fallback for a never-chosen learner; the
  new default should come from the **device language** (`Locale.preferredLanguages`) when it is one of
  the 15, else English.
- `resolve(native:target:)` (:117-120) enforces `native != target` and both supported: keep. Add
  `native.code != target.code` plus a check that the pair has the content (overlay exists).
- Persistence: `AppStore.swift:319` key `ff.languagePair.v1`; load :2106-2108; save :2751-2754;
  `currentLanguagePair` :4001; `hasChosenLanguages` :4005; setter :4011-4012. **Line :2351 says
  `languagePair` stays on reset because "it is the device's choice, not the learner's record".**
  That is wrong for native language: it must sync (2.1). `ProgressSnapshot`
  (`CloudSync.swift:18-62`, `schemaVersion` at :19-23) does not carry the pair.
- The 15 languages are not 15 UI locales on the user's device. Set the in-app language independently of the
  system language (iOS per-app language is a system setting; for an in-app override, wrap the
  `Bundle` language or use the SwiftUI `\.locale` environment; 2.1).

### 1.8 Date, number and name formatting

Only a handful of sites format dates or numbers; most numbers print as bare `Int` interpolation.

- `Views/ProfileView.swift:845-857`: weekday names via `DateFormatter` with `locale = en_US_POSIX`,
  formats `EEEE`/`EEEEE`. Replace with `date.formatted(.dateTime.weekday(.wide))` using the app
  locale. The week start also differs (Saturday in much of the Arab world; Sunday in Japan and parts of
  the US; Monday elsewhere): check `store.calendar` (`AppStore.swift:54` builds a day key with
  `String(format:"%04d-%02d-%02d")`, which is a storage key and is correct as is) and make the
  7-day strip use `calendar.firstWeekday` of the locale.
- `Views/ProfileView.swift:654`: `.relative(presentation: .numeric, unitsStyle: .abbreviated)` is
  already locale-aware once `\.locale` is the app locale.
- `Views/DiagnosticsView.swift:67`: `.dateTime.month().day().hour().minute()` is locale-aware; OK.
- Durations `m:ss`: `WatchCatalog.swift:42-43`, `WatchPlayerView.swift:646,837`, `TalkScreens.swift:124`,
  `TalkSupport.swift:382` use `String(format:"%d:%02d")`. These print Western digits, which
  is acceptable for clock-style durations (and expected in Arabic apps that use Latin digits for time),
  but it must be a deliberate decision per language: Arabic-Indic digits for Arabic (`ar`) and
  Persian-style for Urdu are the OS default in some regions. Recommendation: **use Western digits
  (0-9) everywhere in v1 for every language**, forcing `numberingSystem = latn` on a single shared
  `AppFormat` helper, and revisit per market. Hindi and Bengali learners read Western digits
  comfortably; Bengali digits are a request we will likely get.
- Counts and abbreviations: `WatchCatalog.swift:46-49` ("1.2M views", "12K views") hard-codes
  English abbreviations. Use `Int.formatted(.number.notation(.compactName))`, which localises ("1,2 Mio.",
  "120万"), and put "views" in the catalog with a plural.
- `GapCardView.swift:284-285` `"%.1f days"` and `LessonSession.swift:819` multiplier: use
  `Double.formatted(.number.precision(...))` so the decimal separator is localised (comma in es, pt, ru,
  de, tr, id, vi, fr).
- `NumberFormatter`/`.formatted()`: none today except `WelcomeView.swift:213` (`PersonNameComponents.formatted()`,
  locale-aware already; keep).
- Learner names in greetings (`HomeCopy` Kiri lines) must tolerate non-Latin names and, in RTL, bidi
  isolation (2.5).
- Dates stored or sent to the backend use ISO 8601 (`FeedWireV2.swift:312`, `CloudSync.swift:974`,
  `Telemetry.swift:981`): unaffected; keep `Locale(identifier: "en_US_POSIX")` there.

### 1.9 Layout that breaks right-to-left

SwiftUI mirrors `.leading/.trailing`, `HStack` order, `Edge.Set.leading`, and navigation back swipes
automatically once the layout direction is RTL, so most of the 718 `scaledFont` and padding uses
need no change. What does not mirror, or is wrong when mirrored:

1. **Directional SF Symbols** (29 sites). `chevron.left`/`chevron.right`/`arrow.left`/`arrow.right`
   named literally do *not* flip. Use `chevron.backward`/`chevron.forward`, `arrow.forward`, or
   apply `.flipsForRightToLeftLayoutDirection(true)`. Sites: back buttons (`ContentScreens.swift:284`,
   `WatchPlayerView.swift:175`, `AccentView.swift:188`, `LanguagePickView.swift:68`: all
   `GlassCircleButton(systemImage: "chevron.left", ...)`), prev/next (`SpeakView.swift:469,485`,
   `AccentView.swift:374,377`), disclosure chevrons (`ProfileView.swift:493,547,921,971`,
   `LearnView.swift:174,471`, `TodayCard.swift:262`, `AccentView.swift:107`, `ScenariosView.swift:234`,
   `WatchView.swift:155`, `LanguagePickView.swift:186`, `LessonTeachingStage.swift:81`),
   "next" arrows (`GapsView.swift:221`, `SpeakView.swift:537`, `LearnView.swift:299`,
   `LessonPracticeStage.swift:448`, `LessonCompleteStage.swift:317`), `SharedComponents.swift:111`
   (`leadingSymbol: String = "chevron.left"`). `arrow.turn.down.right` (`ConverseView.swift:1080,1169`)
   and `arrow.up.right` (external link, 4 sites) should flip too. `arrow.left.arrow.right`
   (`TranslatorView.swift:110`, `HomeView.swift:54`) is the swap icon and is symmetric: leave.
   A single lint rule (SwiftLint custom rule or a test that greps for literal `.left`/`.right`
   symbol names) keeps them from returning.
2. **Swipe gestures.** `SwipeReviewView.swift:137,177` rotates the card by `drag.width` and decides the verdict by
   `translation.width` sign (`SwipeReviewRules.verdict(dragWidth:)`). In RTL, "swipe right = I knew it" keeps
   its physical meaning, which is fine *if the on-screen affordance labels do not mirror*. The
   "Again/Got it" labels and tint edges are laid out with leading/trailing and will mirror, so
   label and gesture would disagree. Decide: keep gesture physical-left/right and pin the hint
   labels with `.environment(\.layoutDirection, .leftToRight)` on that subtree, or mirror the logic.
   Recommended: mirror the verdict (flip sign when `layoutDirection == .rightToLeft`), as Tinder-style
   apps do not, but a learner reading right-to-left expects "forward" to be left.
3. **Target-language text must stay LTR.** French lines, word chips, cloze blanks, transcripts and
   example sentences are LTR content inside an RTL UI. In an Arabic UI a `Text("Je suis étudiant.")`
   aligned `.leading` right-aligns, and punctuation at the end ("." "?") jumps to the left edge.
   Mark target-language `Text` with `.environment(\.layoutDirection, .leftToRight)` +
   explicit `.multilineTextAlignment(.leading)` in an LTR container, or wrap with a `TargetText`
   component that does this once. Tappable word-by-word views (`ReadView`, `WatchPlayerView` transcript,
   `ArticleText.swift`) use flow layouts that must be LTR; wrapping flow layouts that read order from
   the environment need `layoutDirection` pinned.
4. **Mixed-direction strings.** An Arabic sentence containing an inline French word
   ("ترجمة je suis") needs bidi isolation or the punctuation lands on the wrong side. Wrap
   interpolated target-language fragments in U+2068...U+2069 (FSI/PDI) via a helper
   `isolate(_:)`, applied in catalog interpolations, `HomeCopy.profileLearningLine`,
   `LessonCopy`, and any `"\(french) means \(gloss)"` composition. Which of the 286 interpolated lines embed a French term has not been counted; find them with the pseudo-locale run.
5. **Hand-built layouts.** `GeometryReader` and `.offset(x:)`, `.position`, `UnitPoint(x:)`,
   `startPoint/endPoint` gradients, custom `Shape`s, and progress bars that fill from the left: every
   `GeometryReader` fill bar needs `layoutDirection`-aware origin. `GlassComponents.swift:180` rotates
   a progress ring by -90 degrees (fine). Check `Theme/Glass.swift` gradients and `Components/*`
   progress bars. Count of the risk set (`GeometryReader`, `UnitPoint`, `.offset(x:`, `startPoint`,
   `endPoint`, `Uneven...`): not counted precisely (several hundred matches across Views/Components/Theme, mostly cosmetic); the audit list is built by grep.
6. **UIKit/Web content.** `YouTubeEmbedView.swift` (WKWebView) and the transcript panel are not
   mirrored by SwiftUI: the embed is video and stays as is, but any HTML overlay we inject needs `dir`.
7. **Hard-coded alignment**: `.left`/`.right` enum use is rare (grep: no `TextAlignment.left`); `.padding(.leading|.trailing)`
   (hundreds) mirror correctly. `Alignment.leading` text blocks of the *target* language are the item 3 issue.
8. **Kiri sprite** (`KiriView.swift:116-127`) is direction-neutral but if a pose faces left, mirror it for RTL
   with `.flipsForRightToLeftLayoutDirection(true)` on the image only if the art was drawn facing the
   content side; a design call.
9. **Truncation and growth.** German, Russian and Vietnamese run 20 to 40 percent longer than English;
   CJK shorter. `lineLimit(1)` and `minimumScaleFactor` (256 `frame(height:|width:)`/`lineLimit(1)`/
   `minimumScaleFactor` sites) will truncate labels in pills and tab bars. Pseudo-localisation (2.8)
   finds these.

---

## 2. Plan

### 2.1 The native-language setting (onboarding, persistence, sync)

**Model**
- New `NativeLanguage` value (a struct or enum with the 15 cases) carrying: BCP-47 identifier
  (`en`, `zh-Hans`, `hi`, `es`, `fr`, `ar`, `bn`, `pt-BR`, `ru`, `ur`, `id`, `de`, `ja`, `tr`, `vi`),
  endonym, `isRTL`, primary script, plural categories, `articleSystem` (for grader), `numbering = .latn`,
  and `contentStatus` (which overlays are shipped: ui, content, speech).
- `LanguagePair.native: NativeLanguage`, `.target: AppLanguage` (target stays Latin-script).
  Codable migration: old saves have `native: "english"`; decode with a raw-value fallback, never fail.
- `LanguagePair.isSupported` becomes: native in the 15, target has a config, `native.code != target.code`.
- One resolved `AppLocale` (`@Observable`) in the environment: `locale`, `layoutDirection`, `bundle`.
  Everything below reads from it, not from `Locale.current`.

**Onboarding (`LanguagePickView`, 227 lines)**
- Today step 1 asks "What's your language?" in English (`OnboardingCopy.nativeTitle`, `AppEntry.swift:155`).
  New behaviour:
  1. First launch picks a *provisional* native from `Locale.preferredLanguages` (the 15, else English)
     and renders step 1 in it, with the list of 15 shown **as endonyms**, device language on top, then
     the rest by speaker count. A user whose device is English but who reads Hindi can still find
     "हिन्दी" because the list is in each language's own script and does not depend on the current
     UI language.
  2. Tapping a language switches the whole UI at once (no restart), including layout direction, so the
     learner sees the result immediately. This is the demo of the feature; pick animations that respect
     reduce-motion.
  3. Step 2 (target) is then shown in the chosen language, with target names localised
     ("Francés", "फ़्रेंच").
- `LanguagePair.availableNative` is replaced by the 15-set; "Coming soon" remains only for
  targets that lack a config.
- Changing it later: Profile > Language (new row in `ProfileView`). Changing native keeps all progress
  (progress is per target and per concept id, not per gloss; see 2.3 for saved cards).

**Persistence and sync**
- Keep `ff.languagePair.v1` for the local copy, add `nativeLanguage` to `ProgressSnapshot`
  (`CloudSync.swift:18`; bump `schemaVersion`, :19-23, with the existing "unknown newer schema" rule) so a
  second device and a reinstall restore it. Reconciliation (`SnapshotReconciler.swift`) rule: newest
  `clientUpdatedAt` wins for the language, same as `preferences` (`CloudSync.swift:34`).
- Guests (no account): device-local only until sign-in, then it uploads; that matches the
  guest-first design in `OnboardingCopy` (:125).
- Stop treating it as device-only: the comment at `AppStore.swift:2351` (`languagePair` stays on
  reset "because it is the device's choice") needs to change for native; target stays device-level if wanted.
- Also add `contentLanguage` to telemetry (`Telemetry.swift:852-854` stamps `targetLanguage` today) so
  we can see per-native-language retention and error rates.

**Backend**: the feed server and the shared translation cache take `nativeLanguage` as a parameter.
`TranslationCache` already keys on `direction` (`TranslationCache.swift:35`); the feed wire (`FeedWireV2.swift`)
needs a request field `nativeLanguage` and per-item `gloss` instead of `english`.

### 2.2 String Catalog for the UI, with translation workflow and cost

**Mechanics**
1. Add `Localizable.xcstrings` (plus `InfoPlist.xcstrings` for permission strings: microphone,
   speech, `CFBundleDisplayName`, and an `Accessibility.xcstrings` is not needed, one catalog is
   simpler). Set `developmentRegion = en`, `knownRegions` to the 15 plus `Base`. Keep English as the
   source language. Xcode's "Export for localization" produces XLIFF 1.2/2.0 per language for vendors.
2. **Strings stay English in code**; SwiftUI literals in `Text("...")`, `Label`, `Button`, `navigationTitle`,
   `.accessibilityLabel("...")` already treat the literal as a `LocalizedStringKey`, so many sites need
   *no code change* once the catalog exists (Xcode extracts them on build). The work is on:
   - helpers that take `String` (retype to `LocalizedStringResource`);
   - every `String` built from non-literals (copy enums, `HomeCopy`/`LessonCopy` etc.): `String(localized:)`
     with a stable `defaultValue`, or `LocalizedStringResource`;
   - interpolations: Xcode turns `"\(count) cards"` into `%lld cards`; add plural variations
     (vary by plural, not by device) for the ~60 count strings;
   - `Text(verbatim:)` for French content and user text (so the catalog is not polluted and the
     extractor does not "translate" a French example);
   - comments for translators on every non-obvious key (`comment:`); this is cheap and gives a large
     quality gain.
3. **Keys**: use English-as-key for view literals (low friction), and explicit semantic keys
   (`home.kiri.streak.3`) for copy enums where the English may be reworded without invalidating the translation.
4. **In-app language switching**: SwiftUI resolves `LocalizedStringKey` against `\.locale`, so
   `.environment(\.locale, appLocale)` handles every `Text("literal")`. `String(localized:)` and
   `LocalizedStringResource(…, locale:)` need the locale passed explicitly (`String(localized: "x", locale: appLocale)`)
   or an `AppBundle` wrapper that resolves from the chosen `.lproj`. Provide one `L10n.string(_:)` helper
   used by all non-view code, so a language switch needs no restart. Set `.environment(\.layoutDirection, native.isRTL ? .rightToLeft : .leftToRight)`
   at the root (and `\.locale`) so RTL works independent of the system language.
5. **Extraction pass**: this is the mechanical part; see work packages. Count to be moved: about 1,180 view
   literals + about 330 copy-enum literals + the 234 concept names/descriptions (those are content,
   2.3) = about 1,500 UI strings. Average 7 words, about 10,000 source words.

**Translation workflow (per language, 14 non-English)**
1. Machine pass with a strong LLM (context: key, comment, screenshot-name, glossary, max length,
   gender-neutral phrasing). Provide a **glossary** per language agreed before the pass: Kiri, Okiri,
   "streak", "level check", "deck", "gap" (the app's own word for a weak spot), CEFR terms, "card", "lesson".
   Without it, "gap" and "deck" will come out five different ways.
2. Automatic checks: placeholder parity (`%lld`, `%@`), plural forms present for each CLDR category,
   no untranslated copies, length ratio against English (flag over 1.6x for UI-width review), no
   Latin text in non-Latin outputs except the glossary terms.
3. Back-translation spot check (LLM translates back to English, a script flags semantic drift).
4. Human review by a native speaker who also uses language apps: full review of UI strings; reviewers get
   screenshots from the pseudo-localised/real build. Reviewers edit in a spreadsheet or Xcode catalog
   diff; their edits are the golden set for the next machine pass (few-shot).
5. Ship a language when: 100 percent of UI strings are reviewed, RTL snapshot passes (Arabic, Urdu), a native speaker has
   walked through onboarding to first lesson on a device.

**Cost estimate** (assumptions stated; prices move, so treat as order-of-magnitude)
- Machine pass for UI: about 10,000 source words x 14 languages. At about 1.5 tokens per word in,
  1.5 to 3 tokens per word out (non-Latin scripts at the top), with prompt overhead and a second QA
  pass: roughly 0.5M tokens per language. At a frontier-model price of about $3 in / $15 out per million tokens:
  **about $2 to 5 per language, about $50 to 70 for all 14 including re-runs**. Negligible.
- Human review: about 1,500 strings, 10,000 words per language. Post-editing review at about $0.03 to $0.08
  per word, plus project-management minimum fees per vendor: **about $400 to $900 per language,
  about $6k to $12k for 14**, plus about $50 per language per later release delta. Cheaper
  alternatives (community beta testers, bilingual staff) cut cost and raise risk; recommend paid
  review for the launch-15 because the owner says every language is first-class.
- Screenshot QA per RTL language (design time, not vendor): 1 to 2 days once, shared by Arabic and Urdu.
- Totals for UI only: **about $6k to $12k money, 3 to 5 weeks calendar** (reviews parallelise).

### 2.3 Bundled English glosses and cards: offline per-language versus runtime

Two options.

**Option A: authored offline, stored per language (recommended).**
- Split `FoundationContent.json` into a **base** (language-independent: `id`, `category`, `fr`, `ex`,
  `blank`, `alts`, `diff`, `testable`, plus new authoring-time flags such as `articleRequired`) and one
  **overlay** per native language: `FoundationContent.<code>.json` mapping content id to
  `{gloss, exGloss, note, ...}` and, per skill, `{rule, commonMistake, examples[], contrast[]}`, plus
  `probes[].options` (the three distractors as meanings in that language; these also need
  a distractor-quality check in the target language). English becomes the first overlay, not the schema.
  `FoundationContentLoader.swift` (see `en` at :154, 305, 344, 414) loads base + the learner's overlay;
  ids are stable already ("`<skillId>.<n>`", enforced by `validate_foundation_content.py`).
- Generated by the existing authoring pipeline (`ios/tools/content-staging`, `foundation_lint.py`,
  `validate_foundation_content.py`): a new `translate_content.py` takes English (source of truth,
  it is the *authoring* language, not a runtime pivot) plus the French base, calls the LLM with
  the French as additional context to disambiguate (so "avocat" is lawyer or avocado in the right
  sense), writes the overlay, then runs per-language lints (3 below).
- For `commonMistake` and the contrast with English in `rule` and `note`: **rewrite, not translate**
  (4 below).
- Size: 7,200 strings, 55,600 English words. Per language: about 80k input tokens x prompt overhead
  3 = 0.25M, 110k to 220k output tokens. At the prices above: **about $3 to 6 per language machine
  cost, about $40 to 80 for all 14**, plus QA passes ($100 to 200 total).
- Human review of 55,600 words x 14 languages is about $2k to 4k *per language* if full; recommend
  **sampling review**: 100 percent of the first-lesson content (A1 skills, about 15 percent of words) + 10 percent random
  elsewhere + all items flagged by lints = about $500 to 900 per language, **about $7k to 13k total**.
- Bundle size: an overlay is about 400 to 600 KB uncompressed (Devanagari/Bengali/CJK a bit
  different); 15 overlays are about 7 MB. Acceptable to ship all; or use On-Demand Resources
  / a Supabase storage download for the non-chosen ones to keep the first download small.
- Benefits: works offline (the app is guest-first and offline-capable today), deterministic, reviewable and diffable,
  no per-user LLM cost, grading and distractors are checked in advance, content is identical across
  devices and testable in CI.
- Costs: authoring pipeline and lints per language; every content change in the base needs a re-run
  of 14 overlays (CI job, about $5 per full re-run); human review is a calendar bottleneck; overlays for a
  new native language arrive as a content release.

**Option B: translate at runtime, with a cache.**
- On first view of an item, call the LLM (`TranslationService`) in the learner's language and cache by
  `(id, native)` in the existing `TranslationCache` (device then shared cloud).
- Benefits: no content pipeline, any 16th language for free, always the newest model.
- Costs: **every learner pays a latency and a failure mode on the core lesson path** (offline = no
  glosses; the lesson is unusable, which is a regression from today where the English is bundled);
  cost scales with users (a lesson of 12 items x 3 fields x each new learner x each language, until
  the shared cache warms); quality is unreviewed, inconsistent between users, and untestable in CI;
  distractors in `probes` can be wrong or leak the answer; the grader's inputs (`articleRequired`,
  hint-leak) are not checkable offline; cloud cache poisoning is a new attack surface; the
  `commonMistake` rewrite cannot be done well on the fly. Not acceptable for A1 lessons.

**Recommendation: Option A for everything bundled (Foundation content, taxonomy names/descriptions,
resource pages, scenarios, say-it lines, placement test), and keep Option B only as the fallback for
(i) dictionary lookups of arbitrary words (this is what `TranslationService.lookup` already is, now
parameterised) and (ii) any new native language added later until its overlay ships.**
A middle path to keep the content release small: ship English plus the 3 largest overlays
first (decide by expected user mix: Spanish, Hindi, Arabic are named in the decision), and the other
11 behind the same pipeline within the same quarter.

Handling data already saved on a device or in the cloud:
- `GapItem` (`Models/Models.swift:131-137`) stores `englishTranslation`, `exampleTranslation`,
  `explanation`, `pronunciation` as text. Rename to `gloss`, `exampleGloss`, add `glossLanguage: String?`
  (nil = English from before this change; decode with `englishTranslation` as an alias). On native
  change or when the card originates from content with an id (`FoundationContentLoader.swift:305,414`
  already maps content items to gaps), **re-gloss from the overlay by content id**; for cards the
  learner captured from reading/video (no content id), re-gloss lazily on first review using the
  cached lookup (`TranslationService.lookup`, `direction = fr-<native>`) and keep the old gloss until
  it succeeds. 301 call sites across 24 files read these fields (list: `ResourcesData.swift` 132,
  `AppStore.swift` 32, `LessonScheduler.swift` 19, `Gloss.swift` 14, `LessonQuestionParser.swift` 10,
  `LessonSession.swift` 8, `DeckView.swift` 7, ...): a mechanical rename plus a computed alias keeps
  the diff reviewable.
- Concept taxonomy: `Concept.name`/`description` become overlay lookups by `id` (`L10n.conceptName(id)`).

**Per-language lints** (new, in `validate_foundation_content.py`): no empty field; script check (the
gloss contains the expected script; no stray Latin except proper nouns); placeholder and punctuation
parity; length ratio; the French form does not appear in the gloss of a fill-blank (hint-leak, Latin-
script languages); duplicate distractors; `options` do not include the correct gloss; terms that
must stay untranslated (`le`, `la`, `l'`) intact.

**Rewrite-not-translate content** (needs authoring, not machine translation):
- `teaching.commonMistake` (82) and `rule` sentences that contrast with English: write a per-language
  *interference note* from a language-family brief (what does a Russian, Japanese or Arabic speaker
  typically do wrong with this French point?). Start with a generic "translation of the English"
  as a fallback, flagged `quality: generic`, and replace over time for the top 3 to 5 languages. The
  honest consequence: a translated "English speakers say..." must be rewritten at least to "Learners
  often...". Do that mechanically in the first pass (prompt: "do not mention English; if the mistake is
  specific to English speakers, generalise or omit").
- Pronunciation guidance (`ResourcesData.swift:285-325`; `TranslationService.swift:53` respelling):
  English respelling ("re-nou-VELLE-ah-bel") does not work for a Hindi reader. Replace with IPA plus
  native-script approximations authored per language, or IPA plus audio-first for languages we have
  not authored. The `AccentView` tips ("like English 'oo'") are compared to the learner's own sounds,
  which is a **per-language authored overlay**, prioritised by the learner mix.

### 2.4 LLM prompts parameterised by native language

- One `LanguageContext { native, target, level }` passed to every prompt builder, with
  `native.promptName` (the English name, for the instruction) and `native.endonym`.
- Prompt template pattern: instructions in English (best instruction-following), outputs requested
  *in the native language*: "Write the explanation and note in {native.promptName} (script: {script}),
  addressed to a {native.promptName}-speaking learner of {target.promptName}. Do not use English unless
  {native.promptName} is English." Keep JSON keys language-neutral (`gloss`, `exampleGloss`,
  `correctionNote`), never `english`.
- Concretely (table in 1.4): rename keys and parameterise: #1 lookup (`TranslationService.swift:42`),
  #2 sentence translate (replace the 2-case `TranslationLanguage` with `{from, to}` of any two
  languages), #3 and #4 converse (`ConverseService.swift:115,149`), #5 and #6 lessons (`LessonService.swift:141,196`),
  #7 speak feedback (`SpeakFeedbackService.swift:26`), #8 scenarios (`ScenariosService.swift:29`),
  #9 transcript translation (target = native now for the *display* line), #11 tagger (`gloss` field).
- Pronunciation field (`TranslationService.swift:53`): ask for IPA plus a native-script approximation
  *only* where the language has a vetted approximation scheme; otherwise IPA only. Never "English-
  readable".
- Model choice: `openai/gpt-4o-mini` is hard-coded in 5 files; centralise in `Tuning`/Config as
  `llmModel(for: task, native: ...)` because small models are weaker in Bengali, Urdu, Hindi and
  Arabic. Run the eval (below) per native language and route weaker languages to a stronger model.
- Eval: a per-language prompt eval set of 50 lookups, 20 converse turns, 20 feedback cases, with an LLM judge plus
  native reviewer spot checks; gate each language's "full app" status on it. This is where the "every
  capability works for every language" bar of the decision is actually tested.
- Safety: never put the learner's name or free text into a system prompt without escaping; learner
  text in RTL scripts must not break the JSON envelope (strip bidi control characters from model JSON
  keys; reject outputs with the wrong script).
- Cache keys include native (`direction`), so Spanish and Hindi glosses do not collide.
- Code-switch classification ("I forget how to say X in the past tense") is in the owner decision;
  the classifier prompt runs in the learner's native language and must be tested per language.

### 2.5 RTL support (Arabic, Urdu)

- Root: `.environment(\.layoutDirection, native.isRTL ? .rightToLeft : .leftToRight)` and
  `.environment(\.locale, appLocale)` on `RootView`. Because the app overrides direction regardless of the
  system language, test with the system in English and the app in Arabic and vice versa.
- Fix the 29 directional symbol sites (1.9 item 1). Add a `Symbol` helper (`Symbol.back`, `.forward`,
  `.next`, `.previous`) that returns `chevron.backward/forward` and use it everywhere; add a unit
  test/lint that fails on literal `chevron.left|right` and `arrow.left|right` in Views.
- `TargetText` component for French content: LTR container, leading alignment, and FSI/PDI isolation for
  mixed sentences; replace French `Text` in lesson cards, deck, read, watch transcript, scenario
  phrases, example sentences, typed-answer `TextField` (set `.multilineTextAlignment(.leading)` with
  LTR environment for the French input, `.keyboardType`/language hint).
- Swipe review semantic decision (1.9 item 2).
- Progress bars and `GeometryReader` fills: origin follows layout direction.
- Numbers and punctuation in Arabic UI: Western digits (1.8); use the Arabic comma and question mark in
  the translated strings (translator output); French punctuation inside French text stays.
- Check screens with mixed content: Profile (week strip order: Arabic weeks read right to left,
  calendar firstWeekday), Translator (source/target swap, text view alignment per language: a `TextEditor`
  needs per-language `multilineTextAlignment` and `.environment(\.layoutDirection)` for the
  French field; the Arabic field is RTL).
- Accessibility: VoiceOver in Arabic reads reversed focus order if the layout is wrong; test with
  VoiceOver once.
- Not in v1: Hebrew, Persian (not on the list).

### 2.6 Fonts and scripts at Dynamic Type sizes

- System font covers every script on iOS (Hiragino/PingFang for CJK, Devanagari Sangam MN, Bangla Sangam MN,
  Geeza Pro/Noto Naskh for Arabic, Urdu in Nastaliq via Noto Nastaliq on iOS since 13 with *Arabic*
  fallback otherwise). **Recommendation: do not bundle custom fonts for UI**; rely on the system and
  set explicit fonts only for Urdu (Nastaliq: text is tall; the system picks "Noto Nastaliq Urdu" or Geeza by language tag, so set the
  `Text` language via `.environment(\.locale)` and verify) and for display text where the brand font
  (`Theme.swift`, `scaledFontValue` at :149-172) is Latin-only.
- The app uses a **custom size-based scaler**: `Theme.scaledFontValue(size, weight, design, relativeTo:)`
  at `Theme/Theme.swift:149-172` (718 `scaledFont` uses) returning `.system(size:)`. Fixed `.system(size:)`
  scaled by a content-size category is OK for Latin but fragile for:
  - **Devanagari and Bengali**: tall ascenders/matras and stacked conjuncts need about 1.15 to 1.3x line
    height; with fixed `frame(height:)` and `lineLimit` they clip. Add a per-script `lineSpacing`/
    `lineHeightMultiple` in a `ScriptMetrics` table, and an extra leading of about 15 percent for
    these two scripts.
  - **Arabic and Urdu**: same height issue (Urdu especially); letterforms look small at the same pt size,
    so scale up about 5 to 10 percent (`ScriptMetrics.sizeAdjust`) and keep kerning default (never
    apply `.tracking` to Arabic scripts: it breaks joining).
  - **CJK** (zh, ja): no word spaces, so wrapping depends on the language tag; set `locale` so the line
    breaker uses CJK rules; weights lighter than Latin look heavier, so cap weight at .semibold; no italics.
  - **Latin diacritics** (Vietnamese stacked tone marks): the line height must allow two accents; check
    `lineLimit(1)` pills.
  - The target-language French text keeps today's metrics.
- Fix size: `ScriptMetrics` is applied in `scaledFont` (one place, 718 uses benefit); check
  the large accessibility sizes (AX1 to AX5): lessons, tab bar, pills, and sheets must reflow, not clip.
  The 256 fixed-frame/`lineLimit(1)`/`minimumScaleFactor` sites are the audit list, prioritised by
  most-used screens.
- Do not uppercase or letter-space non-Latin text: `.textCase(.uppercase)` and `.tracking` helpers in
  `Theme` must be conditional on script.
- Emoji and flags: remove flag-as-language (1.7).
- Line breaking in glosses mixing French and native: use `Text` with attributed language runs
  (`AttributedString.languageIdentifier`) for the French span so VoiceOver and the font stack pick
  the right shaping and voice.

### 2.7 Kiri, recaps and non-UI voice

- Kiri lines (`HomeCopy`, `KiriView`) are brand voice. Do **not** machine-translate them
  literally: write a short voice guide (tone, no idioms, no pop references), translate, and have the
  reviewers adjust. Recaps (`ConverseRecap.swift`, LLM-generated) follow 2.4.
- Spoken explanations (Kiri talking) are out of scope for v1: speech output stays in the target language.
  If added later, native TTS per language comes from `docs/language-expansion.md` routing.

### 2.8 Tests

- **Pseudo-localisation** build configuration: add a `pseudo` locale to the catalog (generated:
  accented, +40 percent length, bracketed `[!!! Ĥéĺĺó !!!]`) and run the UI test suite and screenshot job in it.
  Finds: hard-coded English (anything not bracketed), truncation, `lineLimit(1)` problems,
  strings assembled by concatenation. Xcode's *Double-Length Pseudolanguage* and *Right-to-Left
  Pseudolanguage* scheme options give both for free: add them as test plans (`-NSDoubleLocalizedStrings YES`,
  `-AppleTextDirection YES -NSForceRightToLeftWritingDirection YES`).
- **RTL snapshot tests**: add `swift-snapshot-testing` (or XCTAttachment screenshots in
  `FluentFrenchIOSUITests`) for 12 to 15 key screens (onboarding language pick, home, lesson intro, a
  multiple-choice question, a typed translation question, lesson complete, deck card, swipe review, read
  with word chips, profile week strip, translator, converse) in `ar` at default and AX3 Dynamic Type; Urdu
  once; plus `hi` and `bn` at AX3 for clipping; `ja` for wrapping. Run on CI for every UI change; accept
  diffs by review.
- **Catalog tests** (unit): every key has all 15 languages (`xcstrings` is JSON: parse it), plural categories
  present per CLDR for each language, placeholder parity, no stale entries, no `state: "new"` for shipped languages.
- **Content tests**: base + each overlay load; every content id has a gloss in every shipped native
  language; the per-language lints (2.3) run in CI; the grader tests (`AnswerGraderTests`) gain
  parameterised cases for `articleRequired`, and a test that no runtime code references
  `englishDeterminers`.
- **Lint**: forbid new `Text("...")` of a non-catalog `String` variable? (cannot fully, but a custom check
  can flag `Text(someString)` for non-`verbatim` uses), literal `chevron.left/right`, `en_US_POSIX` outside storage code,
  `"fr-FR"` literals outside `TargetLanguageConfig`, and the word "English" in prompts outside the
  prompt builders. `ios/tools/language_lint.py` and its baseline exist already: extend them.
- **Prompt evals** per native language (2.4).
- **Device checks**: iPhone SE size at AX5 for Arabic, Hindi and Vietnamese; a real VoiceOver pass in Arabic;
  Dark Mode (no change); mixed keyboards for typed answers.
- **Migration tests**: old saves (`englishTranslation`, `ff.languagePair.v1` with `english`) decode; the
  snapshot with a new `schemaVersion` is rejected by old builds as designed.

---

## 3. Work packages

Sizes: S = under 2 days, M = 2 to 5 days, L = 1 to 2 weeks, XL = over 2 weeks (one engineer unless noted).
"Mech" = a cheaper model/engineer can do it with review. "Design" = needs a careful human/senior model.

| # | Package | Size | Depends on | Who |
|---|---|---|---|---|
| WP1 | **Locale foundation.** `NativeLanguage` (15), `LanguageContext`, `AppLocale` environment, root `\.locale` + `\.layoutDirection`, `L10n` helper for non-view code, `LanguagePair` migration and tests, device-language default | M | none | Design |
| WP2 | **Persistence and sync.** `nativeLanguage` in `ProgressSnapshot` (schema bump), reconciler rule, telemetry stamp, feed request field, reset semantics (`AppStore.swift:2351`) | M | WP1 | Design |
| WP3 | **Catalog scaffolding.** Create `Localizable.xcstrings` + `InfoPlist.xcstrings`, region settings, export/import scripts, glossary, translator comments convention, pseudo-locale test plans | S | none | Mech (config) |
| WP4 | **UI string extraction, Views and Components.** About 1,180 literals in 41 files; retype helper parameters; `Text(verbatim:)` for French/user text; interpolation and plural conversion for the ~286 interpolated lines (~60 true plurals); translator comments | L (split by file in 4 PRs: Profile/Deck/Learn/Lesson; Speak/Converse/Listen/Read; Feed*/Watch*/Scenarios; the rest + Components) | WP3 | **Mech**, plurals and comments reviewed |
| WP5 | **Copy enums into the catalog.** `HomeCopy`, `LessonCopy`, `ReadinessCopy`, `OnboardingCopy`, `LibraryCopy`, `VideoFeedCopy`, `TranscriptCopy`, `AssessmentService`, `ConceptSelector`, `TalkSupport`, `FeedCardFlows`, `LearnHome`, `FeedRanker` reasons (about 330 literals; semantic keys; copies stay testable via `AppLocale`) | M | WP3, WP1 | Mech with a design pass for plural/interpolation APIs (existing `*CopyTests` must still pass) |
| WP6 | **Formatting.** One `AppFormat` (dates, compact numbers, durations, decimals, Western digits), replace sites in 1.8, week-start handling | S | WP1 | Mech |
| WP7 | **Machine translation of UI strings + automated checks** (14 languages, glossary, placeholder/plural checks, back-translation) | S | WP4, WP5 | Mech (pipeline script, one run per language) |
| WP8 | **Human review of UI strings** (14 languages) | L calendar, no eng time | WP7 | External vendors/reviewers, about $6k to 12k |
| WP9 | **Content split.** Base + overlay schema, loader changes, `GapItem` rename + `glossLanguage` + migration, `articleRequired` flag derivation, taxonomy names to overlays, ResourcesData/Listening/Converse/Scenario data to overlays | XL | WP1 | **Design** (schema and migration), the rename is Mech |
| WP10 | **Grader and parser native-independence.** Remove `englishDeterminers` runtime use, hint-leak per language, `"Translate to %@:"`, keyboard hint, tests | M | WP9 | Design |
| WP11 | **Content translation pipeline.** `translate_content.py`, per-language lints, CI re-run job, rewrite-not-translate prompts for `commonMistake` and contrasts | L | WP9 | Design (prompts, lints), runs are Mech |
| WP12 | **Content review.** Sampling review per language; authored interference notes and pronunciation guidance for the top native languages | L calendar | WP11 | External + Design for the first brief |
| WP13 | **LLM prompts by native language.** 11 prompts, key renames (`english` to `gloss`) with decode aliases, `TranslationLanguage` generalised, `glossDirection`, model routing, transcript translation target, code-switch classifier, eval sets | L | WP1, WP9 (keys) | **Design** |
| WP14 | **Onboarding and settings UI.** `LanguagePickView` with endonyms, live switch, Profile language row, provisional language, step 2 localised | M | WP1, WP4 (for the string moves), WP2 | Design (UX), Mech (strings) |
| WP15 | **RTL.** `Symbol` helper + 29 icon sites, `TargetText` + bidi isolation, swipe semantics, progress bars, Translator, week strip, VoiceOver pass | L | WP1, WP4 | Design for `TargetText`/swipe/bidi; icon swaps are Mech |
| WP16 | **Fonts, scripts and Dynamic Type.** `ScriptMetrics` in `Theme.scaledFontValue`, fixed-frame audit (256 sites), Urdu check, no tracking/uppercase on non-Latin | M | WP1 | Design |
| WP17 | **Speech.** `LanguageContext` through STT call sites (3), TTS locale from config (4 files), native hint for code-switch ASR | M | WP1 (and the target-language routing work in `docs/language-expansion.md`) | Design |
| WP18 | **Tests and CI.** Pseudo-locale test plans, RTL snapshots, catalog/content tests, lint rules, migration tests, prompt evals | L | WP3 onward, incremental | Mech for harness, Design for evals |
| WP19 | **Per-language acceptance and rollout.** Checklist per language (UI reviewed, content sampled, prompt eval passed, RTL snapshot, native walk-through), feature flag per language, staged release (English, Spanish, Hindi, Arabic first because named in the decision) | M per wave | WP8, WP12, WP13, WP15, WP18 | Design (owner) |

**Suggested order**
1. Wave 0 (about 2 weeks, parallel): WP1, WP3, WP6, the `Symbol` helper of WP15. Decide the open questions (6).
2. Wave 1 (about 4 weeks): WP4 + WP5 (mechanical, parallel by file), WP2, WP9 start, WP13 start, WP14.
3. Wave 2 (about 4 weeks): WP7 + WP8 (translation), WP10, WP11, WP15, WP16, WP17, WP18.
4. Wave 3: WP12, WP19; ship by language groups. Total roughly 3 months of engineering with 2 people plus
   reviewer calendar time of about 6 weeks that overlaps.

**What a cheaper model can do mechanically** (with a human reviewing diffs and running the test suite):
WP3 setup; WP4 extraction (the bulk), as long as the instruction is "wrap French and user text in
`Text(verbatim:)`, do not touch layout, add a translator comment per string, convert helper parameters to
`LocalizedStringResource`, never concatenate"; WP5 literal moves; WP6; the icon renames in WP15; the
`englishTranslation` to `gloss` rename in WP9; harness parts of WP18; running WP7 and WP11 translation
batches once the prompts and lints exist.

**What needs careful design**: WP1 (locale model, where the language lives), WP2 (sync semantics), WP9
(schema, migration, saved cards re-gloss), WP10 (grader), WP11 prompts and lints, WP13 (prompts, eval),
WP14 UX, WP15 `TargetText`/bidi/swipe, WP16 `ScriptMetrics`, WP17, WP19.

---

## 4. Risks and open questions for the owner

1. **Mandarin: Simplified (`zh-Hans`) only, or also Traditional?** Plan assumes Simplified; Traditional
   adds a 16th overlay and review (Taiwan and Hong Kong). Likewise **Portuguese (pt-BR vs pt-PT)** and
   **Spanish (es-419 vs es-ES)**: plan assumes pt-BR and es-419 (larger learner base); confirm.
2. **Arabic variety**: MSA for UI and glosses; learners will want dialect later. Confirm MSA.
3. **Machine-only launch of content for the long tail?** Full human review of all content is $2k to 4k per
   language; the plan samples. A language whose reviewer is unavailable can ship with `quality: machine`
   flagged in settings. Owner call on the quality bar vs the "first-class pair" decision.
4. **Quality of small LLM in Bengali, Urdu and Hindi.** `gpt-4o-mini` is hard-coded; the per-language
   eval may force a more expensive model for those; cost per lookup rises accordingly.
5. **Pronunciation respelling** cannot be a translation. v1: IPA plus audio for languages without an authored scheme;
   the owner should accept that the "sounds like" guidance is weaker at launch in 10 or so languages.
6. **App Store metadata** (name, subtitle, screenshots, privacy strings) must also be localised per
   language: add WP (small) and a vendor line item.
7. **Support/legal text** (terms, privacy, account sheet `OnboardingCopy`:136-148) needs legal-grade
   translation, not machine, in launch markets.
8. **Content that explains by comparison with the learner's language** (rule paragraphs) is the largest
   quality risk; the plan's "generalise, then rewrite for top languages" is a compromise.
9. **Saved cards from before the change** re-gloss lazily; a learner who changes language mid-way may
   see a mixed deck for a session. Acceptable, but needs a visible "updating translations" state.
10. **Engine naming debt** (`french`, `english` in 300+ places): the renames are mechanical but touch
    persisted JSON and the feed wire; do them with decode aliases and one release of dual-write, to
    keep `ProgressSnapshot` compatible with older builds (schema rule at `CloudSync.swift:19-23`).
