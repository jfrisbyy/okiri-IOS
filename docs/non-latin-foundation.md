# Non-Latin foundation: the shared engine for seven scripts (engine wave 6 spec)

**Status:** this is the build spec for engine wave 6 (`docs/beta-plan.md`, "Waves"), written
8 December 2026. It is documents only: no code or config was changed. It brings together the
seven "Engine requirements" sections (§E) of the launch readiness briefs for Russian, Greek,
Korean, Hindi, Japanese, Chinese and Arabic (`docs/languages/<code>.md`), and the script tracks
in their concept maps (`docs/curriculum/<code>.md`).

**Owner decisions behind it** (`docs/redesign-pass3-notes.md`, "Non-Latin languages added",
8 December 2026). Japanese, Korean, Chinese, Hindi, Russian, Arabic and Greek are on the launch
list. They share one non-Latin layer, made of six parts:
- a script track, delivered as feed cards and practice: sound first, mnemonics, finger tracing;
- reading aids (pinyin, furigana, romanisation) that fade, with tap-to-read always available;
- segmentation and lemmatisation plug-ins, one per language;
- tile and romanised answer formats;
- grading rules for each script;
- right-to-left layout for Arabic.

The owner set the build order: Korean and Russian first, then Hindi and Greek, then Japanese and
Chinese, then Arabic. Design calls made here under the owner's delegated discretion are marked
*(judgement)* and listed in §12.

**Tags.** These are the same as in every Okiri research doc:
- [V] verified, citing the brief that verified it;
- [V-doc] taken from another Okiri doc;
- [M] measured here;
- [I] inferred or unverified.

---

## 0. Summary

**One engine and seven data packs.** Every part below is code shared by all seven languages. It
reads a per-language **script profile** (§1) and per-language **data**: letter groups, stroke
medians, romanisation tables, normalisation tables and segmenter ids. Engine code never branches
on a language code. This follows the rule already set for plug-ins (FE-21: "Engine code asks for
`languagePlugin(code)` and never branches on a language itself", `_shared/lang/plugin.ts`).

| Part | What it is | Shared core | Per-language data |
|---|---|---|---|
| A. Script track | Letter cards in the feed, practice in Learn, a reading gate | Card types, sequencing, gate rule | Letter groups, mnemonics, real example words |
| B. Finger tracing | Trace letters and characters with stroke-order feedback | One stroke matcher, one data schema | Stroke medians per glyph (bought, converted or authored) |
| C. Reading aids | Romanisation, stress marks, furigana, pinyin, harakat, pronunciation spelling; each fades with mastery | Aid-state model, fade and return rules, ruby rendering, tap-to-read | Aid generators (server) and their review lists |
| D. Segmenter and lemmatiser plug-ins | Words, lemmas and morphemes for taps, counts and grading | Plug-in interface, segment format, cache, device fallback | One analyser per language, on a server-side NLP service |
| E. Answer formats | Letter, morpheme, particle and reading tiles; romanised input; IME handling | Tile engine, romanised-input field, keyboard fallback | Tile sets, romanised-to-native converters |
| F. Grading normalisation | Fold what is not an error; never fold what is | A staged normaliser pipeline inside `AnswerGrader` | Fold tables and never-fold lists |
| G. Right-to-left | Arabic blocks laid out right to left inside a left-to-right app | Per-block direction, bidi isolates, joined-tile rendering | Arabic only, for now (Urdu and Persian later) |
| H. Fonts and layout | Language tags, line height, line breaking, casing | `ScriptMetrics` (WP16), language-tagged text runs | Font lists, line-break rules |
| I. Data licences | What may ship on the device, what stays on the server, what is for evaluation only | A licence manifest checked in CI | One row per dataset and tool |

**Build order** (§11):
1. **Wave 6a:** the shared core plus Korean and Russian, end to end.
2. **Wave 6b:** Hindi and Greek.
3. **Wave 6c:** Japanese and Chinese.
4. **Wave 6d:** Arabic, with right-to-left layout.

The tracing engine and the normaliser pipeline are built once, in 6a. Each later step adds data
and the hardest feature its own script needs: abugida layout for Hindi, readings and Han
unification for Japanese and Chinese, right-to-left text for Arabic.

---

## 1. The script profile

Each language declares one **script profile**. On the device it is a field of
`TargetLanguageConfig`; on the server it lives in `CONFIG.languages[code]`. The engine reads only
the profile. The table is the profile for each of the seven languages.

| Field | ru | el | ko | hi | ja | zh | ar |
|---|---|---|---|---|---|---|---|
| Script class | alphabet | alphabet | alphabet in syllable blocks | abugida | kana + kanji | logographic | abjad |
| Direction | LTR | LTR | LTR | LTR | LTR (vertical in images only) | LTR | **RTL** |
| Spaces between words | yes | yes | yes, by eojeol (word plus particles) | yes | **no** | **no** | yes, but clitics are joined |
| Letter case | yes | yes (upper case drops accents) | no | no | no | no | no |
| Main reading aid | stress marks + romanisation | romanisation | romanisation, then pronunciation spelling | romanisation | furigana (+ romaji in the script track) | pinyin ruby | harakat + transliteration |
| Unit of fade | letter group, then word (stress) | letter group | letter | akshara (letter or matra) | kana, then word (furigana) | character (reading, for polyphones) | letter, then word |
| Analyser (§4) | pymorphy3 | own Wiktionary lookup | Kiwi | rule-based + Stanza check | SudachiPy + fugashi/UniDic | spacy-pkuseg + learner dictionary | CAMeL Tools |
| Tracing data (§3) | authored (~66 glyphs) | authored (~35) | Hangul Writer, audited | authored | KanjiVG (converted) | Make Me a Hanzi + AnimCJK | authored |
| Text language tag | `ru` | `el` | `ko` | `hi` | **`ja` (required)** | **`zh-Hans` (required)** | `ar` |
| Gate concept | none yet (§2.4) | none yet (§2.4) | `script-reading-fluency` | `script-reading-fluency` | `script-kana-reading-fluency` | `script-reading-fluency` | `script-reading-fluency` |

Proposed Swift shape *(judgement)*:

```swift
nonisolated struct ScriptProfile: Hashable, Sendable {
    enum ScriptClass: String, Codable, Sendable { case latin, alphabet, syllableBlocks, abugida, kanaKanji, logographic, abjad }
    enum AidKind: String, Codable, Sendable { case romanisation, stressMarks, furigana, pinyin, harakat, pronunciationSpelling }
    let scriptClass: ScriptClass
    let isRightToLeft: Bool
    let usesSpaces: Bool          // false → tap targets come only from segments (§4)
    let hasCase: Bool             // mirrors LexicalRules.hasCase on the server
    let textLanguageTag: String   // BCP 47 tag set on every text run (§8)
    let aids: [AidKind]           // in display priority
    let tracingDataset: String?   // asset id, e.g. "strokes-ko-hangulwriter-1.0.1"
    let normaliserId: String      // grading pipeline id (§6), e.g. "ko-jamo-v1"
    let gateConceptId: String?    // §2.4
}
```

Latin-script languages get `ScriptProfile.latin` (`usesSpaces: true`, no aids, no tracing, the
current `AnswerGrader.normalize`). Every existing language therefore behaves as it does today.

**Acceptance tests**
- **P1.** Every language in `TargetLanguageConfig` has a profile. For all 42 Latin-script
  launch languages the profile equals `.latin`. The current grader and feed fixture tests pass
  unchanged.
- **P2.** A lint (in `language_lint.py`) fails if a profile's `gateConceptId` is not an A1 id in
  that language's concept map, or if `tracingDataset` names an asset missing from the licence
  manifest (§9).
- **P3.** A synthetic non-Latin test language `xx-Cyrl` runs through every test in this doc. It
  works the same way the synthetic `xx` does in `languages_test.ts`, and proves that no engine
  path branches on a real language code.

---

## 2. Part A: the script track as feed cards

### 2.1 What the track is

The track is a set of A1 concepts with ids starting `script-`, plus `alphabet-and-spelling-aloud`.
Each map defines them in its "Script track (Pre-A1 / A1)" section. The counts come from
`validate.py` [M]:

| Map | Script concepts | Filed as |
|---|---|---|
| ru | 13 | 11 grammar, 1 vocabulary, 1 pronunciation |
| el | 15 | 13 grammar, 1 vocabulary, 1 pronunciation |
| ko | 14 | pronunciation (13 at A1, 1 at A2) |
| hi | 17 | pronunciation (15 at A1, 2 at A2) |
| ja | 18 | pronunciation (17 at A1, 1 at A2) |
| zh | 20 | 17 pronunciation, 3 vocabulary (character sets) |
| ar | 19 | pronunciation, all at A1 |

**The engine identifies script concepts by the `script-` id prefix, never by category**
*(judgement)*. That makes the gate (§2.4) and the cards independent of the category question,
which is still open (§12, decision 1).

### 2.2 Card types (shared)

Every card is a `FeedItemV2` of a new kind, `script`, with a subtype. The cards interleave with
clips, in the way concept cards already do. They are never a separate "alphabet course" the
learner must finish before the feed.

| Subtype | Sequence on the card | Used by |
|---|---|---|
| `letter` | **Sound first:** a real word from a clip the learner has seen is played; then the letter appears, highlighted inside the word; then a mnemonic; then "read this" with a known loanword or name | all seven |
| `confusable` | Two or three look-alike letters side by side, each with its sound; hear and pick | all seven (ru Ш/Щ, el ν/υ, ko ㅓ/ㅗ, hi ब/व, ja シ/ツ, zh 买/卖, ar dot families) |
| `trace` | The tracing canvas (§3) for one glyph, then the glyph in a real word | all seven |
| `build` | Assemble a unit from parts: Hangul block from jamo, Devanagari matra on a consonant, kana with dakuten, a character from components, an Arabic word from joining forms | ko, hi, ja, zh, ar |
| `reveal` | A rule shown on a real line: a Korean sound change, Hindi schwa deletion, a Russian vowel-letter pair, Arabic harakat | ko, hi, ru, ar |
| `gate` | Timed reading of 10 known words in the native script with the aids off (§2.4) | all seven |
| Language-specific | Speech-level card (ko), register card (hi), kanji story, homophone, politeness, pitch, counter and vertical text cards (ja), tone, measure-word, 了, polyphone, simplified↔traditional and chengyu cards (zh), "Two Arabics", Arabizi and root-family cards (ar) | as listed in each brief's §E.7 |

**Mnemonics** are short, honest and reviewed. Most Chinese characters are not pictures (zh
§E.7), so a component story is labelled as a memory aid, not as etymology. Mnemonics are content
(written per language and reviewed), not code. Every card links to its `script-` concept and
records evidence through the normal mastery path.

**Sequencing.** The script engine shows the next letter group when two things are true: the
current group's letters are proved, meaning two correct recognition items each (ko and hi maps);
and the learner has had at least one clip since the last script card. Groups follow each map's
order, which is by frequency and confusability, with the frequencies computed by the map
authors [V computed in ru, el, ja and zh].

### 2.3 Where practice lives

- **Feed:** one script card per two to four clips while the track is open *(judgement; a
  `Tuning` value)*. After the gate, script cards appear only when mastery slips (§4.3) or a new
  kanji or character set opens (ja, zh).
- **Learn path:** the full drills: tiles (§5), tracing, the reading gate. This uses the existing
  lesson pipeline with the new item kinds.

### 2.4 The reading gate

**Rule** *(judgement, per the ko, hi, ja, zh and ar maps)*: A1 is not complete until the
language's gate concept is proved. Proving it takes two passes of the `gate` card on different
days, each reading 10 known words with the aids off, 9 of 10 right, within a time budget set per
script.

- **ru and el have no gate concept.** Their script concepts are filed as grammar, so they already
  count toward level-up. For these two, the engine's gate is that **every A1 `script-` concept
  not marked recognition-only is mastered**. No map change is needed. If the owner unifies the
  category (§12, decision 1), the ru and el map authors add `script-reading-fluency` and the
  engine rule becomes the same for all seven.
- The gate never blocks the feed or clips. It only blocks the A1 level-up, and it is shown as a
  milestone ("You can read Hangul"), not as a lock.
- The kanji and character sets in ja and zh (`kanji-set-*`, the zh character-set concepts) never
  gate progress. They are vocabulary, so they count toward level-up.

**Acceptance tests (Part A)**
- **A1.** A learner who starts `ko` sees the first `letter` card within the first 5 feed items.
  It opens with audio before the glyph is shown (snapshot plus event order).
- **A2.** Group 2 is not shown until every group 1 letter has two correct recognition items.
  After 4 clips with group 1 incomplete, the next script card is still from group 1.
- **A3.** The A1 level-up stays locked while `script-reading-fluency` (ko) is unproved, even when
  every other A1 counting concept is mastered. One `gate` pass on day 1 and one on day 2, each
  9 of 10, unlock it. Two passes on the same day do not.
- **A4.** For `ru`, the gate is satisfied exactly when all A1 `script-` concepts except
  `script-italic-and-handwritten-forms` are mastered.
- **A5.** No script card is shown for a Latin-script language, or once a gate is proved, unless
  slip detection (§4.3) fires.
- **A6.** Every script card writes concept evidence for its `script-` id through the normal
  mastery recorder, and none writes evidence for a concept outside its card's `conceptIds`.

---

## 3. Part B: finger tracing

### 3.1 One data schema

All seven languages use **ordered, directed centre-line strokes ("medians")** in the
**Hanzi Writer JSON format**. Each glyph has `strokes` (outline paths, optional), `medians`
(an ordered list of points for each stroke) and, as an Okiri extension, `rules`. The rules are
script checks beyond order: Arabic dots last, the Hindi headline last, the Japanese stroke-ending
types shown but not scored. The format is what Hanzi Writer (MIT [V ko S10]) and Hangul Writer
(MIT [V ko S10]) use. KanjiVG paths are already centre-lines and convert to it directly
[I, ja §E.6].

```json
{ "glyph": "ب", "script": "Arab", "form": "isolated",
  "medians": [[[820,540],[700,610],[300,610],[180,540]]],
  "dots": [{"at":[500,720], "count":1, "below":true}],
  "rules": ["dotsLast", "rightToLeft"],
  "source": "okiri-authored-1", "licence": "Okiri" }
```

### 3.2 One matcher

The stroke matcher is ported from Hanzi Writer's quiz logic (MIT) to Swift, so it runs
natively. A web view is not used for tracing: touch latency and offline use matter
*(judgement; ko §E.6 left this open)*. The matcher scores four things:
- **stroke count**, then **order**;
- **direction**: start near the median's start;
- **rough shape**: mean distance to the median, under a tolerance scaled to the canvas;
- **script rules**: dots and hamza last, Hindi headline last.

**Never scored:** neatness, proportions within a stroke, stroke endings. Where schools teach
more than one stroke order (Hindi, Cyrillic and Greek print letters), the glyph's data lists
each **accepted order** (`altOrders`), and a match to any of them passes.

### 3.3 Data per language

| Language | Source | Licence | Coverage at launch | Effort |
|---|---|---|---|---|
| ru | **Authored in-house** (Hershey single-stroke glyphs as a starting skeleton once their licence is verified) | Okiri | ~66 print glyphs (33 letters, both cases) | 3 days + 1 day teacher review [ru §E.6] |
| el | **Authored in-house** | Okiri | ~35 glyphs (24 lower case, final sigma, upper case letters that differ from Latin) | 2 + 1 days [el §E.6] |
| ko | **Hangul Writer** 1.0.1 (npm, MIT): 51 jamo + 11,172 generated syllables | MIT [V ko S10] | 24 basic letters, 5 doubled consonants, 11 compound vowels, 100 most frequent syllable blocks | Audit every jamo: 2–3 days; fallback is authoring the 40 jamo (2 days) [ko §E.6] |
| hi | **Authored in-house** over Noto Sans Devanagari outlines (OFL) | Okiri (legal check of tracing over OFL outlines, §9) | 10 vowels, 9 common matras, 31 consonants, ड़ ढ़, 20 conjuncts and half forms | 5–7 days + review [hi §E.6] |
| ja | **KanjiVG**, converted | **CC BY-SA 3.0** [V ja S12]; the converted files ship under it, with attribution | 92 basic kana, dakuten forms, ~280–300 A1–A2 kanji (all kanji traceable on tap) | 2 + 1 days [ja §E.6] |
| zh | **Make Me a Hanzi** (via `hanzi-writer-data`) + **AnimCJK** for the 38 basic strokes | Graphics under the **Arphic Public License**, dictionary LGPL-3.0+ [V zh S10] | Basic strokes, components, first 100 characters traced; all characters on tap | Audit the top 300 characters and all components against a mainland primer: 2 reviewer days [zh §E.6] |
| ar | **Authored in-house** over Noto Naskh Arabic outlines (OFL) | Okiri (same legal check as hi) | 28 isolated letters; initial, medial and final forms of the 12 most frequent; joins in ~40 words; hamza seats; ة ى لا; digits ٠–٩ | 6–8 days + review [ar §E.6] |

**Never used:**
- KanjiVG for Chinese, and Make Me a Hanzi for Japanese: stroke orders and glyph shapes differ
  [V zh S10, ja S13].
- HP Labs Devanagari: research only [V hi S10].
- Adam Stone's Hangul diagrams as shipped data: CC BY-SA images; they are for reference only
  [V ko S10].

**Packaging.** Each dataset is a **separate on-demand asset**, `strokes-<code>-<source>-<version>`,
with its licence text and attribution. It is downloaded when the learner picks the language,
never compiled into the app binary. The copyleft datasets (KanjiVG, Arphic) therefore stay
separable from the app code, as the ja and zh briefs require. Any corrections Okiri makes to
copyleft data are published in a public repository under the same licence (zh §E.6).

**Acceptance tests (Part B)**
- **B1.** Golden traces: each authored or converted glyph is traced along its own medians and
  scores 100%. The same trace with any two strokes swapped fails on order, and with one stroke
  reversed fails on direction.
- **B2.** Every glyph in each `altOrders` list passes when traced in that order.
- **B3.** Arabic ب traced with the dot first fails on `dotsLast`, with the feedback "the dot comes
  last". Hindi क traced with the headline first fails on `headlineLast`.
- **B4.** A jittery trace (Gaussian noise of 4% of the canvas on every point) of a correct glyph
  still passes. Neatness is not scored.
- **B5.** The matcher runs offline. Scoring a 12-stroke kanji takes under 16 ms on the reference
  device, measured in the Linux harness on the pure-Swift matcher.
- **B6.** Every stroke asset loaded at runtime has a row in the licence manifest (§9). The CI
  check fails on an unlisted asset.
- **B7.** Data audit: a reviewer sign-off file per dataset lists every glyph checked against
  the primer. Hangul Writer and Make Me a Hanzi cannot ship until their sign-off file is complete.

---

## 4. Part C: fading reading aids, with tap-to-read always available

### 4.1 One model

A reading aid is a layer drawn above, below or inside native-script text. It is **per learner,
per aid kind, per unit**. The unit is the one in the profile's "unit of fade" row (§1): a letter,
a letter group, a word, a character, or a reading of a polyphonic character.

```text
AidState(learner, language, aidKind, unitKey) → shown | faded | returned
```

- **Fade** comes from the existing mastery evidence. No second counter is kept. The default is
  that a unit fades after N correct readings on at least 2 days, with N set per language in
  `Tuning`:
  - ko and hi: 2 recognition items per letter;
  - ja: 3 readings per word, on 2 days;
  - zh: 3 recognitions per character on 2 days, plus one read-aloud or typing item;
  - ru: stress marks fade per mastered word;
  - ar: transliteration fades per word as its letters are proved.
- **Return:** when recent accuracy on a unit drops below the slip threshold of the mastery model
  (the same "visible slipping" rule as wave 2), the aid comes back for **that unit only**. A
  misread letter brings back that letter's layer, not the whole layer.
- **Level defaults** apply on top, each listed in the map:
  - ko and hi: no romanisation after the gate;
  - ru: stress marks only on new and unstable words from A2, and off at B1;
  - zh: "pinyin for new words only" at B1, and off by default at B2;
  - ar: harakat full in the script track, partial to A2, and none in MSA reading from B1;
  - ja: furigana always above the learner's kanji set.
  The learner can override the level defaults in settings.
- **Some aids never fade:** Greek accents and Russian ё in learner text are spelling, not aids
  (el §E.2, ru map).

### 4.2 Tap-to-read

Tap-to-read is **always available at every level**, whatever the fade state. A tap on any
native-script word plays its audio and shows the word's reading. The reading is the
romanisation; the stress (ru); the pronunciation spelling (ko); the furigana or kana reading
(ja); the pinyin (zh); or the vowelled form plus transliteration (ar). A tap is **not** counted
as a failed reading for fade purposes; the brief rule "non-taps are not treated as known"
(wave 2) still applies. A tap counts as a **lookup**, so a word tapped often keeps its aid
longer: tapping a faded unit three times in a week brings its aid back *(judgement)*.

### 4.3 Where aids come from: server, deterministic, reviewed

**No aid is ever written by the LLM.** LLMs mis-tone polyphones, misplace stress and misread
heteronyms (zh §E.2, ru §E.2, ja §E.2). The LLM writes the native script only; an annotation
service adds the aids.

| Aid | Generator | Second opinion | Held for review when | Launch accuracy gate |
|---|---|---|---|---|
| ru stress | combining acute (U+0301) placed by **ruaccent** (MIT) | **silero-stress** (MIT) | The two disagree, or the word is on the homograph list (Wiktionary via kaikki.org) | ≥ 99% on 1,000 native-checked words [ru §E.2] |
| ru, el romanisation | **iuliia** (MIT) BGN/PCGN-style; in-house ELOT 743-based table (~60 rules) for Greek | — | Never: deterministic | Table unit tests |
| ko romanisation | In-house Revised Romanization | — | Never: deterministic | Table unit tests against the official examples |
| ko pronunciation spelling | **g2pk / g2pk2** (Apache-2.0) | NIKL dictionary pronunciation field, top 5,000 words | The two disagree | Reviewed top 5,000 [ko §E.2] |
| hi romanisation | In-house learner scheme with schwa-deletion rules + exception lexicon; **indic-transliteration** (MIT) for ISO 15919 | — | The word is not in the exception lexicon and schwa deletion is ambiguous | Reviewed top 3,000 *(judgement)* |
| ja furigana and kana readings | **fugashi + UniDic**, per word in context | SudachiPy readings | The two disagree, or the word is on the heteronym list (今日, 一日, 上手, 方, 何, 生…); names come only from the source and are never guessed | ≥ 99.5% on 2,000 words of caption text [ja §E.2] |
| ja romaji | **cutlet** (MIT), from the same reviewed readings | — | — | — |
| zh pinyin | **pypinyin** (MIT) with its phrase dictionary; **g2pW** (Apache-2.0) for polyphones; digits read by **cn2an** first | **g2pM** (Apache-2.0) | g2pW and g2pM disagree on a frequent character | Top 300 polyphone readings reviewed [zh §E.2] |
| ar harakat (MSA) | **CATT** (Apache-2.0) | CAMeL Tools disambiguation; Shakkelha (MIT) | The tools disagree | *(judgement)* ≥ 98% on 1,000 native-checked MSA words |
| ar harakat (Egyptian) | LLM vowelling **plus native review** for lesson text; captions vowel only the words the analyser is sure of | — | Always reviewed for lesson text | Reviewed [ar §E.2] |
| ar transliteration | In-house Arabizi-like learner scheme from vowelled text; ALA-LC in settings | — | — | Table unit tests |

Annotations are **cached per clip and article version**, with the segments (§4). The device
receives the aid layer with the item and never computes aids itself. The one exception is the
offline fallback in §5.4: romaji on the device, from `CFStringTokenizer`, which is shown only
when the server layer is missing and marked as unreviewed.

### 4.4 Rendering

- **Ruby** (furigana, pinyin) uses Core Text ruby annotations (`CTRubyAnnotation`) in a
  `UIViewRepresentable` text view. SwiftUI `Text` has no ruby [I]. Caption layout **reserves the
  ruby line height even when every unit on the line has faded**, so lines never jump as aids
  fade (ja §E.2, zh §E.2).
- **Interlinear romanisation** (ru, el, ko, hi, ar) sits under the word, in the same reserved
  layout.
- **Stress marks** are the combining acute U+0301 after the vowel. Font placement is tested (§8).
- **Harakat** are part of the Arabic string itself; the "aid" is whether they are kept or
  stripped for display.

**Acceptance tests (Part C)**
- **C1.** A Korean learner who proves ㄱ twice sees no romanisation for ㄱ in the next caption.
  Words still containing an unproved letter keep their layer.
- **C2.** After the learner misreads ㄱ in 2 of their last 4 items (the slip threshold), the
  ㄱ layer returns in the next caption and no other letter's layer does.
- **C3.** A tap on any native-script word at C2, with all aids off, plays audio and shows the
  reading within 300 ms from cache. The tap writes a lookup event, not a failed-reading event.
- **C4.** A Chinese caption line whose pinyin has all faded has the same height as a line with
  pinyin (layout snapshot at three Dynamic Type sizes).
- **C5.** Fixtures for the aid service:
  - 今日 in "今日は晴れ" reads きょう;
  - 一日 in "一日中" is held for review, not guessed;
  - 行 in 银行 is háng and in 行走 xíng;
  - 一个 displays as yí ge;
  - замок is held as a stress homograph.
- **C6.** A generated item whose text came from the LLM with romanisation, pinyin or stress
  already in it has that layer stripped and re-annotated by the service (contract test on the
  content pipeline).
- **C7.** The aid accuracy gates in §4.3 are release checks. Each language's script track cannot
  be switched on (the `script` capability, §11) until its gate's sample sheet is signed.

---

## 5. Part D: the segmenter and lemmatiser plug-ins

### 5.1 Why a service

Each language's best analyser is a Python library: Kiwi, pymorphy3, SudachiPy, fugashi,
spacy-pkuseg and CAMeL Tools. Deno edge functions cannot run them. The plan *(judgement)*:

- A small **`lang-nlp` service**, Python on Okiri's speech-worker host (`docs/speech-worker.md`)
  or a sibling container. It exposes `POST /segment` and `POST /annotate`; the second returns
  the aids of §4.
- The edge functions call it through the existing plug-in seam. `LanguagePlugin` in
  `_shared/lang/plugin.ts` gains an optional `remote` block. A language with no remote block keeps
  today's in-process `tokenize`, so French and every Latin-script language are unchanged.
- Results are **cached per clip and article version**, keyed by `tokenizerId`. The id is already
  stored with every lexical profile (`CONFIG.languages[code].tokenizerId`), so changing an
  analyser invalidates the cache and the counts cleanly.

```ts
export interface LanguagePlugin {
  // …existing fields…
  /** Non-Latin and agglutinative languages: segmentation runs on the lang-nlp service. */
  remote?: {
    segmenterId: string;          // e.g. "ko-kiwi-0.25", equals the tokenizerId stem
    annotates: AidKind[];         // which aids /annotate returns
    timeoutMs: number;            // falls back to `tokenize` (whitespace or neutral) on timeout
  };
}

export interface Segment {
  surface: string; start: number; end: number;  // UTF-16 offsets into the source string
  lemma: string;                                // the counting unit (see 5.2)
  pos: string;                                  // UD tag
  morphemes: { surface: string; role: "stem" | "particle" | "ending" | "clitic"; conceptId?: string }[];
  reading?: string;                             // kana, pinyin, vowelled form…
  isGrammarToken: boolean;                      // 了, は, -요, wa-… link to a concept, not a lexeme
  track?: "egy" | "msa" | "both";               // Arabic only
  register?: string;                            // hi layer, ko speech level, ja politeness
}
```

### 5.2 What a tap and a count use, per language

| Lang | Analyser (server) | Licence | Fallback | Never ship or train on | The counting lemma |
|---|---|---|---|---|---|
| ru | **razdel** + **pymorphy3** + `pymorphy3-dicts-ru` | MIT (dictionary built from OpenCorpora; that licence is unverified [ru §E.1]) | Simplemma (MIT); spaCy `ru_core_news` (MIT) | UD SynTagRus (CC BY-NC-SA) | pymorphy3 normal form |
| el | **Own lookup lemmatiser** from Wiktionary inflection tables (CC BY-SA, server only) | Okiri code; data CC BY-SA | Simplemma, greek-stemmer (MIT), LLM with a confidence flag | spaCy `el_core_news`, UD Greek-GDT (CC BY-NC-SA) | Wiktionary headword; the tokeniser keeps elision apostrophes |
| ko | **Kiwi** (`kiwipiepy`, Apache-2.0) | Apache-2.0 | MeCab-ko (BSD) + mecab-ko-dic | KoNLPy, soynlp (GPL) | Stem dictionary form (가다 for 갔어요); particles and endings are grammar tokens |
| hi | **Indic NLP Library** (MIT) + rule-based suffix stripper and lexicon | MIT + Okiri | Stanza Hindi (code Apache-2.0; check the treebank licence first) | Aksharamukha (AGPL) | Lemma (गया → जाना); English spans tagged and not counted as Hindi |
| ja | **SudachiPy + SudachiDict** (mode B normalised form) for lemmas; **fugashi + UniDic** for readings, aligned by offset | Apache-2.0; UniDic triple licence (commercial use free) | Janome (Apache-2.0); on device `NLTokenizer` | pykakasi (GPL); MMS (CC BY-NC) | Sudachi normalised dictionary form (食べました → 食べる) |
| zh | **spacy-pkuseg** (MIT), with a learner dictionary (CC-CEDICT, HSK 3.0 list, pool phrases) | MIT; CC-CEDICT CC BY-SA as a separate data file | jieba (MIT); on device `NLTokenizer` | THULAC, LTP (research only), zhconv (GPL), the PyPI `pkuseg` package | The word. Separable verbs, reduplications, A-not-A and erhua link back to the base word |
| ar | **CAMeL Tools** (MIT) with the `calima-egy` / `calima-msa` databases (GPL-2.0, **server only**) and CAMeLBERT disambiguation (Apache-2.0) | MIT / GPL-2.0 server-side / Apache-2.0 | — | Farasa, Stanza Arabic (UD PADT, CC BY-NC-SA), QASR, SADA | Lemma with root and pattern; clitics are separate grammar tokens; every segment carries its track |

`tokenizerId` values follow `<code>-<tool>-<major>` (for example `ru-pymorphy3-1`,
`ja-sudachi-b-1`). The `PhoneticKeys.key(forTokenizer:)` pattern (`PhoneticKey.swift`) is how the
device selects per-language code by this id.

### 5.3 Device side: tap-to-learn

- **Taps use the server's segments**, shipped with each caption line and article paragraph. Tap
  targets come from segment offsets, **never from spaces**. That rule is required for ja and zh,
  which have no spaces, and for ar, where clitics are joined.
- A tap opens the existing word sheet, extended with the `morphemes` row: stem plus particles
  and endings (ko, ja), clitics (ar), gender (hi), measure word and traditional form (zh). Each
  grammar morpheme links to its concept card.
- **Nothing GPL runs on the device.** The device never needs the analyser: grading (§6) receives
  segment and morpheme data for expected answers from the server, and parses a learner's answer
  through `/segment` when it is online.

### 5.4 Offline fallback

With no server segments (the item is cached without them, or the learner is offline):
- ja, zh and ko use `NLTokenizer` with the language set, for word boundaries only. There are
  no lemmas, so taps show the surface form and audio. ja can show romaji from `CFStringTokenizer`'s
  Latin transcription, marked unreviewed.
- ru, el, hi and ar split at spaces and punctuation; ar additionally splits the clitics و and
  ال with a conservative rule list. Taps show surface form and audio.
- **Offline taps record lookups, not lemma evidence.** No mastery is credited against a lemma
  the device guessed.

**Acceptance tests (Part D)**
- **D1.** A plug-in contract test is run for each language against fixed fixture sentences
  (5 per language, in `backend/supabase/functions/tests/fixtures/lang-nlp/`). Every segment's
  `surface` equals `source[start..<end]`. The segments cover the string apart from whitespace.
  The lemmas match the fixture.
  - ko: 학교에 갔어요 → 학교 + 에 + 가다 + -았어요.
  - ja: 食べました → 食べる + ました.
  - zh: 我睡了一个好觉 → 睡觉 linked across 了一个好.
  - ar: وبالبيت → و + ب + ال + بيت.
  - hi: लड़कियाँ गईं → लड़की, जाना.
  - ru: детей → ребёнок.
  - el: σ' αγαπώ → σε (elided) + αγαπώ.
- **D2.** When `/segment` times out, the edge function falls back to the neutral tokeniser,
  flags the item `segmentsDegraded`, and the item still renders. The ingest test stubs the
  service to time out.
- **D3.** Changing a plug-in's `tokenizerId` causes every cached segment and lexical profile with
  the old id to be recomputed on next access. No count mixes two ids (lexicon test).
- **D4.** On the device, with segments present, the tap target for 食べました in a caption covers
  exactly that span and opens a sheet listing the lemma 食べる and a grammar link for ました
  (view-model test).
- **D5.** Offline, a tap writes a `lookup` event and no lemma evidence (mastery recorder test).
- **D6.** The dependency licence scan (§9) fails if any GPL, AGPL or NC package is listed in the
  iOS target or in a model the device downloads.

---

## 6. Part E: tile and romanised answer formats

### 6.1 Tiles (shared engine, per-language tile sets)

| Tile kind | What the learner does | Languages |
|---|---|---|
| Letter / kana / jamo tiles | Build a known word from its letters | all seven (script track) |
| Morpheme tiles | Stem plus ending or particle (case endings, verb endings, particles, clitics) | ru, el, ko, hi, ja, ar |
| Particle tiles | Pick the particle for each slot (は/が/を/に/で; 了/过/着/的) | ja, zh, ko |
| Stem-choice / aspect tiles | Perfective or imperfective; present or perfective stem | ru, el |
| Reading and kanji tiles | Pick the reading of a kanji word, or the kanji for a reading | ja |
| Politeness / speech-level tiles | Pick the version for a stated listener | ja, ko |
| Tone picker | Tap tone 1–4 or neutral for a heard syllable | zh |
| Spelling-choice tiles | Which of the i-spellings; which hamza seat | el, ar |
| Tap-to-place | Place harakat or dots on a letter | ar |
| Pinyin picker | Type toneless pinyin, then pick the character from a short list of known characters plus distractors | zh (A1) |

**Joined tiles (Arabic).** Tiles that form one written word (و + ال + بيت) are re-shaped as one
joined word when placed together, never shown as isolated glyphs side by side (ar §E.4). The tile
row renders the concatenated string as one text run once the tiles are adjacent.

### 6.2 Romanised input

| Lang | Converter | When romanised input is accepted |
|---|---|---|
| ru | In-app phonetic layer (BGN/PCGN-style table) | Live conversion during the first two letter groups only |
| el | Greeklish → Greek converter (rule table) | First two letter groups; a fully Latin answer is treated as Greeklish at any level |
| ko | Revised Romanization → Hangul (table) | Inside the script track only |
| hi | **IndicXlit** (MIT; check the Aksharantar data terms) | Chat-style tasks at every level, and the script track |
| ja | **WanaKana** (MIT) romaji → kana | Inside the script track only |
| zh | dragonmapper (MIT) for numbered and accented pinyin | A1 sound tasks only |
| ar | LLM Arabizi → Arabic, with several candidates ranked against the Egyptian lexicon | Chat-style tasks, and the script track |

The converted native script is **always shown back** to the learner as they type. **A romanised
answer earns content credit but no script credit** (ja §E.3, rule 10). It counts toward the
concept being tested and never toward a `script-` concept.

### 6.3 System keyboards and IMEs

- **IME commit:** an answer field never grades while there is marked text (an uncommitted IME
  composition in ja, zh or ko). Grading waits for `markedTextRange == nil` (ja §E.4).
- **Missing keyboard:** when the language's system keyboard is not installed, the field offers a
  one-tap guide to add it. Meanwhile it shows an **in-app key row**:
  - Cyrillic (ru);
  - Greek, with the accent key and final sigma (el);
  - a kana row (ja);
  - the pinyin picker (zh);
  - Arabic, with the harakat row (ar);
  - Devanagari matras (hi);
  - jamo (ko).
- **Free typing** opens from A2 everywhere.

**Acceptance tests (Part E)**
- **E1.** Arabic tiles و, ال and بيت placed in order render as the joined word والبيت. A snapshot
  test checks that the shaped glyph count equals that of the same string typed.
- **E2.** A ja answer field with the marked text "たべ" (IME open) does not grade on submit. After
  commit to 食べ…, it grades.
- **E3.** A Korean romanised answer typed inside the script track converts live to Hangul, and
  the field shows the Hangul. The same input in an A2 lesson is not converted and is rejected
  with the hint "type in Hangul".
- **E4.** A Hindi chat answer "main ghar ja raha hoon" is converted to Devanagari candidates,
  graded on content, and records no evidence for any `script-` concept.
- **E5.** With no Greek keyboard installed, the answer field shows the in-app Greek row,
  including ς and the tonos key (UI test with the keyboard list stubbed).

---

## 7. Part F: per-script grading normalisation

### 7.1 One staged pipeline

`AnswerGrader.normalize` today applies NFC, folds quotes, strips tags and punctuation, and lower
cases. For non-Latin languages it becomes a **pipeline selected by the profile's
`normaliserId`**, chosen in the same way `PhoneticKeys.key(forTokenizer:)` chooses a key. **The
same pipeline runs on both the expected answer and the learner's answer.**

1. **Unicode form:** NFC (ru, el, ko, hi). NFKC for comparison in ja (widths), zh (full-width
   characters, Kangxi radicals) and ar (presentation forms).
2. **Invisible characters:**
   - remove ZWJ and ZWNJ (hi, ar);
   - remove tatweel and the bidi marks RLM, LRM and ALM (ar);
   - remove combining stress marks (ru).
3. **Homoglyphs:** a Latin letter inside a native-script word is mapped to the native letter,
   **with a note** (ru, el). A Persian or Urdu keyboard code point is mapped to Arabic (ar). A
   word written entirely in Latin letters goes to stage 6 instead.
4. **Script folds** (the table in §7.2). These cover only what is not an error.
5. **Variant tables:** spelling variants accepted as equal, each from a reviewed table.
6. **Romanised to native:** convert (§6.2), and keep several candidates where conversion is
   ambiguous.
7. **Compare:** exact match first. Then partial credit from the script's partial-credit rule:
   one wrong jamo (ko), the same reading with a different kanji (ja), an IME slip to a homophone
   (zh).
8. **Morpheme feedback:** if the answer is still wrong, parse it with `/segment` and name the
   concept of the first wrong feature (case, aspect, particle, agreement, speech level).

Every fold in stages 3–5 that changes the learner's text produces a **note** ("We read this as…")
rather than a silent pass, unless the table marks the fold as silent (case, widths, digits).

### 7.2 Folded and never folded

| Lang | Folded (accepted; a note where marked) | Never folded (real errors, each linked to a concept) |
|---|---|---|
| ru | ё ↔ е; stress marks; Latin homoglyphs (note); guillemets and quotes; case; dash variants; in informal tasks, reduced spoken forms (note) | ь/ъ, и/й, е/э, ш/щ, hard and soft endings |
| el | NFC (the Greek question mark U+037E becomes `;`, the ano teleia U+0387 becomes `·`, oxia becomes tonos [V el §E.3]); σ/ς for comparison; accents in chat-style tasks (note); accents and case when typed in capitals; Latin homoglyphs (note) | The i-spellings ι η υ ει οι; ο/ω; ε/αι in spelling tasks; accents in spelling tasks |
| ko | Spacing (note); ㅐ/ㅔ and ㅙ/ㅚ/ㅞ (spelling note); contractions (뭐/무엇, 거/것, 근데/그런데, 돼요/되어요); compatibility jamo ↔ conjoining jamo; dropped particles in casual tasks | Speech level in a task that sets the relationship (banmal to a stranger or an elder); wrong particle |
| hi | Nuqta on क़ ख़ ग़ ज़ फ़ (note); chandrabindu = anusvara; half-nasal = anusvara; गए/गये, लिए/लिये, नई/नयी; Devanagari and Western digits | **ड़ ढ़ against ड ढ**; gender and ने agreement |
| ja | Widths (NFKC); spaces; kana for kanji outside kanji tasks; a homophone kanji (spelling note, outside kanji tasks); okurigana, loanword and old character variants; iteration mark; hiragana ↔ katakana for meaning; 。．、， and bracket variants; spoken contractions in casual tasks | Small against full-size kana (きや/きゃ); missing っ or long vowel; dakuten; わ, え and お for the particles は, へ and を; **Chinese character forms (图 for 図): flagged with the Japanese form, never silently accepted** |
| zh | Traditional → simplified via **OpenCC** (phrase tables; one direction only); Unihan variants (着/著, 里/裡/裏); NFKC (full-width, Kangxi radicals); punctuation and spaces; typed pinyin (accented = numbered; ü as v or u:); 他/她/它 in audio-only tasks; 的 for 地/得 in informal tasks | Wrong tone in a tone task (scored as a tone note); a homophone character from an IME slip gets **partial** credit (在/再), not full |
| ar | NFKC (presentation forms); tatweel, RLM, LRM, ALM, ZWJ, ZWNJ; harakat stripped unless the item teaches them; alef forms أ إ آ ٱ → ا (note); final ى/ي and ة/ه (note); ؤ ئ against و ي on informal answers; Persian/Urdu ی ک ھ → ي ك ه; Arabic-Indic, Extended Arabic-Indic and Western digits; ، ؟ ؛ = , ? ;; Egyptian spelling variants (ده/دا, هـ/ح future); the other track's form (flagged with the equivalent, never failed) | Harakat in a harakat item (compared separately, so the feedback names the mark); gender agreement |

**The precomposed nuqta pitfall (hi)** [M]. The precomposed letters क़ (U+0958) and ड़ (U+095C)
are Unicode composition exclusions, so NFC decomposes them to the base letter plus nukta U+093C
(checked with Python's `unicodedata`). A naive "strip U+093C" rule would therefore fold ड़ into ड,
which the Hindi brief requires to stay distinct. The rule is: strip U+093C **except after
ड (U+0921) and ढ (U+0922)**.

**The learner's grammatical gender (ru, el; hi later).** First-person past-tense verbs and
adjectives agree with the speaker. Onboarding offers an optional choice. Without a choice, both
forms are accepted (ru §E.3, el §E.3).

### 7.3 Where it lives

- `ScriptNormaliser` is a Swift protocol, one implementation per `normaliserId`, all pure
  functions and Linux-testable.
  - Its tables (variant lists, homoglyph maps, the Egyptian spelling table) are **data files**,
    shipped with the language pack and reviewed.
  - OpenCC's traditional-to-simplified phrase table is Apache-2.0, so it may ship on the device.
- `AnswerGrader.grade` calls `normaliser(for: config).fold(_:)` in place of `normalize` when the
  profile is not `.latin`. The Latin path is unchanged.

**Acceptance tests (Part F)**

These are table-driven fixtures, one file per language, run in the Linux harness. Each row
gives the expected answer, the typed answer, the task kind, and the expected verdict and note.

| # | Lang | Expected | Typed | Task | Verdict |
|---|---|---|---|---|---|
| F1 | ru | ёлка | елка | any | correct, no note |
| F2 | ru | мама | mамa (Latin m and a) | any | correct, note "Latin letters read as Cyrillic" |
| F3 | ru | щи | ши | spelling | wrong, linked to `script-hushing-letters` |
| F4 | el | Τι κάνεις; (U+037E) | Τι κάνεις; (U+003B) | any | correct, no note |
| F5 | el | κάνεις | κανεις | chat | correct, note "accent missing" |
| F6 | el | κάνεις | κανεις | spelling | wrong |
| F7 | el | είναι | ήναι | spelling | wrong, linked to `script-i-and-o-spellings` |
| F8 | ko | 같이 가요 | 같이가요 | any | correct, note "spacing" |
| F9 | ko | 학교에 가요 | 학교에 가 | polite task to a stranger | wrong (speech level), linked to the haeyo concept |
| F10 | ko | 가요 | 거요 | any | partial: one-jamo spelling note |
| F11 | hi | हाँ | हां | any | correct |
| F12 | hi | ज़रूर | जरूर | any | correct, note "nuqta" |
| F13 | hi | पढ़ना | पढना | any | wrong (ढ़ ≠ ढ: the dot is not optional here) |
| F14 | ja | 食べる | たべる | non-kanji task | correct |
| F15 | ja | 食べる | たべる | kanji task | wrong |
| F16 | ja | きゃく | きやく | any | wrong, linked to the small-kana concept |
| F17 | ja | 地図 | 地图 | any | wrong-with-form: shows 地図, note "Chinese form" |
| F18 | ja | ｺﾝﾋﾞﾆ (half-width) | コンビニ | any | correct |
| F19 | zh | 说话 | 說話 | any | correct (traditional accepted) |
| F20 | zh | nǐ hǎo | ni3 hao3 | pinyin task | correct |
| F21 | zh | 再见 | 在见 | typed | partial: "typing slip" |
| F22 | zh | 人 | ⼈ (U+2F08) | any | correct |
| F23 | ar | أنا | انا | any | correct, note "alef with hamza" |
| F24 | ar | كتاب | كتـــاب (tatweel) | any | correct |
| F25 | ar | ٣ | 3 | any | correct |
| F26 | ar | كبير | کبیر (Persian ک and ی) | any | correct, note |
| F27 | ar | بيتك (Egyptian item) | منزلك | Egyptian task | flagged with the Egyptian equivalent, not failed |

- **F28.** Symmetry: for every fixture row, folding the expected form gives the same result
  whichever side it is on, and every fold is idempotent (`fold(fold(x)) == fold(x)`). This is a
  property test over 1,000 random strings per script.
- **F29.** The Latin path is unchanged: the existing `AnswerGrader` test suite passes byte for
  byte.

---

## 8. Part G: right-to-left (Arabic)

**Scope.** The learner's interface stays in their own language and direction. All six launch
native languages are left to right. **Every Arabic block renders right to left inside it**
(ar §E.5). A future Arabic or Urdu interface (`native-language-plan.md` §2.5) is the reverse case
and is not part of wave 6.

**Rules**
1. **Per-block direction.** An Arabic block sets its own direction: captions, cards, the reader,
   chat bubbles, answer fields and tiles all get `.environment(\.layoutDirection, .rightToLeft)`
   and trailing alignment. The root environment is never changed. The direction comes from the
   profile's `isRightToLeft` flag, never from a language check.
2. **Mixed text.** An Arabic word inside an English explanation, or an English word or a number
   inside Arabic, is wrapped in the bidi isolates FSI and PDI (U+2068 and U+2069). One helper,
   `BidiText.isolate(_:)`, is used at every point where text is interpolated.
3. **Highlighting.** A whole word or clitic group is highlighted with a background behind it.
   Part of a joined word is never recoloured, because that can break joining. Tap targets come
   from segment offsets (§5.3).
4. **Interface chrome keeps the interface's direction:** gestures, swipe direction, progress
   bars and the feed. Only content flips.
5. **No tracking and no case transforms on Arabic** (`native-language-plan.md` §2.6, WP16).
   Letter spacing breaks joining.
6. **Size.** Arabic is scaled about 5–10% up, with extra line height for harakat. Full harakat
   need more room than plain text.
7. **Input.** Arabic answer fields use right-to-left text input. The caret and selection follow
   the text direction.

**Acceptance tests (Part G)**
- **G1.** Snapshot tests of the caption, card, reader, chat bubble, answer field and tile row,
  each with an Arabic line containing a Western number and a Latin brand name. In every case the
  number and brand sit in the logically correct place, and the final punctuation sits at the left
  end.
- **G2.** A test asserts that no Arabic run contains a kerning or tracking attribute, or a
  `.textCase` modifier. This is a lint over the view code, plus an attributed-string check at
  runtime in debug builds.
- **G3.** When the third word of an Arabic caption is highlighted, the shaped glyphs of every
  word are identical to the unhighlighted line (the glyph-run comparison in the harness).
- **G4.** In an Arabic block, swiping to the next feed item uses the same gesture direction as in
  a French block. Only the text inside the block is right to left.
- **G5.** Dynamic Type at AX5 with full harakat: no clipped marks in captions or cards (snapshot
  review list).
- **G6.** `BidiText.isolate` round-trip: removing the isolates returns the original string, and
  isolating twice equals isolating once.

---

## 9. Part H: fonts and text layout

| Lang | App (iOS system) | Bundled | Marketing and web | Layout rules |
|---|---|---|---|---|
| ru | System font (Cyrillic) | — | Noto Sans / Serif (OFL) | Never split a word in a caption; check combining acute placement; use the Russian italic forms |
| el | System font (Greek) | — | Noto, GFS fonts (OFL) for polytonic at C2 | **Language-aware upper-casing (locale `el`) drops accents in all-caps titles** |
| ko | Apple SD Gothic Neo | — | Noto Sans KR, Pretendard (OFL) | Wrap by eojeol (keep-all) |
| hi | Kohinoor Devanagari, Devanagari Sangam MN | — | Noto Sans Devanagari, Mukta, Tiro Devanagari Hindi (OFL) | Extra line height for matras; check that conjuncts render as full conjuncts, not virama fallbacks |
| ja | Hiragino | — | Noto Sans/Serif JP (OFL) | **`ja` tag on every run** (Han unification); kinsoku line breaking via Core Text; ~16 characters per caption line; ruby line height reserved |
| zh | PingFang SC | LXGW WenKai (OFL) for tracing guides *(optional)* | Noto Sans CJK SC / Source Han Sans (OFL) | **`zh-Hans` tag on every run**; keep segmented words together; start-of-line and end-of-line rules; tone colours never the only cue |
| ar | SF Arabic, Geeza Pro | **Noto Naskh Arabic** (OFL) for learner text with harakat | Noto Sans/Kufi Arabic, Cairo, IBM Plex Sans Arabic, Tajawal, Amiri (OFL) | §8 |

**Language tags.** Every native-script string is drawn through one helper that sets the
attributed string's `languageIdentifier` to `ScriptProfile.textLanguageTag`. This matters most
for ja and zh: without the tag, a learner whose device language is Chinese sees Chinese glyph
shapes for Japanese text (直, 骨, 角, 写), and the reverse (ja §E.5, zh §E.5).

**`ScriptMetrics`** (WP16 in `native-language-plan.md`) holds the per-script size multiplier and
the extra line height. Wave 6 adds rows for Cyrillic, Greek, Hangul, Devanagari, CJK (with a ruby
allowance) and Arabic (with a harakat allowance).

**Acceptance tests (Part H)**
- **H1.** Language-tag lint: every `Text` or attributed string built from target-language content
  passes through the tagging helper. This is a static check over the views listed in
  `engine-files.txt`.
- **H2.** A snapshot of 直骨角写 in a Japanese caption on a device set to Simplified Chinese matches
  the Japanese reference glyphs.
- **H3.** A Greek all-caps title "Καλημέρα" renders as ΚΑΛΗΜΕΡΑ, without accents.
- **H4.** Russian stress marks on а, е, и, о, у, ы, э, ю, я, in both cases and in every bundled
  and system font in use, sit over the vowel (snapshot review list).
- **H5.** Hindi conjunct coverage: the 20 traced conjuncts render without a visible virama in
  every font used (glyph-count check against the shaped run).
- **H6.** Captions in all seven scripts at Dynamic Type AX5 show no clipping and no mid-word
  breaks (the snapshot set extends `native-language-plan.md` WP16's device checks).

---

## 10. Part I: data licences

**Three classes** *(judgement)*:
- **On device:** permissive (MIT, BSD, Apache-2.0, OFL, Unicode), or share-alike data shipped as
  a **separate asset** with attribution (KanjiVG CC BY-SA 3.0; Arphic stroke data; the CC-CEDICT
  learner dictionary).
- **Server only:** GPL tools and data, used without distribution (the CAMeL `calima` databases,
  GPL-2.0), and share-alike data used to build server artefacts (Wiktionary for the Greek
  lemmatiser and the Russian homograph list).
- **Evaluation only, never trained on or shipped:** non-commercial or research-only data (UD
  SynTagRus, UD Greek-GDT and spaCy `el`, UD PADT, HP Labs Devanagari, QASR, SADA, MMS,
  SUBTLEX-CH, BCCWJ, THULAC, LTP).

| Item | Licence [source] | Class | Open question |
|---|---|---|---|
| Hanzi Writer engine (ported matcher) | MIT [V ko S10] | device | — |
| Hangul Writer data | MIT [V ko S10] | device | New (October 2026): audit (B7) |
| KanjiVG (converted kana and kanji) | CC BY-SA 3.0 [V ja S12] | device, separate asset | Lawyer: confirm the app code is not a derived work [ja §E.6] |
| Make Me a Hanzi graphics, AnimCJK | Arphic Public License; dictionary LGPL-3.0+ [V zh S10] | device, separate asset | **Legal opinion before shipping** [zh §E.6] |
| Authored medians over Noto outlines (hi, ar) | Okiri, over OFL outlines | device | Lawyer: must medians traced over OFL outlines be OFL? [ar §E.6] |
| Hershey glyph skeletons (ru, el) | Permissive notice [I] | authoring input only | Verify before use [ru §E.6] |
| OpenCC phrase tables | Apache-2.0 [V zh S9] | device | — |
| CC-CEDICT learner dictionary | CC BY-SA 4.0 [V zh S16] | device, separate asset | — |
| pymorphy3 dictionaries (OpenCorpora) | MIT package; OpenCorpora data CC BY-SA 3.0? [I] | server | Verify the OpenCorpora licence [ru §E.1] |
| Wiktionary via kaikki.org | CC BY-SA [I] | server | Attribution in Sources |
| UniDic | GPL 2.0, LGPL 2.1 or BSD; commercial use free [V ja S10] | server | — |
| CAMeL `calima-egy` / `calima-msa` | GPL-2.0 [V ar S10] | **server only** | Lawyer: server-side use only [ar §E.1] |
| Stanza Hindi model | Code Apache-2.0; treebank data licence unchecked | server, after a check | Check the Hindi UD treebank licence [hi §E.1] |
| IndicXlit / Aksharantar | MIT code; data tagged "cc" [V hi S12] | server | Check the exact Aksharantar terms |
| Noto, Pretendard, Mukta, LXGW WenKai, Cairo, Amiri… | OFL 1.1 [I; ar V S13] | device | — |

**Acceptance tests (Part I)**
- **I1.** `docs/licences/manifest.json` (new) lists every dataset, model and font the app or
  `lang-nlp` uses, with its class. A CI script fails when:
  - an asset loaded by the app is missing from the manifest;
  - a `server`-class item appears in the iOS target or in an on-demand resource;
  - an `evaluation`-class item is referenced by any build or training script.
- **I2.** The app's Sources screen lists an attribution for every `device`-class item with an
  attribution requirement: KanjiVG, Arphic, CC-CEDICT and OFL fonts. A snapshot test checks for
  each attribution.
- **I3.** Each copyleft asset is downloaded as a separate file containing its licence text. The
  check unzips each asset and looks for the licence file.

---

## 11. Build order, milestones and "done"

A language is **done end to end** when all of these hold:
1. its script track cards run in the feed;
2. tracing works with audited data;
3. aids fade and return per unit, and tap-to-read works;
4. its plug-in serves segments for tap-to-learn and for the lexicon;
5. its tiles and romanised input work;
6. its grading fixtures (§7) pass;
7. its fonts and layout tests (§9) pass;
8. its aid accuracy gate is signed.

The language then gains a new `LanguageCapability.script` in `TargetLanguageConfig`. Without that
capability, the language is not offered in the picker.

| Step | Contents | Why this order | Effort [I, from the briefs' §8 and §E] |
|---|---|---|---|
| **6a: core + ko + ru** | `ScriptProfile`; script card kinds and the gate; the ported tracing matcher and schema; aid-state model, ruby and interlinear layout, tap-to-read; `lang-nlp` service with `/segment` and `/annotate`; `ScriptNormaliser` pipeline; tile engine; romanised input field; licence manifest. **ko:** Kiwi, Revised Romanization, g2pk, Hangul Writer audit, jamo normaliser. **ru:** pymorphy3, ruaccent/silero stress with review, iuliia, authored Cyrillic medians, ё and homoglyph normaliser | Korean exercises segmentation (agglutinative), syllable-block building and tracing on existing data. Russian exercises the alphabetic case, stress aids and homoglyphs. Together they cover most shared code with the least data risk | Core about 20–25 days; ko about 6–8; ru about 6–8 |
| **6b: hi + el** | **hi:** Indic NLP plus rule lemmatiser, schwa-deletion romanisation, IndicXlit input, authored Devanagari medians, nuqta and chandrabindu folds, conjunct font checks. **el:** own Wiktionary lemmatiser (the critical path), ELOT-based romanisation, Greeklish input, authored medians, final-sigma and accent rules, `el` upper-casing | Hindi adds abugida layout and Hinglish input; Greek adds the lemmatiser build. Both reuse 6a unchanged | hi about 10–12; el about 12–16 (lemmatiser 8–12) |
| **6c: ja + zh** | **ja:** Sudachi plus UniDic alignment, the furigana service with its heteronym list and 99.5% gate, KanjiVG conversion, kana/kanji equivalence grading, IME commit handling, `ja` tags. **zh:** pkuseg plus learner dictionary, pypinyin/g2pW with polyphone review, pinyin picker and tone picker, OpenCC grading, Make Me a Hanzi data after the legal opinion, `zh-Hans` tags | Both need ruby, no-space segmentation and Han unification, so they are built together. The reading engines are each brief's critical path | ja about 15–20; zh about 15–20 |
| **6d: ar** | CAMeL Tools on the server, track tagging on segments, CATT harakat and Egyptian review, Arabizi input, the right-to-left rules of §8, joined tiles, Noto Naskh bundling, authored medians | Right-to-left layout touches every content view, so it comes last, once the other parts are stable. Arabic's dual track also needs the segment `track` field | about 20–25 |

**Cross-cutting acceptance**
- **X1.** End-to-end harness scenario per language: a new learner opens the language and sees
  the first script card. They complete group 1 (tracing included), watch 4 clips with aids,
  tap a word (sheet with lemma and morphemes), answer one tile item and one typed item (graded
  with notes), and pass the gate twice on two days. The A1 level-up then becomes reachable. The
  scenario runs in the Linux harness with stubbed `lang-nlp` fixtures.
- **X2.** The same scenario with `xx-Cyrl` (P3) passes, with no language-specific branches.
- **X3.** Every Latin-script language's existing feed, grader and lesson tests pass unchanged
  after each step.

---

## 12. Decisions taken here, and decisions for the owner

**Taken under delegated discretion** (to verify; recorded for `redesign-pass3-notes.md`):
1. Script concepts are identified by the `script-` id prefix, not by category. The gate is the
   map's gate concept, or for ru and el, all non-recognition A1 `script-` concepts (§2.4).
2. Tracing uses one median schema (Hanzi Writer format) and a **native Swift port** of the
   matcher, not a web view (§3.2).
3. Every analyser runs in a Python `lang-nlp` service behind the existing `LanguagePlugin` seam.
   The device uses server segments and never runs GPL code (§5).
4. No reading aid is ever generated by the LLM. Aids come from deterministic tools, a second
   opinion and review lists, with accuracy gates before launch (§4.3).
5. A romanised answer earns content credit but never script credit (§6.2).
6. Copyleft stroke and dictionary data ship as separate on-demand assets with their licence and
   attribution (§3.3, §10).
7. Each language is offered in the picker only once it has the `script` capability (§11).

**For the owner** (each also raised in the briefs):
1. **One category for script concepts.** Today ru and el file them as grammar (counted for
   level-up), and ko, hi, ja, zh and ar as pronunciation (not counted, with the gate rule). The
   engine works either way (§2.4). For consistency, the recommendation is pronunciation plus the
   gate, with ru and el adding `script-reading-fluency`. The alternative is a new `script` value
   in `GapCategory`, which changes `validate.py`, `Tuning.countsTowardLevel` and the
   mastery-model docs.
2. **Legal opinions:**
   - the Arphic Public License (zh stroke data);
   - KanjiVG share-alike (ja);
   - medians traced over OFL outlines (hi, ar);
   - server-only use of GPL-2.0 CAMeL databases (ar);
   - the OpenCorpora and Aksharantar terms.
3. **Native review of the aid samples.** This covers the stress, furigana, polyphone, harakat
   and schwa sheets, and the stroke-order audits. It conflicts with the earlier "no native or
   volunteer reviewers" decision, as every round 2 brief notes. The aid accuracy gates (§4.3)
   cannot be signed without a reviewer. Paid reviewers are recommended for these sheets.
4. **The optional grammatical-gender choice** at onboarding (ru, el, and later hi), and a fixed
   grammatical gender for Kiri per language.
5. **The `lang-nlp` service host:** the speech-worker machine or its own container. This is a
   cost and operations decision.

---

## 13. Sources

All sources are in this repository. URLs and verification dates are in each brief's §9.
- `docs/languages/ru.md`, `el.md`, `ko.md`, `hi.md`, `ja.md`, `zh.md`, `ar.md`: §E (Engine
  requirements), §2 and §8.
- `docs/curriculum/ru.md`, `el.md`, `ko.md`, `hi.md`, `ja.md`, `zh.md`, `ar.md`: the "Script track"
  sections, including the reading-aid and tracing subsections; `validate.py` counts [M].
- `docs/beta-plan.md` (wave 6); `docs/redesign-pass3-notes.md` (owner decisions, 8 December
  2026); `docs/native-language-plan.md` §2.5–2.6 and WP16; `docs/speech-worker.md`.
- Code seams: `backend/supabase/functions/_shared/lang/plugin.ts` (`LanguagePlugin`,
  `LexicalRules`); `ios/Okiri/Models/TargetLanguageConfig.swift` (`tokenizerId`,
  `LanguageCapability`); `ios/Okiri/Services/AnswerGrader.swift` (`normalize`);
  `ios/Okiri/Services/PhoneticKey.swift` (per-tokeniser plug-ins); `Tuning.countsTowardLevel`.
- Unicode behaviour [M]: Python `unicodedata`, NFC and NFKC on U+0958, U+095C, U+037E, U+0387,
  U+FE8D, U+2F08 and U+FF71, run 8 December 2026.
