# Greek (el): grammar and usage notes

```gate
language: el
concepts: 241
written_by: session 8 author agent (languages B) and resolver, 2026-12-09; migrated to docs/languages/STANDARD.md §2.2 by the session 8 migration agent, 2026-12-09
```

**Status:** one entry per concept of `docs/curriculum/el.md`, in map order, grouped by level, in
the format of `docs/languages/STANDARD.md` §2.2. AI only: no native speaker has reviewed this
file and none is promised; two independent AI reviewers checked it (`reviews/el.md`).

**Migration (9 December 2026).** This file was written in the interim format
(`notes/README.md`) and reviewed in it. The migration kept every teaching block and moved the rest:
the completeness table (old §1) is now the map's `## Completeness checklist`; the pronunciation,
stress and phoneme notes (old §3) are `phonology/el.md`; the frequency vocabulary plan (old §4) is
`frequency/el.md`. The block fields were renamed to the standard's five fields as follows:
- grammar: Form → **Form**, Meaning and use → **Use**, Typical errors → **Pitfalls**, Teach and
  test → **Teach and prove**;
- vocabulary: Scope plus Size and band → **Form**; the map row's description → **Use**; Each
  entry carries → **Pitfalls** (the data whose absence causes the error);
- pronunciation: Contrast → **Form**; the map row → **Use**; Hard for → **Pitfalls**; Teach and
  test, Scoring and Minimal-pair families → **Teach and prove** (the full pronunciation entries,
  with Target, Common errors, Minimal pairs and Scoring, are in `phonology/el.md`);
- phrasing and register: Frame by label → **Form**; Situation plus Register boundary → **Use**;
  a generic pitfall line built from the register boundary → **Pitfalls** (new wording, [I]);
- every entry: **Sources** = the map row's source with its evidence tags, plus the review record.

The generic **Pitfalls** lines for the 72 phrasing and register entries and the 46 vocabulary
entries are new in the migration and were not seen by the reviewers (`reviews/el.md`, M3).

**Variety taught** (from the map): Standard Modern Greek as spoken and written in Greece today,
Athenian standard pronunciation, **monotonic** spelling. Everyday spoken forms recognised from A1;
learned (news, official) forms for reading at B2 and writing at C1; regional and Cypriot speech
recognised, never marked wrong; polytonic spelling and Katharevousa recognition only at C2.

**Evidence tags.** [V] opened on the date given (URL in Sources); [V computed] computed from a
named file; [V-doc] from another Okiri document (named); [I] the writer's knowledge, unchecked.
*(judgement)* marks a placement or policy choice. **Every Greek form in this file is a label
(morpheme, ending, particle, function word or single citation form) and is [I] unless tagged
otherwise.** There are no example sentences, by rule (STANDARD ground rules). Descriptions of
Greek grammar follow the Holton–Mackridge–Philippaki-Warburton grammar (HMP) and the
Triantafyllidis grammar (TRI) as the writers know them [I]; no reference grammar was opened.

**What was verified (9 December 2026):** the map passes `validate.py` after the migration (241
concepts, 221 counted for level-up) [V computed]; the CGL A1 specification page lists situations,
vocabulary, phonetics and sociolinguistic content, including giving one's age, and no grammar
inventory [V: https://www.greek-language.gr/certification/node/97.html]; the frequency sources are
in `frequency/el.md`.

## Mastery profiles

Every entry's **Teach and prove** field ends with "Mastery: profile X". The profile says what counts as mastery evidence on
each path. All profiles sit on the shared rule (`MasteryRule.swift`): the engine's estimate at the
earn line (about 85%), correct answers on **at least two different days**, only graded answers
count (watching never does). Item kinds map to evidence as the engine maps them
(`Tuning.swift`): multiple choice, true/false, match and probe give recognition; arrange gives
recall; a typed fill-in or translation gives recall and a productive use; speaking items give no
proof today [V-doc]. A threshold written in an entry ("mastery = …") is the lesson threshold for
that concept and replaces the profile's default count, not its item kinds.

| Profile | Applies to | Lesson evidence | Feed evidence |
|---|---|---|---|
| **G** grammar | grammar concepts not flagged recognition only (86) | ≥ 10 graded items: choose-the-form and match (recognition), arrange or fill-in (recall), and at least one typed fill-in or translation, or a correct use in a Talk/Text scene (productive use); estimate at the earn line, two days | Quick-check taps record recognition; a typed quick check records recall and productive use; tap-to-learn alone records nothing |
| **S** script | the 12 productive A1 `script-` grammar concepts | Hear-and-pick the letter or pair (recognition); hear and type the letter, or type a known word (recall and productive use); ≥ 85% over 12 items, two days. Tracing is practice, not evidence. These concepts form the el reading gate (`non-latin-foundation.md` §2.4) | Letter cards with a hear-and-pick tap record recognition; a type-the-letter quick check records recall |
| **V** vocabulary | vocabulary concepts (46, plus `confusable-verbs` added in the migration: 47) | ≥ 12 graded items spread over the concept's list: pick the meaning or picture (recognition), type or arrange the word with its article and accent where the block asks (recall); two days | Tap-to-learn quiz cards (recognition) and type-the-word quick checks (recall). Lemmas of the level's frequency band outside the topic concepts are proved through the vocabulary model (`frequency/el.md`, "Lessons and feed") |
| **P** pronunciation | pronunciation concepts (20); excluded from level-up (D8) | Which-did-you-hear minimal pairs and question/statement judgements (recognition); dictation or choose-the-spelling from audio (recall). Speaking is feedback only until a phoneme or prosody scorer exists (`phonology/el.md`, "Speech technology notes") | Hear-and-pick cards (recognition) |
| **F** phrasing and register, A1–B1 | phrasing and register concepts at A1–B1 not flagged recognition only (32) | Pick the right frame for the situation or the right reaction in a clip (recognition); complete or arrange the frame, or a typed reply in a chat scene (recall); register fit judged in scenes; two days | Pick-the-reaction and pick-the-frame taps (recognition); a quick typed reply card (recall) |
| **O** open production, B2–C2 | phrasing and register concepts at B2–C2 not flagged recognition only (36) | Frames proved as in F. The open task named in the block (essay, discussion, mediation, persuasion, post) is **lesson-only** and AI-graded on four criteria, each 0–4: task achievement; coherence and connectors; range and accuracy of the concept's frames; register fit. Pass = total ≥ 11 of 16 with no criterion below 2, on two tasks on different days | Recognition only (spot the frame, judge the register). The feed is not expected to prove production at B2+ |
| **R** recognition only | the 9 concepts flagged "recognition only" in the map | ≥ 85% over ≥ 10 recognition or comprehension items (classify, pick, answer questions on a clip or text), two days; no recall, no production | Comprehension taps on clips count |

The engine applies **R** only once the id is on the recognition-only list (`ConceptTaxonomy`
flag via the index in `curriculum/README.md`); until the index owner adds the new ids, the
engine would ask recall of them (owner row O1 in `reviews/el.md`).

## A1

### `script-greek-overview`
- **Form:** 24 letters, upper and lower case, left to right; the final sigma form; one accent mark.
- **Use:** sets expectations: decoding is regular, spelling is historical.
- **Pitfalls:** en, fr learners with maths Greek bring wrong letter names and sounds; zh-Hans learners expect a character-to-word mapping.
- **Teach and prove:** one feed card, sound first. Items: hear a sound and pick its letter (recognition); hear a sound and type the letter (recall and productive use, a typed answer). Mastery: profile S (≥ 85% over 12 items, on two days).
- **Sources:** MON [I]; track design *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-letters-familiar`
- **Form:** α, ε, ι, ο, τ, κ, μ (with capitals): shapes and sounds close to Latin.
- **Use:** four of the five most frequent letters [V-doc: map, FW letter counts]; gives early reading wins.
- **Pitfalls:** reading ο and ω differently; reading ε as a long vowel (en).
- **Teach and prove:** letter cards, hear-and-pick, read a known loanword; mastery = two correct recognition items per letter and reading 5 words with them. Mastery: profile S (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** FW letter frequency [V computed]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-letters-false-friends`
- **Form:** ν (n), ρ (r), η and υ (i), χ (kh), β (v), ω (o) and their capitals.
- **Use:** the most important group; all frequent and all misread.
- **Pitfalls:** ν read v, ρ read p, η read n or long e, β read b; all six native languages.
- **Teach and prove:** `confusable` cards (ν/υ, ρ/p-shape), timed hear-and-pick, tracing; mastery = 90% over 20 mixed items on two days. Mastery: profile S (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** FW [V computed]; *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-letters-new-shapes`
- **Form:** σ, π, λ, γ, δ, θ, φ, ξ, ψ, ζ and capitals Σ, Π, Λ, Γ, Δ, Θ, Φ, Ξ, Ψ.
- **Use:** γ, δ, θ have no single Latin letter; ξ and ψ write two sounds.
- **Pitfalls:** δ read d, θ read t (most); γ read g; ξ/ζ confused in handwriting.
- **Teach and prove:** frequency order; tracing for every lower-case shape; read-aloud of known words with tap-to-hear check. Mastery: profile S.
- **Sources:** FW [V computed]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-final-sigma`
- **Form:** σ inside a word, ς at the end of a word.
- **Use:** pure spelling rule; capital Σ has one form.
- **Pitfalls:** ς typed inside words when copying; σ at the end on keyboards without the key.
- **Teach and prove:** typing and choose-the-form items; graded only in spelling tasks (normalised away elsewhere, brief §E.3 [V-doc]). Mastery: profile S.
- **Sources:** MON [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-vowel-digraphs`
- **Form:** αι (e), ει and οι (i), ου (u); αυ and ευ (av/ev before voiced sounds and vowels, af/ef before voiceless).
- **Use:** decoding rule needed for half the words of a clip.
- **Pitfalls:** αι read as a diphthong (en, fr, pt-BR); ευ read as one vowel (fr).
- **Teach and prove:** reveal card on a real word; read-aloud items; mastery = correct reading of 10 words containing each pair. Mastery: profile S (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-i-and-o-spellings`
- **Form:** i = ι, η, υ, ει, οι; o = ο, ω; e = ε, αι.
- **Use:** reading is easy, spelling grows with each ending (feminine -η, verb -ει, plural -οι).
- **Pitfalls:** everyone; it is the long-term spelling error source for natives too.
- **Teach and prove:** spelling-choice tiles linked to the ending's own concept; never failed in chat tasks. **A1 slice (what this concept proves):** the spellings in the endings taught at A1 only (-ω, -ος, -η, -ει, -οι, and ο/ω in them). Items: pick the spelling (recognition), type the ending of a known word (recall and productive use). Mastery: ≥ 85% over 20 spelling items on two days. Later endings are proved inside their own concepts, not here. Mastery: profile S.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-consonant-digraphs`
- **Form:** μπ (b/mb), ντ (d/nd), γκ and γγ (g/ng), τσ (ts), τζ (dz); γχ (ŋx) and γξ (ŋks) for recognition.
- **Use:** Greek writes b, d, g with letter pairs; nasal before the stop varies by speaker and word position.
- **Pitfalls:** reading μπ as m+p (all); writing b with β (en, es); missing that γ before κ, γ, χ, ξ is [ŋ] (all).
- **Teach and prove:** reveal card; loanwords and names as reading items; both nasal and plain readings accepted; γχ and γξ (ŋx, ŋks, the έλεγχος type) for recognition only. Mastery: profile S.
- **Sources:** HMP [I]; ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-accent-mark`
- **Form:** the tonos on the stressed vowel of every word of two or more syllables; on the second letter of a vowel pair; before the letter on an initial capital (the Ά, Έ, Ό labels); dropped only in all-capital words; carried by a few monosyllables (ή, the interrogatives πού and πώς) and by an enclitic when it would otherwise be ambiguous.
- **Use:** shows stress and separates otherwise identical words (the πού/που type, as labels).
- **Pitfalls:** placing it on the first letter of a pair; omitting it when typing (all).
- **Teach and prove:** tap-the-stressed-syllable, typing; required in spelling tasks, noted in chat (map policy). Mastery: profile S.
- **Sources:** MON [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-diaeresis`
- **Form:** ϊ, ϋ, with or without the accent (ΐ, ΰ).
- **Use:** splits a vowel pair into two vowels.
- **Pitfalls:** ignoring it and reading the pair as a digraph.
- **Teach and prove:** contrast cards of a split and an unsplit pair (labels only); recognition then typing. Mastery: profile S.
- **Sources:** MON [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-capitals-and-punctuation`
- **Form:** ; as the question mark, · (ano teleia), « » quotes; capitals for days, months and nationality nouns (the Έλληνας type); lower case for seasons, nationality adjectives and language names (the ελληνικός, ελληνικά type).
- **Use:** reading captions and signs; all-caps signage has no accents.
- **Pitfalls:** reading ; as a semicolon; adding accents to all-capital words; en: capitalising nationality adjectives, language names and seasons.
- **Teach and prove:** spot-the-question items on captions; recognition only for all-caps accent rule. Mastery: profile S.
- **Sources:** MON [I]; TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-typing-greek`
- **Form:** Greek keyboard layout, dead key for accent and diaeresis, the ς key.
- **Use:** the production skill from week one; Greeklish only as a bridge.
- **Pitfalls:** typing Latin homoglyphs (o, v, p) inside Greek words.
- **Teach and prove:** typed answers; homoglyphs normalised with a note (brief §E.3 [V-doc]). Mastery: profile S.
- **Sources:** *(judgement)* [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-handwritten-forms`
- **Form:** handwritten ν/υ, ζ/ξ, ρ, θ variants on menus, cards and signs.
- **Use:** real-world reading; **recognition only**.
- **Pitfalls:** ν and υ swapped; ζ and ξ swapped.
- **Teach and prove:** image recognition items; excluded from the script gate (README recognition-only list [V-doc]). Mastery: profile R.
- **Sources:** *(judgement)* [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `script-loanwords-and-names`
- **Form:** international words, place names, brands, menu items, including words of Greek origin. Size and band: ~150 items, chosen for decodability, not frequency.
- **Use:** Sound-first decoding of international words, place names, brands and menu items, including the many international words of Greek origin.
- **Pitfalls:** The traps are the data each entry must carry: article and gender, accent position, romanisation (fading), source language; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** "read this" step of every letter card; mastery = reading 20 new loanwords aloud with tap check. Mastery: profile V (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** *(judgement)* [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `articles-and-gender`
- **Form:** ο, η, το; οι, τα; ένας, μία/μια, ένα.
- **Use:** every noun learnt with its article; article also used with names and generic statements.
- **Pitfalls:** zh-Hans, hi: dropping articles; es, fr, pt-BR: missing neuter; all: article dropped before names.
- **Teach and prove:** noun-plus-article chunks; gender sort; mastery = correct article on 20 new nouns. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; CGL A1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `noun-endings-nominative`
- **Form:** masculine -ος, -ας, -ης, and the oxytones -ές, -ούς (plurals -έδες, -ούδες: the καφές, παππούς type); feminine -α, -η, and -ού; neuter -ο, -ι, -μα.
- **Use:** endings predict gender for most nouns.
- **Pitfalls:** treating -ος as always masculine (feminine -ος nouns exist, B1).
- **Teach and prove:** predict-the-article items; exceptions flagged, not drilled. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `nominative-accusative`
- **Form:** article τον, την, το; masculine nouns lose final -ς (-ος → -ο, -ας → -α, -ης → -η).
- **Use:** objects and after prepositions.
- **Pitfalls:** en, zh-Hans, es: no case; leaving the nominative after σε.
- **Teach and prove:** ending tiles; object versus subject contrast; mastery = 85% on mixed items. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `plural-forms`
- **Form:** masculine -οι, -ες; feminine -ες; neuter -α, -ια, -ματα.
- **Use:** nominative and accusative plurals.
- **Pitfalls:** -ες/-οι confusion in masculine; neuter -ματα forgotten.
- **Teach and prove:** pairs singular-plural; listening for plural in clips. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `personal-pronouns-and-pro-drop`
- **Form:** εγώ, εσύ, αυτός/αυτή/αυτό, εμείς, εσείς, αυτοί/αυτές/αυτά.
- **Use:** subject pronouns only for emphasis or contrast.
- **Pitfalls:** en, fr, zh-Hans: overusing subject pronouns (sounds emphatic).
- **Teach and prove:** person from the verb ending; "drop the pronoun" rewrite items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `present-tense-conjugations`
- **Form:** -ω, -εις, -ει, -ουμε, -ετε, -ουν; stressed types -άω/-ώ and -ώ/-είς; the small vowel-stem class (λέω, τρώω, ακούω as labels: -ς, -ει, -με, -τε, -νε) and πάω.
- **Use:** one present for simple and progressive; λέω and πάω are among the most frequent verbs in subtitles and are met in week one.
- **Pitfalls:** en: searching for a progressive form; all: mixing the two stressed types; regularising λέω/πάω to the -εις pattern.
- **Teach and prove:** person tiles; productive use with 15 frequent verbs, λέω, πάω and τρώω among them. Mastery: profile G.
- **Sources:** HMP [I]; CGL A1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `eimai-and-echo`
- **Form:** είμαι, είσαι, είναι, είμαστε, είστε/είσαστε, είναι; έχω paradigm.
- **Use:** being (with nominative); age = είμαι + number + years in the genitive (χρονών, ετών as labels), never έχω; having; pain and illness with έχω.
- **Pitfalls:** es, fr, pt-BR: age with έχω (the tengo / j'ai / tenho transfer), a top A1 error; all: accusative after είμαι.
- **Teach and prove:** chunk-first; introduction tasks; FW top-55 forms [V-doc: map]. Mastery: profile G.
- **Sources:** FW [V computed: είναι, είμαι, έχω and έχει in the top 55 forms]; HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `middle-verbs-frequent`
- **Form:** -ομαι, -άμαι, -ιέμαι endings in a few verbs (come, sit, remember, be called, think, be glad).
- **Use:** learnt as forms before the system (A2).
- **Pitfalls:** making active forms of deponents.
- **Teach and prove:** chunks only; recognition plus 1st and 2nd person production. Mastery: profile G.
- **Sources:** HMP [I]; chunk-first *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `negation-den`
- **Form:** δεν (δε) before the verb and its clitics; όχι.
- **Use:** sentence negation; όχι as "no" and for non-verbal negation.
- **Pitfalls:** όχι before verbs (en, fr); δεν after the clitic.
- **Teach and prove:** negate-it items; word-order tiles; listening for δε in fast speech. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `questions-and-question-words`
- **Form:** τι, ποιος (agreeing), πού, πότε, πώς, γιατί, πόσο/πόσος.
- **Use:** yes/no questions keep statement order; question words go first.
- **Pitfalls:** zh-Hans: question word left in place; πού/που and πώς/πως accent mix-ups.
- **Teach and prove:** question-word choice from an answer; the accent distinction as spelling items. Mastery: profile G.
- **Sources:** CGL A1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `na-clauses-no-infinitive`
- **Form:** θέλω / μπορώ / πρέπει / μου αρέσει + να + person-marked verb (imperfective at A1).
- **Use:** where other languages use an infinitive.
- **Pitfalls:** all: second verb left in 1st singular or dictionary form; en: "to" → να then base form.
- **Teach and prove:** person agreement in both verbs; mastery = 10 correct να-pairs with different persons. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `future-tha-basic`
- **Form:** θα + present; a few perfective chunks.
- **Use:** future and intention at A1.
- **Pitfalls:** θα with the past; conjugating θα.
- **Teach and prove:** plans tasks; perfective forms as chunks only. Mastery: profile G.
- **Sources:** HMP [I]; chunk-first *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `adjective-agreement`
- **Form:** -ος, -η/-α, -ο and their case and plural forms.
- **Use:** adjective agrees with its noun; article repeated in some emphatic orders.
- **Pitfalls:** zh-Hans, hi, en: no agreement; es, fr: no neuter.
- **Teach and prove:** match-ending items; describe-a-picture production. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `weak-possessive-pronouns`
- **Form:** μου, σου, του, της, μας, σας, τους after noun phrase; second accent on proparoxytone nouns.
- **Use:** everyday possession with the definite article.
- **Pitfalls:** placing before the noun (en, es, fr); missing the article.
- **Teach and prove:** reorder tiles; listening; the added accent as a spelling note. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `weak-object-pronouns`
- **Form:** με, σε, τον, την, το, μας, σας, τους, τις, τα before the verb.
- **Use:** among the most frequent words in speech [V-doc: map FW note].
- **Pitfalls:** en, zh-Hans, hi: placing after the verb; confusing with articles.
- **Teach and prove:** placement after δεν and θα; replace-the-noun items. Mastery: profile G.
- **Sources:** HMP [I]; FW [V computed: με, σε, τον, την, το in the top 20 forms, most also used as articles or prepositions]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `prepositions-basic`
- **Form:** σε (σε + article → στο, στη, στον), από, με, για; all with accusative.
- **Use:** location, direction, origin, means, purpose.
- **Pitfalls:** separating σε + article; nominative after the preposition.
- **Teach and prove:** fill-the-contraction; picture-location items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `past-chunks`
- **Form:** ήμουν, είχα and a handful of frequent perfective pasts as chunks.
- **Use:** posting what one did (`cando.a1.online`) before aspect (A2).
- **Pitfalls:** applying present endings to the past.
- **Teach and prove:** chunk recognition; one productive post; no rule teaching yet. Mastery: profile G.
- **Sources:** CGL A1 [I]; chunk-first *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `there-is-and-there-are`
- **Form:** υπάρχει, υπάρχουν; έχει (everyday).
- **Use:** existence; έχει is the spoken default for availability and weather.
- **Pitfalls:** using είναι for existence (es "hay", fr "il y a" transfer partly helps).
- **Teach and prove:** picture description; choose υπάρχει/έχει by register. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `conjunctions-basic`
- **Form:** και, αλλά, ή, γιατί, επειδή.
- **Use:** join words and give reasons.
- **Pitfalls:** γιατί (why/because) confusion in reading.
- **Teach and prove:** combine-two-facts items; listening. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `numbers-gender-agreement`
- **Form:** ένας/μία/ένα; τρεις/τρία; τέσσερις/τέσσερα; the compounds ending in them from 13 up change too (not 11, έντεκα); others invariable.
- **Use:** counting nouns, prices, ages.
- **Pitfalls:** neuter forms for every noun.
- **Teach and prove:** number plus noun items; listening to prices. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `imperative-chunks`
- **Form:** frequent singular and plural commands as fixed units (come, tell, wait, give, look).
- **Use:** classroom, phone, shop and directions.
- **Pitfalls:** using the present as an imperative too often (fine in some cases).
- **Teach and prove:** respond-to-command listening; chunk production. Mastery: profile G.
- **Sources:** CGL A1 [I]; chunk-first *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `demonstratives`
- **Form:** αυτός/-ή/-ό, εκείνος/-η/-ο with the article before the noun.
- **Use:** pointing; the article is obligatory with the noun.
- **Pitfalls:** dropping the article (all).
- **Teach and prove:** picture near/far; article-insertion items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `m-aresei-construction`
- **Form:** μου/σου… αρέσει (one thing) / αρέσουν (several).
- **Use:** liked thing is the subject; person in genitive clitic.
- **Pitfalls:** en, zh-Hans, hi: "I like" order with a nominative; es, fr gustar/plaire help.
- **Teach and prove:** singular/plural verb choice; personal likes production. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `vocative-case`
- **Form:** masculine -ος → -ε (or -ο in many first names), -ας → -α, -ης → -η; others = nominative; no article.
- **Use:** calling and addressing people by name, title or kin term; heard in every conversation clip.
- **Pitfalls:** using the nominative with -ς when calling someone (all); adding the article.
- **Teach and prove:** call-the-person items with names; recognition in clips; mastery = 10 correct vocatives of different types. Added this session *(judgement: A1 because address cannot wait)*. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `place-adverbs-and-motion`
- **Form:** μέσα, πάνω, κάτω, πίσω, δίπλα, μπροστά, κοντά, απέναντι + σε or από; πάω/πηγαίνω, έρχομαι, φεύγω, γυρίζω.
- **Use:** where things are and coming and going; σε for "to", από for "from".
- **Pitfalls:** wrong linker (σε vs από) after the adverb; en: "go to" with για.
- **Teach and prove:** picture-location and route items; mastery = 8 correct place phrases. Added this session. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; CGL A1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-vocab`
- **Form:** people, things, daily life; core of the A1 band. Size and band: ~400 lemmas from frequency ranks 1–1,000 (`frequency/el.md`), function words pinned first.
- **Use:** Core words for people, things and daily life, each noun with its article and each word with its accent.
- **Pitfalls:** The traps are the data each entry must carry: article (gender), accent, plural type, for verbs the conjugation type; second stem added at A2; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** feed-tap exposure, then recall in spaced review; mastery per lemma by the shared vocabulary rule. Mastery: profile V.
- **Sources:** CGL A1 [I]; FW [V list exists]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `numbers-time`
- **Form:** 0–100, prices in euros and cents, phone numbers, clock and 24-hour time. Size and band: ~60 items; all in the top 2,000 forms [I].
- **Use:** Numbers, prices in euros, phone numbers, the clock and the 24-hour time of timetables.
- **Pitfalls:** The traps are the data each entry must carry: gender-varying forms flagged (1, 3, 4), accent; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** listening dictation of prices and times; production in transaction tasks. Mastery: profile V.
- **Sources:** CGL A1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `family-vocab`
- **Form:** parents, siblings, grandparents, children, godparents, in-laws basics. Size and band: ~30 lemmas, ranks mostly < 3,000.
- **Use:** Family members, including the grandparents and godparents who matter in everyday life.
- **Pitfalls:** The traps are the data each entry must carry: article, gender pair (masculine/feminine), vocative where it differs; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** family tree items; introducing family production. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `food-drink-vocab`
- **Form:** foods, drinks, meals, coffee orders, bakery items. Size and band: ~80 lemmas; includes diminutive forms heard in cafés (linked to `everyday-diminutives`).
- **Use:** Foods, drinks, meals and coffee orders as on menus and in bakeries.
- **Pitfalls:** The traps are the data each entry must carry: article, countable/mass, plural; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** menu reading; ordering role-play (`everyday-transactions`). Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `home-vocab`
- **Form:** rooms, furniture, balcony, household objects. Size and band: ~50 lemmas.
- **Use:** Rooms, furniture, balconies and household objects.
- **Pitfalls:** The traps are the data each entry must carry: article, plural; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** picture labelling; describe-your-home. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `colors-vocab`
- **Form:** basic colours; agreeing adjectives and invariable loan colours. Size and band: ~15 lemmas.
- **Use:** Basic colours as agreeing adjectives, and the colour words that do not change.
- **Pitfalls:** The traps are the data each entry must carry: agreement type (agreeing vs invariable); an entry learnt without them is the usual source of error [I].
- **Teach and prove:** agreement items with nouns of three genders. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `body-vocab`
- **Form:** body parts; pain with the genitive clitic and πονάω. Size and band: ~35 lemmas.
- **Use:** Parts of the body, with pain said with the short genitive pronoun.
- **Pitfalls:** The traps are the data each entry must carry: article, plural, irregular plurals flagged; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** pharmacy role-play; picture labels. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `clothing-vocab`
- **Form:** everyday clothes, sizes, shoes. Size and band: ~35 lemmas.
- **Use:** Everyday clothes and sizes when shopping.
- **Pitfalls:** The traps are the data each entry must carry: article, plural; loanwords' gender; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** shopping tasks; describe an outfit. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `weather-vocab`
- **Form:** weather nouns, impersonal weather verbs, κάνει with weather nouns (κρύο, ζέστη, καιρός as labels), έχει for sun and wind. Size and band: ~25 items.
- **Use:** Weather words and impersonal weather sentences.
- **Pitfalls:** The traps are the data each entry must carry: impersonal or personal use; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** forecast listening; short weather post. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `places-town-vocab`
- **Form:** shops, kiosk, square, port, services as on signs. Size and band: ~50 lemmas.
- **Use:** Shops, kiosks, the square, the port and services as named on signs.
- **Pitfalls:** The traps are the data each entry must carry: article, σε + article contraction form; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** sign reading (all caps without accents); "where is" tasks. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `directions-vocab`
- **Form:** left, right, straight on, near, opposite, inside commands. Size and band: ~25 items.
- **Use:** Left, right, straight on, near and opposite, inside instructions.
- **Pitfalls:** The traps are the data each entry must carry: whether σε or από follows (linked to `place-adverbs-and-motion`); an entry learnt without them is the usual source of error [I].
- **Teach and prove:** map listening tasks; giving directions. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `jobs-vocab`
- **Form:** job titles; common-gender nouns taking ο/η, and paired forms. Size and band: ~40 lemmas.
- **Use:** Job titles, the many that keep one form with a masculine or feminine article.
- **Pitfalls:** The traps are the data each entry must carry: gender behaviour (common gender vs pair), plural; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** introductions; article choice for a woman in a common-gender job. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `days-months-seasons`
- **Form:** days and months (capitalised) and seasons (lower case, the άνοιξη, καλοκαίρι type); with article in dates. The spelling grader must not require a capital on season words. Size and band: ~25 items.
- **Use:** Days and months, capitalised, and seasons, in lower case; dates with the article.
- **Pitfalls:** The traps are the data each entry must carry: article, genitive month form (A2 dates); an entry learnt without them is the usual source of error [I].
- **Teach and prove:** calendar items; listening for days in clips. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `common-adjectives`
- **Form:** frequent adjectives. Size and band: ~80 lemmas from ranks < 2,000.
- **Use:** Frequent adjectives in their agreeing forms.
- **Pitfalls:** The traps are the data each entry must carry: ending type (-ος/-η/-ο vs -ος/-α/-ο), comparative if irregular; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** agreement in describe tasks; opposites. Mastery: profile V.
- **Sources:** FW [V list exists]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `common-verbs`
- **Form:** the most frequent verbs. Size and band: ~100 lemmas from ranks < 1,500.
- **Use:** The most frequent verbs, each with its type and accent.
- **Pitfalls:** The traps are the data each entry must carry: conjugation type, accent, middle or active; perfective stem added at A2; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** person-ending production; frequency-first order. Mastery: profile V.
- **Sources:** FW [V list exists]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `five-vowels`
- **Form:** five full vowels, no length, no reduction.
- **Use:** Five short vowels said fully in every position; no length and no reduction.
- **Pitfalls:** Hard for: en, pt-BR (reduction), fr (nasal and front-rounded habits), hi (length).
- **Teach and prove:** Scoring: transcript-only today; vowel quality later with phoneme scoring. Minimal-pair families: vowel-only pairs within frequent words (by label: ο/α endings, ε/ι endings). Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `stress-and-accent`
- **Form:** stress on one of the last three syllables, shown in writing, can distinguish words.
- **Use:** Stress is shown by the accent mark, falls on one of the last three syllables, tells words apart and can move between a word's forms.
- **Pitfalls:** Hard for: fr (phrase-final stress), zh-Hans (tone habits), es (fine).
- **Teach and prove:** Scoring: stress position is scorable only in typed and spelling items today; spoken stress waits for a phoneme or prosody scorer (map §4, migration consistency fix as in B8); feedback per word. Minimal-pair families: stress-only pairs (penultimate vs final). Mastery: profile P.
- **Sources:** ARV [I]; HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `fricatives`
- **Form:** θ, δ, γ, χ, plus f, v, s, z.
- **Use:** The voiced and voiceless fricatives, including the voiced γ and δ that many learners lack, and γ and χ before front vowels.
- **Pitfalls:** Hard for: fr, pt-BR, zh-Hans (θ, δ); en (γ, χ); es positive.
- **Teach and prove:** Scoring: θ vs t/s and δ vs d/z scorable (map §4). Minimal-pair families: δ/d, θ/t, γ/g by label. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `voiced-stops-from-digraphs`
- **Form:** b, d, g from μπ, ντ, γκ; optional nasal inside words.
- **Use:** b, d, g at the start of a word and their pre-nasalised variants inside words, both accepted.
- **Pitfalls:** Hard for: readers who pronounce the nasal and the stop fully (all).
- **Teach and prove:** Scoring: both variants accepted. Minimal-pair families: none needed; reading-based. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `palatals-and-consonantal-i`
- **Form:** κ, γ, χ, λ, ν palatalised before front vowels; unstressed ι + vowel as a glide.
- **Use:** κ, γ, χ, λ and ν before front vowels, and unstressed ι before a vowel becoming a glide in many frequent words.
- **Pitfalls:** Hard for: all; en reads ι + vowel as two syllables.
- **Teach and prove:** Scoring: with care; feedback only at first. Minimal-pair families: syllable-count pairs (glide vs full vowel) by label. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `tapped-r`
- **Form:** tap/trill r.
- **Use:** A tapped or trilled r; a learner's tap is the target, other r sounds are feedback, not a fail.
- **Pitfalls:** Hard for: en (approximant r), fr (uvular r); pt-BR: intervocalic tap positive, initial and strong r uvular; es, hi positive.
- **Teach and prove:** Scoring: feedback only; not a fail. Minimal-pair families: r/l by label. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `alphabet-and-spelling-aloud`
- **Form:** letter names; Latin letters said the Greek way in emails and brands.
- **Use:** Greek letter names, spelling a name aloud letter by letter, and Latin letters said the Greek way in emails and brands.
- **Pitfalls:** Hard for: maths-Greek learners (wrong names).
- **Teach and prove:** spell-your-name task; email dictation listening. Mastery: profile P. Scoring: transcript match of letter names.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `question-intonation`
- **Form:** yes/no question vs statement with identical words: low pitch on the word being questioned, then a rise and fall at the end, with the peak on the last stressed syllable (L* H-L% [I: Arvaniti]); copying only the final rise-fall with a high focus sounds like a statement or exclamation.
- **Use:** A yes/no question has the words of a statement; low pitch on the word being questioned, then a rise and fall at the end with the peak on the last stressed syllable; question-word questions start high.
- **Pitfalls:** Hard for: zh-Hans (tone), en (plain rise).
- **Teach and prove:** Scoring: feedback only; recognition items scored (question or statement?). Minimal-pair families: the same word string as statement and question (audio only, no text). Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `introducing-yourself`
- **Form:** name with με λένε / λέγομαι; origin with είμαι από; age with είμαι + χρονών (never έχω); job; languages.
- **Use:** first meeting, class, app chat. Register boundary: εσύ among peers, εσείς with older strangers.
- **Pitfalls:** Crossing the register boundary (εσύ among peers, εσείς with older strangers), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** role-play and a written profile; mastery = a five-part introduction plus asking back. Mastery: profile F (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; CGL A1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `likes-and-dislikes`
- **Form:** μου αρέσει / αρέσουν, δεν μου αρέσει, αγαπώ for people.
- **Use:** talking about food, music, places. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** opinion on 5 items; plural agreement checked. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-transactions`
- **Form:** θα ήθελα / θέλω + noun, πόσο κάνει, ένα + diminutive, παρακαλώ, ευχαριστώ.
- **Use:** bakery, kiosk, café, shop. Register boundary: polite plural to staff is common but not obligatory with young staff *(judgement)*.
- **Pitfalls:** Crossing the register boundary (polite plural to staff is common but not obligatory with young staff *(judgement)*), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** role-play with numbers; mastery = complete purchase with price check. Mastery: profile F (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `simple-online-posts`
- **Form:** past chunks, μου άρεσε, hashtags, form labels (όνομα, επώνυμο).
- **Use:** short posts, reactions, form fields. Register boundary: informal; accents may be omitted online by natives (accepted with a note).
- **Pitfalls:** Crossing the register boundary (informal; accents may be omitted online by natives (accepted with a note)), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** write a 2-line post; fill a form. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `relaying-simple-information`
- **Form:** λέει + ότι (chunk), στις + time, στο + place.
- **Use:** passing on a name, time, price or place. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** listen-then-tell mediation items. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `short-reactions`
- **Form:** ναι, όχι, εντάξει, έλα, ωραία, ε, αλήθεια, μάλιστα; nonverbal: the upward head tilt or raised eyebrows, often with a tongue click, for no (en, es, hi learners read it as a nod), and the side-to-side head shake, which can mean "what?" rather than no [I].
- **Use:** backchannel in every conversation. Register boundary: μάλιστα is polite/formal; έλα informal.
- **Pitfalls:** Crossing the register boundary (μάλιστα is polite/formal; έλα informal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** pick-the-reaction in clips, including the gestures (recognition from clips); FW top-90 [V-doc: map]. Mastery: profile F.
- **Sources:** FW [V computed: ναι, όχι, εντάξει, έλα in the top 90 forms]; *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `greetings-politeness`
- **Form:** γεια σου / γεια σας, καλημέρα, καλησπέρα, καληνύχτα, ευχαριστώ, συγγνώμη, παρακαλώ.
- **Use:** hello, goodbye, time-of-day greetings, thanks, apologies. Register boundary: σου vs σας follows `esy-vs-eseis`.
- **Pitfalls:** Crossing the register boundary (σου vs σας follows `esy-vs-eseis`), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** situation-to-greeting matching; production by time of day. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `esy-vs-eseis`
- **Form:** εσείς and 2nd plural verb; adjectives stay singular and agree with the person's gender *(the polite-plural agreement trap)*.
- **Use:** addressing one person politely with the plural. Register boundary: strangers, older people, work; εσύ for peers, family, most young people.
- **Pitfalls:** Crossing the register boundary (strangers, older people, work; εσύ for peers, family, most young people), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** choose the form for a pictured situation; hi (aap), fr (vous) positive transfer; pt-BR você trap. Mastery: profile F.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-spoken-forms`
- **Form:** ρε, βρε, έλα, μωρέ, contracted forms.
- **Use:** first clips. Register boundary: ρε/βρε among friends only; **recognition only** (map row flagged); use is taught and proved from B1 in `discourse-particles`.
- **Pitfalls:** Crossing the register boundary (ρε/βρε among friends only; **recognition only** (map row flagged); use is taught and proved from B1 in `discourse-particles`), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** recognition taps with a social-limit note; no production items. Mastery: profile R.
- **Sources:** frequency-first *(judgement)* [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

## A2

### `two-stems-aspect`
- **Form:** present (imperfective) stem and aorist (perfective) stem per verb, e.g. the -ζω / -σω pattern as labels.
- **Use:** process, repetition, duration vs one complete event; governs past, future, να and imperative.
- **Pitfalls:** en, zh-Hans: choosing by tense not by view; es, fr, pt-BR: transfer works for the past only.
- **Teach and prove:** stem-choice tiles in context; verbs taught as stem pairs from now; mastery = 85% correct stem choice over mixed tenses. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; CGL A2 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `aorist-past`
- **Form:** perfective stem + -α, -ες, -ε, -αμε, -ατε, -αν; augment ε- when stress needs a third-last syllable.
- **Use:** completed past events, the default narrative tense.
- **Pitfalls:** augment added in all persons; stress put on the wrong syllable.
- **Teach and prove:** conjugation tiles; narrate-a-weekend production. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `imperfect-past`
- **Form:** present stem + -α…, with stress back-shift; -ούσα type for stressed verbs.
- **Use:** background, habit, ongoing past action.
- **Pitfalls:** en: using aorist for habits; hi: over-using imperfect for completed events.
- **Teach and prove:** contrast pairs in stories; choose-the-form items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `perfective-future-and-na`
- **Form:** θα / να + perfective stem with present endings.
- **Use:** single future events and single actions after να.
- **Pitfalls:** imperfective everywhere (all); using the aorist endings after θα.
- **Teach and prove:** contrast once vs regularly; mastery = 80% correct stem after θα/να. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `mi-negation`
- **Form:** μη(ν) after να, in prohibitions (μην + perfective subjunctive form), with ας.
- **Use:** negating non-indicative clauses.
- **Pitfalls:** δεν after να (all).
- **Teach and prove:** negate-the-request items; prohibition signs reading. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `genitive-case`
- **Form:** του, της, των; masculine -ου / -α / -η; feminine -ας / -ης; neuter -ου / -ιού / -ματος; plurals -ων.
- **Use:** possession, "of", dates, indirect objects (pronouns).
- **Pitfalls:** all: stress of -ων forms; replacing with από.
- **Teach and prove:** possession items; listening to addresses and street names. Mastery: profile G.
- **Sources:** TRI [I]; CGL A2 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `indirect-object-pronouns`
- **Form:** μου, σου, του, της, μας, σας, τους before the verb; order genitive before accusative (the μου το type).
- **Use:** give me, tell her.
- **Pitfalls:** reversing the pair; fr reverses the order for the 3rd person (le lui); es has the same order (se lo), positive transfer.
- **Teach and prove:** pronoun-pair ordering tiles; dialogue completion. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `imperative-full`
- **Form:** imperfective and perfective imperatives (-ε, -ετε; -α…), clitics after the verb.
- **Use:** repeated vs one-off commands.
- **Pitfalls:** clitic before the imperative (all, transferred from indicative).
- **Teach and prove:** recipe and directions tasks; clitic placement items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `comparatives`
- **Form:** πιο + adjective; -τερος; irregular καλύτερος, χειρότερος; από + accusative; superlative ο πιο.
- **Use:** comparing two and more.
- **Pitfalls:** από + nominative; πιο with -τερος together.
- **Teach and prove:** compare-two-pictures items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `adverbs-from-adjectives`
- **Form:** -α (neuter plural shape); irregular καλά, πολύ.
- **Use:** manner.
- **Pitfalls:** using the adjective for manner (en).
- **Teach and prove:** transform items; describe how someone does something. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `relative-pou`
- **Form:** που (unstressed), resumptive clitic where needed.
- **Use:** everyday relative for every case and gender.
- **Pitfalls:** που/πού accent confusion; missing resumptive with indirect objects.
- **Teach and prove:** combine-two-sentences items at label level; recognition in clips. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `basic-subordination`
- **Form:** ότι, πως, αν, όταν, επειδή.
- **Use:** that, if, when, because.
- **Pitfalls:** πως/πώς confusion; αν with θα in the if-clause (en).
- **Teach and prove:** connector choice items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `middle-passive-present`
- **Form:** -ομαι, -εσαι, -εται, -όμαστε, -εστε/-όσαστε, -ονται; -άμαι type.
- **Use:** passive, reflexive, reciprocal, deponent verbs.
- **Pitfalls:** active endings on deponents; reflexive with ο εαυτός where middle is normal.
- **Teach and prove:** paradigm tiles; daily routine narration. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `possessive-dikos`
- **Form:** δικός/-ή/-ό + clitic possessive.
- **Use:** mine, my own, emphasis and standalone.
- **Pitfalls:** missing agreement with the possessed item.
- **Teach and prove:** whose-is-it items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `time-expressions`
- **Form:** πριν, μετά, σε + time, εδώ και, στις + clock time; frequency adverbs πάντα, συνήθως, συχνά, καμιά φορά / μερικές φορές, ποτέ (re-described this session).
- **Use:** placing events, duration, frequency.
- **Pitfalls:** για for "since"; ποτέ without δεν.
- **Teach and prove:** timeline items; habits interview. Mastery: profile G.
- **Sources:** CGL A2 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `dates-and-ordinals`
- **Form:** ordinals -ος/-η/-ο; date = article + cardinal (an ordinal only for the 1st, πρώτη) + month in the genitive.
- **Use:** dates, floors, centuries.
- **Pitfalls:** month in nominative; en: ordinal days by transfer.
- **Teach and prove:** date dictation; reading notices. Mastery: profile G.
- **Sources:** CGL A2 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `quantifiers`
- **Form:** κάθε (invariable), όλος + article, κάποιος, κανένας, πολύς, λίγος.
- **Use:** quantity and distribution.
- **Pitfalls:** missing article after όλος; agreement of πολύς (irregular).
- **Teach and prove:** picture-quantity items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `final-n-rule`
- **Form:** masculine τον (article and pronoun), έναν and αυτόν keep -ν always in current school grammar; την, δεν and μην keep it before vowels and κ, π, τ, ξ, ψ, μπ, ντ, γκ, τσ, τζ. Usage varies (moderate confidence [I]): the grader accepts both spellings of την before other consonants and of τον/έναν, with a note.
- **Use:** spelling and pronunciation rule.
- **Pitfalls:** dropping always or never.
- **Teach and prove:** spelling items; graded only in spelling tasks. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `strong-pronoun-forms`
- **Form:** εμένα, εσένα, αυτόν/αυτήν/αυτό, εμάς, εσάς, αυτούς; after prepositions (για μένα type as label).
- **Use:** emphasis, contrast, one-word answers, after prepositions, doubled with the clitic.
- **Pitfalls:** clitic after a preposition; strong form where the clitic is neutral (sounds contrastive).
- **Teach and prove:** answer-with-one-word items; preposition + pronoun; contrast vs neutral listening. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `impersonal-verbs`
- **Form:** πρέπει, χρειάζεται, αξίζει, γίνεται, φαίνεται, πειράζει + να.
- **Use:** must, need, worth, possible, seem, mind.
- **Pitfalls:** conjugating πρέπει for person (all); dropping να.
- **Teach and prove:** person carried by the second verb; FW rank of πρέπει 37 [V computed: `el_50k.txt`]. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `tag-questions-and-echoes`
- **Form:** tags έτσι, ε, ναι, δεν (with the verb), σωστά; echo questions repeating a word with rising pitch.
- **Use:** checking and seeking agreement; very frequent in speech.
- **Pitfalls:** en: building full tags with auxiliaries; zh-Hans: adding a sentence-final particle.
- **Teach and prove:** listen-and-identify the function; use one tag in dialogue. Added this session *(judgement: A2)*. Mastery: profile G.
- **Sources:** HMP [I]; *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `large-numbers-and-fractions`
- **Form:** διακόσιοι/-ες/-α … εννιακόσιοι; χίλιοι/-ες/-α; δύο/τρεις/τέσσερις… χιλιάδες: the multiplier agrees with the feminine (τρεις, τέσσερις, διακόσιες χιλιάδες) and the counted noun keeps its own case; bare χιλιάδες "thousands of" may take the genitive (recognition); εκατό invariable; εκατομμύριο, δισεκατομμύριο neuter nouns, the counted thing in the genitive or in apposition; μισός; τοις εκατό.
- **Use:** prices, years, populations, statistics in news.
- **Pitfalls:** hundreds not agreeing; χιλιάδες treated as neuter; a genitive after numeral χιλιάδες.
- **Teach and prove:** dictation of large numbers; agreement items. Added this session. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `irregular-aorists`
- **Form:** unpredictable perfective stems of ~25 top verbs (say, come, see, find, go, eat, drink, go in, go out, go up), stem pairs.
- **Use:** these verbs carry most past-tense tokens in speech [I].
- **Pitfalls:** regularising (all).
- **Teach and prove:** stem-pair flashcards; past and θα/να forms; mastery = all 25 pairs recalled. FW: είπα rank 137, είδα 259, ήρθα 501 [V computed]. Added this session. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** HMP [I]; FW [I: these forms are frequent in subtitles]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `shopping-money-vocab`
- **Form:** shops, markets (λαϊκή), quantities (κιλό, μισόκιλο), payment. Size and band: ~60 lemmas, ranks < 4,000.
- **Use:** Shops, open-air markets, quantities, prices and card payment.
- **Pitfalls:** The traps are the data each entry must carry: article, measure-word behaviour (quantity + noun without "of"); an entry learnt without them is the usual source of error [I].
- **Teach and prove:** market role-play; receipts reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `travel-transport-vocab`
- **Form:** bus, metro, ferry, tickets, timetables, announcements. Size and band: ~70 lemmas.
- **Use:** Buses, the metro, ferries and islands, tickets, timetables and announcements.
- **Pitfalls:** The traps are the data each entry must carry: article, with-σε/με use; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** announcement listening; buying a ferry ticket. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `health-vocab`
- **Form:** illness, symptoms, doctor, pharmacy. Size and band: ~60 lemmas.
- **Use:** Illness, symptoms, the doctor and the pharmacy.
- **Pitfalls:** The traps are the data each entry must carry: article; learned/popular pairs flagged; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** pharmacy role-play. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `daily-routine-vocab`
- **Form:** routine verbs, many middle; meal and siesta times. Size and band: ~40 lemmas.
- **Use:** The day's routine, with its middle-voice verbs, and late meal and siesta times.
- **Pitfalls:** The traps are the data each entry must carry: voice (active/middle), both stems; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** describe-your-day production. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `leisure-sports-vocab`
- **Form:** hobbies, sport, beach, football, going out. Size and band: ~60 lemmas.
- **Use:** Hobbies, sport, the beach, going out and football.
- **Pitfalls:** The traps are the data each entry must carry: article, verb collocation (παίζω, κάνω); an entry learnt without them is the usual source of error [I].
- **Teach and prove:** preferences interview. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `describing-people`
- **Form:** appearance, character. Size and band: ~60 lemmas.
- **Use:** Appearance and character.
- **Pitfalls:** The traps are the data each entry must carry: adjective type and agreement; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** describe a person from a clip. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `feelings-vocab`
- **Form:** feelings and moods, middle verbs (χαίρομαι, στενοχωριέμαι type). Size and band: ~40 lemmas.
- **Use:** Feelings and moods, many with middle-voice verbs.
- **Pitfalls:** The traps are the data each entry must carry: voice, the clause type that follows (που or ότι, B2 link); an entry learnt without them is the usual source of error [I].
- **Teach and prove:** emotion matching; how-do-you-feel dialogue. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `nature-and-animals-vocab`
- **Form:** sea, mountains, islands, plants, animals. Size and band: ~60 lemmas.
- **Use:** Sea, mountains, islands, plants and animals.
- **Pitfalls:** The traps are the data each entry must carry: article, plural; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** picture labels; travel posts. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-diminutives`
- **Form:** -άκι, -ούλα, -ίτσα, -ούλης, as labels; mostly neuter in -άκι. Size and band: ~40 high-frequency diminutives, counted under the base lemma.
- **Use:** The small and friendly forms in -άκι, -ούλα and others, heard all day for coffee, a little, children and friends, and that most are neuter.
- **Pitfalls:** The traps are the data each entry must carry: base noun, gender change, whether meaning differs; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** form-to-base recognition; ordering with diminutives. Mastery: profile V.
- **Sources:** HMP [I]; frequency-first *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `festivals-and-orthodox-calendar-vocab`
- **Form:** Easter and Holy Week, Lent and fasting food, Christmas, New Year, village festival, saints' days, wedding and baptism roles (κουμπάρος, νονός as labels), the fixed wishes (the χρόνια πολλά type as a label). Size and band: ~50 items, culture-bound; ranks vary.
- **Use:** Easter and Holy Week, Lent and fasting food, Christmas and New Year customs, village festivals, saints' days and the wish said at each, and the wedding and baptism roles of koumbaros and godparent.
- **Pitfalls:** The traps are the data each entry must carry: article, the occasion, the wish used; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** match wish to occasion; calendar cards around real dates; religious content presented descriptively, never as belief. Added this session. Mastery: profile V.
- **Sources:** [I]; culture-bound vocabulary *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `nasal-sandhi-and-linking`
- **Form:** final -ν + p, t, k → mb, nd, ng; vowel elision across words.
- **Use:** The final -ν of an article joining the next word (voicing p, t, k after it), and vowel elision between words.
- **Pitfalls:** Hard for: all readers who read word by word.
- **Teach and prove:** Scoring: with care; feedback only. Minimal-pair families: article + stop-initial noun, by label. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `consonant-clusters`
- **Form:** initial clusters (κτ, πτ, χτ, στρ, μν by label) without inserted vowels.
- **Use:** Clusters at the start of words said without inserted vowels.
- **Pitfalls:** Hard for: zh-Hans, hi, pt-BR (epenthesis); es (initial s-clusters).
- **Teach and prove:** Scoring: inserted vowels scorable from transcript syllable count. Minimal-pair families: cluster vs epenthesised syllable. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `intonation-patterns`
- **Form:** statement fall, question rise-fall, list continuation, echo questions.
- **Use:** Statement fall, the question rise-fall, continuation in lists, and echo questions.
- **Pitfalls:** Hard for: all; en rising statements.
- **Teach and prove:** identify-the-function listening items. Mastery: profile P. Scoring: feedback only.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `s-voicing-and-double-letters`
- **Form:** σ → z before β, γ, δ, μ, ν, λ, ρ (σμ type); double letters (λλ, μμ, νν as labels) said single in standard speech, long in Cypriot.
- **Use:** σ said as z before voiced consonants (σμ, σβ, σγ, σδ as labels), double consonant letters said as one in standard speech (long in Cypriot), and the -ν linking kept apart from it.
- **Pitfalls:** Hard for: spelling-led readers of every native language; hi speakers, who keep geminates.
- **Teach and prove:** Scoring: feedback only; geminates never penalised (Cypriot variety). Minimal-pair families: none needed; reading-based. Added this session. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-connectors`
- **Form:** και, αλλά, γιατί, επειδή, μετά, μετά από, λοιπόν.
- **Use:** joining simple sentences in speech and messages. Register boundary: λοιπόν spoken and written.
- **Pitfalls:** Crossing the register boundary (λοιπόν spoken and written), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** short narration using four connectors. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `invitations-and-arrangements`
- **Form:** θα ήθελες + να, πάμε, ας, κανονίζουμε, μπορώ (and its negation with δεν) + a γιατί reason.
- **Use:** invite, accept, decline, set time and place. Register boundary: εσύ among friends; εσείς with colleagues.
- **Pitfalls:** Crossing the register boundary (εσύ among friends; εσείς with colleagues), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** message exchange; decline with reason. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `online-transactions`
- **Form:** form labels, confirmation wording, κράτηση as label.
- **Use:** booking, delivery, ferries online. Register boundary: formal system texts.
- **Pitfalls:** Crossing the register boundary (formal system texts), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** read confirmations; complete a booking flow. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `relaying-the-main-point`
- **Form:** λέει ότι, γράφει ότι.
- **Use:** passing on a notice or message. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** mediation items from signs and voice notes. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `group-task-language`
- **Form:** asking views with λες, suggesting with να + perfective or ας, assigning tasks with subject pronouns + θα.
- **Use:** simple group tasks. Register boundary: informal plural.
- **Pitfalls:** Crossing the register boundary (informal plural), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** plan-a-trip group simulation. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `telling-what-you-did`
- **Form:** aorist for events, imperfect for background, time connectors.
- **Use:** weekend, trip, work day. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** oral and written narrative; aspect choice scored. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; CGL A2 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `polite-requests`
- **Form:** θα ήθελα, μπορείτε να, θα μπορούσατε να, παρακαλώ.
- **Use:** shops, services, strangers. Register boundary: polite plural throughout; bare imperative is not rude among friends.
- **Pitfalls:** Crossing the register boundary (polite plural throughout; bare imperative is not rude among friends), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** rewrite blunt to polite; role-play. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `informal-messages`
- **Form:** εσύ, short forms, abbreviations, emoji, often no accents.
- **Use:** chats with friends. Register boundary: never in work email.
- **Pitfalls:** Crossing the register boundary (never in work email), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** reply to a chat; accent omission accepted here. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `address-and-name-days`
- **Form:** κύριε / κυρία + first name (vocative), nicknames, name-day wishes.
- **Use:** addressing people; name-day calls. Register boundary: κύριε + first name is respectful-familiar; surname is formal.
- **Pitfalls:** Crossing the register boundary (κύριε + first name is respectful-familiar; surname is formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** choose the address form; name-day message; prerequisite `vocative-case` added this session. Mastery: profile F.
- **Sources:** [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

## B1

### `passive-aorist-and-future`
- **Form:** -θηκα past; θα / να + -θώ, -θείς… (perfective middle-passive).
- **Use:** passive and middle events in past and future; also for deponents.
- **Pitfalls:** active aorist for middle verbs; stress on -θηκα forms.
- **Teach and prove:** paradigm tiles; news-headline recognition; narration. Mastery: profile G.
- **Sources:** HMP [I]; CGL B1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `verb-stem-classes`
- **Form:** -ώνω → -ωσ-, -ίζω → -ισ- (some -ιξ-), -εύω → -εψ- (learned -ευσ- for recognition), -άζω → -ασ- (some -αξ-), -άω/-ώ → -ησ- by default, with listed subclasses in -ασ- (the γέλασα type) and -εσ- (the μπόρεσα type); the rest are in `irregular-aorists`.
- **Use:** predicting perfective stems of new verbs.
- **Pitfalls:** over-generalising (the irregulars are separate).
- **Teach and prove:** predict-the-stem for unseen regular verbs; mastery = 80% on 20 new verbs. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `perfect-tenses`
- **Form:** έχω / είχα + invariable form in -ει (the old infinitive); θα έχω for the future perfect (recognition; re-described this session).
- **Use:** experience and result; much less used than English present perfect.
- **Pitfalls:** en, es, fr, pt-BR: overusing the perfect where the aorist is normal.
- **Teach and prove:** choose aorist vs perfect; recognition of θα έχω. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `conditionals`
- **Form:** αν + present/perfective + θα; αν + imperfect + θα + imperfect (unreal); past perfect for past unreal.
- **Use:** real and unreal conditions.
- **Pitfalls:** θα inside the αν-clause (en, fr).
- **Teach and prove:** complete-the-condition items; advice tasks. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `na-clauses-extended`
- **Form:** για να (purpose), να (wishes, indirect commands), ας (let's, let him).
- **Use:** extends the να-system.
- **Pitfalls:** για without να for purpose; ας with the wrong stem.
- **Teach and prove:** purpose and wish items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `reported-speech`
- **Form:** ότι / πως; αν; question words; να for requests; tenses kept.
- **Use:** reporting statements, questions, requests.
- **Pitfalls:** en, fr: backshifting tenses.
- **Teach and prove:** report-what-they-said items (label frames). Mastery: profile G.
- **Sources:** CGL B1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `relative-o-opoios`
- **Form:** ο οποίος / η οποία / το οποίο, with prepositions and genitive (του οποίου).
- **Use:** formal relative, written and after prepositions.
- **Pitfalls:** agreement with the antecedent vs case in the clause.
- **Teach and prove:** convert που to ο οποίος in written items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `gerund-ontas`
- **Form:** -οντας / -ώντας, invariable; clitics after it.
- **Use:** while / by doing; same subject.
- **Pitfalls:** different subject from main clause (en).
- **Teach and prove:** combine actions; recognition in narratives. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `participle-menos`
- **Form:** -μένος/-η/-ο.
- **Use:** states as adjectives (tired, closed, married).
- **Pitfalls:** confusing with the active.
- **Teach and prove:** sign reading; describe states. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `indefinite-negative-pronouns`
- **Form:** κανένας, τίποτα, πουθενά, ποτέ (with δεν); κάποιος, κάτι, κάπου, κάποτε.
- **Use:** negative concord and indefinites.
- **Pitfalls:** en: single negation; κανένας agreement.
- **Teach and prove:** answer-in-the-negative items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `irregular-nouns`
- **Form:** -άδες / -ηδες plurals, neuter -ος (-ους), -μα (-ματα), feminine -ος.
- **Use:** frequent irregular types.
- **Pitfalls:** regularising plurals.
- **Teach and prove:** plural/genitive production for 30 frequent irregulars. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `irregular-adjectives`
- **Form:** πολύς; -ύς/-ιά/-ύ; -ής/-ής/-ές; two-ending adjectives.
- **Use:** frequent adjectives outside the -ος pattern.
- **Pitfalls:** πολύ vs πολύς mixups.
- **Teach and prove:** agreement items. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `clitic-doubling-and-topics`
- **Form:** fronted object + resumptive clitic; doubled indirect objects.
- **Use:** topic marking, very frequent in speech.
- **Pitfalls:** omitting the clitic (es partly positive; en, zh-Hans).
- **Teach and prove:** listening identification; rewrite object-first with clitic. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `connectors-with-na`
- **Form:** πριν (να), χωρίς να, μέχρι να, αντί να.
- **Use:** before, without, until, instead of.
- **Pitfalls:** μέχρι with indicative for future events.
- **Teach and prove:** connector + stem choice. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `time-and-concession-clauses`
- **Form:** μόλις, ενώ, αφού, καθώς, αν και, παρόλο που.
- **Use:** as soon as, while/whereas, since/after, as, although.
- **Pitfalls:** αφού ambiguity (since vs after).
- **Teach and prove:** choose the connector in narratives. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `reflexive-eaftos`
- **Form:** ο εαυτός μου/σου/του… in the needed case; masculine for all speakers.
- **Use:** reflexive object where the middle voice is not used; emphasis on the self.
- **Pitfalls:** using it where a middle verb is normal (es, fr transfer se); feminine article for female speakers.
- **Teach and prove:** middle vs ο εαυτός choice items. FW εαυτό rank 316 [V computed]. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `paired-conjunctions`
- **Form:** και…και, ούτε…ούτε (+ δεν), είτε…είτε, ή…ή, όχι μόνο…αλλά και, ούτε καν.
- **Use:** both/neither/either, not only, not even.
- **Pitfalls:** dropping δεν with ούτε (fr ni…ni transfer helps; en no).
- **Teach and prove:** combine-facts items. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `mipos-and-fear-clauses`
- **Form:** μήπως in questions and offers; φοβάμαι + μήπως / μην / να μην.
- **Use:** tentative, polite questions (by any chance) and worries.
- **Pitfalls:** reading μήπως as negation; overuse in direct questions.
- **Teach and prove:** soften-this-question items; FW rank 311 [V computed]. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `modal-past-and-conditional`
- **Form:** έπρεπε να, θα έπρεπε να, θα μπορούσε να, θα ήθελα να, with imperfect or past perfect for unreal past.
- **Use:** advice, regret, polite wishes, missed chances.
- **Pitfalls:** en: "should have" with an aorist; all: stem/aspect choice.
- **Teach and prove:** advice and regret items. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `equality-and-absolute-superlative`
- **Form:** τόσο…όσο, σαν, όπως, ίδιος με; -ότατος / -έστατος; πάρα πολύ; κατά πολύ.
- **Use:** equality, very high degree, by far.
- **Pitfalls:** σαν + nominative vs accusative; over-forming -ότατος.
- **Teach and prove:** comparison of three items. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `result-clauses-oste`
- **Form:** ώστε, ώστε να, τόσο…που, έτσι ώστε.
- **Use:** result and intended result.
- **Pitfalls:** ώστε without να for purpose-like results.
- **Teach and prove:** combine cause and result. FW ώστε rank 391 [V computed]. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `word-order-and-focus`
- **Form:** SVO and VS(O) neutral orders; focus fronting with main stress; pseudo-cleft αυτό που … είναι.
- **Use:** new subjects after the verb, contrastive focus at the front.
- **Pitfalls:** en, fr, zh-Hans: rigid SVO; misreading VS as a question.
- **Teach and prove:** listening: what is new/contrasted; reorder tiles with stress marks. Added this session. The link to `rhythm-and-sentence-stress` is taught, not a prerequisite (pronunciation cannot be proved, D8). Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `work-and-study-vocab`
- **Form:** jobs, workplaces, applications, schools, the national exams (Πανελλήνιες as label). Size and band: ~100 lemmas, ranks 2,000–4,000.
- **Use:** Jobs, workplaces, applications, schools, universities and the national exams.
- **Pitfalls:** The traps are the data each entry must carry: article, learned/popular flag; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** CV reading; talk about studies. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `technology-internet-vocab`
- **Form:** devices, apps, online services; English loans. Size and band: ~80 lemmas.
- **Use:** Devices, apps and online services, with the English loans and their gender.
- **Pitfalls:** The traps are the data each entry must carry: loan gender (mostly neuter), invariable flag; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** app settings reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `housing-vocab`
- **Form:** renting, flats, apartment building, utilities, neighbours. Size and band: ~70 lemmas.
- **Use:** Renting, flats, apartment buildings, utilities and neighbours.
- **Pitfalls:** The traps are the data each entry must carry: article; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** listing ads reading; complaint to landlord. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-admin-vocab`
- **Form:** tax number (ΑΦΜ as label), documents, banks, forms. Size and band: ~70 lemmas; many acronyms.
- **Use:** Tax numbers, documents, banks, forms and official letters.
- **Pitfalls:** The traps are the data each entry must carry: acronym expansion, register; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** form-filling items. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `false-friends`
- **Form:** international words of Greek origin with different modern meanings, keyed by native language. Size and band: ~40 per native language.
- **Use:** Words that look like international words of Greek origin but mean something else in Modern Greek, keyed by native language.
- **Pitfalls:** The traps are the data each entry must carry: the misleading native-language word, the Greek meaning; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** meaning-choice items per native language. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; contrast notes, map §5 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `learned-word-families`
- **Form:** roots, prefixes, suffixes shared with international vocabulary. Size and band: ~60 morphemes.
- **Use:** Recurring roots, prefixes and suffixes, many shared with international vocabulary, used to guess new words.
- **Pitfalls:** The traps are the data each entry must carry: meaning, typical words, stress behaviour; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** guess-the-meaning from parts. Mastery: profile V.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `expressive-suffixes-and-repetition`
- **Form:** augmentatives and pejoratives (-άρα, -αρος, -ούκλα as labels) and repeated adverbs (σιγά σιγά type). Size and band: ~25 suffix uses and ~15 repeated adverbs; σιγά rank 1,131 [V computed].
- **Use:** Augmentative and pejorative suffixes (-άρα, -αρος and others) and the attitude they carry, and repeated adverbs for gradualness or intensity (the σιγά σιγά type).
- **Pitfalls:** The traps are the data each entry must carry: base, attitude (affectionate, mocking, intensifying), register; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** attitude identification in clips; recognition first, use in chat later. Added this session. Mastery: profile V.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `confusable-verbs`
- **Form:** Verb pairs and groups learners confuse, as labels: ξέρω and γνωρίζω (ξέρω: the everyday know, for facts, skills and people; γνωρίζω: know a person or place, get to know or meet, and a more formal know for facts), φέρνω and παίρνω (bring; take, also get, buy and call), φεύγω and αφήνω (leave a place, intransitive; leave something behind or let), μένω (stay, and live somewhere). Size and band: ~12 lemmas; the first-person forms rank ξέρω 51, γνωρίζω 688, φεύγω 913, παίρνω 936, αφήνω 1,740, μένω 1,854 and φέρνω 4,035 among word forms in `el_50k.txt` (other forms of each verb rank higher or lower) [V computed, 9 Dec 2026].
- **Use:** Everyday talk about people one knows, errands, travel and where one lives; each verb is learnt with its frame (object or none, σε or από) [I].
- **Pitfalls:** The traps are the native-language splits: en know (one verb) against ξέρω and γνωρίζω, and es saber/conocer, pt-BR saber/conhecer and fr savoir/connaître mapped too strictly onto them (ξέρω also takes a person as object in every register, so it is never marked wrong there); es and pt-BR llevar/levar and traer/trazer against φέρνω and παίρνω (taking something to a place is usually πάω or πηγαίνω with an object, not παίρνω); en leave (one verb) against φεύγω and αφήνω (fr partir and laisser split the same way, a positive transfer; fr quitter is φεύγω από for a place and αφήνω for a person); en live, es vivir and fr vivre against μένω, the usual verb for where one lives (ζω is about being alive or a way of life, and is also heard for where one lives, so it is accepted) [I].
- **Teach and prove:** Contrast cards from clips (pick the verb for the situation: recognition), typed fill-in with the right verb and frame (recall and productive use); both stems of each verb, since they are frequent in the past (`two-stems-aspect`). Mastery: profile V.
- **Sources:** HMP [I]; added in the STANDARD.md migration (domain `v-confusable-verbs`) *(judgement)*; not seen by the two reviewers, see `reviews/el.md` "Post-review changes (migration)" [V-doc: reviews/el.md]

### `fast-speech-elision`
- **Form:** dropped vowels and apostrophe forms (σ', θ' as labels) in fast speech.
- **Use:** Dropped vowels and contractions of fast speech (pronoun plus verb, θα plus verb), recognised and, in casual speech, used.
- **Pitfalls:** Hard for: all listeners.
- **Teach and prove:** Scoring: listening items scored; production feedback only. Minimal-pair families: full vs elided form by label. Mastery: profile P.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `rhythm-and-sentence-stress`
- **Form:** phrase accent on new information; clitics unstressed.
- **Use:** Phrase rhythm, the main accent on new information, and unstressed pronouns leaning on the verb.
- **Pitfalls:** Hard for: en (stressing pronouns), fr (final stress).
- **Teach and prove:** shadowing; identify-the-accented-word. Mastery: profile P. Scoring: feedback only.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `discourse-particles`
- **Form:** λοιπόν, δηλαδή, άντε, μωρέ, ρε, βρε, ε, καλά.
- **Use:** everyday conversation attitude. Register boundary: ρε/μωρέ among intimates; δηλαδή neutral.
- **Pitfalls:** Crossing the register boundary (ρε/μωρέ among intimates; δηλαδή neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** attitude choice in clips; ρε rank 468 [V computed]. Mastery: profile F.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `spoken-fillers`
- **Form:** ε, εμ, ας πούμε, ξέρεις, κάπως.
- **Use:** buying time. Register boundary: neutral spoken.
- **Pitfalls:** Crossing the register boundary (neutral spoken), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** use two fillers in a monologue. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `idioms`
- **Form:** ~60 high-frequency idioms taught as units.
- **Use:** everyday conversation. Register boundary: each tagged neutral/informal.
- **Pitfalls:** Crossing the register boundary (each tagged neutral/informal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** meaning from context; use in chat. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `sequencing-a-story`
- **Form:** πρώτα, μετά, ύστερα, στο τέλος; aspect carries the sequence.
- **Use:** film plot, story. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** retell a clip in order. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `expressing-opinion`
- **Form:** νομίζω ότι, πιστεύω ότι, κατά τη γνώμη μου, για μένα.
- **Use:** opinions with reasons. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** opinion with two reasons. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `cause-and-consequence`
- **Form:** γιατί, επειδή, αφού, οπότε, γι' αυτό.
- **Use:** reasons and results. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** connect cause and effect. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `complaints-and-problems`
- **Form:** stating the problem with πρόβλημα + με, the verb λειτουργώ under negation, the polite request θα μπορούσατε + να.
- **Use:** service problems. Register boundary: polite plural.
- **Pitfalls:** Crossing the register boundary (polite plural), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** complaint role-play. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `hopes-plans-ambitions`
- **Form:** ελπίζω να/ότι, σκοπεύω να, θα ήθελα να, ονειρεύομαι να.
- **Use:** future plans. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** talk about plans. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `online-comments-and-replies`
- **Form:** reply openers, clarification requests.
- **Use:** comment threads. Register boundary: informal; Greeklish recognised.
- **Pitfalls:** Crossing the register boundary (informal; Greeklish recognised), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** reply to a comment. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `summarising-a-short-text`
- **Form:** λέει + ότι with the text as subject; the in-short connector (με λίγα λόγια as a fixed label).
- **Use:** passing on a short clear text. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** summary of a short article. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `checking-understanding`
- **Form:** δηλαδή; the verb εννοώ + ότι; a polite repeat request built from μπορείτε + να + the verb for repeat.
- **Use:** confirming details. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** clarification dialogues. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `informal-go-between`
- **Form:** λέει ότι, ρωτάει αν, θέλει να.
- **Use:** relaying between two people. Register boundary: εσύ/εσείς shift when addressing each party.
- **Pitfalls:** Crossing the register boundary (εσύ/εσείς shift when addressing each party), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** three-party mediation. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `formal-register`
- **Form:** opening Αξιότιμε/Αγαπητέ κύριε, closing Με εκτίμηση as labels.
- **Use:** formal emails and letters. Register boundary: never with friends.
- **Pitfalls:** Crossing the register boundary (never with friends), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** write a formal email. Mastery: profile F.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; CGL B1 [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `spoken-vs-written-greek`
- **Form:** contractions, particles, topic-first in speech; learned words in writing.
- **Use:** speech vs text. Register boundary: described, not ranked.
- **Pitfalls:** Crossing the register boundary (described, not ranked), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** classify spoken vs written features. Mastery: profile F.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `greeklish-recognition`
- **Form:** phonetic vs visual Greeklish conventions (number and letter substitutions).
- **Use:** comments, chats. Register boundary: informal online only; Okiri answers typed in Greek.
- **Pitfalls:** Crossing the register boundary (informal online only; Okiri answers typed in Greek), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** read Greeklish and rewrite in Greek. Mastery: profile F.
- **Sources:** [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `swearing-recognition-basics`
- **Form:** the most frequent swear filler (FW rank 1,500 [V computed]) and a handful of common insults, named in the app's content safety layer, not here.
- **Use:** films and friends' talk. Register boundary: filler among close friends vs insult elsewhere; **recognition only**, no production items.
- **Pitfalls:** Crossing the register boundary (filler among close friends vs insult elsewhere; **recognition only**, no production items), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** classify as filler or insult in context; feeds `strong-language-awareness` (C1). Added this session. Mastery: profile R.
- **Sources:** FW [V computed: rank 1,500 in `el_50k.txt`]; *(judgement)*; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

## B2

### `learned-forms-in-news`
- **Form:** learned endings (-εως, -ούς, -ων genitives), adverbs in -ως, fixed old case forms.
- **Use:** news, official text; rare in conversation.
- **Pitfalls:** producing learned forms in speech (sounds stiff).
- **Teach and prove:** reading-first; **recognition only at B2** (map row flagged; grammar, so it needs the FE-21 exemption entry in the index); production is proved at C1 inside `learned-syntax-in-writing` *(judgement)*. Mastery: profile R.
- **Sources:** TRI [I]; HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `learned-participles`
- **Form:** -όμενος / -ούμενος; active -ων/-ουσα/-ον (recognition).
- **Use:** formal and news language.
- **Pitfalls:** confusing with -μένος.
- **Teach and prove:** headline and article reading. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `nominalisation`
- **Form:** -ση, -μός, -μα from verbs; το να + verb.
- **Use:** noun-heavy formal style.
- **Pitfalls:** gender of -ση (feminine) and -μα (neuter).
- **Teach and prove:** verb-to-noun transforms. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `concessive-clauses`
- **Form:** έστω κι αν, ακόμα κι αν, όσο κι αν.
- **Use:** even if, however much.
- **Pitfalls:** mood/stem after each.
- **Teach and prove:** argument items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `conditionals-mixed`
- **Form:** past perfect forms in unreal past; mixed time; θα + imperfect for supposition.
- **Use:** hypothetical reasoning.
- **Pitfalls:** θα in both clauses.
- **Teach and prove:** complete-the-reasoning items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `epistemic-modality`
- **Form:** μπορεί να, πρέπει να, θα (supposition), φαίνεται ότι, λέγεται ότι; reportative λέει.
- **Use:** degree of certainty and hearsay (Greek's evidential strategy, lexical).
- **Pitfalls:** πρέπει να read only as obligation.
- **Teach and prove:** certainty ranking items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `learned-prepositions`
- **Form:** κατά, προς, υπέρ, διά, παρά, λόγω, with genitive or accusative.
- **Use:** news and official text.
- **Pitfalls:** wrong case after each.
- **Teach and prove:** reading and case choice. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `correlatives`
- **Form:** όποιος, ό,τι, όπου, όσο, όπως.
- **Use:** whoever, whatever, wherever, as much as.
- **Pitfalls:** ό,τι vs ότι spelling (comma).
- **Teach and prove:** spelling and meaning items. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `aspect-nuances`
- **Form:** aspect in prohibitions, wishes, polite requests, after modals; phase verbs (start, stop, keep on, as labels: αρχίζω, σταματάω, συνεχίζω) followed by να and the imperfective (added in the migration, [I]).
- **Use:** fine choices (one-off vs general prohibition).
- **Pitfalls:** perfective everywhere after modals; the perfective after a phase verb (en, fr, es learners) [I].
- **Teach and prove:** contrast pairs by label. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `verbal-adjectives`
- **Form:** -τός, -τέος (learned).
- **Use:** possibility and obligation in fixed use.
- **Pitfalls:** none frequent; recognition mostly.
- **Teach and prove:** reading. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `passive-in-news`
- **Form:** agentless passive, impersonal reporting (αναφέρεται ότι type as label).
- **Use:** news and reports.
- **Pitfalls:** looking for an agent phrase.
- **Teach and prove:** news reading questions. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `complementiser-choice`
- **Form:** ότι / πως, να, που, μήπως after verbs.
- **Use:** facts vs wishes vs emotive facts vs fears; perception verbs with να or που.
- **Pitfalls:** ότι after emotion verbs (all); να after verbs of saying.
- **Teach and prove:** choose-the-clause items across 30 verbs. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `causative-and-reciprocal`
- **Form:** βάζω / κάνω / αφήνω + object + να; -ίζω / -ώνω causatives; middle reciprocals, ο ένας τον άλλο, αλληλο-.
- **Use:** make, have, let someone do; each other.
- **Pitfalls:** en "make" calque with direct verb; es, fr hacer/faire + infinitive transfer.
- **Teach and prove:** transform items. Added this session. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `news-and-media-vocab`
- **Form:** broadcast, press, online media. Size and band: ~120 lemmas, ranks 3,000–5,000 (news corpora weight).
- **Use:** Broadcast, press and online media vocabulary.
- **Pitfalls:** The traps are the data each entry must carry: learned/popular flag; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** news reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `society-politics-vocab`
- **Form:** institutions, elections, law, social questions in neutral wording. Size and band: ~120 lemmas.
- **Use:** Institutions, elections, law and social questions, in neutral wording.
- **Pitfalls:** The traps are the data each entry must carry: acronyms, neutrality note; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** reading with neutral summaries. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `business-and-economy-vocab`
- **Form:** companies, labour market, tourism, shipping, finance. Size and band: ~120 lemmas.
- **Use:** Companies, the labour market, tourism, shipping and finance.
- **Pitfalls:** The traps are the data each entry must carry: learned/popular flag; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** report reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `science-environment-vocab`
- **Form:** climate, fires, floods, energy, research. Size and band: ~100 lemmas.
- **Use:** Climate, fires and floods, energy, health research and technology in the news.
- **Pitfalls:** The traps are the data each entry must carry: international root link; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** article reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `arts-culture-vocab`
- **Form:** literature, film, music (incl. rebetiko), theatre, reviews. Size and band: ~100 lemmas.
- **Use:** Literature, film, music, theatre and reviews.
- **Pitfalls:** The traps are the data each entry must carry: article; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** review writing. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `word-building`
- **Form:** prefixes, suffixes, compounds with the linking -ο-. Size and band: ~80 patterns.
- **Use:** Prefixes, suffixes and compounds for understanding and forming new words.
- **Pitfalls:** The traps are the data each entry must carry: meaning, stress effect; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** build and parse words. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `contrastive-focus`
- **Form:** moved accent for correction and contrast.
- **Use:** Moving the main accent and pitch for contrast and correction.
- **Pitfalls:** Hard for: zh-Hans, fr.
- **Teach and prove:** correct-the-statement shadowing. Mastery: profile P. Scoring: feedback only.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `stress-shift-in-inflection`
- **Form:** stress moves in genitives, plurals, imperfect and aorist.
- **Use:** The patterns that move stress in genitives, plurals and verb forms, so new forms are stressed right.
- **Pitfalls:** Hard for: all.
- **Teach and prove:** Scoring: reliable in typed and spelling items (accent position); spoken stress is not scored until a prosody scorer exists (§3). Minimal-pair families: base vs genitive plural forms by label. Mastery: profile P.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `argument-connectors`
- **Form:** επιπλέον, ωστόσο, εξάλλου, συνεπώς, τέλος.
- **Use:** argumentative text and talk. Register boundary: written-neutral.
- **Pitfalls:** Crossing the register boundary (written-neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** connect an argument. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `concession-and-opposition`
- **Form:** a concession frame with ότι followed by ωστόσο; the on-the-other-hand connector (από την άλλη as a fixed label).
- **Use:** conceding and opposing. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** two-sided paragraph. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `facilitating-a-discussion`
- **Form:** opinion invitations with the plural of λέω, offers with θα ήθελε + να, adding with the verb προσθέτω after να.
- **Use:** keeping talk moving. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** moderate a simulated discussion. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `hedging-and-nuance`
- **Form:** μάλλον, ίσως, θα έλεγα, κάπως.
- **Use:** softening claims. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** soften strong claims. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `online-collaboration`
- **Form:** reply-linking, task assignment frames.
- **Use:** online group work. Register boundary: semi-formal.
- **Pitfalls:** Crossing the register boundary (semi-formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** shared-doc tasks. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `polite-disagreement`
- **Form:** partial-agreement opener (ναι + αλλά), the verb συμφωνώ with a softening degree word, conceding with the δίκιο idiom (labels, not lines).
- **Use:** disagreeing; lively overlap is normal. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** disagreement role-play. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `reformulating`
- **Form:** δηλαδή, με άλλα λόγια, εννοώ.
- **Use:** clarifying. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** rephrase items. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `relaying-detailed-arguments`
- **Form:** reporting verbs (υποστηρίζω, θεωρώ, αναφέρω) + ότι, with the source named.
- **Use:** passing on complex texts. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** mediation from an article. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `structuring-an-argument`
- **Form:** καταρχάς, στη συνέχεια, συμπερασματικά.
- **Use:** essay, presentation. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** structured essay. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `verb-noun-collocations`
- **Form:** παίρνω απόφαση, κάνω λάθος, δίνω εξετάσεις type pairs as labels.
- **Use:** formal and everyday text. Register boundary: each tagged.
- **Pitfalls:** Crossing the register boundary (each tagged), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** match verb and noun. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `professional-writing-register`
- **Form:** standard openings and closings, neutral tone.
- **Use:** work emails, reports. Register boundary: professional.
- **Pitfalls:** Crossing the register boundary (professional), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** write a report email. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `everyday-colloquial-greek`
- **Form:** slang, exclamations, casual syntax.
- **Use:** films, conversation. Register boundary: informal.
- **Pitfalls:** Crossing the register boundary (informal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** classify and paraphrase colloquial lines (clips only). Mastery: profile O.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `diglossia-awareness`
- **Form:** doublets, history of Katharevousa and Demotic (until 1976).
- **Use:** learned vs popular forms side by side. Register boundary: neutral description, no ranking.
- **Pitfalls:** Crossing the register boundary (neutral description, no ranking), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** identify which form a text needs. Mastery: profile O.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

## C1

### `learned-syntax-in-writing`
- **Form:** participial and nominal style, learned connectors, long sentences.
- **Use:** academic, legal, journalistic writing.
- **Pitfalls:** mixing learned and colloquial forms.
- **Teach and prove:** rewrite plain to formal; production at C1. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `colloquial-syntax`
- **Form:** ellipsis, afterthoughts, topic-comment.
- **Use:** relaxed speech.
- **Pitfalls:** over-formal speech.
- **Teach and prove:** identify and use in dialogue. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `agreement-and-stress-edge-cases`
- **Form:** doublets, variable genitives, mixed-gender agreement, titles.
- **Use:** fine accuracy.
- **Pitfalls:** natives vary too; accept variants.
- **Teach and prove:** edge-case items with accepted variants. Mastery: profile G.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `academic-lexicon`
- **Form:** reports, essays, lectures. Size and band: ~300 lemmas, ranks 5,000–8,000.
- **Use:** General academic vocabulary of reports, essays and lectures.
- **Pitfalls:** The traps are the data each entry must carry: learned/popular flag; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** academic reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `proverbs-and-references`
- **Form:** proverbs, songs, films, literature allusions. Size and band: ~80 items.
- **Use:** Proverbs, songs, films and literature that people allude to.
- **Pitfalls:** The traps are the data each entry must carry: source, meaning, register; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** meaning from context. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `synonym-precision`
- **Form:** near-synonyms, learned/popular doublets. Size and band: ~100 sets.
- **Use:** Near-synonyms, including learned and popular doublets, and their differences.
- **Pitfalls:** The traps are the data each entry must carry: register, connotation; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** choose the best word. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `slang-and-youth-lexicon`
- **Form:** current informal words, English loans and English mixed into Greek speech and chat (code-switching); **recognition only** (map row flagged). Size and band: ~100 items, refreshed yearly.
- **Use:** Current informal words from vlogs, music and chats, including English loans and English mixed into Greek speech and chat (code-switching), with their age and how long they are likely to last; recognition only.
- **Pitfalls:** The traps are the data each entry must carry: age group, date seen, shelf-life note; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** recognition in clips. Mastery: profile R.
- **Sources:** [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `fixed-learned-phrases`
- **Form:** older Greek phrases used whole. Size and band: ~60 items.
- **Use:** Older Greek phrases still used whole in speech and writing, understood and used where natives use them.
- **Pitfalls:** The traps are the data each entry must carry: origin, register; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** recognise and use appropriately. Mastery: profile V.
- **Sources:** TRI [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `expressive-intonation`
- **Form:** surprise, irony, impatience, emphasis.
- **Use:** Intonation for surprise, irony, impatience and emphasis.
- **Pitfalls:** Hard for: all.
- **Teach and prove:** identify attitude. Mastery: profile P. Scoring: feedback only.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `regional-pronunciation-recognition`
- **Form:** northern vowel loss and raising, Cretan and Cypriot palatals.
- **Use:** Northern vowel loss and raising, Cretan and Cypriot palatals, and other regional colour, followed without effort.
- **Pitfalls:** Hard for: all.
- **Teach and prove:** comprehension of regional clips. Mastery: profile P. Scoring: listening items only; never penalised.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `debate-and-persuasion`
- **Form:** anticipating objections, persuasive connectors.
- **Use:** arguing a case. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** debate simulation. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `explaining-cultural-references`
- **Form:** paraphrase frames.
- **Use:** explaining to outsiders. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** explain a reference. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `idiomatic-fluency`
- **Form:** idioms, particles, fixed expressions.
- **Use:** natural conversation. Register boundary: matched.
- **Pitfalls:** Crossing the register boundary (matched), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** free conversation rating. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `irony-and-understatement`
- **Form:** ironic καλά, σιγά as labels.
- **Use:** teasing, irony. Register boundary: informal.
- **Pitfalls:** Crossing the register boundary (informal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** detect irony in clips. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `steering-a-discussion`
- **Form:** summarising, inviting.
- **Use:** leading groups. Register boundary: both.
- **Pitfalls:** Crossing the register boundary (both), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** lead a discussion. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `storytelling-and-anecdote`
- **Form:** the historic present, the quotative λέει, ξαφνικά.
- **Use:** vivid stories; historic present. Register boundary: informal.
- **Pitfalls:** Crossing the register boundary (informal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** tell an anecdote. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `synthesis-of-sources`
- **Form:** σύμφωνα με, όπως αναφέρει.
- **Use:** combining sources. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** synthesis task. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `wordplay-and-humour`
- **Form:** pun types.
- **Use:** puns, learned/popular play, comedy styles. Register boundary: informal.
- **Pitfalls:** Crossing the register boundary (informal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** explain a pun. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `written-cohesion`
- **Form:** reference words, connectors, ο οποίος.
- **Use:** long texts. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** cohesive essay. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `register-switching`
- **Form:** formal ↔ colloquial markers.
- **Use:** moving across registers. Register boundary: all.
- **Pitfalls:** Crossing the register boundary (all), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** rewrite in two registers. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `online-tone-and-register`
- **Form:** εσύ/εσείς online norms.
- **Use:** platforms and audiences. Register boundary: platform-specific.
- **Pitfalls:** Crossing the register boundary (platform-specific), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** adapt a post. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `strong-language-awareness`
- **Form:** strength scale, context.
- **Use:** swearing and insults. Register boundary: **recognition only** (map row flagged); production never prompted.
- **Pitfalls:** Crossing the register boundary (**recognition only** (map row flagged); production never prompted), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** rate strength; prerequisite `swearing-recognition-basics` added this session. Mastery: profile R.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `literary-and-journalistic-register`
- **Form:** genre conventions.
- **Use:** literary prose, quality journalism. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** reading analysis. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `official-style`
- **Form:** administrative formulas.
- **Use:** official letters, contracts. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** explain an official letter in plain Greek. Mastery: profile O.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `cypriot-greek-awareness`
- **Form:** palatal and geminate sounds, frequent Cypriot words and forms.
- **Use:** Cypriot media. Register boundary: a variety in its own right; **recognition only** (map row flagged), never marked wrong.
- **Pitfalls:** Crossing the register boundary (a variety in its own right; **recognition only** (map row flagged), never marked wrong), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** comprehension of Cypriot clips. Mastery: profile R.
- **Sources:** [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

## C2

### `polytonic-and-older-orthography`
- **Form:** breathings, grave and circumflex, iota subscript.
- **Use:** older books, church texts; **recognition only**.
- **Pitfalls:** reading marks as sounds.
- **Teach and prove:** reading items; NFC normalisation maps oxia to tonos [V-doc: brief §E.3]. Mastery: profile R.
- **Sources:** MON [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `katharevousa-texts`
- **Form:** learned morphology and syntax of the pre-1976 standard.
- **Use:** older legal, press, literary texts; **recognition only** (map row flagged; grammar, so it needs the FE-21 exemption entry in the index).
- **Pitfalls:** misparsing archaic forms.
- **Teach and prove:** comprehension questions. Mastery: profile R.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `stylistic-word-order`
- **Form:** marked orders across long sentences.
- **Use:** rhythm and emphasis.
- **Pitfalls:** unmotivated reordering.
- **Teach and prove:** style rewriting. Mastery: profile G.
- **Sources:** HMP [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `connotation-and-nuance`
- **Form:** connotations of near-synonyms. Size and band: open set, ranks 8,000+.
- **Use:** The connotations of near-synonyms, including learned versus popular choices.
- **Pitfalls:** The traps are the data each entry must carry: connotation, register; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** choose for effect. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `rare-and-literary-lexicon`
- **Form:** rare, literary, dated words. Size and band: to ~12,000+ lemmas cumulative.
- **Use:** Rare, literary and dated words met in literature and essays.
- **Pitfalls:** The traps are the data each entry must carry: era, register; an entry learnt without them is the usual source of error [I].
- **Teach and prove:** literary reading. Mastery: profile V.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `prosody-for-precision`
- **Form:** full control of stress and melody.
- **Use:** Full control of stress, rhythm and melody for fine distinctions.
- **Pitfalls:** Hard for: all.
- **Teach and prove:** performance reading. Mastery: profile P. Scoring: feedback only.
- **Sources:** ARV [I]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `regional-accents`
- **Form:** regional and Cypriot speech at natural speed.
- **Use:** Following regional and Cypriot speech at natural speed.
- **Pitfalls:** Hard for: all.
- **Teach and prove:** comprehension. Mastery: profile P. Scoring: listening only.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `allusion-and-wordplay`
- **Form:** literary and song allusions.
- **Use:** allusions and sophisticated play. Register boundary: all.
- **Pitfalls:** Crossing the register boundary (all), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** explain and produce. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `building-consensus`
- **Form:** consensus frames.
- **Use:** complex group decisions. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** mediation simulation. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `explaining-how-a-text-works`
- **Form:** analysis frames.
- **Use:** analysing slant and irony. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** text analysis. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `fine-modification`
- **Form:** particles and degree words.
- **Use:** fine shades of meaning. Register boundary: all.
- **Pitfalls:** Crossing the register boundary (all), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** paraphrase with nuance. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `genre-conventions`
- **Form:** genre structures.
- **Use:** reports, reviews, essays, letters. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** genre writing. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `managing-online-friction`
- **Form:** de-escalation frames.
- **Use:** online conflict. Register boundary: platform-specific.
- **Pitfalls:** Crossing the register boundary (platform-specific), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** defuse a thread. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `self-repair-and-restructuring`
- **Form:** restructuring frames.
- **Use:** fluent repair. Register boundary: all.
- **Pitfalls:** Crossing the register boundary (all), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** monologue rating. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `social-meaning-of-variation`
- **Form:** regional, social, generational markers.
- **Use:** what variation signals. Register boundary: no ranking of speakers.
- **Pitfalls:** Crossing the register boundary (no ranking of speakers), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** discuss a clip. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `institutional-and-diplomatic-register`
- **Form:** formal public speech conventions.
- **Use:** institutions, diplomacy. Register boundary: formal.
- **Pitfalls:** Crossing the register boundary (formal), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** formal statement writing. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

### `cross-cultural-mediation`
- **Form:** hospitality, directness, time, family.
- **Use:** Greek-speaking and other communities. Register boundary: neutral.
- **Pitfalls:** Crossing the register boundary (neutral), and translating the frame word for word from the native language instead of learning it as a unit [I].
- **Teach and prove:** mediation scenario. Mastery: profile O.
- **Sources:** CEFR can-do layer [V-doc: can-do.md]; teaching note by the author and resolver passes, checked by two AI reviewers [V-doc: reviews/el.md]

## Open questions and owner decisions

Kept from the interim notes. Each open item is now an **owner** row in `reviews/el.md` and a
judgement call in the map (§6 items 12–22).

1. **FrequencyWords licence wording in the map and brief.** The content is CC BY-SA 4.0 [V
   today, re-read by the resolver]. **Map §7 corrected by the resolver.** `docs/languages/el.md`
   §2.1 row 4 and S13 still say "Repository MIT": open for the brief's owner (not this session's
   file).
1a. **Deviation from brief §2.1 and `vocabulary-frequency-plan.md` §1.3** (logged by the resolver,
   after Reviewer B, B6). The brief makes pool captions and Scribe transcripts primary and
   FrequencyWords "Check only"; the plan's §1.3 item 6 (written for French) says not to use
   wordfreq or raw FrequencyWords. Here FrequencyWords is used **lemmatised and normalised (not
   raw)** as the **interim** primary until the pool counts reach 2M words, then it drops back to a
   check; wordfreq is used only as a library-side cross-check, knowing its data is no longer
   updated. Owner to confirm.
2. **Leipzig terms** need a human browser visit (bot challenge); until then Leipzig is not used.
3. **Script-concept count in the index.** `curriculum/README.md` says "15 script-track concepts"
   for el; the map has 14 `script-` ids plus `alphabet-and-spelling-aloud`, which
   `non-latin-foundation.md` §2.1 counts as 15. Harmless, but the index wording could say so.
4. **Index counts.** `curriculum/README.md` still lists el at 220 concepts (69/39/38/32/25/17);
   the map was 240 (71/46/47/34/25/17) and is 241 (71/46/48/34/25/17) after the migration. Not my
   file to change; flag for the index owner.
5. **Recognition-only list.** After the resolver pass, nine el concepts are flagged "recognition
   only" in the map: `script-handwritten-forms`, `polytonic-and-older-orthography` (already in the
   index), and new: `katharevousa-texts`, `learned-forms-in-news` (grammar, need the FE-21
   exemption), `swearing-recognition-basics`, `strong-language-awareness`,
   `cypriot-greek-awareness`, `everyday-spoken-forms` (register), `slang-and-youth-lexicon`
   (vocabulary). The index owner must add the seven new ids to the el list in
   `curriculum/README.md`; until then the engine asks recall of them.
6. **Script category convention** (grammar here, pronunciation in ko/hi/ja/zh/ar) is still the
   owner's open decision (`non-latin-foundation.md` §12, decision 1).
7. **Placements to check** *(judgement)*: `vocative-case` at A1, `tag-questions-and-echoes` at
   A2, `irregular-aorists` at A2 (could be split across A1 chunks and A2), `word-order-and-focus`
   at B1, `complementiser-choice` at B2. CGL specifications were not opened today; all CGL
   placements remain [I].
8. **Swear-word content.** The app's content-safety layer, not the curriculum, holds the actual
   word list for `swearing-recognition-basics`; the owner decides whether it appears in the
   Kids product at all (recommend: never).
9. **No native review.** Every Greek label here is [I]. The two AI reviewers should check every
   form label against a reference grammar; anything they cannot settle stays open.

## Sources

Opened today, 9 December 2026:
- FrequencyWords README (licence section): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md [V]
- FrequencyWords LICENSE (MIT, code): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE [V]
- FrequencyWords Greek list: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/el/el_50k.txt [V, downloaded and counted]
- wordfreq README (licence section, language table): https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V]
- Leipzig Corpora Collection download of `ell_news_2023_10K` (and 2020, 2022, newscrawl 2017,
  wikipedia 2021 archives): https://downloads.wortschatz-leipzig.de/corpora/ell_news_2023_10K.tar.gz [V];
  terms pages https://wortschatz.uni-leipzig.de/en/usage and
  https://wortschatz.uni-leipzig.de/en/download/Greek returned a bot challenge [V, not read]
- kaikki.org Greek dictionary: https://kaikki.org/dictionary/Greek/index.html and https://kaikki.org/ [V; no licence wording on the pages]
- Simplemma LICENSE: https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE [V]
- UD Greek-GUD README: https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/master/README.md [V]
- CGL A1 specification (resolver pass): https://www.greek-language.gr/certification/node/97.html and the syllabus publications page https://www.greek-language.gr/certification/node/13.html [V]

Computed today: `validate.py` on `curriculum/el.md`; shared-id coverage (103 of 103); token
shares and ranks from `el_50k.txt` [V computed].

Okiri documents [V-doc]: `docs/curriculum/el.md`; `docs/curriculum/can-do.md`;
`docs/curriculum/README.md`; `docs/curriculum/notes/README.md`; `docs/languages/el.md`;
`docs/content-sources/by-language/slavic-greek-turkish.md` (Greek); `docs/vocabulary-frequency-plan.md`
§1; `docs/non-latin-foundation.md`; `ios/Okiri/Models/ConceptTaxonomy.swift` (concept loading,
recognition-only flag).

From knowledge, not opened [I]: Holton, Mackridge, Philippaki-Warburton & Spyropoulos (2012),
*Greek: A Comprehensive Grammar*, 2nd ed., Routledge; Triantafyllidis, *Νεοελληνική Γραμματική*;
Arvaniti (1999, 2007); Lison & Tiedemann (2016), OpenSubtitles2016, LREC; Centre for the Greek
Language certificate levels.

Added in the migration (9 December 2026): `docs/languages/STANDARD.md` [V-doc]; the
phonology and frequency sources are listed in `phonology/el.md` and `frequency/el.md`.
