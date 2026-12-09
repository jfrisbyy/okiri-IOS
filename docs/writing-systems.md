# Writing systems for the languages B: spec and gap list

**Status:** written 9 December 2026 by session 8 (`claude/p24-langs-b`, `docs/plan-24h.md`
Revision 1, row 8). It covers the writing-system layer of the 28 "languages B": pl, cs, sk, hr,
ru, el, tr, ja, ko, zh, hi, ar, id, ms, vi, tl, ceb, sw, ln, ht, jam, pcm, so, tw, kea, ha, am, zu.

**How it relates to the other specs.** `docs/non-latin-foundation.md` (engine wave 6) is the build
spec for seven scripts: ru, el, ko, hi, ja, zh and ar. This document does not repeat it. It
references its sections as "F§n" and extends it in four ways:
1. **Amharic** (Ethiopic), the eighth non-Latin script, which F does not cover.
2. **The 20 Latin-script languages B**, whose diacritics, tone marks and special letters need
   the same machinery F designs: a profile, a normaliser, key rows and grading folds.
3. **The code as it stands today** on main and on the two Codex script branches, with measured
   bugs.
4. **A gap list** with severities, efforts and owners.

One piece of code was added: `backend/supabase/functions/_shared/script_text.ts` and its tests (§5).

**Tags** (as in every Okiri research doc):
- [V] verified from a fetched source, listed in §7;
- [V-doc] taken from another Okiri doc;
- [M] measured here, with Python 3 `unicodedata` or Node 22, on 9 December 2026;
- [I] inferred or unverified.

---

## 1. Summary

- **The app today has no writing-system layer at all** beyond French.
  - Every grader, tokeniser and casing call assumes a cased, space-separated Latin script with
    optional accents.
  - Nothing sets a text language tag, a layout direction or a ruby annotation (`rg` over
    `ios/`, [M]).
- **Four bugs are live in code that every new language will hit.**
  1. **Any diacritic-only difference grades as correct.** `AnswerGrader` returns `.closeAccents`,
     which `countsAsCorrect` (`AnswerGrader.swift:68-74`, `LessonQuestion.swift:153-156`). In
     Vietnamese a wrong tone mark is a different word (*mà*/*má*), so wrong answers would count as
     right. The same goes for Turkish *şiş*/*sis*, Czech *byť*/*byt* and Hausa hooked letters.
  2. **Casing ignores the locale.** `İstanbul` lower-cases to `i` + U+0307 on device and server
     [M], so a correct Turkish answer grades as a near miss.
  3. **The backend tokenisers cut words at combining marks** [M]:
     - `text_utils.tokenize` turns `हिंदी बोलो` into `ह, द, ब, ल`;
     - `difficulty.tokens`, which is the neutral plug-in every non-French language uses, turns
       `हिंदी` into `हिंद`.
  4. **Tap targets come from spaces.** In Japanese and Chinese a whole caption line becomes one tap
     target. In Vietnamese, spaces separate syllables, not words.
- **The Codex script line covers Korean and Russian, partly and dormant.**
  `script-language-runtime` adds Hangul and Cyrillic comparison, reviewed cue segments and
  target admission. `script-teaching` adds script cards and tracing. It does not touch the Latin
  languages, readings rendering, RTL or language tags. Its A1 hook caps ko/ru learners at A1
  until it is fixed at integration (§4, G6).
- **Platform facts** [V, Apple]:
  - **System keyboards** exist for 22 of the 28 languages, including Akan (Twi), Amharic, Hausa,
    Haitian Creole, Swahili and Zulu. Vietnamese has three (Telex, VIQR, VNI). Hindi has a
    transliteration keyboard.
  - **No system keyboard** for Cebuano, Lingala, Somali, Kabuverdianu, Jamaican Patwa or Nigerian
    Pidgin. All six can be typed on an English, Filipino, French or Portuguese keyboard, because
    their grading folds the few special characters (§2.3).
  - **System fonts** cover Ethiopic (Kefa), Devanagari (Kohinoor Devanagari, Devanagari Sangam MN),
    Arabic (Geeza Pro), Japanese (Hiragino Sans) and Korean (Apple SD Gothic Neo).
- **Design** (§3): one `ScriptProfile` per language, extended from F§1 with
  - a **mark policy**: graded, chat-lenient, lenient, silent or script;
  - a **casing locale**;
  - **look-alike, silent-fold and note-swap tables**;
  - **tone-mark canonicalisation**;
  - **key rows**;
  - a **segmentation kind**.

  The backend half of the grading policy now exists as tested code (§5). The Swift grader must
  mirror it.

---

## 2. Per-language tables

### 2.1 Script, direction, fonts and segmentation

"System" means the iOS system font cascade; the named face is what iOS uses for that script.
Font availability on iOS is from Apple's system font list [V S2] unless marked.

| Lang | Script | Dir | Font on iOS | Text tag | Word boundaries for tap-to-learn |
|---|---|---|---|---|---|
| pl | Latin + ą ć ę ł ń ó ś ź ż | LTR | System (SF) [I coverage] | `pl` | Spaces; lemmatiser for counts (Morfeusz 2, pl brief) |
| cs | Latin + á č ď é ě í ň ó ř š ť ú ů ý ž | LTR | System [I] | `cs` | Spaces; lemmatiser |
| sk | Latin + á ä č ď é í ĺ ľ ň ó ô ŕ š ť ú ý ž | LTR | System [I] | `sk` | Spaces; lemmatiser |
| hr | Latin + č ć dž đ š ž (lj nj dž are digraphs) | LTR | System [I] | `hr` | Spaces; lemmatiser |
| ru | Cyrillic | LTR | System | `ru` | Spaces; pymorphy3 (F§5.2) |
| el | Greek, monotonic | LTR | System | `el` | Spaces, keeping elision apostrophes; own lemmatiser (F§5.2) |
| tr | Latin + ç ğ ı İ ö ş ü | LTR | System [I] | `tr` | Spaces; **agglutinative**: morphology for lemmas and for ending feedback (Zemberek-class analyser, tr brief) |
| ja | Kana + kanji | LTR (vertical in images only) | Hiragino Sans [V S2] | **`ja` required** | **No spaces**: server segments (Sudachi) or `NLTokenizer` offline (F§5) |
| ko | Hangul | LTR | Apple SD Gothic Neo [V S2] | `ko` | Spaces between eojeol; Kiwi splits particles (F§5) |
| zh | Han, simplified | LTR | System cascade [I]; the named PingFang SC is a downloadable font [V S2] | **`zh-Hans` required** | **No spaces**: pkuseg or `NLTokenizer` (F§5) |
| hi | Devanagari | LTR | Kohinoor Devanagari, Devanagari Sangam MN [V S2] | `hi` | Spaces; **tokens must keep matras** (G3) |
| ar | Arabic (Egyptian + MSA) | **RTL** | Geeza Pro [V S2]; bundle Noto Naskh Arabic for harakat (F§9) | `ar` | Spaces, but clitics are joined (و ب ال): CAMeL Tools (F§5) |
| id | Latin, no required marks | LTR | System | `id` | Spaces; affix stemmer for lemmas (me-, ber-, -kan, -an) |
| ms | Latin, no marks | LTR | System | `ms` | Spaces; affix stemmer (shared with id) |
| vi | Latin + vowel marks (ă â ê ô ơ ư) + 5 tone marks, **stacked** | LTR | System [I: stacked-mark height to check] | `vi` | **Spaces separate syllables, not words** (*học sinh* is one word): needs a syllable-to-word segmenter (vi brief §2.3) |
| tl | Latin; stress accents only in dictionaries | LTR | System | `tl` | Spaces; affixes and infixes (-um-, -in-), reduplication: stemmer |
| ceb | Latin; accents only in dictionaries | LTR | System | `ceb` | Spaces; affix stemmer |
| sw | Latin, no marks (ng' apostrophe) | LTR | System | `sw` | Spaces; noun-class and verb-slot morphology for lemmas |
| ln | Latin; ɛ ɔ and tone marks in dictionaries only | LTR | System; reader serif to check (G13) | `ln` | Spaces; Lingala stemmer (pilot) |
| ht | Latin + è ò (à before n) | LTR | System | `ht` | Spaces (determiners *la, a, an* are separate words) |
| jam | Latin; everyday spelling, JLU as a layer | LTR | System | `jam` | Spaces |
| pcm | Latin; BBC style, SNO as a layer | LTR | System | `pcm` | Spaces |
| so | Latin, no marks (apostrophe = glottal stop; c x dh kh sh) | LTR | System | `so` | Spaces; suffix analyser (so brief §2.2) |
| tw | Latin + ɛ ɔ (Ɛ Ɔ); no tone marks | LTR | System; reader serif to check (G13) | `ak` (Akan) | Spaces; prefix analyser |
| kea | Latin, ALUPEC; accents vary | LTR | System | `kea` | Spaces |
| ha | Latin (Boko) + ɓ ɗ ƙ ƴ/'y | LTR | System; reader serif to check (G13) | `ha` | Spaces; word division varies (*koda yake*/*ko da yake*) |
| am | Ethiopic fidel (abugida) | LTR | **Kefa** [V S2]; Noto Sans Ethiopic for the web | `am` | Spaces; prefixes and suffixes attach (የ- በ- ለ- -ና -ም): HornMorpho, server only (am brief §E.1) |
| zu | Latin, no marks; conjunctive orthography | LTR | System | `zu` | Spaces, but **concords attach to the stem**: a stemmer is needed for lemmas and taps (zu brief) |

### 2.2 Readings, romanisation and input

Keyboard availability is from Apple's iOS feature-availability page, "QuickType Keyboard:
Language Support" [V S1]. "Key row" means the in-app row of special characters shown under an
answer field when the system keyboard is missing (F§6.3).

| Lang | Reading aid (standard) | How it fades | iOS keyboard [V S1] | Without it |
|---|---|---|---|---|
| pl, cs, sk, hr | None (phonemic spelling) | — | Yes, each | Key row: pl ą ć ę ł ń ó ś ź ż; cs á č ď é ě í ň ó ř š ť ú ů ý ž; sk á ä č ď é í ĺ ľ ň ó ô ŕ š ť ú ý ž; hr č ć đ š ž |
| ru | Stress marks (U+0301) + BGN/PCGN-style romanisation (F§4.3) | Per word (stress), per letter group | Yes | Cyrillic key row (F§6.3); romanised input in the first letter groups |
| el | Romanisation, ELOT 743-based (F§4.3); accents are spelling and never fade | Per letter group | Yes | Greek row with tonos key and ς (F test E5) |
| tr | None | — | Yes | Key row ç ğ ı İ ö ş ü (tr brief) |
| ja | Furigana (kana); romaji (modified Hepburn, via cutlet) in the script track only | Per word, 3 readings on 2 days (F§4.1) | Yes: Kana, Romaji, Handwriting | Kana row; romaji→kana in the script track (WanaKana) |
| ko | Revised Romanization (2000), then pronunciation spelling (g2pk) | Per letter, 2 recognitions | Yes: 2-Set, 10 Key | Jamo row; RR→Hangul in the script track |
| zh | Hanyu Pinyin with tone marks, as ruby; zhuyin not at launch *(judgement)* | Per character; "new words only" at B1, off at B2 | Yes: Pinyin (QWERTY, 10 Key), Handwriting, Stroke, Wubi | Pinyin picker (F§6.1) |
| hi | Learner romanisation with schwa deletion; ISO 15919 in settings (F§4.3) | Per akshara | Yes: Alphabetic, InScript, **Transliteration** | Matra row; IndicXlit romanised input |
| ar | Harakat + in-house Arabizi-style transliteration; ALA-LC in settings | Harakat by level; transliteration per word | Yes: MSA, Najdi | Arabic row with a harakat row; Arabizi input in chat tasks |
| am | In-house learner romanisation over the 326 syllables, with gemination from the CC BY 4.0 lexicons; SERA for typing; BGN/PCGN for place names (am brief §E.2) | Per fidel; the gemination hint per word | Yes [V S1] | Fidel builder tiles (row + order); SERA romanised input |
| vi | None; **tone marks always shown, never faded** (owner decision, vi brief §1) | Never | Yes: Telex, VIQR, VNI | System Telex is the answer. An in-app Vietnamese row is impractical (about 67 precomposed vowels), so the field shows a "turn on Telex" guide |
| id, ms | None | — | Yes, each | Not needed |
| tl | None (stress accents not used in running text) | — | Yes ("Filipino") | Not needed |
| ceb | None | — | **No** | Not needed (plain Latin) |
| sw, zu | None | — | Yes, each | Not needed |
| so | None | — | **No** | Not needed (plain Latin and apostrophe) |
| ln | Tone shown only on word cards from dictionary sources; never in running text | — | **No** | Not needed: ɛ ɔ and tone marks are folded |
| ht | None; the 1979 IPN spelling is the text | — | Yes | Key row è ò à |
| jam | **JLU (Cassidy) spelling as a toggle layer** over everyday spelling | Learner toggle | **No** | Not needed |
| pcm | **SNO spelling as a toggle layer**; high-tone accent only on taught minimal pairs | Learner toggle | **No** | Not needed |
| tw | None (tone not written) | — | Yes ("Akan") | Key row ɛ ɔ |
| kea | None; ALUPEC is the text | — | **No** | Not needed (accents lenient); a Portuguese keyboard suggestion |
| ha | **Sound line** on word and tap cards: grave for low tone, circumflex for falling, macron for length (Newman / Wiktionary convention), only from verified sources (ha brief §1) | Shown on cards, never in running text | Yes | Key row ɓ ɗ ƙ ƴ ' |

**Romanised answers** follow F§6.2: they earn content credit, never script credit. A system
transliteration keyboard (Hindi Transliteration, Japanese Romaji, Chinese Pinyin) commits native
script, so the app cannot tell it from native typing. That is accepted *(judgement)*: the
script-credit rule applies only to Latin text in the field.

### 2.3 Tone marks, diacritics and normalisation

The mark policies are defined in §3.2. All 28 languages compare under NFC. ja, zh and ar compare
under NFKC.

| Lang | Shown | Grading policy | Folded silently | Accepted with a note | Never folded |
|---|---|---|---|---|---|
| pl | always | graded | case | answer typed with no marks at all, in chat tasks | ą/a, ł/l, ż/ź/z… in formal tasks; any wrong mark |
| cs | always | graded | case | no-mark answer in chat; Common Czech forms (word table) | ě/e, ů/ú, i/y, length in formal tasks |
| sk | always | graded | case | no-mark answer in chat | ä, ô, ľ, length (*byt*/*byť*) in formal tasks |
| hr | always | graded | case; the digraph letters ǅ ǈ ǋ as two letters | č for ć, dž for đ (hr brief) | other marks; the old ASCII *dj* goes in a word table, not a character fold (*gdje* is standard) |
| tr | always | graded, **tr casing** | case (Turkish) | no-mark answer in chat | ı/i, İ/I, ç ğ ö ş ü against c g o s u |
| vi | always | graded, **tone placement canonical** | case; old vs new placement (*hòa*/*hoà*) | no-mark answer in chat (stands for the restorer when the expected answer is known) | any tone mark, any vowel mark (a/ă/â), đ/d |
| el | always | graded | case; σ/ς; U+037E to `;` (NFC) | missing accents in chat (F§7.2) | i-spellings, ο/ω, accents in formal tasks |
| ht | always | graded (lenient at A1) | case | missing grave at A1 (curriculum judgement call 6); no-mark answer in chat | è/e, ò/o from A2 in formal tasks |
| ha | hooks always in Okiri text | chat-lenient | ƴ = 'y = ʼy | hooked ↔ plain letters in chat | hooks in formal tasks |
| tw | ɛ ɔ always | chat-lenient | look-alikes (Greek ε, ↄ, ᴐ, ɜ, ℇ, Ↄ); "3" for ɛ inside a word in chat | e/o for ɛ/ɔ in chat | ɛ/ɔ in formal tasks |
| kea | ALUPEC, accents as written | lenient | case | any accent difference | letters (ALUPEC vs Portuguese-style is a word table) |
| ln | no tone marks in running text | silent | ɛ→e, ɔ→o, tone marks, look-alikes | — | letters |
| id, ms, tl, ceb, sw, zu, so, jam, pcm | no marks | silent | any stray accent (id ê = e) | spelling variants via word tables (Taglish, *jud*, dh/r in so, everyday ↔ JLU, BBC ↔ SNO) | letters |
| ru | stress as an aid | script | stress marks; ё→е | Latin homoglyphs (F§7.2, not in §5 code) | ь/ъ, и/й, е/э, ш/щ |
| ko, ja, zh, hi | per F§7.2 | script | NFKC widths (ja, zh); ZWJ/ZWNJ (hi) | F§7.2 | F§7.2 |
| ar | harakat by level | script | harakat, tatweel, bidi marks, digits, ، ؛ | alef forms, ى/ي, ة/ه, Persian ی ک ھ | harakat in a harakat item (F§7.2) |
| am | fidel | script | gemination and length marks U+135D–U+135F, Ethiopic punctuation | homophone rows ሀ/ሐ/ኀ, ሰ/ሠ, አ/ዐ, ጸ/ፀ (am brief §E.3; not in §5 code) | consonant rows (ተ/ጠ), orders |

---

## 3. Cross-cutting design

### 3.1 One `ScriptProfile` for every language

F§1 proposes `ScriptProfile` for the seven non-Latin languages and `.latin` for the rest.
Codex's `TargetLanguageProfile` (script-language-runtime, `TargetLanguageAdmission.swift`)
already carries `textLanguageTag`, `rightToLeft` and `analyzerID`.

**The proposal *(judgement)*: one profile for all 44 languages.** It is F§1's fields plus the
ones below, carried inside `TargetLanguageProfile` (or a `script` member of it). A second,
competing type is not added. Latin languages then stop sharing one implicit French policy.

| Field | Type | Example | Why |
|---|---|---|---|
| `scriptClass` | enum (F§1) + `latinMarked`, `latinPlain` | vi `latinMarked`, sw `latinPlain` | Picks the card set and the normaliser family |
| `isRightToLeft` | Bool (F) | ar `true` | §3.4 |
| `usesSpaces` | Bool (F) | ja `false` | Tap targets |
| `wordBoundary` | `spaces`, `syllableSpaces`, `segmenter`, `spacesWithClitics` | vi `syllableSpaces`, ar `spacesWithClitics` | F's Bool cannot say "spaces exist but are not word boundaries" |
| `hasCase` | Bool (F) | am `false` | |
| `casingLocale` | BCP 47 | tr `tr`, el `el` | Every lower/upper call on target text |
| `textLanguageTag` | BCP 47 (F) | zh `zh-Hans`, tw `ak` | §3.5 |
| `markPolicy` | `graded`, `chatLenient`, `lenient`, `silent`, `script` | ha `chatLenient` | §3.2 |
| `lenientMarksAtA1` | Bool | ht `true` | ht judgement call 6 |
| `normalForm` | `nfc`, `nfkc` | zh `nfkc` | |
| `toneMarks` | String (combining marks) | vi the 5 tones | Placement-independent comparison |
| `lookalikes`, `silentFolds`, `noteSwaps`, `baseLetters`, `dropCharacters` | tables (data files) | tw Greek ε→ɛ | §3.2 |
| `keyRow` | [String] | ha `ɓ ɗ ƙ ƴ '` | §3.6 |
| `systemKeyboards` | [String] (UITextInputMode language ids) | vi `vi` | Detect "keyboard missing" |
| `aids` | [AidKind] (F) + `pronunciationLayer` (jam JLU, pcm SNO), `soundLine` (ha), `gemination` (am) | | §2.2 |
| `romanisationStandard` | String | ko `RR-2000`, zh `hanyu-pinyin`, am `okiri-am-1` | Shown in settings and Sources |
| `lineBreak` | `standard`, `keepAll` (ko), `kinsoku` (ja, zh) | | §3.8 |
| `normaliserId`, `tracingDataset`, `gateConceptId` | (F) | | |

The backend mirror is `ScriptTextPolicy` in `_shared/script_text.ts` (§5). It holds the grading
subset of these fields for the 28 languages B, with the same names where they overlap.

### 3.2 Grading normalisation

**The pipeline is F§7.1, with one change for the Latin languages.** The step "a match that differs
only in diacritics is `.closeAccents` and counts as correct" (`AnswerGrader.swift:68-74`)
becomes policy-driven.

| Policy | Formal task | Chat task | Languages |
|---|---|---|---|
| `graded` | Exact after silent folds. A missing or wrong mark is **wrong**, linked to the spelling or tone concept | An answer typed with **no** marks at all is accepted with a note ("type the marks"). A wrong mark is still wrong | pl cs sk hr tr vi el ht(≥A2) |
| `chatLenient` | Exact; a mark difference is wrong | Any mark difference is accepted with a note | ha tw |
| `lenient` | Any mark difference is accepted with a note | same | kea, ht at A1 |
| `silent` | Marks are not compared | same | id ms tl ceb sw zu so jam pcm ln |
| `script` | The per-script normaliser of F§7; listed note swaps | same | ru ko ja zh hi ar am |

`compareSpelling` in §5 implements this table. Its verdicts map onto the Swift grader like this:

| Verdict | `AnswerVerdict` | Counts as correct? |
|---|---|---|
| `exact` | `.correct` | yes |
| `acceptedWithNote` | `.closeAccents` (marks) or `.closeEnough` (variant) | yes, graded `.hard` |
| `wrongMarks` | `.incorrect` | no; the feedback shows the expected form and names the mark |
| `different` | `.incorrect` | no |

`graded` deliberately treats "no marks at all" differently from "a wrong mark". A learner on a
keyboard without the letters types none. A learner who types *má* for *mà* has written another
word.

**Never folded anywhere:** a different base letter; ı/i in Turkish; đ/d in Vietnamese; ł/l in
Polish formal tasks; a hooked letter in a Hausa formal task; a consonant row in Amharic; ड़/ड in
Hindi (F§7.2 nuqta pitfall).

**Word-level variant tables** are data, reviewed per language, and outside the character code:
- hr *dj*/*đ*;
- vi *kĩ*/*kỹ*;
- cs Common Czech;
- tl and ceb chat spellings;
- so *dh*/*r* (*yidhi*/*yiri*);
- jam everyday ↔ JLU;
- pcm BBC ↔ SNO;
- kea ALUPEC ↔ Portuguese style;
- sw Kenyan forms;
- ha word division (*koda yake*).

**Mark restoration in context** is needed for free chat with Kiri and for ASR captions that drop
marks: MMS `pcm`/`jam` output, DW Hausa without hooks, Twi sites without ɛ/ɔ. This is a model or
n-gram job, never a one-to-one fold, and no restorer is chosen yet (G11). Grading against a
known expected answer does not need it.

### 3.3 Swift mirror (proposal, not built)

1. Codex's `GraderLanguageRules.ScriptComparison` (`.legacy`, `.hangul`, `.cyrillic`) gains a
   `.policy(ScriptTextPolicy)` case, or the rules carry the policy beside it. French keeps
   `.legacy`, so its tests pass byte for byte.
2. A pure Swift `ScriptTextPolicy` plus `comparisonKey`, `looseKey` and `compareSpelling`, ported
   line for line from `script_text.ts`. Swift specifics:
   - `lowercased(with: Locale(identifier: "tr"))`;
   - `precomposedStringWithCanonicalMapping` and `decomposedStringWithCanonicalMapping`;
   - the same tables, loaded from one JSON data file that both sides read *(judgement)*.
3. `AnswerGrader.grade` calls it when the gap's language has a policy. `.closeAccents` is
   returned only for `acceptedWithNote`.
4. Tests: the `ROWS` table in `tests/script_text_test.ts` is copied into an
   `AnswerGraderTests` fixture. Both suites must agree (F test F28 style).

### 3.4 Right to left (Arabic only among the languages B)

F§8 is complete for content direction, isolates, highlighting, no tracking, size and input.
Additions from the code read here:
- **Interpolated target text in English copy must be isolated.** Examples:
  - "Almost — check the accents: \(expected)" (`LessonQuestion.swift:165`);
  - "Close enough — exactly: …";
  - the "Also accepted" line;
  - news and lesson prompts.

  Every such string wraps the target text in FSI…PDI (U+2068, U+2069) through one helper
  (`BidiText.isolate`, F§8 rule 2). Without it, an Arabic answer followed by English
  punctuation is reordered.
- **Digits.** Egyptian text uses both Arabic-Indic and Western digits. The grader folds them
  (§2.3). Display keeps the source's digits, and Okiri's own Arabic text uses Western digits
  *(judgement; owner may prefer Arabic-Indic for MSA)*.
- **UI mirroring versus content direction.** The interface stays left to right (all launch native
  languages are LTR). Only content blocks flip. Chevrons, progress bars and swipe directions do
  not flip (F§8 rule 4).
- **The magazine reader's drop cap** (`ArticleLayout.swift:474-477`) splits off the first
  Character and upper-cases it. In Arabic this breaks joining and sits on the wrong side.
  Drop caps are off for every profile with `isRightToLeft`, `!hasCase` or `!usesSpaces` (G9).

### 3.5 Fonts, glyph coverage and Han unification

- **Language tags.** Every target-language string is drawn through one helper that sets the
  language identifier (`AttributedString.languageIdentifier`, or `.environment(\.locale)` for
  plain `Text`) [I: the exact SwiftUI API to confirm on device]. This is required for ja and zh,
  where Han unification picks glyph shapes from the language (F§9). It also helps the system
  choose the Vietnamese-capable and Ethiopic faces. **Today no code sets any tag** (G5).
- **Latin extended letters.** The UI uses the system font, so SF covers the UI [I]. The magazine
  reader's body is serif (`Magazine.swift`, "Body text (serif)"), so the system serif is used.
  Whether it covers these letters is unverified [I]:
  - ɓ ɗ ƙ ƴ (ha), ɛ ɔ (tw, ln), ŋ;
  - the Vietnamese stacked vowels.

  A missing glyph falls back to another face in the middle of a word. A device snapshot of one
  pangram per language in each face used is needed (G13).
- **Stacked Vietnamese marks** (ấ ầ ẩ ẫ ậ, ế…) need extra line height in captions. They are
  clipped in all-caps rows, so target-language text gets no all-caps styling (F§9 already bans
  it for Arabic).
- **Casing in UI styling.** The reader upper-cases the masthead, kicker and credit
  (`ArticleMagazineViews.swift:234, 241, 275, 660`) with `.uppercased()`, which ignores the
  locale.
  - A Turkish outlet name loses its dotted İ.
  - Greek keeps its accents in capitals, which is wrong; `el` upper-casing drops them [M].

  Target-language strings use `upperFor(profile.casingLocale)` (§5) or are not upper-cased.
- **Ethiopic.** Kefa is an iOS system font [V S2]. Labialised and extended letters (ቋ ኳ ጓ) are
  checked in the snapshot. Line breaks fall at spaces only, and ። stays with the word before it
  (am brief §E.5).
- **Bundled fonts.** Only Noto Naskh Arabic, for harakat (F§9). No bundling is needed for the
  other languages B *(judgement)*.

### 3.6 IME, keyboards and fallback answer formats

- **System keyboards** (§2.2, [V S1]). Autocorrection is available for pl, cs, sk, hr, tr, vi
  (Telex), id, ms, Filipino, el, ru, hi, ar, ja, ko and zh (Pinyin) [V S1]. Answer fields already
  disable autocorrection (`LessonQuestionViews.swift:213`, `FeedPracticeCards.swift:387`). That
  is right: autocorrect would restore marks for the learner.
- **Detecting a missing keyboard.** Nothing reads `UITextInputMode.activeInputModes` today (G10).
  The profile's `systemKeyboards` list is compared with the active modes. When the keyboard is
  missing:
  - the field shows the key row and a one-tap guide (Settings → General → Keyboard → Add New
    Keyboard);
  - for vi the guide points to Telex, and there is no key row.
- **Key rows** (§2.2): pl, cs, sk, hr, tr, ht, tw, ha, plus F's rows for ru, el, ja, ko, hi, ar
  and the fidel builder for am. Codex has `supplementalKeys` for fr, ko and ru only
  (script-language-runtime `GraderLanguageRules.swift`). The rows become profile data.
- **Marked text.** No grade while an IME composition is open (F§6.3). Codex has a test for this
  on its branch; it is not on main.
- **Tiles** (F§6.1) for the languages B beyond F:
  - am: fidel row + order, affix tiles;
  - tr: stem + ending;
  - sw, zu: noun-class prefix and concord tiles;
  - tl, ceb: affix and infix tiles;
  - vi: tone picker on a syllable, the vi analogue of F's zh tone picker *(judgement)*;
  - ha: tone and length picker on word cards only, never scored at launch (ha brief).

### 3.7 Segmentation for tap-to-learn

| Kind | Languages | Device today | Target |
|---|---|---|---|
| Spaces are words | pl cs sk hr ru el id ms tl ceb sw ln ht jam pcm so tw kea ha hi | Split at U+0020 (`MediaSupport.swift:240-242`) or at any whitespace (`KeyVocabulary.swift:158`) | Fine for tap targets; lemmas come from the server lexicon |
| Spaces are syllables | **vi** | Each syllable is a tap target | Server segments (vi segmenter); offline, multi-syllable lookup by longest match against the learner's deck *(judgement)* |
| No spaces | **ja zh** | The whole line is one target | Server segments (F§5); offline `NLTokenizer` (F§5.4) |
| Clitics joined | **ar** (و ب ال), **am**, **zu** (concords), ko (particles), tr (endings) | Whole word | Segments with morphemes (F§5.1 `Segment.morphemes`) |

Codex's reviewed-cue path (script-language-runtime) supplies exact UTF-16 segments for **reviewed
cues only**. Its own doc says "injected captions without segmentation currently yield no
captions". A generic fallback for the no-space scripts is still needed (G4).

**Server side.** The neutral plug-in (`lang/neutral.ts` → `difficulty.tokens`) is what every
language other than French uses today. It drops trailing combining marks [M]: `हिंदी` → `हिंद`,
`مَكْتَبَةٌ` loses its tanween. `text_utils.tokenize` splits at every combining mark [M] and at the
Turkish dot (`İstanbul` → `i`, `stanbul`). `script_text.wordTokens` keeps marks (§5). The neutral
tokeniser should switch to it under a new `tokenizerId` (`neutral-marks-v2`), so that cached
lexical profiles are recomputed (F test D3).

### 3.8 Line breaking and layout

- **Korean:** break between eojeol, never inside one (keep-all). In UIKit this is
  `lineBreakStrategy = .hangulWordPriority` [I].
- **Japanese and Chinese:** kinsoku rules via Core Text. Segmented words are kept together where
  possible. About 16 characters per caption line (F§9).
- **Captions as `FlowLayout` of tokens.** `WatchPlayerView` `FlowWords` lays out each token as an
  unbreakable box. That works only when tokens are words: an unsegmented ja/zh line is one box
  wider than the screen (G4).
- **Amharic:** break at spaces; ። attaches to the previous word. **Arabic:** no hyphenation and
  no justification stretching with tatweel.
- **Turkish and Greek titles:** language-aware casing (§3.5).
- **Vietnamese:** extra line height for stacked marks. Never split a syllable. Spaces are real
  break points.

---

## 4. Gap list

Severity is for the launch of the language(s) named. A **blocker** means wrong grading,
unreadable text or no way to type or tap. Efforts are agent-days [I]. Owner sessions are from
`docs/plan-24h.md` Revision 1 (3 = s05 script line, 4 = backend, 5 = engine, 6 = lessons,
8 = languages B) or "wave 6" (F§11) after the push.

| # | Lang(s) | What is missing today (evidence) | Sev. | Effort | Owner |
|---|---|---|---|---|---|
| **G1** | vi (blocker); tr pl cs sk hr el ht ha tw (major) | **Diacritic-only differences grade as correct.** `AnswerGrader.grade` step 2 returns `.closeAccents` (`AnswerGrader.swift:68-74`, fold at `:518-522`), and `AnswerVerdict.countsAsCorrect` is true for it (`LessonQuestion.swift:153-156`). *má* for *mà* scores as correct with `.hard`. Codex's `ScriptComparison` covers only Hangul and Cyrillic. Fix: the §3.2 policy in Swift (§3.3), mirroring `script_text.ts` | blocker | 1.5 | 3 (after R4 lands; GraderLanguageRules and AnswerGrader are edited by the s05 line) |
| **G2** | tr (major); el (minor) | **Locale-blind casing.** `AnswerGrader.normalize` uses `.lowercased()` (`AnswerGrader.swift:514`; also `AppStore.captureKey` `AppStore.swift:1905`, `KeyVocabulary.swift:202`, drop cap `ArticleLayout.swift:476`, reader capitals `ArticleMagazineViews.swift:234/241/275/660`). On the backend: `lexicon.normaliseForm` `toLowerCase()` (`lexicon.ts:102`), `text_utils.tokenize` (`text_utils.ts:38`; `İstanbul` → `["i","stanbul"]` [M]), `search_normalize.ts:38` lower-cases every language with the `fr` locale. A correct *İstanbul* grades as a near miss, and Turkish lemmas with İ never match | major | 1 | 3 (device), 4 (backend) |
| **G3** | hi (blocker for counts); ar (major) | **Backend tokenisers break at combining marks** [M]. `difficulty.tokens` (`difficulty.ts:42-47`), used by the neutral plug-in for every non-French language, cuts trailing matras (`हिंदी` → `हिंद`). `text_utils.tokenize` (`text_utils.ts:37-39`, used by `rewrite_checks.ts` and `news_tagging.ts`) splits `हिंदी` into `ह`,`द` and vowelled Arabic letter by letter. Fix: `script_text.wordTokens` and a new neutral `tokenizerId` | blocker | 0.5 | 4 |
| **G4** | ja zh (blocker); vi ar am zu (major) | **Tap targets come from spaces.** `TranscriptCapture.tokens` splits on U+0020 (`MediaSupport.swift:240-242`); `KeyVocabulary.readerTokens` splits on whitespace (`KeyVocabulary.swift:158`); `LessonScheduler.tokens` likewise (`LessonScheduler.swift:770-774`). Codex segments only reviewed cues. Needed: server segments (F§5) for all; the `NLTokenizer` fallback for ja and zh; a vi syllable-to-word segmenter | blocker | 2 device + server per F§5 | 3 + wave 6c; vi: 8 → wave |
| **G5** | ja zh (blocker); all (minor) | **No text language tag anywhere** (`rg languageIdentifier\|Locale(identifier:` finds only date formatters in `ProfileView.swift:890,898`). Japanese text on a Chinese-language device draws Chinese glyphs (F§9). Needs one tagging helper and the H1 lint | blocker | 1–2 | 3 / wave 6c |
| **G6** | ko ru | **Codex script-teaching caps every ko/ru learner at A1.** `AppStore.scriptTeachingMilestoneMet` is false when the never-set hook is nil (audit `codex-learning-0912.md` §script-teaching). Must default to "no gate" or be wired at integration | blocker on merge | 0.25 | 3 (R4) |
| **G7** | ar | **No right-to-left support at all** (`rg layoutDirection\|rightToLeft\|writingDirection` in `ios/` finds nothing). Needs F§8 plus §3.4: isolates in interpolated copy (`LessonQuestion.swift:165`), drop cap off, digits | blocker | 5–8 | wave 6d |
| **G8** | ja zh (blocker); ru ko hi ar am jam pcm ha (major) | **No reading-aid rendering or generation.** No ruby (`CTRubyAnnotation`) or interlinear layer; no `lang-nlp` `/annotate`. Codex `ScriptReadingAid` holds one reviewed reading per cue and concept, without ruby layout. Beyond F: am romanisation + gemination (CC BY 4.0 lexicons), the jam JLU and pcm SNO toggle layers (converters), and the ha sound line from verified sources | blocker | F§11 estimates; am +4, jam/pcm converters +2 each | wave 6; am/jam/pcm: 8 then wave |
| **G9** | ar (major); hi ja zh am (minor); tr el (minor) | **Reader styling assumes cased LTR Latin.** The drop cap splits and upper-cases the first Character (`ArticleLayout.swift:474-477`). Tracked upper-case kicker and masthead (`ArticleMagazineViews.swift:234-275`). Fix: profile-driven (`hasCase`, `isRightToLeft`, `usesSpaces`) | major | 0.5 | 3 |
| **G10** | ha tw tr pl cs sk hr ht el (major); others (minor) | **No keyboard detection and no key rows** beyond French (on main) and ko/ru (Codex `supplementalKeys`). Nothing reads `UITextInputMode`. Without the iOS Hausa or Akan keyboard, a learner cannot type ɓ or ɛ, and formal tasks fail them. Needed: profile `keyRow`, `systemKeyboards`, the add-keyboard guide, the vi Telex guide | major | 2 | 3 |
| **G11** | vi tr pl cs sk ha tw | **No context mark restorer** for chat with Kiri or for unmarked ASR and caption text (MMS outputs, DW Hausa, Twi sites). None is chosen and none is licence-checked (vi, tr, ha briefs) | major | 3–5 per family | 6 / backend |
| **G12** | vi (major); tr pl cs (minor) | **Accent-insensitive matching merges distinct words** in search and example extraction: `search_normalize.foldDiacritics` builds the search **cache key** (`search_normalize.ts:46-48`), so *ma*/*má*/*mà* share cached results; on the device, `SentenceExtractor.fold` (`SentenceExtractor.swift:147-149`), `LookAlikeWords.swift:25`, `SmartSearchModels.swift:187`. Fold by profile: never for vi tones; tr ı stays distinct | major | 0.5–1 | 4 + 3 |
| **G13** | ha tw ln vi (major); all Latin B (minor) | **Glyph coverage unverified** for ɓ ɗ ƙ ƴ ɛ ɔ ŋ and stacked Vietnamese in the reader's serif and in captions. Kefa, Kohinoor Devanagari, Geeza Pro, Hiragino Sans and Apple SD Gothic Neo are system fonts [V S2]; PingFang SC is listed as downloadable [V S2] (rely on the cascade + `zh-Hans` tag). Needs a device snapshot set (F H-series + one pangram per language) | major | 1 | 9 or device QA |
| **G14** | all 28 | **No script profile in config.** `TargetLanguageConfig` (`TargetLanguageConfig.swift:109-160`) has no script fields; `LanguageCapability` has no `script` (`:32-52`). Codex's `TargetLanguageProfile` has `textLanguageTag`, `rightToLeft` and `analyzerID` only. Add the §3.1 fields as data | major (prerequisite) | 1 | 3 |
| **G15** | vi | **Tone placement and i/y variants.** NFC does not unify *hòa*/*hoà*, which are different code point sequences [M], and the device grader would call one of them a slip. Placement is solved in `script_text.ts` (§5) but not in Swift. The *kĩ*/*kỹ* table is not written | major | 0.5 + table | 3 + 8 |
| **G16** | am | **Amharic is not in F's build order** (F covers 7 scripts). Needs a data pack: the 326-syllable romanisation table; the gemination lexicons (CC BY 4.0) [V-doc am §E.2]; HornMorpho as GPL-3.0 server-only (lawyer, as for CAMeL); authored fidel medians; the homophone folds of am §E.3; Kefa checks | major | about 12–15 (am brief §8) | wave 6 (add as 6e) |
| **G17** | ru el ko hi ja zh ar | **Per-script normalisers** (F§7): only ko and ru partly exist (Codex, dormant). Missing: hi nuqta, ar alef and Egyptian tables (§5 gives the character part), ja kana/kanji, zh OpenCC, el Greeklish, ru homoglyphs | blocker per language | F§11 | wave 6 |
| **G18** | ko | **Korean line breaking** (keep-all) not set; captions are token boxes | minor | 0.25 | 3 |
| **G19** | vi ar ha tw | **Ingest normalisation.** The lexicon (`lexicon.ts:102`), TTS keys (`VoiceRouting.swift:239`) and grader normalise NFC, but this pass did not confirm that caption and article ingest NFCs text before hashing and segmentation (1.35% of Vietnamese subtitle tokens are not NFC [V-doc vi]). Twi look-alikes (Greek ε, ↄ) must be mapped at ingest, not only at grading | minor | 0.5 | 4 |
| **G20** | zh ja ko hi ar ru el am | **Wiring `script_text.ts`.** The new module is dormant: nothing imports it. Wiring it to the neutral tokeniser (G3), search (G12) and a server-side check of typed answers is small; the Swift port is G1 | minor | 0.5 | 4 |

**Top ten by launch impact:** G1, G3, G4, G5, G6, G7, G8, G2, G10, G14.

---

## 5. Code added in this session

- **`backend/supabase/functions/_shared/script_text.ts`** (new, pure, nothing imports it yet):
  - **`SCRIPT_TEXT_POLICIES`:** a policy for each of the 28 languages. Fields: script, text tag,
    direction, spaces, casing locale, mark policy, NFKC, drop list, look-alikes, silent folds,
    note swaps, special-letter bases, `toneMarks`, the A1 leniency and the chat digit letters.
  - **Functions:** `normalizeText`, `lowerFor`, `upperFor`, `comparisonKey`, `looseKey`,
    `compareSpelling(code, expected, typed, task, level)`, `wordTokens` (keeps combining marks)
    and `needsSegmenter`.
  - **Encoding:** all non-ASCII characters in code are `\u` escapes, because several are
    invisible.
- **`backend/supabase/functions/tests/script_text_test.ts`** (new): 7 tests, 61 table rows across
  every policy kind. It covers:
  - vi NFC, mixed forms, tone placement and wrong tones;
  - tr casing; pl, cs and sk marks; hr swaps and digraph letters;
  - ha hooks and 'y; tw look-alikes and "3"; ln, kea and ht at A1 and A2;
  - el, ru, ar, ja, zh and am basics;
  - token preservation of matras, harakat and the Turkish dot;
  - idempotence.
- **Run:** `node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests`
  gave **659 passed, 0 failed** (the whole backend suite, including the 7 new tests), on
  9 December 2026.
  - Deno is not installed here, so `deno check` was not run. The file uses only standard
    TypeScript and is picked up by `deno task test` and by the `tests/*.ts` glob of `deno task
    check`.
  - No hot file was edited (`deno.json`, `config.toml` and `engine-files.txt` are untouched).
- **No Swift code was added.**
  - A new Swift file is compiled by the Linux harness only if it is listed in
    `ios/tools/linuxbuild/engine-files.txt`, which is a hot file. A test referencing an unlisted
    type would break the harness build.
  - The Docker daemon the harness needs is not running here.
  - The Swift side also collides with the s05 line's edits to `GraderLanguageRules.swift` and
    `AnswerGrader.swift`.

  The Swift port is therefore a proposal (§3.3, G1).

**Known simplifications in the module:**
- hr *dž* for *đ* is accepted with a note as the hr brief says, which also accepts *džak*
  ("sack") for *đak* ("pupil"). A word table would be stricter; this is for the hr reviewer.
- Hausa plain *y* for *'y* is not folded.
- Somali doubled vowels are not folded, because long vowels are contrastive. The so brief's
  "fold doubled vowels" is for WER only.
- Amharic homophone rows and Latin→Cyrillic homoglyphs are left to the per-script normalisers.

---

## 6. Decisions

**Taken here *(judgement)*, for the record:**
1. One profile type for all languages, extending Codex's `TargetLanguageProfile`, not a second
   type (§3.1).
2. The `graded` policy accepts a fully unmarked answer in chat tasks with a note, but never a wrong
   mark (§3.2).
3. Vietnamese gets no in-app key row; it relies on the system Telex keyboard plus a guide.
4. Zhuyin is not offered at launch; pinyin only.
5. A system transliteration keyboard's native output earns script credit (§2.2).
6. Okiri's own Arabic text uses Western digits.

**For the owner:**
1. **Vietnamese tone-mark display style** (old *hòa* or new *hoà*), with native reviewers (vi
   brief §1). Grading accepts both either way.
2. **Arabic digits** in Okiri's own MSA and Egyptian text: Western or Arabic-Indic.
3. **Hausa:** whether formal tasks require hooks at A1 (the policy says yes, chat folds them), and
   whether the sound line's tone marks may be scored after launch.
4. **Croatian** *dž*/*đ* leniency (see §5).
5. **Amharic as wave 6e**, with the HornMorpho GPL-3.0 server-only legal check alongside CAMeL's.

---

## 7. Sources

- **S1.** Apple, "iOS and iPadOS — Feature Availability", sections "QuickType Keyboard: Language
  Support", "Autocorrection", "Predictive Typing" and "Multilingual Typing":
  https://www.apple.com/ios/feature-availability/ (fetched 9 December 2026).
- **S2.** Apple Developer, "System fonts" (per-font OS availability: "system font iOS" or
  "downloadable iOS"): https://developer.apple.com/fonts/system-fonts/ (fetched 9 December 2026).
  The entries used:
  - Kefa, Kohinoor Devanagari, Devanagari Sangam MN, Geeza Pro, Hiragino Sans, Apple SD Gothic
    Neo and Noto Nastaliq Urdu: system;
  - PingFang SC/TC/HK and Mukta: downloadable.
- **[M] measurements.**
  - Python 3 `unicodedata`: the decompositions of ế (U+1EBF), the hooked letters, ɛ ɔ đ ł ı ŋ (no
    decomposition), and İ.lower() = U+0069 U+0307.
  - Node 22: `text_utils.tokenize` and `difficulty.tokens` on Hindi, Arabic, Turkish and Chinese
    samples; `toLocaleLowerCase("tr")`; `toLocaleUpperCase("el")`.
- **Okiri docs [V-doc].**
  - `docs/non-latin-foundation.md` (F);
  - `docs/languages/{am,vi,tr,ha,tw,pl,cs,sk,hr,id,ms,so,jam,kea,pcm,zu}.md`, §1 and §2.3/§E;
  - `docs/curriculum/{ht,ln,sw,tl,ceb}.md`, orthography and grading notes;
  - `docs/plan-24h.md` Revision 1;
  - audits `docs/audit-2026-12-09/codex-learning-0912.md` and `merge-map.md` (branches
    `claude/audit-codex-learning-0912`, `claude/audit-merge-map`).
- **Code read.**
  - main: `ios/Okiri/Services/{AnswerGrader,GraderLanguageRules,KeyVocabulary,MediaSupport,LessonScheduler,SentenceExtractor,LookAlikeWords,VoiceRouting}.swift`,
    `ios/Okiri/Models/{TargetLanguageConfig,LessonQuestion,ArticleLayout}.swift`,
    `ios/Okiri/Views/ArticleMagazineViews.swift`, `ios/Okiri/Theme/Magazine.swift`;
    `backend/supabase/functions/_shared/{text_utils,difficulty,lexicon,search_normalize}.ts`,
    `_shared/lang/*.ts`.
  - Codex branches `origin/codex/okiri-20261209/script-teaching` (216b409) and
    `script-language-runtime` (12abfc5): `GraderLanguageRules.swift`, `AnswerGrader.swift`,
    `TargetLanguageAdmission.swift`, `ScriptReadingAid.swift`, `ScriptTeachingModels.swift`,
    `LanguagePlumbingLayoutTests.swift`, `docs/target-script-admission.md`, `_shared/lang/plugin.ts`.
