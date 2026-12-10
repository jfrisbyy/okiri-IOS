# Turkish (tr): grammar and usage notes

```gate
language: tr
concepts: 240
written_by: session 8 author agent (languages B) and resolver, 2026-12-09; migrated to docs/languages/STANDARD.md §2.2 by the session 8 migration agent, 2026-12-09
```

**Status:** one entry per concept of `docs/curriculum/tr.md`, in map order (the implementation
list), grouped by level, in the format of `docs/languages/STANDARD.md` §2.2. AI only: no native
speaker, Turkish teacher or Turkish linguist has reviewed this file, and none is assumed or
promised; two independent AI reviewers checked the interim version (`reviews/tr.md`).

**Migration (9 December 2026).** This file was written in the interim format
(`notes/README.md`) and reviewed in it. The migration kept every teaching block and moved the
rest: the completeness table (old §1) is now the map's `## Completeness checklist`, with the old
table kept beneath it for the record; the pronunciation, stress and phoneme notes (old §3) are
`phonology/tr.md`; the frequency vocabulary plan (old §4) is `frequency/tr.md`; the open questions
(old §5) are owner rows in `reviews/tr.md` and judgement calls 13–24 in the map. The block fields
were renamed to the standard's five fields as follows:
- grammar: Form → **Form**, Meaning and use → **Use**, Typical errors → **Pitfalls**, Teach and
  test → **Teach and prove**;
- vocabulary: Scope, Size and band, Frequency band and Notes → **Form**; the map row's
  description → **Use**; Each entry carries → **Pitfalls** (the data whose absence causes the
  error);
- pronunciation: Contrast → **Form**; Use (or the map row) → **Use**; Errors or Pitfalls →
  **Pitfalls**; Teach and test, Scoring and Minimal-pair families → **Teach and prove** (the full
  entries, with Target, Common errors, Minimal pairs and Scoring, are in `phonology/tr.md`);
- phrasing and register: Frame by label → **Form** (or the map row where a block had none);
  Situation plus Register boundary → **Use**; Typical errors or Errors → **Pitfalls**;
- every entry: the old "Evidence: profile X" line → the end of **Teach and prove**; **Sources** =
  the map row's source with its evidence tags, any data line of the block ([V computed]), and the
  review record;
- every entry that names a native language in the map's contrast notes gets those notes appended
  to **Pitfalls** (copied from the map, [I]).

**New in the migration, not seen by the reviewers** (`reviews/tr.md`, Post-review changes): the
entries for the two added concepts (`pluperfect-misti`, `confusable-verbs`); *-mış olacak* in
`epistemic-modality`; and the **Pitfalls** lines of the 108 phrasing, register and vocabulary
entries and the 16 pronunciation entries that had no error field, plus 2 grammar entries
(`stylistic-word-order`, `orthography-and-norm-points`). Each such line is marked "[I; generic
line written in the migration …]" or "[I; written in the migration …]".

**Variety taught:** Standard Turkish (*Türkiye Türkçesi*), the educated spoken and written
language of Türkiye based on Istanbul speech, spelt to the Türk Dil Kurumu *Yazım Kılavuzu*;
the casual spoken forms every speaker uses (*bi*, the *-iyo* forms, *gelcem* from A2) are taught
from A1 for listening and casual production, never required in writing [V-doc:
`docs/curriculum/tr.md`, "Variety, orthography and the frequency-first decision"]. Regional,
Cypriot, Balkan and diaspora Turkish are recognised as full varieties from B2 and C1.

**Evidence tags.** [V] opened on the date given at the URL in the Sources section or in
`frequency/tr.md`; [V computed] computed from a named file; [V-doc] from another Okiri document
(named); [I] the writer's knowledge, unchecked; *(judgement)* a placement or policy choice.
**Every Turkish form in this file is a label** (an ending, particle, function word, single
citation form, or a lexicalised formula such as *kolay gelsin*) and is [I] unless tagged. No
example sentences (`can-do.md` §3); the resolver replaced the invented clauses of the author's
draft with labels (`reviews/tr.md`, A3).

**Strong-language feed rule** (old §1, row R4, as resolved): clips tagged strong are filtered
until `strong-language-awareness` (C1, recognition only) is unlocked; A1–B1 feeds also filter
clips tagged mild; from B2, clips tagged mild pass with a strength card. Whether an earlier
recognition concept is wanted is an owner question (`reviews/tr.md`, owner row O5).

Native-language codes in the entries: en, es, zh-Hans, hi, pt-BR, fr.

## Mastery profiles

(Added by the resolver, 9 December 2026, and reviewed in that form; kept unchanged except for file references.)

Every entry's **Teach and prove** ends with "Mastery evidence: profile X". The profile says what counts as mastery evidence on
each path. All profiles sit on the shared rule (`curriculum-map.md` §2 item 3 and the §8
checklist [V-doc]): recognition on one day, recall on a later day without repeating the same
item, and for grammar at least one productive use; only graded answers count. A threshold written
in a block is the lesson threshold for that concept and replaces the profile's default count, not
its item kinds or the two-day rule. The feed formats marked "new" (concept-tagged recall quick
checks, Say-it lines, Talk/Text scene targets) are decided but not built, so the feed cannot prove
any concept today [V-doc: `curriculum-map.md` §2 item 3]; the feed column says what content each
concept needs once they exist.

| Profile | Applies to | Lesson evidence | Feed evidence |
|---|---|---|---|
| **G** grammar | grammar concepts not flagged recognition only (98 at review; 99 with `pluperfect-misti`) | ≥ 10 graded items: choose-the-ending tiles and match (recognition, day 1); arrange or fill-in (recall, a later day); at least one typed fill-in or translation, or a correct use in a Talk/Text scene (productive use). Default threshold 80% | Micro lesson ≥ 3 items (recognition); ≥ 2 concept-tagged recall quick checks (new); ≥ 3 Say-it lines with accepted variants, the spoken forms (*-iyo*, *bi*, *gelcem* from A2) accepted alongside the full ones (new); ≥ 1 Talk/Text scene target with a correct-use check (new). Two independent productive routes (typed, Say-it, scene) |
| **V** vocabulary | vocabulary concepts (43 at review; 44 with `confusable-verbs`) | ≥ 12 graded items across the concept's list: pick the meaning or picture (recognition); type the word with its object form where the stem changes (recall); two days. Each entry carries: dictionary form; the object form where it softens, drops a vowel or doubles (`consonant-softening`); stress mark if irregular; aorist vowel for verbs; loan or doublet tag; the case governed | Tap-to-learn quiz cards (recognition); type-the-word quick checks (recall, new). Lemmas of the level's band outside the topic concepts are proved per lemma through the vocabulary model (`frequency/tr.md`, Lessons and feed, "Concept sizes") |
| **P** pronunciation | pronunciation concepts (23); excluded from level-up (D8) | Which-did-you-hear minimal pairs and contour judgements (recognition); dictation or choose-the-spelling from audio (recall). Speaking is transcript-only feedback until a phoneme or prosody scorer exists (`phonology/tr.md`) | Hear-and-pick cards (recognition); ≥ 3 Say-it lines per concept that isolate the contrast (new; for example *ı/i* pairs, geminates, the syllable before *mi*), scored transcript-only |
| **F** phrasing and register, A1–B1 | phrasing and register concepts at A1–B1 (33) | Pick the frame for the situation or the reaction in a clip (recognition); complete or arrange the frame, or a typed reply in a chat scene (recall and use); register fit judged in scenes; two days | Pick-the-frame taps (recognition); a typed reply quick check (new); ≥ 3 Say-it lines of the frame (new); a scene target (new) |
| **O** open production, B2–C2 | phrasing and register concepts at B2–C2 not flagged recognition only (37) | Frames proved as in F. The open task named in the block is lesson-only and AI-graded on four criteria, 0–4 each: task achievement; coherence and connectors; range and accuracy of the concept's frames; register fit. Pass = ≥ 11 of 16 with no criterion below 2, on two tasks on different days | Recognition only (spot the frame, judge the register); the feed is not expected to prove open production at B2+ |
| **R** recognition only | `colloquial-grammar-recognition`, `archaic-and-ottoman-forms-recognition`, `strong-language-awareness`, `code-switching-recognition` (4) | ≥ 85% (or the block's threshold) over ≥ 10 recognition or comprehension items, two days; no recall, no production | Comprehension taps on tagged clips |

The engine applies **R** only to ids on the recognition-only list (`ConceptTaxonomy` flag via the
index in `docs/curriculum/README.md`, which today names only the two tr grammar ids); the index
owner must add `strong-language-awareness` and `code-switching-recognition` (`reviews/tr.md`, owner row O1).


## A1

### `no-gender-and-o`
- **Form:** *o* (he, she, it), *onlar* (they); no gender endings anywhere.
- **Use:** one third-person pronoun; gender only from names, kin words or context.
- **Pitfalls:** es, fr, pt-BR, hi: hunting for a feminine form or "correcting" *o* by context; en, zh-Hans: little trouble (spoken Mandarin *tā* is a bridge). Contrast notes from the map [I]: es: `no-gender-and-o`: Spanish learners must stop marking gender. zh-Hans: `no-gender-and-o`: spoken Mandarin also uses one sound for he and she (positive). fr: `no-gender-and-o`: French learners must stop marking gender.
- **Teach and prove:** one card at the start, then listening items where *o* is resolved from context. Mastery: no invented gender forms in 10 productions. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; LG [I]. [V-doc: `docs/curriculum/tr.md`, row `no-gender-and-o`; block as reviewed in `reviews/tr.md`].

### `no-definite-article-bir`
- **Form:** *bir* (a, one); no "the"; definiteness of objects by the accusative (`accusative-specific-object`).
- **Use:** *bir* is often left out before a non-specific noun; placed before the noun, after an adjective (*güzel bir*).
- **Pitfalls:** en, es, fr, pt-BR: *bir* on every noun, or a demonstrative used as "the"; hi: transfers English article habits. Contrast notes from the map [I]: en: `no-definite-article-bir`: no *the*.
- **Teach and prove:** contrast card with and without *bir*; error-spotting of surplus *bir*. Mastery: adjective-*bir*-noun order right in 4 of 5 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `no-definite-article-bir`; block as reviewed in `reviews/tr.md`].

### `personal-pronouns-and-drop`
- **Form:** *ben, sen, o, biz, siz, onlar*.
- **Use:** the ending marks person, so the pronoun is added only for contrast or emphasis; overuse sounds insistent.
- **Pitfalls:** en, fr, zh-Hans: always state the pronoun; es, pt-BR: drop it naturally (positive transfer). Contrast notes from the map [I]: es: `personal-pronouns-and-drop`: Spanish also drops subject pronouns (positive transfer).
- **Teach and prove:** hear person from the ending; produce without a pronoun. Mastery: pronoun omitted where neutral in 4 of 5 productions. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `personal-pronouns-and-drop`; block as reviewed in `reviews/tr.md`].

### `e-type-vowel-harmony`
- **Form:** two-way endings: *a* after back vowels (*a, ı, o, u*), *e* after front vowels (*e, i, ö, ü*): *-lar/-ler*, *-da/-de*, *-dan/-den*.
- **Use:** the last vowel of the stem chooses the vowel of the ending; loans may break it (the ending follows the last vowel as pronounced, a closed set of loans with a palatal *l, k* or *t* takes *e*: *saatler*, *roller*; carried on the word card).
- **Pitfalls:** all six: choosing by the first vowel, or freezing one variant; zh-Hans: no model for vowel copying at all.
- **Teach and prove:** tile items offering both variants on known chunks, then new stems. Mastery: 90% correct variant across 20 mixed items, harmony errors logged separately from case errors. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `e-type-vowel-harmony`; block as reviewed in `reviews/tr.md`].

### `i-type-vowel-harmony`
- **Form:** four-way endings with *ı, i, u, ü*: after *a, ı* → *ı*; *e, i* → *i*; *o, u* → *u*; *ö, ü* → *ü* (*-ım/-im/-um/-üm*, *mı/mi/mu/mü*).
- **Use:** every possessive, accusative, *-dı* past and question particle uses it. A closed set of loans with a palatal *l, k* or *t* takes front endings (*saati*, *rolü*, *golü*), carried on the word card.
- **Pitfalls:** all: defaulting to *i*; es, pt-BR, en: cannot hear *ı* and *ü* yet (`dotless-i`, `front-rounded-vowels`).
- **Teach and prove:** after `e-type-vowel-harmony`; four-option tiles, then typed endings. Mastery: 85% correct over 20 items in two sessions. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `i-type-vowel-harmony`; block as reviewed in `reviews/tr.md`].

### `suffix-consonant-alternation`
- **Form:** after a voiceless consonant (*f, s, t, k, ç, ş, h, p*), *d* → *t* and *c* → *ç* at the start of an ending (*-da/-ta*, *-dı/-tı*, *-cı/-çı*).
- **Use:** voicing assimilation written in the spelling; the mnemonic word schools use is a label.
- **Pitfalls:** all: writing *d* after voiceless stems; fr, es: knowing the sound but not the spelling rule.
- **Teach and prove:** tiles with *d/t* choices on known chunks (place names, *-dı* past). Mastery: 90% over 15 items, scored as spelling-morphology, not word choice. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `suffix-consonant-alternation`; block as reviewed in `reviews/tr.md`].

### `buffer-consonants`
- **Form:** *y* between vowels (accusative, dative, *-(y)ım*), *s* in the third-person possessive after a vowel, *n* before a case ending after that possessive and in *onu, onun, bunu*.
- **Use:** Turkish avoids vowel clusters across a boundary.
- **Pitfalls:** all: dropping the buffer (two vowels in a row), or using *y* where *n* is needed after the possessive.
- **Teach and prove:** contrast cards of vowel-final and consonant-final stems; build-the-word tiles. Mastery: 85% over 15 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `buffer-consonants`; block as reviewed in `reviews/tr.md`].

### `consonant-softening`
- **Form:** final *p, ç, t, k* → *b, c, d, ğ* before a vowel-initial ending; *nk* → *ng* (*renk*, *rengi*); most one-syllable words and many loans keep the hard consonant. Two further lexical stem changes: a closed list of two-syllable nouns drops its second vowel before a vowel-initial ending (*isim*, *ağız*, *burun*, *oğul*, *şehir*: *ismim*, *ağzım*, *burnum*), and some Arabic loans double the final consonant (*hak*, *his*, *af*: *hakkı*, *hissi*, *affı*).
- **Use:** lexical: whether a word softens, drops a vowel or doubles is stored with the word (vocabulary cards carry the object form).
- **Pitfalls:** all: softening one-syllable words or failing to soften frequent polysyllables; keeping the vowel (*isimim*) or the single consonant (*haki*); writing *renki*; reading *ğ* as *g*.
- **Teach and prove:** abstracted from word cards already known (`everyday-vocab` is now its prerequisite and stores both forms); recognition first (find the dictionary form), then production. Mastery: correct stem in 80% of at least 15 accusative and possessive items on known words, over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `consonant-softening`; block as reviewed in `reviews/tr.md`].

### `personal-endings-copula`
- **Form:** *-(y)ım, -sın, —, -(y)ız, -sınız, -lar* on nouns, adjectives and place forms; the third person has no ending (*-dır* optional, `possibility-abilir-and-dir`); third-plural *-lar* often dropped for things.
- **Use:** the present "be"; also the person endings of *-iyor*, *-acak*, *-mış*, the aorist.
- **Pitfalls:** en, es, fr, pt-BR: looking for a separate verb "be"; zh-Hans: omitting the ending (Mandarin drops the copula before adjectives).
- **Teach and prove:** chunks first (identity, nationality, job), then the table. Mastery: correct ending in 9 of 10 self-description items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; LG [I]. [V-doc: `docs/curriculum/tr.md`, row `personal-endings-copula`; block as reviewed in `reviews/tr.md`].

### `plural-lar-ler`
- **Form:** *-lar/-ler*; no plural after numerals, *çok*, *birkaç*, *kaç*.
- **Use:** plural only where plurality is not already shown; *-lar* also marks respect or approximation later (recognition).
- **Pitfalls:** en, es, fr, pt-BR, hi: plural after numbers; zh-Hans: omitting it where needed (positive after numbers). Contrast notes from the map [I]: en: `plural-lar-ler`: no plural after numbers (*iki kitap*), the opposite of English. zh-Hans: `plural-lar-ler`: no plural after numbers in either language (positive).
- **Teach and prove:** counted-noun items alternating with bare plurals. Mastery: no plural after numerals in 10 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `plural-lar-ler`; block as reviewed in `reviews/tr.md`].

### `var-and-yok`
- **Form:** *var* (there is, exists), *yok* (there is not); past *vardı/yoktu*; question with *mı*.
- **Use:** among the most frequent words in speech [V computed: *var* rank 13 and *yok* rank 24 in FrequencyWords `tr_full`]; existence, availability, "have" (`having-benim-var`).
- **Pitfalls:** all: using *değil* for absence; en: wanting a verb "have".
- **Teach and prove:** shop and room chunks; listening for *var/yok* answers. Mastery: correct *var/yok/değil* choice in 9 of 10 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; frequency *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `var-and-yok`; block as reviewed in `reviews/tr.md`].

### `possessive-suffixes`
- **Form:** *-(ı)m, -(ı)n, -(s)ı, -(ı)mız, -(ı)nız, -ları*, with harmony and buffer *s*.
- **Use:** possession on the possessed noun; the pronoun owner is optional.
- **Pitfalls:** all: putting the owner word without the suffix; confusing third-person *-ı* (possessive) with accusative *-ı*.
- **Teach and prove:** family and object chunks, then person drills; disambiguation items for *-ı*. Mastery: 85% correct over 20 mixed items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `possessive-suffixes`; block as reviewed in `reviews/tr.md`].

### `genitive-possessive-construction`
- **Form:** owner *-(n)ın* + owned *-(s)ı*; *benim, senin, onun, bizim, sizin, onların*.
- **Use:** "X's Y"; both parts are marked (double marking).
- **Pitfalls:** en, fr, es, pt-BR: marking only one side; hi: *kā/kī* transfer helps for order (positive) but not for double marking.
- **Teach and prove:** names plus family words; then noun owners. Mastery: both markers present in 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `genitive-possessive-construction`; block as reviewed in `reviews/tr.md`].

### `noun-compounds-si`
- **Form:** noun + noun-*(s)ı*, no genitive on the first noun.
- **Use:** naming kinds (menus, signs, stops), not ownership; contrast with the genitive construction; stress falls on the first noun (`word-stress-and-exceptions`).
- **Pitfalls:** all: adding a genitive (turns a kind into an owner) or dropping *-(s)ı*.
- **Teach and prove:** menu and sign reading first; sort compound versus genitive. Mastery: 80% correct in a sorting set of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `noun-compounds-si`; block as reviewed in `reviews/tr.md`].

### `having-benim-var`
- **Form:** (owner genitive) + possessed-possessive + *var/yok*.
- **Use:** "I have / I don't have"; the genitive pronoun is optional.
- **Pitfalls:** en, es, fr, pt-BR: a verb for "have" from the dictionary used in place of *var*; hi: positive (similar possessive existential). Contrast notes from the map [I]: en: `having-benim-var`: no verb for *have*. hi: `having-benim-var`: Hindi expresses possession with a postposition and *to be* (*mere paas hai*), a close positive transfer.
- **Teach and prove:** chunk-first with family and objects. Mastery: 9 of 10 "have" items produced with *var/yok* and the right possessive. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `having-benim-var`; block as reviewed in `reviews/tr.md`].

### `present-continuous-iyor`
- **Form:** stem + *-(ı)yor* + person ending; stem-final *a/e* narrows to *ı/i/u/ü*; *-yor* itself never harmonises.
- **Use:** now, around now, and much of the general present in speech; the most frequent tense.
- **Pitfalls:** all: harmonising *-yor*, or keeping the stem's *a/e*; en: using it only for "-ing" moments.
- **Teach and prove:** chunks first (*geliyorum*), then segmentation; listening for the spoken *-iyo* (`spoken-turkish-reductions`). Mastery: 85% correct forms across six persons. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; frequency *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `present-continuous-iyor`; block as reviewed in `reviews/tr.md`].

### `verb-negation-and-degil`
- **Form:** *-ma/-me* after the stem (before tense); *değil* + person ending after nouns and adjectives.
- **Use:** verbal versus nominal negation; *değil* never negates a verb form directly in this sense.
- **Pitfalls:** all: *değil* after a verb; placing *-ma* after the tense.
- **Teach and prove:** sorting items (verb or noun predicate), then production. Mastery: right negator in 9 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `verb-negation-and-degil`; block as reviewed in `reviews/tr.md`].

### `question-particle-mi`
- **Form:** *mı/mi/mu/mü*, written apart, after the questioned word; person ending attached to it with the copula and *-iyor*.
- **Use:** yes/no questions; position marks what is asked.
- **Pitfalls:** all: writing it joined; wrong harmony; es, fr, pt-BR, en: relying on intonation alone.
- **Teach and prove:** chunk questions, then moving *mi* to change focus. Mastery: correct form and spacing in 8 of 10 typed items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `question-particle-mi`; block as reviewed in `reviews/tr.md`].

### `question-words`
- **Form:** *ne, kim, nerede, nereye, nereden, ne zaman, nasıl, kaç, ne kadar, neden, niye, hangi*.
- **Use:** placed before the verb; never combined with *mi*; *nerede/nereye/nereden* carry the three cases.
- **Pitfalls:** en, es, fr, pt-BR: fronting the question word; using *mi* plus a question word.
- **Teach and prove:** listening for location versus direction; ordering tiles. Mastery: 8 of 10 correct in order and case. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `question-words`; block as reviewed in `reviews/tr.md`].

### `sov-word-order`
- **Form:** subject, object, verb; modifiers before heads; the slot before the verb is the focus.
- **Use:** neutral order; the order shifts to put new information before the verb.
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans: SVO transfer; hi: positive (SOV). Contrast notes from the map [I]: en: `sov-word-order`, `subject-relative-an`, `object-relative-dik`: everything English puts after a noun (*the book that I read*) comes before it in Turkish; relative clauses are the biggest single load. es: `sov-word-order`, `object-relative-dik`: as for English. zh-Hans: `sov-word-order`: Mandarin is SVO; the verb-final order is new. hi: `sov-word-order`, `postpositions-case-governed`, `locative-da`: Hindi is verb-final with postpositions, a strong positive bridge.
- **Teach and prove:** word-order tiles with a "what is new?" prompt. Mastery: verb-final in 9 of 10 neutral items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `sov-word-order`; block as reviewed in `reviews/tr.md`].

### `locative-da`
- **Form:** *-da/-de/-ta/-te*; apostrophe after proper names.
- **Use:** in, at, on; clock time; with *var* for location of things.
- **Pitfalls:** en, es, fr, pt-BR: separate prepositions; confusing locative *-da* with the conjunction *de* (written apart). Contrast notes from the map [I]: en: `locative-da`, `dative-a`, `ablative-dan`: English prepositions become endings; *in*, *on* and *at* are one ending. hi: `sov-word-order`, `postpositions-case-governed`, `locative-da`: Hindi is verb-final with postpositions, a strong positive bridge.
- **Teach and prove:** "where is" chunks, then picture items. Mastery: correct variant in 9 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `locative-da`; block as reviewed in `reviews/tr.md`].

### `dative-a`
- **Form:** *-(y)a/-(y)e*; pronoun forms *bana, sana* at A2.
- **Use:** direction to, recipient, and verbs that govern it (A2).
- **Pitfalls:** all: locative for direction; dropping the buffer *y*. Contrast notes from the map [I]: en: `locative-da`, `dative-a`, `ablative-dan`: English prepositions become endings; *in*, *on* and *at* are one ending.
- **Teach and prove:** location versus direction contrast cards. Mastery: 85% correct location/direction choice of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `dative-a`; block as reviewed in `reviews/tr.md`].

### `ablative-dan`
- **Form:** *-dan/-den/-tan/-ten*.
- **Use:** from, through, out of; later "than" and verbs that govern it.
- **Pitfalls:** all: mixing with the locative in fast listening; hi: positive (*se*). Contrast notes from the map [I]: en: `locative-da`, `dative-a`, `ablative-dan`: English prepositions become endings; *in*, *on* and *at* are one ending.
- **Teach and prove:** origin chunks (where you are from), then movement items. Mastery: 85% across mixed case items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `ablative-dan`; block as reviewed in `reviews/tr.md`].

### `accusative-specific-object`
- **Form:** *-(y)ı/-i/-u/-ü*, *-nı* after the third-person possessive.
- **Use:** marks a specific (known, named, pronoun, possessed) direct object; a bare object is non-specific and usually sits right before the verb.
- **Pitfalls:** all six: never using it, or using it on every object; hi: *ko* is a partial bridge (positive but different scope). Contrast notes from the map [I]: en: `accusative-specific-object`: English has nothing like an object ending that appears only on specific objects; learners either never use it or use it everywhere.
- **Teach and prove:** tiles that first ask "specific or not?"; pictures with one versus any. Mastery: correct choice in 80% of 20 contrast items, logged as its own concept. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `accusative-specific-object`; block as reviewed in `reviews/tr.md`].

### `with-ile-la`
- **Form:** *ile*, usually suffixed *-(y)la/-(y)le*.
- **Use:** with (company), by (means of transport and instrument), and "and" between nouns.
- **Pitfalls:** all: harmony slips once attached; en: using it for "with" in describing features (that is *-lı*, A2).
- **Teach and prove:** transport and company chunks. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `with-ile-la`; block as reviewed in `reviews/tr.md`].

### `demonstratives-bu-su-o`
- **Form:** *bu, şu, o*; *burası, şurası, orası*; *burada, şurada, orada*; *n* in case forms (*bunu, şunu, onu*).
- **Use:** near, pointed-at, far; *şu* is "this one here I'm pointing at".
- **Pitfalls:** all: two-way systems mapped onto three; dropping *n*.
- **Teach and prove:** pointing tasks in shop scenes. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `demonstratives-bu-su-o`; block as reviewed in `reviews/tr.md`].

### `apostrophe-proper-nouns`
- **Form:** apostrophe before inflectional endings on proper names, on numbers written in digits (*5'te*) and on abbreviations (*PTT'ye*); none before derivational suffixes on names (*-lı*, *-ca*, *-laş*: *İstanbullu*, *Türkçe*); abbreviation endings harmonise with the spoken letter names (*TDK'ye*); none on common nouns.
- **Use:** spelling rule, graded as a spelling note, not grammar.
- **Pitfalls:** all: apostrophe on common nouns, or none on names; an apostrophe before *-lı* in origin words (`introducing-yourself`); harmonising an abbreviation's ending with its last written letter instead of the letter name.
- **Teach and prove:** typing city and person names with endings, origin words with *-lı*, clock times in digits. Mastery: 9 of 10 in writing tasks over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `apostrophe-proper-nouns`; block as reviewed in `reviews/tr.md`].

### `want-istemek-infinitive`
- **Form:** *istemek* + noun (accusative if specific) or + *-mak/-mek*.
- **Use:** want; the infinitive is the dictionary form.
- **Pitfalls:** all: conjugating the second verb; en: adding a pronoun.
- **Teach and prove:** ordering chunks, then plans. Mastery: 9 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `want-istemek-infinitive`; block as reviewed in `reviews/tr.md`].

### `simple-past-di`
- **Form:** *-dı* with four-way harmony and *t*, plus the short person endings *-m, -n, —, -k, -nız, -lar*.
- **Use:** witnessed, completed past; contrast with *-mış* at A2.
- **Pitfalls:** all: using the long copula endings; *-dı/-tı* slips.
- **Teach and prove:** "what did you do" chunks; then all persons. Mastery: 85% correct over 20 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; placement *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `simple-past-di`; block as reviewed in `reviews/tr.md`].

### `imperative-and-in`
- **Form:** bare stem for *sen*; *-(y)ın* for *siz*; with *lütfen*; negative with *-ma/-me* for both (*gelme*, *gelmeyin*).
- **Use:** commands, instructions and "don't"; *-(y)ın* is the polite default with strangers; prohibitions on signs often use the impersonal passive (`passive-il-in`) or *-mayınız* (`third-person-imperative-sin`).
- **Pitfalls:** all: bare stem to strangers (rude); placing the negative after the person ending; fr, es, pt-BR: positive with *tu/vous* mapping.
- **Teach and prove:** listening to positive and negative instructions; production with the right address. Mastery: 8 of 10 with the right person and polarity, over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `imperative-and-in`; block as reviewed in `reviews/tr.md`].

### `coordinating-conjunctions`
- **Form:** *ve, ama, fakat, veya, ya da*; *de/da* (also) written apart.
- **Use:** joining words and clauses; *de/da* after the word it adds.
- **Pitfalls:** all: writing *de* joined (a common native slip too); *ve* between clauses where Turkish prefers a converb (later).
- **Teach and prove:** typed items flag joined *de*. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `coordinating-conjunctions`; block as reviewed in `reviews/tr.md`].

### `need-lazim-gerek`
- **Form:** noun + *lazım* / *gerek*; *bana … lazım* recognised.
- **Use:** "I need X" in shops and services.
- **Pitfalls:** en, es, fr, pt-BR: looking for a verb "need".
- **Teach and prove:** shopping chunks; *bana … lazım* is a fixed chunk and the A2 pronoun forms (`pronoun-case-forms`) are not scored here. Mastery: 4 of 5 service tasks over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: Frequency *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `need-lazim-gerek`; block as reviewed in `reviews/tr.md`].

### `everyday-vocab`
- **Form:** ~400 core nouns, pronouns and function words for people, things and daily life; size target within the A1 ~1,000-lemma band. Frequency band: lemma ranks 1–1,000 (`frequency/tr.md`), after the hand-pinned list.
- **Use:** Core words for people, things and daily life, each learnt with its object form where the stem changes (kitap, kitabı) (map row).
- **Pitfalls:** Entries that lack this data cause the typical errors, so each entry carries: dictionary form, accusative and possessive forms where the stem softens or loses a vowel (*-ğ*, *-b*, *nk* → *ng*, dropped vowel, doubled consonant), front endings on palatal-final loans, stress mark if irregular, loan origin tag.
- **Teach and prove:** picture recognition, typed recall with the object form. Mastery: 80% recall after spaced review of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: Frequency list. [V-doc: `docs/curriculum/tr.md`, row `everyday-vocab`; block as reviewed in `reviews/tr.md`].

### `numbers-time`
- **Form:** 0–1,000,000, prices in lira and kuruş, clock times with *buçuk*, *çeyrek*, *geçiyor*, *var*, dates. Size and band: ~60 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields. No *bir* before *yüz* and *bin*; time expressions take case endings (*-da*, *-a*); after digits the ending follows an apostrophe (*5'te*, `apostrophe-proper-nouns`).
- **Use:** Numbers (regular tens and units, bin without bir), prices in lira and kuruş, saat üç, buçuk for half, çeyrek with geçiyor and var, and endings on numbers written in digits after an apostrophe (5'te) (map row).
- **Pitfalls:** all: *bir* put before *yüz* and *bin*; the two clock frames mixed up (*geçiyor* with the accusative, *var* with the dative); the ending after a digit written without the apostrophe or with the wrong harmony (it follows the number as said, *5'te*); en: a separate word for past and to the hour [I; written by reviewer C from the Form line, replacing the generic migration line].
- **Teach and prove:** listening for prices and times; typed numbers. Mastery: 90% on listening items of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `numbers-time`; block as reviewed in `reviews/tr.md`].

### `family-vocab`
- **Form:** immediate family, elder siblings (*abla*, *ağabey*), maternal and paternal aunts and uncles (*teyze, hala, dayı, amca*), in-laws later. Size and band: ~35 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Family words with possessive endings (annem, babam), separate words for older siblings (abla, ağabey) and different words for the mother's and father's siblings (teyze, hala, dayı, amca) (map row).
- **Pitfalls:** Entries that lack this data cause the typical errors, so each entry carries: possessive forms; whether it is also used as fictive kin (A2).
- **Teach and prove:** family-tree items with possessives. Mastery: 80% recall of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: GK [I]; CEFR. [V-doc: `docs/curriculum/tr.md`, row `family-vocab`; block as reviewed in `reviews/tr.md`].

### `food-drink-vocab`
- **Form:** menu items, breakfast, tea and coffee, bakery and market words, as noun compounds. Size and band: ~80 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields; also loan tag (many Arabic, Persian, Greek and Italian loans), the compound form on menus (`noun-compounds-si`). Compounds carry *-(s)ı*; tea culture vocabulary.
- **Use:** Foods, drinks and meals as on menus and in the corner shop, with tea (çay) at the centre of the day (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** menu reading; ordering items. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `food-drink-vocab`; block as reviewed in `reviews/tr.md`].

### `home-vocab`
- **Form:** rooms, furniture, appliances, with the locative. Size and band: ~50 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Rooms, furniture and household objects, with the locative (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** picture scenes with location. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `home-vocab`; block as reviewed in `reviews/tr.md`].

### `colors-vocab`
- **Form:** basic colours; *siyah* and *kara*, *beyaz* and *ak* (fixed uses), *lacivert*, *mavi*. Size and band: ~15 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields. Colour words before the noun; intensive forms at B1 (`reduplication`).
- **Use:** Basic colours, with siyah and kara both meaning black and lacivert for navy blue (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** picture items. Mastery: 90% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `colors-vocab`; block as reviewed in `reviews/tr.md`].

### `body-vocab`
- **Form:** body parts with possessive endings; *ağrımak* for pain. Size and band: ~35 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields; also the dropped-vowel forms (*ağzım*, *burnum*).
- **Use:** Parts of the body, usually with a possessive ending, and ağrımak with a possessed body part for pain (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** pharmacy-scene listening. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `body-vocab`; block as reviewed in `reviews/tr.md`].

### `clothing-vocab`
- **Form:** clothes, sizes, colours in shop scenes; the accusative for the item tried. Size and band: ~30 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Everyday clothes, sizes and colours when shopping (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** shop dialogues (listening), matching. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `clothing-vocab`; block as reviewed in `reviews/tr.md`].

### `weather-vocab`
- **Form:** weather nouns and the fixed verb pairs (rain falls, snow falls), *hava* plus adjective. Size and band: ~25 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Weather words: hava with an adjective (sıcak, soğuk, güzel), yağmak with yağmur and kar, and güneş, rüzgâr and bulut (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** forecast listening. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `weather-vocab`; block as reviewed in `reviews/tr.md`].

### `places-town-vocab`
- **Form:** shops and services as on signs (*eczane, bakkal, durak*), with the locative and dative. Size and band: ~45 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields; also the compound form used on signs, place-name stress where irregular.
- **Use:** Shops, services and places as named on signs (eczane, bakkal, durak), with the locative (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** sign reading, map tasks. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `places-town-vocab`; block as reviewed in `reviews/tr.md`].

### `directions-vocab`
- **Form:** *sağ, sol, düz, karşı*, turn and go verbs with the dative. Size and band: ~20 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** sağ, sol, düz and position words inside instructions, with the dative (sağa, sola with dönmek) (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** listening to directions on a map. Mastery: 4 of 5 routes followed. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `directions-vocab`; block as reviewed in `reviews/tr.md`].

### `jobs-vocab`
- **Form:** job titles (*-cı* forms, loans), with person endings. Size and band: ~35 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields. Gender-neutral forms; *kadın* plus title only when gender matters.
- **Use:** Job titles, many in -cı (aşçı, şoför as a loan), gender-neutral in form, and saying what you do with the person endings (doktorum) (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** self-description items. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `jobs-vocab`; block as reviewed in `reviews/tr.md`].

### `days-months-seasons`
- **Form:** days, months, seasons; capitals only inside a full date (`orthography-and-norm-points`). Size and band: ~25 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Use:** Days, months and seasons, with capitals for a day or month only inside a full date (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** calendar items with the locative. Mastery: 90% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `days-months-seasons`; block as reviewed in `reviews/tr.md`].

### `common-adjectives`
- **Form:** ~80 frequent adjectives; before the noun; no agreement; also adverbs (`adverbs-and-ca`). Size and band: ~80 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Frequent adjectives, placed before the noun and never agreeing with it (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** opposites, description items. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `common-adjectives`; block as reviewed in `reviews/tr.md`].

### `common-verbs`
- **Form:** ~100 most frequent verbs with *-mak/-mek* infinitive, aorist vowel tag (*-ar* or *-ır*, needed at A2), and the case they govern. Size and band: ~100 lemmas (lemma ranks 1–1,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** The most frequent verbs, each with its -mak/-mek infinitive (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** picture-action items in *-iyor*. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: Frequency list. [V-doc: `docs/curriculum/tr.md`, row `common-verbs`; block as reviewed in `reviews/tr.md`].

### `eight-vowels`
- **Form:** *a e ı i o ö u ü* in a 2×2×2 grid (front/back, rounded/unrounded, high/low).
- **Use:** a, e, ı, i, o, ö, u, ü: front and back, rounded and unrounded, the system vowel harmony is built on (map row).
- **Pitfalls:** all six: *ı* merged with *i* or a schwa; *ö* and *ü* said as *o* and *u* (en, es, pt-BR, hi; fr and zh-Hans partly positive); en: vowel reduction in unstressed syllables, where Turkish keeps full vowels [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** vowel grid card shown with every harmony item; discrimination drills. Recognition evidence only (pronunciation is not counted for level-up, D8). Scoring: transcript-only today (did the ASR hear the intended word); phoneme scoring later. Minimal-pair families: *ı/i*, *u/ü*, *o/ö*, *ı/u* in one-syllable words (labels only in the card). Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; GK [I]. [V-doc: `docs/curriculum/tr.md`, row `eight-vowels`; block as reviewed in `reviews/tr.md`].

### `dotless-i`
- **Form:** *ı* (close back unrounded) versus *i*; capitals *I* and *İ*.
- **Use:** ı is a close back unrounded vowel, separate from i; the capitals are I and İ; mixing them changes the word (kır and kir) (map row).
- **Pitfalls:** all six: *ı* heard as *i* or a schwa; en: as the vowel of "the"; es, pt-BR, fr: as *i*. Contrast notes from the map [I]: en: Pronunciation: `dotless-i`, `front-rounded-vowels`, `c-c-s-letters` (*c* is not *k* or *s*), `soft-g`, and the *mi* question contour instead of a final rise.
- **Teach and prove:** minimal-pair listening; spelling items. Mastery evidence: 90% discrimination of at least 10 items over two days. Scoring: discrimination and transcript match; casing of *I/İ* checked in typing items. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]. [V-doc: `docs/curriculum/tr.md`, row `dotless-i`; block as reviewed in `reviews/tr.md`].

### `front-rounded-vowels`
- **Form:** *ö, ü* versus *o, u* and each other.
- **Use:** ö and ü kept apart from o and u and from each other (map row).
- **Pitfalls:** en, es, pt-BR, hi, zh-Hans (zh has *ü* for one: partial positive); fr: positive. Contrast notes from the map [I]: en: Pronunciation: `dotless-i`, `front-rounded-vowels`, `c-c-s-letters` (*c* is not *k* or *s*), `soft-g`, and the *mi* question contour instead of a final rise. fr: Pronunciation: French has *ö*- and *ü*-like vowels (positive for `front-rounded-vowels`); French stress is phrase-final, close to Turkish final stress; the uvular *r* should become a tap (accepted at first, noted).  ---.
- **Teach and prove:** lip-rounding video card; discrimination drills. Feedback only beyond discrimination. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]. [V-doc: `docs/curriculum/tr.md`, row `front-rounded-vowels`; block as reviewed in `reviews/tr.md`].

### `soft-g`
- **Form:** *ğ* is not a consonant to articulate: it lengthens a preceding back vowel, is a glide between front vowels, and never begins a word.
- **Use:** ğ is never a hard g: after a back vowel it lengthens the vowel (dağ), between front vowels it sounds like a light y (değil); no word starts with it (map row).
- **Pitfalls:** all: saying a hard *g*; es: a Spanish fricative *g* (accepted at first, noted). Contrast notes from the map [I]: en: Pronunciation: `dotless-i`, `front-rounded-vowels`, `c-c-s-letters` (*c* is not *k* or *s*), `soft-g`, and the *mi* question contour instead of a final rise.
- **Teach and prove:** reading-aloud items with *ğ*; ASR transcript must show the intended word. Feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; GK [I]. [V-doc: `docs/curriculum/tr.md`, row `soft-g`; block as reviewed in `reviews/tr.md`].

### `c-c-s-letters`
- **Form:** *c* /dʒ/, *ç* /tʃ/, *ş* /ʃ/, *j* /ʒ/ (rare).
- **Use:** c is the j of jam, ç the ch of church, ş the sh of ship, j the s of measure (rare, mostly in loans): the main reading traps (map row).
- **Pitfalls:** en, fr, es, pt-BR: *c* read as /k/ or /s/; zh-Hans (pinyin *c* = /tsʰ/): strong negative transfer. Contrast notes from the map [I]: en: Pronunciation: `dotless-i`, `front-rounded-vowels`, `c-c-s-letters` (*c* is not *k* or *s*), `soft-g`, and the *mi* question contour instead of a final rise.
- **Teach and prove:** reading-aloud of words with each letter; letter-sound matching. Mastery evidence: 90% letter-sound matching of at least 10 items over two days. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]. [V-doc: `docs/curriculum/tr.md`, row `c-c-s-letters`; block as reviewed in `reviews/tr.md`].

### `word-stress-and-exceptions`
- **Form:** default final stress moving with endings; exceptions: most place names (Sezer stress), many loans, some adverbs, noun compounds (stress on the first member, `noun-compounds-si`), before unstressable endings.
- **Use:** Stress usually on the last syllable, moving as endings are added; exceptions are many place names (Ankara), loanwords, some adverbs, noun compounds (stress on the first member), and the syllable before -ma/-me and mi (map row).
- **Pitfalls:** en, hi: stress on the root instead of the last syllable; es, pt-BR: penultimate habit; fr: positive (phrase-final stress); all: final stress put on place names and loans that have their own pattern [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** stress mark on exceptions in early captions (fades by B1); listen-and-tap the stressed syllable. Scoring: feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; GK [I]. [V-doc: `docs/curriculum/tr.md`, row `word-stress-and-exceptions`; block as reviewed in `reviews/tr.md`].

### `spoken-turkish-reductions`
- **Form:** *bi* for *bir*; *-iyo, -iyom, -iyosun*; *napıyosun*. The contracted future (*gelcem*) is introduced with `future-acak` at A2, not here.
- **Use:** recognised from the start; produced in casual tasks; never required, never in formal writing.
- **Pitfalls:** all: not recognising *-iyo*, *-iyom*, *bi* in clips, or treating them as errors; producing them in formal writing; zh-Hans, hi: inserting vowels into the reduced clusters [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** paired listening (full and reduced); informal production accepted. Recognition mastery: 80% match over at least 10 items on two days. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: STC [I]; frequency *(judgement)*. Data: subtitles use the full forms: *gidiyorum* rank 498 (497 after the *İ* fold) versus *gidiyom* rank 247,516 raw and 245,142 after the *İ* fold in FrequencyWords `tr_full` (ties ordered as in the file) [V computed, 9 Dec 2026], so ranks for these forms come from speech, not subtitles (`frequency/tr.md`). [V-doc: `docs/curriculum/tr.md`, row `spoken-turkish-reductions`; block as reviewed in `reviews/tr.md`].

### `alphabet-and-spelling-aloud`
- **Form:** 29 letters, letter names (*a, be, ce, çe, …*), no *q, w, x* (said by their foreign names in email addresses).
- **Use:** The 29 letters and their names, no q, w or x, and the symbols needed to spell an email address (map row).
- **Pitfalls:** en, fr, es, pt-BR: English or native letter names in spelling (*c* named as in English); all: *ı* and *i* named alike; q, w, x missing when spelling email addresses [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** dictation of names and emails. Mastery evidence: 4 of 5 spellings correct. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: TDK [I]; CEFR. [V-doc: `docs/curriculum/tr.md`, row `alphabet-and-spelling-aloud`; block as reviewed in `reviews/tr.md`].

### `question-intonation`
- **Form:** yes/no question peak on the syllable before *mi*, then fall; question-word questions fall.
- **Use:** The pitch peak sits on the syllable before mi, not on mi; question-word questions need no mi and fall (map row).
- **Pitfalls:** en, es, fr, pt-BR, hi: a final rise on *mi* or on the last word instead of the peak on the syllable before *mi*; zh-Hans: pitch used as word tone [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** shadowing with the pitch curve shown; contrast with an English final rise. Scoring: feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: GK [I]; ZO [I]. [V-doc: `docs/curriculum/tr.md`, row `question-intonation`; block as reviewed in `reviews/tr.md`].

### `introducing-yourself`
- **Form:** name chunk, origin with *-lı/-li*, residence with *-da*, age with *yaşında*, job with person endings; questions in *sen* or *siz*.
- **Use:** Situation: first meetings, forms, class. Register boundary: *siz* with adults met for the first time.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** role-play with an AI partner; mastery when 4 of 5 exchanges complete without help. Chunk note: origin words in *-lı* (no apostrophe before *-lı*: `apostrophe-proper-nouns`) and *yaşında* are taught as fixed chunks; the A2 suffix (`productive-suffixes-ci-li-siz-lik`) is not scored here. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D3). [V-doc: `docs/curriculum/tr.md`, row `introducing-yourself`; block as reviewed in `reviews/tr.md`].

### `likes-and-dislikes`
- **Form:** *sevmek* with the accusative (specific) or the infinitive; the aorist *severim* for general taste; *hoşuma gidiyor* with the dative-like structure.
- **Use:** Situation: small talk about food, hobbies.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** survey tasks; mastery: 4 of 5 with the right object marking, the chunk scored as a whole, over two days. Chunk note: *severim* is taught as a fixed chunk; the aorist (`aorist-ir-ar`, A2) is not scored here. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D3). [V-doc: `docs/curriculum/tr.md`, row `likes-and-dislikes`; block as reviewed in `reviews/tr.md`].

### `everyday-transactions`
- **Form:** *… var mı?*, item + *lütfen*, *ne kadar?*, the bill chunk.
- **Use:** Situation: café, corner shop, market, taxi.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** role-plays; listening for prices. Mastery: 4 of 5 transactions completed. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `everyday-transactions`; block as reviewed in `reviews/tr.md`].

### `simple-online-posts`
- **Form:** past *-dı* plus an adjective; form labels *ad, soyad, doğum tarihi*.
- **Use:** Situation: social posts, reactions, form fields.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** short post-writing with a model; form filling. Mastery: 3 posts accepted by the grader. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D9). [V-doc: `docs/curriculum/tr.md`, row `simple-online-posts`; block as reviewed in `reviews/tr.md`].

### `relaying-simple-information`
- **Form:** The frames as the map names them: Passing on a name, number, price, time or place from a sign, notice or another person [V-doc: map row].
- **Use:** Situation: passing on a time, price, place from a sign or a person.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** mediation items (read a sign, tell a friend). Mastery: 4 of 5 details right. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D9). [V-doc: `docs/curriculum/tr.md`, row `relaying-simple-information`; block as reviewed in `reviews/tr.md`].

### `greetings-politeness`
- **Form:** *merhaba, selam, günaydın*; the *hoş geldiniz / hoş bulduk* pair; *teşekkürler, sağ ol, rica ederim*; *kolay gelsin* and *afiyet olsun* as chunks; *pardon* and *affedersiniz* (excuse me, to get attention or pass); *efendim* (answering the phone, answering when called, and *efendim?* for "sorry, I did not hear").
- **Use:** Situation: daily greetings and thanks, getting someone's attention, answering the phone or being called. Register boundary: *selam* and *sağ ol* informal; *teşekkür ederim* neutral-formal; *affedersiniz* more polite than *pardon*; *efendim?* is the polite "sorry?", a bare *ne?* is blunt [I].
- **Pitfalls:** en, es, fr, pt-BR: using *özür dilerim* (an apology, `polite-requests`) to get attention; reading *efendim* only as "sir/madam".
- **Teach and prove:** situation-to-formula matching on short clips (a phone call, a waiter, a crowded bus). Mastery: 8 of 10 over two days. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `greetings-politeness`; block as reviewed in `reviews/tr.md`].

### `sen-vs-siz`
- **Form:** *sen* (friends, family, children, peers online); *siz* (strangers, older people, service, writing, plural).
- **Use:** Situation: every address.
- **Pitfalls:** en, zh-Hans: no T/V habit; fr, es, pt-BR: positive. Contrast notes from the map [I]: es: `sen-vs-siz`: *tú* and *usted* are a close bridge, though *siz* takes second-person plural verbs, not third-person ones. hi: `sen-vs-siz`: Hindi's levels of *you* make the Turkish distinction natural. pt-BR: `sen-vs-siz`: *você* with third-person verbs is a partial bridge. fr: `sen-vs-siz`: *tu* and *vous* map closely onto *sen* and *siz*, including *siz* as plural (positive).
- **Teach and prove:** scenario cards; mastery: 9 of 10 choices. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `sen-vs-siz`; block as reviewed in `reviews/tr.md`].

### `hanim-bey-titles`
- **Form:** given name + *Hanım* / *Bey*; *Sayın* + surname in writing (B1).
- **Use:** Situation: addressing and referring to adults.
- **Pitfalls:** en, fr, es: surname plus title.
- **Teach and prove:** scenario items. Mastery: 4 of 5. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: [I]; register id *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `hanim-bey-titles`; block as reviewed in `reviews/tr.md`].

### `typing-turkish-letters`
- **Form:** typing *ç ğ ı İ ö ş ü*: iOS Turkish keyboard (separate *ı* key; long press elsewhere), Turkish Q and F layouts; the answer field carries a Turkish key row.
- **Use:** graded answers need the letters; chat without them is accepted in informal tasks with a note (`informal-messages`).
- **Pitfalls:** auto-capitalisation on a non-Turkish keyboard turns *i* into *I* (should be *İ*); the grader folds case with Turkish rules (`phonology/tr.md`).
- **Teach and prove:** one setup card, then typed items. Mastery evidence: Turkish letters present in 9 of 10 formal typed answers. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: TDK [I]; `docs/languages/tr.md` §2.3 [V-doc]. [V-doc: `docs/curriculum/tr.md`, row `typing-turkish-letters`; block as reviewed in `reviews/tr.md`].


## A2

### `future-acak`
- **Form:** *-(y)acak/-(y)ecek* + person ending, *k* → *ğ* before a vowel; spoken contractions recognised and accepted informally. *demek* and *yemek* raise their stem vowel before the *y* (labels: *diyecek*, *yiyecek*) [I; added by reviewer C for the coverage row `g-core-irregular-verbs`].
- **Use:** plans and predictions; also firm intention; as a participle later (`object-relative-dik`).
- **Pitfalls:** all: forgetting the softening in the first person; en: using *-iyor* for all futures (sometimes right: *-iyor* for scheduled near future).
- **Teach and prove:** plan chunks, then person drills; listening for the contracted forms. Mastery: 85% correct over 15 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; STC [I]. [V-doc: `docs/curriculum/tr.md`, row `future-acak`; block as reviewed in `reviews/tr.md`].

### `aorist-ir-ar`
- **Form:** *-r* after vowels; *-ar/-er* after most one-syllable stems; *-ır* (four-way) after longer stems and the thirteen one-syllable exceptions; negative *-maz/-mez*, first person *-mam/-mayız*.
- **Use:** habits, general truths, willingness, offers and polite requests in question form.
- **Pitfalls:** all: wrong vowel for one-syllable stems (stored on the verb card); using *-iyor* in offers; en: reading it as a simple future.
- **Teach and prove:** offers and habits as chunks; the exceptions as a card set. Mastery: 80% correct form choice over 20 verbs. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; LG [I]. [V-doc: `docs/curriculum/tr.md`, row `aorist-ir-ar`; block as reviewed in `reviews/tr.md`].

### `ability-abil`
- **Form:** *-(y)abil-* + tense; negative *-(y)ama-/-(y)eme-* (inability).
- **Use:** can, be able, permission questions with the aorist; the negative is not *-abil* + *-ma*.
- **Pitfalls:** all: building the negative from *-abil*; harmony on *-abil* (it has fixed *i*).
- **Teach and prove:** request and ability chunks, then contrast with inability. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `ability-abil`; block as reviewed in `reviews/tr.md`].

### `necessity-mali-lazim`
- **Form:** *-malı/-meli* + person; verbal noun *-ma* + possessive + *lazım/gerek*; *-mak zorunda* + person ending.
- **Use:** *-malı* is advice or moral must; *lazım/gerek* is everyday need and must; *zorunda* is external obligation ("have to").
- **Pitfalls:** en, es, fr, pt-BR: one form for all; *zorunda* without person endings.
- **Teach and prove:** three-way choice items with situation prompts. Mastery: 80% appropriate choice of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; frequency *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `necessity-mali-lazim`; block as reviewed in `reviews/tr.md`].

### `optative-alim`
- **Form:** *-(y)alım/-(y)elim* (let's); *-(y)ayım/-(y)eyim* + *mı* (shall I).
- **Use:** suggestions and offers; *-alım mı?* softens a suggestion.
- **Pitfalls:** all: using the future for suggestions.
- **Teach and prove:** planning dialogues. Mastery: 4 of 5. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `optative-alim`; block as reviewed in `reviews/tr.md`].

### `past-continuous-iyordu`
- **Form:** *-iyor* + *-du* + short person endings.
- **Use:** background to a past event, and past habits ("used to").
- **Pitfalls:** es, fr, pt-BR: map onto the imperfect well (positive); en: overusing *-dı* for background.
- **Teach and prove:** story items with background and event. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `past-continuous-iyordu`; block as reviewed in `reviews/tr.md`].

### `copula-past-ydi`
- **Form:** *-(y)dı* (*idi*) on nouns, adjectives, place forms; with *var/yok*.
- **Use:** "was" for states and places.
- **Pitfalls:** all: inventing a verb; dropping *y* after vowels.
- **Teach and prove:** "where were you" items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `copula-past-ydi`; block as reviewed in `reviews/tr.md`].

### `reported-past-mis`
- **Form:** *-mış* (four-way) + person endings.
- **Use:** past not witnessed, inferred from results, or just realised; the default for news heard second-hand and for stories.
- **Pitfalls:** all: using it as a plain past; en, es, fr, pt-BR: no grammatical evidential to map onto; hi, zh-Hans: same.
- **Teach and prove:** paired scenes (saw it versus found out); recognition first, then simple production. Mastery: 75% correct choice over 12 scenes. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `reported-past-mis`; block as reviewed in `reviews/tr.md`].

### `spatial-nouns-ust-alt`
- **Form:** owner-genitive + *üst, alt, ön, arka, yan, iç, ara, karşı* + possessive + case.
- **Use:** on, under, in front, behind, beside, inside, between, opposite; location versus direction by the case.
- **Pitfalls:** all: dropping a link in the chain; en: using these as prepositions before the noun.
- **Teach and prove:** picture scenes. Mastery: 8 of 10 full chains. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `spatial-nouns-ust-alt`; block as reviewed in `reviews/tr.md`].

### `postpositions-case-governed`
- **Form:** bare or genitive (pronouns) + *için, gibi, kadar, ile*; dative + *göre, kadar, doğru*; ablative + *sonra, önce, beri, başka*.
- **Use:** postpositions follow the noun and choose its case.
- **Pitfalls:** all: preposition order; wrong case with *göre/sonra*. Contrast notes from the map [I]: hi: `sov-word-order`, `postpositions-case-governed`, `locative-da`: Hindi is verb-final with postpositions, a strong positive bridge.
- **Teach and prove:** case-plus-postposition tiles. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `postpositions-case-governed`; block as reviewed in `reviews/tr.md`].

### `comparative-superlative`
- **Form:** ablative + (*daha*) + adjective; *en* + adjective; *kadar* (as … as) and *gibi* (like).
- **Use:** comparison; *daha* is optional when the ablative is present.
- **Pitfalls:** en, es, fr, pt-BR: "than" as a separate word; the standard of comparison left without *-dan* when it is stated; *daha* alone is fine when the standard is implicit.
- **Teach and prove:** comparing pictures. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `comparative-superlative`; block as reviewed in `reviews/tr.md`].

### `pronoun-case-forms`
- **Form:** *beni, bana, bende, benden, benim*; irregular dative *bana, sana*; *onu, ona* with *n*.
- **Use:** pronoun objects and complements; frequent in speech (*bana* rank 22 [V computed]).
- **Pitfalls:** all: regular forms for *bana/sana*.
- **Teach and prove:** case drills in chunks. Mastery: 9 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `pronoun-case-forms`; block as reviewed in `reviews/tr.md`].

### `case-governing-verbs`
- **Form:** verbs with dative (*binmek, inanmak, başlamak, yardım etmek*) and ablative (*korkmak, hoşlanmak, nefret etmek*); stored on the verb card.
- **Use:** case is lexical for these verbs.
- **Pitfalls:** all: accusative by English logic.
- **Teach and prove:** verb cards with their case; production items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `case-governing-verbs`; block as reviewed in `reviews/tr.md`].

### `personal-verbal-noun-ma`
- **Form:** *-ma/-me* + possessive (+ case).
- **Use:** "my going", the base of necessity, wishes (`nominal-complements-dik-ma`) and purpose with a new subject.
- **Pitfalls:** all: confusing with the negative *-ma* (stress differs: `stress-shifting-suffixes`).
- **Teach and prove:** necessity chunks, then segmentation. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `personal-verbal-noun-ma`; block as reviewed in `reviews/tr.md`].

### `purpose-mak-icin`
- **Form:** *-mak için*; *-ma* + possessive + *için* for another subject; dative infinitive *-maya* after verbs like *başlamak*.
- **Use:** "in order to"; same versus different subject.
- **Pitfalls:** all: *-mak için* with a different subject.
- **Teach and prove:** reasons for actions. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `purpose-mak-icin`; block as reviewed in `reviews/tr.md`].

### `hic-and-negative-pronouns`
- **Form:** *hiç, kimse, hiçbir şey, hiçbir yer, hiçbir zaman* + negative verb; *hiç* in questions = ever.
- **Use:** negative concord is obligatory.
- **Pitfalls:** en: a positive verb with *kimse*; es, fr, pt-BR: positive (concord).
- **Teach and prove:** question-answer pairs. Mastery: 9 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `hic-and-negative-pronouns`; block as reviewed in `reviews/tr.md`].

### `adverbs-and-ca`
- **Form:** *-ca/-ce/-ça/-çe*; adjectives as adverbs unchanged; language names in *-ca*; *olarak* (as, in the capacity of; and in adverbs such as *genel olarak*).
- **Use:** manner; "in Turkish"; *-ca* is unstressed.
- **Pitfalls:** all: adding *-ca* to every adverb.
- **Teach and prove:** language and manner items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `adverbs-and-ca`; block as reviewed in `reviews/tr.md`].

### `productive-suffixes-ci-li-siz-lik`
- **Form:** *-cı* (agent), *-lı* (with, from a place), *-sız* (without), *-lık* (thing for, abstract).
- **Use:** the first word-building learners can use; transparent derivations count with their root (`frequency/tr.md`).
- **Pitfalls:** all: wrong harmony and *c/ç*; zh-Hans, en: compounds instead.
- **Teach and prove:** build-a-word tiles; guess-the-meaning items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `productive-suffixes-ci-li-siz-lik`; block as reviewed in `reviews/tr.md`].

### `question-particle-with-tenses`
- **Form:** *mi* + person in *-iyor*, *-acak*, aorist; after the person ending in *-dı*; tag *değil mi?*; alternative questions with two *mi* particles (X *mi*, Y *mi*) and *yoksa* (or, in questions).
- **Use:** yes/no questions in every tense; the tag checks agreement.
- **Pitfalls:** all: person ending on the verb in *-iyor* questions; *mi* placement in the *-dı* past; en, es, fr, pt-BR: *veya* or *ya da* for "or" in a question where *yoksa* is natural.
- **Teach and prove:** tense-by-tense tiles, then free questions. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `question-particle-with-tenses`; block as reviewed in `reviews/tr.md`].

### `light-verbs-etmek-olmak`
- **Form:** noun + *etmek, olmak, yapmak, vermek, almak*; the noun's case requirement stays (*-a yardım etmek*).
- **Use:** a large share of verbs; *etmek* active, *olmak* change of state, *edilmek* passive.
- **Pitfalls:** all: wrong light verb; spelling the joined forms (*affetmek*) apart.
- **Teach and prove:** cards store noun + light verb + case. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; frequency *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `light-verbs-etmek-olmak`; block as reviewed in `reviews/tr.md`].

### `shopping-money-vocab`
- **Form:** shops, market units (kilo, *tane*), prices, discounts, card payment, receipts. Size and band: ~80 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Shops, markets, quantities, prices, discounts and paying by card (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** listening to prices, shop role-plays. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `shopping-money-vocab`; block as reviewed in `reviews/tr.md`].

### `travel-transport-vocab`
- **Form:** tickets, the city card, bus, *dolmuş*, ferry, coach, delays and announcements, with *binmek/inmek* and the dative/ablative. Size and band: ~90 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields; also place names with their stress mark (Sezer stress), the case governed (*binmek* + dative, *inmek* + ablative).
- **Use:** Tickets, the city transport card, buses, dolmuş, ferries and long-distance coaches, delays and announcements (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** announcement listening. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `travel-transport-vocab`; block as reviewed in `reviews/tr.md`].

### `health-vocab`
- **Form:** symptoms, doctor, pharmacy, *geçmiş olsun*. Size and band: ~70 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields; also the case each verb governs.
- **Use:** Illness and pain, the doctor's, the pharmacy (eczane) and geçmiş olsun (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** pharmacy dialogues. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `health-vocab`; block as reviewed in `reviews/tr.md`].

### `daily-routine-vocab`
- **Form:** routine verbs in the aorist; time words. Size and band: ~60 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** The day's routine verbs, told with the aorist for habits (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** describe a day. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `daily-routine-vocab`; block as reviewed in `reviews/tr.md`].

### `leisure-sports-vocab`
- **Form:** hobbies, football and clubs, tea gardens, going out. Size and band: ~80 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields; also loan tag for English sports loans.
- **Use:** Hobbies, football and its clubs, going out, tea gardens (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** likes and plans. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `leisure-sports-vocab`; block as reviewed in `reviews/tr.md`].

### `describing-people`
- **Form:** appearance and character, many in *-lı/-sız*. Size and band: ~70 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Appearance and character, many adjectives in -lı and -sız (gözlüklü, sakallı) (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** describe pictures. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `describing-people`; block as reviewed in `reviews/tr.md`].

### `feelings-vocab`
- **Form:** emotion words and the case each takes; frequent chunks for boredom and annoyance. Size and band: ~50 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields; also the case each word governs (*-dan korkmak*, *-a kızmak*).
- **Use:** Feelings and moods, with the frequent idiom canı sıkılmak and the case each feeling word takes (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** situation-to-feeling items. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `feelings-vocab`; block as reviewed in `reviews/tr.md`].

### `nature-and-animals-vocab`
- **Form:** landscape, sea, plants, animals, as noun compounds. Size and band: ~80 lemmas (lemma ranks 1,001–2,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Seas, mountains, plants and animals (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** picture recall. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `nature-and-animals-vocab`; block as reviewed in `reviews/tr.md`].

### `circumflex-and-loan-vowel-length`
- **Form:** *â, î, û* for long vowels or palatal *k, g, l* in some loans (*kâr/kar*, *hâlâ/hala*); unmarked long vowels in Arabic and Persian loans.
- **Use:** The circumflex marks a long vowel or a palatal consonant in some loans (kâr and kar, hâlâ and hala); long vowels in Arabic and Persian loans heard, not marked in spelling (map row).
- **Pitfalls:** all: reading *â* as a different vowel; ignoring the palatal *k, g, l* before it; en, fr: carrying the source pronunciation of Arabic and Persian loans; dropping the circumflex in typing (accepted) [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** pairs in reading; dictation with tolerance. Scoring: missing circumflex accepted in typing; length feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `circumflex-and-loan-vowel-length`; block as reviewed in `reviews/tr.md`].

### `stress-shifting-suffixes`
- **Form:** unstressable endings (*-ma* negative, *mi*, copula endings, *-ken*, *-ca*, *-la*, *-dır*) put stress before them.
- **Use:** Endings that are never stressed and put the stress before them: negative -ma/-me, mi, the person endings of the copula, -ken, -ca in adverbs (map row).
- **Pitfalls:** all: stressing the unstressable endings (*-ma* negative, *mi*, the copula endings, *-ken*, *-dır*) like any other ending; en, hi: root stress [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** contrast of negative *-ma* and verbal noun *-ma* by stress; listening. Scoring: feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: GK [I]; ZO [I]. [V-doc: `docs/curriculum/tr.md`, row `stress-shifting-suffixes`; block as reviewed in `reviews/tr.md`].

### `focus-stress`
- **Form:** sentence stress on the preverbal focus; the verb after it is low.
- **Use:** The focused word before the verb carries the sentence stress and the verb after it is said low (map row).
- **Pitfalls:** en, es, fr, pt-BR: sentence stress on the last word or the verb; zh-Hans: no deaccenting of the verb after the focus [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** shadowing with focus marked; question-answer pairs. Feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `focus-stress`; block as reviewed in `reviews/tr.md`].

### `everyday-connectors`
- **Form:** *ve, ama, sonra, çünkü, yani, o yüzden*, *-dan sonra*.
- **Use:** Situation: short narratives and messages.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** join-the-sentences items with given chunks. Mastery: 4 of 5 joined texts. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `everyday-connectors`; block as reviewed in `reviews/tr.md`].

### `invitations-and-arrangements`
- **Form:** *-alım mı?*, aorist questions, *-acak* for plans; declining with a reason and a wish.
- **Use:** Situation: inviting, accepting, declining, fixing a time. Register boundary: declining softened, never a bare no.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** message exchanges. Mastery: 3 complete arrangements. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `invitations-and-arrangements`; block as reviewed in `reviews/tr.md`].

### `online-transactions`
- **Form:** form fields, confirmation messages with *-(y)ınız* and the passive.
- **Use:** Situation: booking, ordering, registering online.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** simulated forms. Mastery: 3 completed. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D9). [V-doc: `docs/curriculum/tr.md`, row `online-transactions`; block as reviewed in `reviews/tr.md`].

### `relaying-the-main-point`
- **Form:** *-mış* for reported content; *diyor* chunks.
- **Use:** Situation: passing on a notice or message.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** read-then-tell items. Mastery: 4 of 5 main points. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D9). [V-doc: `docs/curriculum/tr.md`, row `relaying-the-main-point`; block as reviewed in `reviews/tr.md`].

### `group-task-language`
- **Form:** asking opinions (*sen ne dersin?*), *-alım*, agreeing.
- **Use:** Situation: simple shared tasks.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** AI-partner task. Mastery: task completed in 2 sessions. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR (as French D9). [V-doc: `docs/curriculum/tr.md`, row `group-task-language`; block as reviewed in `reviews/tr.md`].

### `telling-what-you-did`
- **Form:** *-dı* chain with time words and connectors.
- **Use:** Situation: weekend, trip, work.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** short spoken and written accounts. Mastery: 3 accepted accounts. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `telling-what-you-did`; block as reviewed in `reviews/tr.md`].

### `situational-formulas`
- **Form:** *kolay gelsin, geçmiş olsun, afiyet olsun, elinize sağlık, hayırlı olsun, başınız sağ olsun* and their replies.
- **Use:** Situation: someone working, ill, eating, cooking for you, starting something, bereaved. Register boundary: formulas are expected; missing them reads as cold [I].
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** picture-situation matching, then production. Mastery: 5 of 6 situations. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: [I]; frequency *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `situational-formulas`; block as reviewed in `reviews/tr.md`].

### `polite-requests`
- **Form:** *-abilir misiniz?*, aorist questions, *rica etsem*, *lütfen*; apologies: *özür dilerim*, and *kusura bakma* (sen) / *kusura bakmayın* (siz) for small faults and interruptions; replies: *önemli değil*, *sorun değil*, and *estağfurullah* for recognition (a modest reply to thanks, praise or an apology) [I].
- **Use:** Situation: service and strangers: asking, and apologising when something goes wrong. Register boundary: bare imperative only with friends; *kusura bakmayın* and *özür dilerim* with strangers; the sen/siz split as in `sen-vs-siz`.
- **Pitfalls:** en: one "sorry" for every case (attention, apology, sympathy); es, pt-BR, fr: *pardon* for a real apology.
- **Teach and prove:** request and apology scenarios rated for politeness; pick-the-reply items. Mastery: 4 of 5 request scenarios and 4 of 5 apology scenarios, over two days. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `polite-requests`; block as reviewed in `reviews/tr.md`].

### `informal-messages`
- **Form:** spoken forms in writing, abbreviations (*slm, tmm, nbr*), ASCII typing.
- **Use:** Situation: chat with friends. Register boundary: accepted in informal tasks with a note; flagged in formal ones.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** chat exchanges. Mastery: 3 accepted exchanges. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. Data: *slm* and *tmm* rank about 116,000 and 135,000 in subtitles [V computed]: chat forms are rare there, so their weight comes from pool captions and comments (`frequency/tr.md`). [V-doc: `docs/curriculum/tr.md`, row `informal-messages`; block as reviewed in `reviews/tr.md`].

### `fictive-kin-address`
- **Form:** *abi, abla, amca, teyze, kardeşim, hocam*.
- **Use:** Situation: shops, taxis, neighbours, teachers, colleagues. Register boundary: age and familiarity decide; *hocam* is widely used beyond teachers [I]; avoid with officials in formal settings.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** scenario choice items. Mastery: 4 of 5. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: [I]; register id *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `fictive-kin-address`; block as reviewed in `reviews/tr.md`].

### `olmak-as-be`
- **Form:** *olmak* in the future, infinitive, aorist, imperative, necessity and after modals; *olacak*, *olmuş* for *var/yok*.
- **Use:** "be" wherever the person endings cannot go, and "become".
- **Pitfalls:** all: attaching *-acak* to a noun directly; en: confusing "be" and "become".
- **Teach and prove:** future-plan items about jobs and places. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; LG [I]. [V-doc: `docs/curriculum/tr.md`, row `olmak-as-be`; block as reviewed in `reviews/tr.md`].

### `third-person-imperative-sin`
- **Form:** *-sın/-sınlar*; formal written *-(y)ınız* (*-mayınız* for prohibitions); the urging *-sana/-sene* of casual speech.
- **Use:** let him, may it be; the formulas of the moment are built on it; *-(y)ınız* in signs and written instructions; *-sana/-sene* urges a friend (recognised at A2, produced in casual tasks from B1).
- **Pitfalls:** all: reading *-sın* as "you"; bare stem in formal writing; *-sana* used with strangers (too familiar).
- **Teach and prove:** recognising formulas and signs; producing *-sın* in wishes and *-(y)ınız* in a written notice. Mastery: 8 of 10 over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `third-person-imperative-sin`; block as reviewed in `reviews/tr.md`].

### `duration-dir-and-dan-beri`
- **Form:** time span + *-dır/-dir/-tır*; *-dan beri*; *önce*, *sonra* after a time span; frequency words.
- **Use:** duration continuing to now uses the present (*-iyor*), unlike English perfect.
- **Pitfalls:** en, fr, es, pt-BR: past tense with duration; confusing durational *-dır* with probability *-dır*.
- **Teach and prove:** "how long" questions about self. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `duration-dir-and-dan-beri`; block as reviewed in `reviews/tr.md`].

### `ordinals-distributives-tane`
- **Form:** *-(ı)ncı* ordinals; *-(ş)ar* distributives; *tane*; *yarım/buçuk*; *yüzde*.
- **Use:** floors, dates, rankings; "one each"; counting objects in shops with *tane*.
- **Pitfalls:** all: *yarım* versus *buçuk* (alone versus after a number); zh-Hans: overusing *tane* as a classifier everywhere.
- **Teach and prove:** shop and building items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `ordinals-distributives-tane`; block as reviewed in `reviews/tr.md`].

### `holidays-and-religious-expressions`
- **Form:** *bayram*, *Ramazan*, *kandil*, national days by date, the greeting for each, and religious-origin formulas (*inşallah*, *maşallah*, condolence formula). Size and band: ~40 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields; also the reply formula, and a "used by religious and secular speakers" note. Used across religious and secular speakers as social formulas; taught as usage, never as belief; *inşallah* ranks about 6,100 after Turkish-aware folding in subtitles [V computed], higher in speech [I].
- **Use:** Bayram, Ramazan and kandil, the national days (23 Nisan, 29 Ekim), the greeting for each, and formulas of religious origin used by religious and secular speakers alike (inşallah, maşallah, Allah rahmet eylesin), with when each fits (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** situation-to-formula matching; calendar items. Mastery: 4 of 5 situations. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: [I]; culture id *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `holidays-and-religious-expressions`; block as reviewed in `reviews/tr.md`].

### `double-consonants`
- **Form:** geminate versus single consonants, held for about twice as long [I].
- **Use:** A doubled letter is a held consonant (anne, elli, dikkat): said longer, never simplified, and spelt as heard (map row).
- **Pitfalls:** en, fr, es, pt-BR, zh-Hans: simplify geminates; hi: positive (geminates exist).
- **Teach and prove:** reading aloud of frequent words with double letters; spelling dictation. Scoring: transcript-only; length feedback later. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; GK [I]. [V-doc: `docs/curriculum/tr.md`, row `double-consonants`; block as reviewed in `reviews/tr.md`].


## B1

### `conditional-sa`
- **Form:** *-sa/-se* + short person endings on a verb (usually after the aorist or another tense); *ise* / *-(y)sa* after nouns and place forms.
- **Use:** real conditions; *-sa* on a bare stem also gives wishes and suggestions.
- **Pitfalls:** all: putting "if" as a separate word only (*eğer* is optional and still needs *-sa*); wrong person set.
- **Teach and prove:** if-then chunks, then segmentation. Mastery: 80% correct over 15 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `conditional-sa`; block as reviewed in `reviews/tr.md`].

### `unreal-conditional`
- **Form:** *-sa* + *-dı* (*-saydı*) in the if-part; aorist + *-dı* (*-ırdı*) in the main part; *keşke* + *-sa*.
- **Use:** hypothetical and counterfactual; regrets and wishes.
- **Pitfalls:** en, es, fr, pt-BR: mapping tense by tense from their own system.
- **Teach and prove:** "what would you do" prompts. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `unreal-conditional`; block as reviewed in `reviews/tr.md`].

### `subject-relative-an`
- **Form:** verb + *-(y)an/-(y)en* before the noun; negative *-mayan*.
- **Use:** relative clause where the head is the subject; also "the one who".
- **Pitfalls:** en, es, fr, pt-BR: postnominal order and a relative word; zh-Hans: positive (prenominal *de*). Contrast notes from the map [I]: en: `sov-word-order`, `subject-relative-an`, `object-relative-dik`: everything English puts after a noun (*the book that I read*) comes before it in Turkish; relative clauses are the biggest single load. zh-Hans: `subject-relative-an`, `object-relative-dik`: Mandarin also puts relative clauses before the noun (with *de*), a real positive bridge, unlike English.
- **Teach and prove:** build-the-phrase tiles from two facts. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `subject-relative-an`; block as reviewed in `reviews/tr.md`].

### `object-relative-dik`
- **Form:** *-dık* + possessive (subject's person) before the head; *-acak* + possessive for the future; *k* → *ğ*.
- **Use:** relatives on objects, places, times; the subject goes into the genitive.
- **Pitfalls:** all: using *-an* where *-dık* is needed; missing the genitive on the subject. Contrast notes from the map [I]: en: `sov-word-order`, `subject-relative-an`, `object-relative-dik`: everything English puts after a noun (*the book that I read*) comes before it in Turkish; relative clauses are the biggest single load. es: `sov-word-order`, `object-relative-dik`: as for English. zh-Hans: `subject-relative-an`, `object-relative-dik`: Mandarin also puts relative clauses before the noun (with *de*), a real positive bridge, unlike English.
- **Teach and prove:** contrast sets *-an* versus *-dık*; tiles. Mastery: 75% over 20 items. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `object-relative-dik`; block as reviewed in `reviews/tr.md`].

### `nominal-complements-dik-ma`
- **Form:** *-dık* + possessive + case (facts); *-ma* + possessive + case (wishes, requests, evaluations).
- **Use:** that-clauses as nouns before the main verb.
- **Pitfalls:** all: wrong nominaliser for the verb class; dropping the possessive.
- **Teach and prove:** verb cards tagged fact or wish; transformation items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `nominal-complements-dik-ma`; block as reviewed in `reviews/tr.md`].

### `converbs-ip-arak`
- **Form:** *-(y)ıp* (and then; shares tense), *-(y)arak* (by, while), *-madan* (without).
- **Use:** chaining actions without *ve*.
- **Pitfalls:** all: putting tense on both verbs; *-ıp* with negation scope confusion.
- **Teach and prove:** sequence pictures. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `converbs-ip-arak`; block as reviewed in `reviews/tr.md`].

### `temporal-clauses`
- **Form:** *-(y)ken*, *-(y)ınca*, *-dıktan sonra*, *-madan önce*, *-dığında*, *-(y)ana kadar* and *-(y)ıncaya kadar* (until).
- **Use:** when, while, after, before, until; *-(y)ıncaya kadar* is the more formal "until".
- **Pitfalls:** all: conjunction search; *-ken* harmony (none: invariant).
- **Teach and prove:** timeline items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `temporal-clauses`; block as reviewed in `reviews/tr.md`].

### `reason-clauses`
- **Form:** *-dığı için*, *çünkü*, *-dan dolayı*, *diye*.
- **Use:** *çünkü* in speech after the main clause; nominal forms before it.
- **Pitfalls:** all: only *çünkü*.
- **Teach and prove:** cause-effect items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `reason-clauses`; block as reviewed in `reviews/tr.md`].

### `passive-il-in`
- **Form:** *-ıl* after consonants, *-n* after vowels, *-ın* after *l*; impersonal passive of intransitives.
- **Use:** signs, rules, news; the agent is rarely stated.
- **Pitfalls:** all: wrong allomorph; adding an agent phrase where none is used.
- **Teach and prove:** sign reading, transformation items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `passive-il-in`; block as reviewed in `reviews/tr.md`].

### `causative`
- **Form:** *-dır/-tır*, *-t*, *-ır*, *-ar* (lexically chosen).
- **Use:** make or have someone do; many transitives are causatives of intransitives.
- **Pitfalls:** all: wrong allomorph; case of the causee (dative or accusative).
- **Teach and prove:** service scenes (have something done). Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `causative`; block as reviewed in `reviews/tr.md`].

### `reflexive-reciprocal`
- **Form:** *kendi*, *kendim*, *kendini*; *birbiri*; verbs in *-ın* (reflexive) and *-ış* (reciprocal).
- **Use:** self-directed and mutual actions.
- **Pitfalls:** es, fr, pt-BR: reflexive pronouns where Turkish uses *-ın* verbs.
- **Teach and prove:** picture items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `reflexive-reciprocal`; block as reviewed in `reviews/tr.md`].

### `evidential-imis`
- **Form:** *-(y)mış* (*imiş*) after nouns and tense forms (*-iyormuş*, *-acakmış*).
- **Use:** hearsay, inference, surprise; also storytelling and polite distance.
- **Pitfalls:** all: using *-dı* when reporting what one was told.
- **Teach and prove:** told versus saw items; listening for surprise. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `evidential-imis`; block as reviewed in `reviews/tr.md`].

### `ki-adjective-suffix`
- **Form:** locative + *-ki*; time words + *-ki*; genitive + *-ki* (*benimki*); does not harmonise except in a few words.
- **Use:** "the one in/at", "today's", "mine".
- **Pitfalls:** all: harmonising *-ki*; confusing with the conjunction *ki* (written apart).
- **Teach and prove:** spelling and meaning items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `ki-adjective-suffix`; block as reviewed in `reviews/tr.md`].

### `ki-conjunction-and-diye`
- **Form:** *ki* (that, so that) written apart; *diye* after a quote or intention.
- **Use:** speech reporting in conversation: direct quote + *dedi*, or *dedi ki* + quote; *diye* also for purpose.
- **Pitfalls:** all: indirect speech by back-shifting tense (Turkish does not).
- **Teach and prove:** report-what-they-said items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `ki-conjunction-and-diye`; block as reviewed in `reviews/tr.md`].

### `future-in-past-acakti`
- **Form:** *-acak* + *-tı*.
- **Use:** plans that did not happen; was about to.
- **Pitfalls:** en: overusing it for conditionals.
- **Teach and prove:** changed-plan stories. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `future-in-past-acakti`; block as reviewed in `reviews/tr.md`].

### `possibility-abilir-and-dir`
- **Form:** *-abilir* (may); *-dır* on forms (probably; formal fact).
- **Use:** *-dır* in speech is a guess, in writing a statement of fact (notices, textbooks).
- **Pitfalls:** all: reading every *-dır* as certainty.
- **Teach and prove:** guess-from-context items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `possibility-abilir-and-dir`; block as reviewed in `reviews/tr.md`].

### `post-verbal-elements`
- **Form:** subject, object or adverb placed after the verb; low pitch.
- **Use:** backgrounded or afterthought material in casual speech; never new information.
- **Pitfalls:** all: putting new information after the verb.
- **Teach and prove:** listening first; then casual production in chat and Say-it items. Mastery: 80% over at least 10 recognition items, plus 2 casual productions (a typed chat reply or a Say-it line) with known material placed after the verb, counted separately, on two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `post-verbal-elements`; block as reviewed in `reviews/tr.md`].

### `reduplication`
- **Form:** full repetition; intensive prefix (first syllable + *p, m, r, s*); *m*-doubling.
- **Use:** manner, intensity, "and the like" (dismissive, informal).
- **Pitfalls:** all: inventing intensive prefixes (they are lexical).
- **Teach and prove:** recognition, then the frequent set produced. Mastery: 80% over at least 10 recognition items, plus 2 typed productions from the frequent set (a repeated adverb, an intensive adjective), on two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `reduplication`; block as reviewed in `reviews/tr.md`].

### `indefinite-pronouns`
- **Form:** *biri, bir şey, bir yer, herkes, her şey, bazı, birkaç, hepsi*.
- **Use:** someone, something; *her* + singular noun.
- **Pitfalls:** all: plural after *her*.
- **Teach and prove:** substitution items. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `indefinite-pronouns`; block as reviewed in `reviews/tr.md`].

### `work-and-study-vocab`
- **Form:** workplaces, schooling, exams, CVs, meetings; light-verb pairs. Size and band: ~120 lemmas (lemma ranks 2,001–3,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Workplaces, schooling, exams, applications and meetings (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** job-ad reading, interviews. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `work-and-study-vocab`; block as reviewed in `reviews/tr.md`].

### `technology-internet-vocab`
- **Form:** devices, apps, social media; English loans in Turkish spelling and native coinages side by side. Size and band: ~100 lemmas (lemma ranks 2,001–3,000, `frequency/tr.md`); entries carry the profile V fields; also loan tag and Turkish spelling of the loan, with its doublet coinage if any.
- **Use:** Devices, apps and online life, with English loans in Turkish spelling and Turkish coinages (bilgisayar) (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** UI-reading items. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `technology-internet-vocab`; block as reviewed in `reviews/tr.md`].

### `housing-vocab`
- **Form:** renting, deposits, building fees, repairs, neighbours. Size and band: ~80 lemmas (lemma ranks 2,001–3,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Renting, apartment blocks and the building's shared costs, bills and repairs (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** ad reading, complaint role-play. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `housing-vocab`; block as reviewed in `reviews/tr.md`].

### `everyday-admin-vocab`
- **Form:** offices, forms, ID, residence permits, the e-government portal, appointments. Size and band: ~100 lemmas (lemma ranks 2,001–3,000, `frequency/tr.md`); entries carry the profile V fields; also doublet tag where the official text uses the older word.
- **Use:** Offices, forms, identity documents, residence permits and the government portal as word fields (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** form reading. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `everyday-admin-vocab`; block as reviewed in `reviews/tr.md`].

### `false-friends`
- **Form:** per native language: French loans with shifted meaning, English look-alikes, Persian/Arabic loans shared with hi (Urdu-Hindi) with different meanings. Size and band: ~40 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Use:** Words that mislead, keyed by native language (contrast notes) (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers]. Contrast notes from the map [I]: hi: **Shared loanwords:** many everyday Turkish words of Persian and Arabic origin have Hindustani relatives (*kitap*, *dost*, *hava*, *dünya*, *şehir*), a large vocabulary head start; check meanings, which sometimes differ (`false-friends`).
- **Teach and prove:** contrast cards keyed by native language. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `false-friends`; block as reviewed in `reviews/tr.md`].

### `everyday-slang-and-loans`
- **Form:** *aynen, valla, harbiden, cidden, kanka, efsane* and the like; age and setting tags. Size and band: ~60 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields; also register tag (casual), never shown as standard.
- **Use:** aynen, valla, harbiden, cidden, kanka, efsane: the colloquial words in every vlog (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** listening in vlogs; informal production only. Mastery: 80% recognition of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: STC [I]; frequency *(judgement)*. Data: in subtitles *aynen* ranks 560, *valla* 7,752, *kanka* 3,993 [V computed]; speech will rank them differently. [V-doc: `docs/curriculum/tr.md`, row `everyday-slang-and-loans`; block as reviewed in `reviews/tr.md`].

### `connected-speech-reductions`
- **Form:** syllable-final *r* dropped, merged vowels around *ğ*, *n* → *m* before *b*, short-ending vowels lost, *h* weakened.
- **Use:** Dropped and merged sounds of fast speech (r dropped at the end of a syllable, ğ vowels merged, n becoming m before b, the vowel of a short ending lost), recognised and never required (map row).
- **Pitfalls:** all: missing words in fast speech because syllable-final *r* drops (*bi* for *bir*, *-iyo* for *-iyor*), *n* becomes *m* before *b*, and short vowels go; never an error in production, but a listening gap [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** slow/fast pairs; dictation of fast speech into standard spelling. Scoring: recognition only; never required. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; STC [I]. [V-doc: `docs/curriculum/tr.md`, row `connected-speech-reductions`; block as reviewed in `reviews/tr.md`].

### `intonation-patterns`
- **Form:** statements, *mi* questions, lists, surprise, politeness.
- **Use:** Falling statements, the mi question, lists, and the melody of surprise and politeness (map row).
- **Pitfalls:** en, es, fr, pt-BR: final rises on yes/no questions and flat lists; all: misreading polite or surprised tunes as neutral [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** shadowing; identify-the-attitude items. Feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `intonation-patterns`; block as reviewed in `reviews/tr.md`].

### `loanword-pronunciation`
- **Form:** French and English loans pronounced and spelt the Turkish way; foreign names.
- **Use:** French and English loans said and spelt the Turkish way (otobüs, şoför, kuaför), and foreign names (map row).
- **Pitfalls:** fr, en: native pronunciation of the loan. Contrast notes from the map [I]: fr: **French loanwords** in Turkish spelling (*otobüs*, *şoför*, *kuaför*, *asansör*) are a vocabulary head start (`loanword-pronunciation`).
- **Teach and prove:** read-aloud and spelling of loans. Feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `loanword-pronunciation`; block as reviewed in `reviews/tr.md`].

### `discourse-particles`
- **Form:** *yani, işte, hani, ya, şey, zaten, artık, bari, sanki, acaba*; sentence-final *ya*, *be*, *ki*.
- **Use:** Situation: conversation. Register boundary: *be* is very familiar; avoid with strangers.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** "what does the particle add" items from clips. Mastery: 75% recognition; 3 appropriate productions of at least 10 items over two days. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: STC [I]; GK [I]. [V-doc: `docs/curriculum/tr.md`, row `discourse-particles`; block as reviewed in `reviews/tr.md`].

### `spoken-fillers`
- **Form:** *şey, yani, ee, işte, nasıl desem*.
- **Use:** Situation: holding the turn.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** spoken tasks with prompted fillers. Mastery: fillers used, no long silence in 3 tasks. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `spoken-fillers`; block as reviewed in `reviews/tr.md`].

### `idioms`
- **Form:** body-part idioms (*göz, baş, el, kafa, can*) as citation forms.
- **Use:** Situation: everyday speech.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** meaning-matching; production of 20 frequent ones. Mastery: 80% recognition of at least 10 items over two days. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `idioms`; block as reviewed in `reviews/tr.md`].

### `sequencing-a-story`
- **Form:** *önce, sonra, ondan sonra, en sonunda*, converbs.
- **Use:** Situation: stories and plots.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** retell a clip. Mastery: 2 accepted retellings. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `sequencing-a-story`; block as reviewed in `reviews/tr.md`].

### `expressing-opinion`
- **Form:** *bence, bana göre, -dığını düşünüyorum, sence?*.
- **Use:** Situation: discussions, comments.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** opinion prompts. Mastery: 3 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `expressing-opinion`; block as reviewed in `reviews/tr.md`].

### `cause-and-consequence`
- **Form:** *çünkü, bu yüzden, -dığı için, -dan dolayı*.
- **Use:** Situation: explaining.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** cause-effect tasks. Mastery: 3 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `cause-and-consequence`; block as reviewed in `reviews/tr.md`].

### `complaints-and-problems`
- **Form:** problem statement, polite request, *maalesef*.
- **Use:** Situation: shop, office, flat. Register boundary: *siz* and softening throughout.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** complaint role-plays. Mastery: 2 resolved. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `complaints-and-problems`; block as reviewed in `reviews/tr.md`].

### `hopes-plans-ambitions`
- **Form:** *-mak istiyorum, umarım, inşallah* (everyday, across speakers), *olmak* for becoming, conditionals.
- **Use:** Situation: plans and hopes.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** future-self talk. Mastery: 2 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `hopes-plans-ambitions`; block as reviewed in `reviews/tr.md`].

### `online-comments-and-replies`
- **Form:** reaction words, *sen* by default online, emojis.
- **Use:** Situation: social media and forums.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** reply-to-post items. Mastery: 3 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `online-comments-and-replies`; block as reviewed in `reviews/tr.md`].

### `summarising-a-short-text`
- **Form:** *-mış*, *-dığını söylüyor*.
- **Use:** Situation: passing on a text.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** read-and-summarise. Mastery: 3 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `summarising-a-short-text`; block as reviewed in `reviews/tr.md`].

### `checking-understanding`
- **Form:** repeat-back with *yani*, *doğru mu anladım?*, *değil mi?*, embedded questions.
- **Use:** Situation: clarifying.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** dialogue items. Mastery: 8 of 10 recognition items, plus 3 accepted repair moves in dialogue items or a Talk scene, on two days. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `checking-understanding`; block as reviewed in `reviews/tr.md`].

### `informal-go-between`
- **Form:** *diyor ki*, *diye*.
- **Use:** Situation: relaying between two people.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** three-party simulations. Mastery: 2 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `informal-go-between`; block as reviewed in `reviews/tr.md`].

### `formal-register`
- **Form:** *Sayın* + surname or title, *-(y)ınız*, *Saygılarımla*.
- **Use:** Situation: formal letters and emails. Register boundary: no spoken forms, no *sen*.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** email writing. Mastery: 2 accepted. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `formal-register`; block as reviewed in `reviews/tr.md`].

### `spoken-vs-written-turkish`
- **Form:** the spoken forms and post-verbal order versus their written equivalents.
- **Use:** Situation: choosing forms for speech or writing. Register boundary: described neutrally; never mocking speakers.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** convert chat to written and back. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: STC [I]; TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `spoken-vs-written-turkish`; block as reviewed in `reviews/tr.md`].

### `indirect-politeness`
- **Form:** *acaba*, *rica etsem*, *mümkünse*, *-sa iyi olur*, *-sa olur mu?*.
- **Use:** Situation: softening requests and refusals.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** politeness-rating items. Mastery: 4 of 5. Mastery evidence: profile F (see Mastery profiles).
- **Sources:** Map row: [I]. [V-doc: `docs/curriculum/tr.md`, row `indirect-politeness`; block as reviewed in `reviews/tr.md`].

### `paired-conjunctions`
- **Form:** *hem … hem*, *ne … ne* (with a positive verb), *ya … ya*, *gerek … gerek(se)*.
- **Use:** both, neither, either; *ne … ne* carries the negation itself.
- **Pitfalls:** en, es, fr, pt-BR: adding verbal negation to *ne … ne*.
- **Teach and prove:** combining two facts. Mastery: 8 of 10. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `paired-conjunctions`; block as reviewed in `reviews/tr.md`].

### `focus-particles-bile-de-ise`
- **Form:** *de/da* (also, even), *bile* (even), *sadece, yalnız, ancak* (only), *ise/-sa* (as for).
- **Use:** placed after the focused word; *ise* contrasts topics, frequent in writing.
- **Pitfalls:** all: placing them before the word; joining *de*.
- **Teach and prove:** "which word is in focus" items; placement tiles. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `focus-particles-bile-de-ise`; block as reviewed in `reviews/tr.md`].

### `diminutives-cik`
- **Form:** *-cık/-cik/-cuk/-cük* and *-çık* forms; *-cağız*; *-cığım* in address; final *k* dropped before them.
- **Use:** small, dear, poor thing; affectionate address in families.
- **Pitfalls:** all: forming them on any noun; es, pt-BR: overusing them (their diminutives are freer).
- **Teach and prove:** recognition first; the frequent forms produced. Mastery: 80% over at least 10 recognition items, plus 2 productions of frequent forms (a *-cığım* address in a family chat scene, a *küçücük*-type adjective), on two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `diminutives-cik`; block as reviewed in `reviews/tr.md`].

### `indirect-questions`
- **Form:** question word + *-dığını/-acağını*; *-ıp -madığını* for whether; with *bilmek, sormak, merak etmek*.
- **Use:** embedded questions in requests and reports.
- **Pitfalls:** all: keeping *mi* or direct-question order inside.
- **Teach and prove:** "ask whether / tell me when" transformations. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `indirect-questions`; block as reviewed in `reviews/tr.md`].

### `pluperfect-misti`
- **Form:** *-mış* plus the past copula *-tı/-dı/-tu/-du* (labels: *gelmiştim*, *görmüştük*), with the person endings of the *-dı* past; negative with *-ma/-me* before *-mış* [I].
- **Use:** The past before the past in narratives and explanations: an event already over before another past event or time. Built from two endings the learner knows at A2 (`reported-past-mis`, `copula-past-ydi`) [I].
- **Pitfalls:** en, es, fr, pt-BR: expecting a separate auxiliary for had; all: using *-mıştı* for every past in a story, or reading it as hearsay *-mış* only [I; written in the migration, not seen by the reviewers].
- **Teach and prove:** Timeline cards with two past events; choose-the-form between *-dı* and *-mıştı*; typed fill-in in a short narrative; one correct use in a story scene. Mastery evidence: profile G (default threshold 80%).
- **Sources:** Map row: GK [I]; LG [I]. Added in the migration to STANDARD.md for domain `g-anteriority-past` [V-doc: `docs/curriculum/tr.md`, Completeness checklist; `reviews/tr.md`, Post-review changes (migration)].

### `confusable-verbs`
- **Form:** Verb pairs with their case frames, as single citation forms: *bilmek* (a fact, a skill) and *tanımak* (a person, a place); *getirmek* (bring here) and *götürmek* (take there); *ayrılmak* (leave a place, with *-dan*) and *bırakmak* (leave something behind, let). Size ~20 lemmas, placed by can-do, inside the B1 band of `frequency/tr.md`; entries carry the profile V fields plus the case frame [I].
- **Use:** Everyday choices where the learner's language has one verb for two Turkish ones (or the reverse): knowing people versus facts, the direction of carrying, leaving and letting [I].
- **Pitfalls:** en: one verb for know (es *saber/conocer*, fr *savoir/connaître* and pt-BR *saber/conhecer* split it much as Turkish does, a positive transfer); en, es, fr, pt-BR: bring and take swapped by direction; all: *ayrılmak* without the ablative, or *bırakmak* used for leaving a place [I; written in the migration, not seen by the reviewers].
- **Teach and prove:** Pick-the-verb items in short situations; typed recall with the case frame; one correct use in a scene. Mastery evidence: profile V (≥ 12 graded items over two days).
- **Sources:** Map row: GK [I]; CEFR. Added in the migration to STANDARD.md for domain `v-confusable-verbs` [V-doc: `docs/curriculum/tr.md`, Completeness checklist; `reviews/tr.md`, Post-review changes (migration)].


## B2

### `complex-participles`
- **Form:** *-mış olan*, *-acak olan*, *-makta olan*; participles as nouns with plural and possessive (*-enler*, *-dıklarım*); pseudo-clefts with *-an* + *-dır*.
- **Use:** written precision; headless relatives everywhere in speech.
- **Pitfalls:** all: losing the possessive on headless *-dık* forms.
- **Teach and prove:** reading items; unpack into two sentences. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `complex-participles`; block as reviewed in `reviews/tr.md`].

### `nominal-style-news`
- **Form:** stacked *-ma/-mak/-ış* nominals with case and possessive; noun-compound chains.
- **Use:** headlines and official prose compress clauses into noun phrases.
- **Pitfalls:** all: reading left to right as English.
- **Teach and prove:** "unpack the headline" items; recognition before production. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `nominal-style-news`; block as reviewed in `reviews/tr.md`].

### `formal-continuous-makta`
- **Form:** *-makta* + copula, usually *-dır*.
- **Use:** written and broadcast continuous; rare in speech.
- **Pitfalls:** all: using it in conversation (sounds stiff).
- **Teach and prove:** register-choice items. Mastery: 80% recognition; correct in 2 formal texts of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `formal-continuous-makta`; block as reviewed in `reviews/tr.md`].

### `verb-derivation`
- **Form:** *-la, -laş, -lan, -al, -a, -sa* on nouns and adjectives.
- **Use:** making verbs; meanings are partly predictable.
- **Pitfalls:** all: over-generating.
- **Teach and prove:** guess-the-meaning items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `verb-derivation`; block as reviewed in `reviews/tr.md`].

### `noun-adjective-derivation`
- **Form:** *-sal/-sel*, *-ım*, *-gı*, *-ıntı*, *-msı*, *-(y)ış*.
- **Use:** abstract nouns, relational adjectives, manner nouns (*-(y)ış*).
- **Pitfalls:** all: wrong harmony; reform coinages unfamiliar.
- **Teach and prove:** word-family items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `noun-adjective-derivation`; block as reviewed in `reviews/tr.md`].

### `advanced-converbs`
- **Form:** *-dıkça*, *-casına*, *-maksızın*, *-dığı halde*, *-mak üzere*, *-r … -maz*, *-acağına* and *-mak yerine* (instead of), *-maktansa* (rather than, recognition).
- **Use:** the more, as if, without, although, about to, as soon as, instead of.
- **Pitfalls:** all: meaning confusions between *-dıkça* and *-ınca*.
- **Teach and prove:** matching and transformation. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `advanced-converbs`; block as reviewed in `reviews/tr.md`].

### `concessive-clauses`
- **Form:** *-sa da*, *-masına rağmen* (*rağmen* takes the dative: *-ma* + possessive + dative), *her ne kadar … -sa da*, *-dığı halde*.
- **Use:** although, even if.
- **Pitfalls:** all: *rağmen* with the nominative or ablative instead of the dative; the dative lost after the possessive (*-ması rağmen* for *-masına rağmen*).
- **Teach and prove:** argument items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `concessive-clauses`; block as reviewed in `reviews/tr.md`].

### `reported-speech-in-news`
- **Form:** *-dığını söyledi/belirtti*, passive reporting verbs, *-mış* for distance.
- **Use:** attribution in news; *-mış* marks unverified claims.
- **Pitfalls:** all: *-dı* where the source is not verified.
- **Teach and prove:** report a news item. Mastery: 2 accepted. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `reported-speech-in-news`; block as reviewed in `reviews/tr.md`].

### `stacked-voice`
- **Form:** causative + passive; double causatives; reflexive + causative.
- **Use:** news and official language.
- **Pitfalls:** all: wrong order of voice suffixes.
- **Teach and prove:** segmentation items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `stacked-voice`; block as reviewed in `reviews/tr.md`].

### `epistemic-modality`
- **Form:** *-mış olmalı*, *-mış olabilir*, *-mış olsaydı*, *-mış gibi*; *-mış olacak* with the future person endings (label: *gelmiş olacağım*) [I; *-mış olacak* added in the migration for domain `g-future-anteriority`, entry completed by reviewer C].
- **Use:** inference about the past; as if; *-mış olacak* for an action complete by a future time (will have done) and, in speech, for a confident inference (must have done) [I].
- **Pitfalls:** all: mixing obligation and inference readings of *-malı*; reading *-mış olacak* only as a future when context makes it an inference about the past [I; second clause written by reviewer C].
- **Teach and prove:** detective-style inference items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `epistemic-modality`; block as reviewed in `reviews/tr.md`].

### `marked-word-order`
- **Form:** inverted sentences (*devrik cümle*), fronted topics.
- **Use:** songs, poetry, emphatic speech, titles.
- **Pitfalls:** all: treating them as errors.
- **Teach and prove:** recognition in lyrics; reorder items (rebuild the neutral order, and produce a marked order for a given emphasis). Mastery: 80% over at least 10 recognition items, plus 2 correct reorder productions, on two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; Kornfilt [I]. [V-doc: `docs/curriculum/tr.md`, row `marked-word-order`; block as reviewed in `reviews/tr.md`].

### `participle-case-chains`
- **Form:** *-dığı/-acağı* + case or postposition (*-dığında*, *-dığına göre*, *-dığı kadarıyla*, *-dığı için*).
- **Use:** when, according to, as far as, because.
- **Pitfalls:** all: dropping the possessive.
- **Teach and prove:** transformation items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `participle-case-chains`; block as reviewed in `reviews/tr.md`].

### `news-and-media-vocab`
- **Form:** news, broadcasting, press; reporting verbs. Size and band: ~200 lemmas (lemma ranks 3,001–5,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** The vocabulary of news, broadcasting and the press (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** headline comprehension. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `news-and-media-vocab`; block as reviewed in `reviews/tr.md`].

### `society-politics-vocab`
- **Form:** institutions, elections, municipalities, public debate; neutral terms only (`docs/languages/tr.md` §6, never-auto politics) [V-doc]. Size and band: ~200 lemmas (lemma ranks 3,001–5,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Government, parliament, elections, municipalities and public debate (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** reading balanced reports. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `society-politics-vocab`; block as reviewed in `reviews/tr.md`].

### `business-and-economy-vocab`
- **Form:** companies, inflation, exchange rates, prices. Size and band: ~180 lemmas (lemma ranks 3,001–5,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Companies, markets, inflation, prices and exchange rates (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** news items. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `business-and-economy-vocab`; block as reviewed in `reviews/tr.md`].

### `science-environment-vocab`
- **Form:** science, climate, earthquakes and preparedness. Size and band: ~180 lemmas (lemma ranks 3,001–5,000, `frequency/tr.md`); entries carry the profile V fields. Earthquake topics handled with care (bereavement) [I].
- **Use:** Science, climate, the environment and earthquake preparedness (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** explainer comprehension. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `science-environment-vocab`; block as reviewed in `reviews/tr.md`].

### `arts-culture-vocab`
- **Form:** literature, cinema, series (*dizi*), music, art. Size and band: ~150 lemmas (lemma ranks 3,001–5,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Literature, film, television series, music and the visual arts (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** reviews. Mastery: 80% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `arts-culture-vocab`; block as reviewed in `reviews/tr.md`].

### `word-building`
- **Form:** roots and suffix families; guessing unknown words. Size and band: ~200 lemmas (lemma ranks 3,001–5,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Growing vocabulary from roots and suffixes, and guessing unknown words (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** family-tree items. Mastery: 75% correct guesses of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `word-building`; block as reviewed in `reviews/tr.md`].

### `loanword-doublets`
- **Form:** Arabic- and Persian-origin words beside reform coinages; register and stance of each choice. Size and band: ~120 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Use:** Arabic- and Persian-origin words beside newer Turkish ones (cevap and yanıt, sebep and neden, hatıra and anı, imkân and olanak), and what choosing one signals (map row).
- **Pitfalls:** Entries that lack this data cause the typical errors, so each entry carries: both members linked, a register tag, frequency of each.
- **Teach and prove:** choose-the-register items. Mastery: 75% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: [I]; LR [I]. [V-doc: `docs/curriculum/tr.md`, row `loanword-doublets`; block as reviewed in `reviews/tr.md`].

### `regional-pronunciation-recognition`
- **Form:** Black Sea, Eastern, Aegean features as heard on media.
- **Use:** Regionally coloured speech on national media and in series (Black Sea, Eastern, Aegean), recognised and never marked wrong (map row).
- **Pitfalls:** all: treating regional vowels and consonants as errors, or failing to map them to the standard word; the grader must never mark them wrong [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** comprehension of regionally coloured clips. Scoring: recognition only; never marked wrong. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]; [I]. [V-doc: `docs/curriculum/tr.md`, row `regional-pronunciation-recognition`; block as reviewed in `reviews/tr.md`].

### `reading-aloud-fluency`
- **Form:** stress and rhythm across long words and phrases.
- **Use:** Fluent rhythm and stress across long suffix chains when reading aloud (map row).
- **Pitfalls:** all: breaking long words at morpheme boundaries, stress on the root, and pauses inside noun phrases; zh-Hans, hi: inserted vowels in clusters [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** read-aloud with ASR transcript match; prosody feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: ZO [I]. [V-doc: `docs/curriculum/tr.md`, row `reading-aloud-fluency`; block as reviewed in `reviews/tr.md`].

### `argument-connectors`
- **Form:** *bir yandan, öte yandan, ayrıca, üstelik, buna rağmen, sonuç olarak*, paired conjunctions.
- **Use:** Situation: argument in writing and speech.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** essay outlines. Mastery: 2 accepted texts. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `argument-connectors`; block as reviewed in `reviews/tr.md`].

### `concession-and-opposition`
- **Form:** *-sa da*, *gerçi*, *ama*, *rağmen*.
- **Use:** Situation: conceding and opposing.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** debate turns. Mastery: 3 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `concession-and-opposition`; block as reviewed in `reviews/tr.md`].

### `facilitating-a-discussion`
- **Form:** inviting views, building on others.
- **Use:** Situation: group talk.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** AI-group simulation. Mastery: 1 session completed. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `facilitating-a-discussion`; block as reviewed in `reviews/tr.md`].

### `hedging-and-nuance`
- **Form:** *galiba, sanırım, herhalde, belki, bir ölçüde*, *-dır*.
- **Use:** Situation: softening claims.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** rewrite-to-soften items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `hedging-and-nuance`; block as reviewed in `reviews/tr.md`].

### `online-collaboration`
- **Form:** linking contributions, handling disagreement.
- **Use:** Situation: group work online.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** shared-doc simulation. Mastery: 1 task. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `online-collaboration`; block as reviewed in `reviews/tr.md`].

### `polite-disagreement`
- **Form:** *katılıyorum ama*, *haklısınız ama*, *bence öyle değil*.
- **Use:** Situation: disagreeing without offence.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** debate turns rated for politeness. Mastery: 3 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `polite-disagreement`; block as reviewed in `reviews/tr.md`].

### `reformulating`
- **Form:** *yani*, *başka bir deyişle*, *demek istediğim*.
- **Use:** Situation: clarifying one's own words.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** paraphrase tasks. Mastery: 3 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `reformulating`; block as reviewed in `reviews/tr.md`].

### `relaying-detailed-arguments`
- **Form:** reporting verbs, attribution.
- **Use:** Situation: mediating complex texts.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** summarise an article for a friend. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `relaying-detailed-arguments`; block as reviewed in `reviews/tr.md`].

### `structuring-an-argument`
- **Form:** introduction, points, conclusion connectors.
- **Use:** Situation: pros and cons.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** short essays. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `structuring-an-argument`; block as reviewed in `reviews/tr.md`].

### `verb-noun-collocations`
- **Form:** fixed noun-verb pairs as cards.
- **Use:** Situation: precise verb choice.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** fill-the-verb items. Mastery: 80% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `verb-noun-collocations`; block as reviewed in `reviews/tr.md`].

### `professional-writing-register`
- **Form:** formal openings and closings, *-makta*, passive.
- **Use:** Situation: reports, applications, professional email.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** writing tasks. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `professional-writing-register`; block as reviewed in `reviews/tr.md`].

### `everyday-colloquial-turkish`
- **Form:** spoken forms, slang, particles, post-verbal elements.
- **Use:** Situation: vlogs, podcasts, talk shows.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** clip comprehension; casual replies. Mastery: 80% comprehension of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: STC [I]. [V-doc: `docs/curriculum/tr.md`, row `everyday-colloquial-turkish`; block as reviewed in `reviews/tr.md`].

### `media-register`
- **Form:** public broadcaster, commercial, online and tabloid styles.
- **Use:** Situation: reading the media landscape. Register boundary: balanced sourcing (map and `docs/languages/tr.md` §6) [V-doc].
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** compare two reports. Mastery: 2 accepted analyses. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: [I]. [V-doc: `docs/curriculum/tr.md`, row `media-register`; block as reviewed in `reviews/tr.md`].

### `compound-verbs-iver-adur`
- **Form:** *-(y)ıver*, *-(y)adur* / *-ıp dur*, *-(y)akal*, *-(y)ayaz*, *-(y)agel*.
- **Use:** *-ıver* (quick, casual, friendly requests) is frequent in speech; the others are mostly written or literary [I].
- **Pitfalls:** all: reading *-ıver* as "give"; confusing *-ayaz* (nearly) with ability.
- **Teach and prove:** recognition for all; production of *-ıver* in requests. Mastery: 80% over at least 10 recognition items, plus 2 productions of *-ıver* in a request (typed or Say-it), counted separately, on two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]; LG [I]. [V-doc: `docs/curriculum/tr.md`, row `compound-verbs-iver-adur`; block as reviewed in `reviews/tr.md`].

### `suspended-affixation`
- **Form:** one shared ending on the last of coordinated words (possessive, case, copula, some tense endings).
- **Use:** writing and careful speech; not every ending can be suspended [I].
- **Pitfalls:** all: repeating every ending (correct but heavy) or suspending an ending that cannot be shared.
- **Teach and prove:** reading recognition; editing items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: Kornfilt [I]; GK [I]. [V-doc: `docs/curriculum/tr.md`, row `suspended-affixation`; block as reviewed in `reviews/tr.md`].


## C1

### `colloquial-grammar-recognition`
- **Form:** contracted futures, *-iyo* in every person, dropped *mi* and endings, fast-speech fusion.
- **Use:** recognition only, with social meaning; never mocked, never required.
- **Pitfalls:** all: misparsing contracted forms.
- **Teach and prove:** dictation of fast speech into standard forms. Mastery: 80% recognition of at least 10 items over two days. Mastery evidence: profile R (see Mastery profiles).
- **Sources:** Map row: STC [I]. [V-doc: `docs/curriculum/tr.md`, row `colloquial-grammar-recognition`; block as reviewed in `reviews/tr.md`].

### `complex-sentence-architecture`
- **Form:** long left-branching sentences with stacked participles and nominal clauses.
- **Use:** literary and academic prose.
- **Pitfalls:** all: losing track of the head noun.
- **Teach and prove:** parse-and-paraphrase; writing long sentences. Mastery: 2 accepted texts. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `complex-sentence-architecture`; block as reviewed in `reviews/tr.md`].

### `aspectual-and-modal-nuance`
- **Form:** choices among *-iyor*, aorist, *-makta*; *-dı* and *-mış*; *-malı* and *-sa iyi olur*.
- **Use:** stance and register through tense-aspect choice.
- **Pitfalls:** all: aorist versus *-iyor* in generic statements.
- **Teach and prove:** choose-and-justify items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `aspectual-and-modal-nuance`; block as reviewed in `reviews/tr.md`].

### `legal-and-official-style`
- **Form:** *-dığı takdirde*, *-mak kaydıyla*, *-mak suretiyle*, heavy nominalisation.
- **Use:** laws, contracts, official letters; read at C1, rarely written.
- **Pitfalls:** all: misreading conditions.
- **Teach and prove:** reading items with paraphrase. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `legal-and-official-style`; block as reviewed in `reviews/tr.md`].

### `academic-lexicon`
- **Form:** academic and abstract vocabulary, reform coinages and older equivalents. Size and band: ~600 lemmas (lemma ranks 5,001–8,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Academic and abstract vocabulary, including the coinages of the language reform and their older equivalents (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** academic reading. Mastery: 75% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; LR [I]. [V-doc: `docs/curriculum/tr.md`, row `academic-lexicon`; block as reviewed in `reviews/tr.md`].

### `proverbs-and-references`
- **Form:** *atasözleri*, *deyimler*, Nasreddin Hoca, shared cultural references, as citation forms. Size and band: ~150 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Use:** Proverbs (atasözleri) and idioms (deyimler), Nasreddin Hoca stories and shared cultural references (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** meaning-matching; explaining references. Mastery: 75% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `proverbs-and-references`; block as reviewed in `reviews/tr.md`].

### `synonym-precision`
- **Form:** near-synonyms including doublets. Size and band: ~300 lemmas (lemma ranks 5,001–8,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Choosing between near-synonyms, including loan and native doublets (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** best-word items. Mastery: 75% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `synonym-precision`; block as reviewed in `reviews/tr.md`].

### `colloquial-lexicon`
- **Form:** slang, youth language, forum and social-media words; tagged so they never count as standard evidence. Size and band: ~250 lemmas (lemma ranks 5,001–8,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Slang, youth language and the language of forums and social media (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** clip comprehension. Mastery: 75% recognition of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: STC [I]. [V-doc: `docs/curriculum/tr.md`, row `colloquial-lexicon`; block as reviewed in `reviews/tr.md`].

### `expressive-intonation`
- **Form:** irony, surprise, emphasis, attitude.
- **Use:** Intonation for irony, surprise, emphasis and attitude (map row).
- **Pitfalls:** all: missing irony and surprise carried by melody; en: reading flat delivery as neutral [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** identify-attitude listening; shadowing. Feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `expressive-intonation`; block as reviewed in `reviews/tr.md`].

### `dialect-pronunciation`
- **Form:** Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan features.
- **Use:** Recognising the main regional pronunciations: Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan Turkish (map row).
- **Pitfalls:** all: not following Black Sea, Eastern, Cypriot or Balkan features in clips; never produced or graded [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** comprehension of tagged clips. Scoring: recognition only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: [I]. [V-doc: `docs/curriculum/tr.md`, row `dialect-pronunciation`; block as reviewed in `reviews/tr.md`].

### `debate-and-persuasion`
- **Form:** argument structures, rhetorical questions with *mi*.
- **Use:** Situation: debating complex subjects.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** AI debate. Mastery: 2 sessions. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `debate-and-persuasion`; block as reviewed in `reviews/tr.md`].

### `explaining-cultural-references`
- **Form:** The frames as the map names them: Explaining cultural references and managing ambiguity [V-doc: map row].
- **Use:** Situation: mediating culture.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** explain a reference to a non-Turkish friend. Mastery: 3 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `explaining-cultural-references`; block as reviewed in `reviews/tr.md`].

### `idiomatic-fluency`
- **Form:** The frames as the map names them: Using idiom naturally and spontaneously [V-doc: map row].
- **Use:** Situation: natural idiom use.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** spontaneous use in conversation tasks. Mastery: idioms used appropriately in 3 tasks. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `idiomatic-fluency`; block as reviewed in `reviews/tr.md`].

### `irony-and-understatement`
- **Form:** ironic particles and intonation.
- **Use:** Situation: reading irony online and in speech.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** spot-the-irony items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `irony-and-understatement`; block as reviewed in `reviews/tr.md`].

### `steering-a-discussion`
- **Form:** The frames as the map names them: Guiding a group with open questions and weighing viewpoints [V-doc: map row].
- **Use:** Situation: leading a group.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** facilitation simulation. Mastery: 1 session. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `steering-a-discussion`; block as reviewed in `reviews/tr.md`].

### `storytelling-and-anecdote`
- **Form:** *-mış* storytelling, timing, the punchline.
- **Use:** Situation: anecdotes and jokes (*fıkra*).
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** tell a short anecdote. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `storytelling-and-anecdote`; block as reviewed in `reviews/tr.md`].

### `synthesis-of-sources`
- **Form:** The frames as the map names them: Combining several sources into one account, attributing each claim [V-doc: map row].
- **Use:** Situation: combining sources.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** synthesis writing with attribution. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `synthesis-of-sources`; block as reviewed in `reviews/tr.md`].

### `wordplay-and-humour`
- **Form:** The frames as the map names them: Puns, suffix wordplay, Nasreddin Hoca and the styles of Turkish stand-up and sketch comedy [V-doc: map row].
- **Use:** Situation: puns, suffix play, comedy styles.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** explain-the-joke items. Mastery: 70% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR; [I]. [V-doc: `docs/curriculum/tr.md`, row `wordplay-and-humour`; block as reviewed in `reviews/tr.md`].

### `written-cohesion`
- **Form:** connectors, participial linking, suspended affixation, word order.
- **Use:** Situation: long texts.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** essays. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `written-cohesion`; block as reviewed in `reviews/tr.md`].

### `register-switching`
- **Form:** The frames as the map names them: Moving between siz and sen, formal and colloquial Turkish as the situation changes [V-doc: map row].
- **Use:** Situation: shifting between *siz* and *sen*, formal and colloquial.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** role-plays with a register change. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `register-switching`; block as reviewed in `reviews/tr.md`].

### `online-tone-and-register`
- **Form:** The frames as the map names them: Adapting tone and register to platform and audience online [V-doc: map row].
- **Use:** Situation: platforms and audiences.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** rewrite a post for two audiences. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `online-tone-and-register`; block as reviewed in `reviews/tr.md`].

### `strong-language-awareness`
- **Form:** The frames as the map names them: Recognising swearing and insults, frequent in casual speech, and how strong each is; pejorative labels for groups and the contexts that make them so (Almancı can be one); taboo topics and references, including what Turkish law protects (Law 5816 on Atatürk's memory); recognition only [V-doc: map row].
- **Use:** Situation: recognising swearing and insults and their strength; pejorative labels for groups (*Almancı* can be one, by context [V-doc: `docs/languages/tr.md` §6]); taboo topics and references, including what Law 5816 protects (Atatürk's memory) [V-doc: same]. Register boundary: recognition only; no production items; tagged in the feed. Feed rule (R4): clips tagged strong stay filtered until this concept is unlocked; from B2, clips tagged mild pass with a strength card.
- **Pitfalls:** all: misjudging how strong a word is (taking a strong insult for mild banter, or the reverse); reading a group label such as *Almancı* as always neutral or always hostile, without the context; repeating words heard in clips (no production is taught) [I; written by reviewer C from the Use line, replacing the generic migration line].
- **Teach and prove:** strength-rating and "who is this said about, and how does it land" items. Mastery: 75% over at least 10 recognition items, on two days. Mastery evidence: profile R (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `strong-language-awareness`; block as reviewed in `reviews/tr.md`].

### `literary-and-journalistic-register`
- **Form:** The frames as the map names them: The conventions of literary prose, columns and quality journalism [V-doc: map row].
- **Use:** Situation: literary prose, columns, quality journalism.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** style-identification items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `literary-and-journalistic-register`; block as reviewed in `reviews/tr.md`].

### `dialect-awareness`
- **Form:** The frames as the map names them: The main dialect groups of Türkiye and the Turkish of Cyprus, the Balkans and the diaspora, recognised as full varieties; Azerbaijani and other Turkic languages as related languages, not dialects [V-doc: map row].
- **Use:** Situation: dialect groups and cross-border varieties. Register boundary: full varieties, never deviations; Azerbaijani and other Turkic languages are related languages.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** identify-the-variety items. Mastery: 70% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: [I]. [V-doc: `docs/curriculum/tr.md`, row `dialect-awareness`; block as reviewed in `reviews/tr.md`].

### `official-turkish`
- **Form:** The frames as the map names them: Reading letters and decisions from authorities and explaining them in plain Turkish [V-doc: map row].
- **Use:** Situation: letters from authorities.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** explain an official letter in plain Turkish. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: [I]. [V-doc: `docs/curriculum/tr.md`, row `official-turkish`; block as reviewed in `reviews/tr.md`].

### `code-switching-recognition`
- **Form:** The frames as the map names them: English in office and tech talk (plaza dili), German-Turkish mixing in the diaspora, and Turkish in contact with Kurdish, Arabic and the other languages of Türkiye, recognised without judging speakers: what the mix signals and when to avoid it; recognition only [V-doc: map row].
- **Use:** Situation: English in office and tech talk, German-Turkish in the diaspora, contact with Kurdish, Arabic and other languages of Türkiye. Register boundary: recognition and description only; no speaker is judged; politically sensitive topics are never auto-generated [V-doc: `docs/languages/tr.md` §6].
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** "what does the mix signal" items from clips. Mastery: 70% recognition of at least 10 items over two days. Mastery evidence: profile R (see Mastery profiles).
- **Sources:** Map row: [I]; register id *(judgement)*. [V-doc: `docs/curriculum/tr.md`, row `code-switching-recognition`; block as reviewed in `reviews/tr.md`].


## C2

### `archaic-and-ottoman-forms-recognition`
- **Form:** Persian-style *-ı* noun phrases, Arabic plurals and patterns, older suffixes, Ottoman-era vocabulary; Arabic script not taught.
- **Use:** recognition only, in older texts, names and fixed phrases.
- **Pitfalls:** hi (Urdu-Hindi): positive for Persian and Arabic vocabulary.
- **Teach and prove:** reading with glosses. Mastery: 70% recognition of at least 10 items over two days. Mastery evidence: profile R (see Mastery profiles).
- **Sources:** Map row: LG [I]; LR [I]. [V-doc: `docs/curriculum/tr.md`, row `archaic-and-ottoman-forms-recognition`; block as reviewed in `reviews/tr.md`].

### `stylistic-word-order`
- **Form:** marked orders across long sentences.
- **Use:** rhythm and emphasis in style.
- **Pitfalls:** Moving words for emphasis in ways that break the verb-final norm of formal writing, or reading a marked order as an error; en, es, fr, pt-BR: SVO habits carried into long written sentences [I; written in the migration, not seen by the reviewers].
- **Teach and prove:** rewrite for emphasis. Mastery: 2 accepted texts. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: GK [I]. [V-doc: `docs/curriculum/tr.md`, row `stylistic-word-order`; block as reviewed in `reviews/tr.md`].

### `orthography-and-norm-points`
- **Form:** *de/da*, *ki*, *mi* apart or joined; compounds; apostrophe (inflection only; after digits and abbreviations; never before derivational suffixes); circumflex; capitals in dates.
- **Use:** points natives also look up; graded as spelling notes.
- **Pitfalls:** Joining the conjunction *de/da* and the particle *mi* to the word before, or splitting the locative *-da* and the suffix *-ki*; an apostrophe before a derivational suffix or on a common noun; natives make the same errors, so the items are graded as spelling notes [I; written in the migration from the Form line, not seen by the reviewers].
- **Teach and prove:** proofreading items. Mastery: 90% of at least 10 items over two days. Mastery evidence: profile G (see Mastery profiles).
- **Sources:** Map row: TDK [I]. [V-doc: `docs/curriculum/tr.md`, row `orthography-and-norm-points`; block as reviewed in `reviews/tr.md`].

### `connotation-and-nuance`
- **Form:** connotations of near-synonyms and doublets. Size and band: ~300 lemmas (lemma ranks 8,001–12,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** The connotations of near-synonyms, including loan and native doublets (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** choose-and-justify. Mastery: 75% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `connotation-and-nuance`; block as reviewed in `reviews/tr.md`].

### `rare-and-literary-lexicon`
- **Form:** rare, literary and dated words. Size and band: ~800 lemmas (lemma ranks 8,001–12,000, `frequency/tr.md`); entries carry the profile V fields.
- **Use:** Rare, literary and dated words met in literature and essays (map row).
- **Pitfalls:** Learning a word without the data that changes its endings (the object form where the stem softens, drops a vowel or doubles; front endings on loans with a palatal final consonant) or without the case its verb governs; for hi and fr speakers, false friends among shared loans (`false-friends`) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** literary reading. Mastery: 70% of at least 12 items over two days. Mastery evidence: profile V (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `rare-and-literary-lexicon`; block as reviewed in `reviews/tr.md`].

### `prosody-for-precision`
- **Form:** stress and melody for fine distinctions.
- **Use:** Full control of stress and melody for fine distinctions of meaning (map row).
- **Pitfalls:** all: focus and stress placed without control in long sentences, changing what is in focus [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** shadowing; feedback only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `prosody-for-precision`; block as reviewed in `reviews/tr.md`].

### `regional-accents`
- **Form:** following regional speech at natural speed.
- **Use:** Following regional speech at natural speed (map row).
- **Pitfalls:** all: losing the thread at natural speed in regional speech; recognition only [I; written in the migration from the interim notes `phonology/tr.md`, not seen by the reviewers].
- **Teach and prove:** comprehension items. Scoring: comprehension only. Mastery evidence: profile P (see Mastery profiles). Full pronunciation entry (target, errors, minimal pairs, scoring): `phonology/tr.md`.
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `regional-accents`; block as reviewed in `reviews/tr.md`].

### `allusion-and-wordplay`
- **Form:** The frames as the map names them: Understanding and making allusions and sophisticated wordplay [V-doc: map row].
- **Use:** Situation: allusion and sophisticated wordplay.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** explain allusions. Mastery: 70% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `allusion-and-wordplay`; block as reviewed in `reviews/tr.md`].

### `building-consensus`
- **Form:** The frames as the map names them: Guiding discussion of complex topics towards agreement [V-doc: map row].
- **Use:** Situation: guiding to agreement.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** consensus simulation. Mastery: 1 session. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `building-consensus`; block as reviewed in `reviews/tr.md`].

### `explaining-how-a-text-works`
- **Form:** The frames as the map names them: Explaining how a text presents facts and arguments, including slant and irony [V-doc: map row].
- **Use:** Situation: slant, register, irony.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** text analysis. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `explaining-how-a-text-works`; block as reviewed in `reviews/tr.md`].

### `fine-modification`
- **Form:** particles, focus words, degree words.
- **Use:** Situation: fine shades of meaning.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** paraphrase-with-nuance items. Mastery: 75% of at least 10 items over two days. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `fine-modification`; block as reviewed in `reviews/tr.md`].

### `genre-conventions`
- **Form:** The frames as the map names them: The structure and style of reports, reviews, essays and complex letters [V-doc: map row].
- **Use:** Situation: reports, reviews, essays, complex letters.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** genre writing. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `genre-conventions`; block as reviewed in `reviews/tr.md`].

### `managing-online-friction`
- **Form:** The frames as the map names them: Anticipating and defusing misunderstandings and emotional reactions online [V-doc: map row].
- **Use:** Situation: defusing conflict online.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** reply simulations. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `managing-online-friction`; block as reviewed in `reviews/tr.md`].

### `self-repair-and-restructuring`
- **Form:** The frames as the map names them: Restructuring around a difficulty so smoothly that listeners hardly notice [V-doc: map row].
- **Use:** Situation: restructuring mid-sentence.
- **Pitfalls:** Translating the frame word for word from the native language instead of using the Turkish chunk, and missing the register the situation needs (*sen* or *siz*, casual or formal) [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** spontaneous speaking tasks. Mastery: smooth repair in 3 tasks. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `self-repair-and-restructuring`; block as reviewed in `reviews/tr.md`].

### `social-meaning-of-variation`
- **Form:** The frames as the map names them: What regional, social and generational variation signals, including the long debate over older loans and newer Turkish words, without ranking speakers [V-doc: map row].
- **Use:** Situation: what regional, social, generational variation and doublet choice signal. Register boundary: no ranking of speakers.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** analysis items. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: [I]; LR [I]. [V-doc: `docs/curriculum/tr.md`, row `social-meaning-of-variation`; block as reviewed in `reviews/tr.md`].

### `institutional-and-diplomatic-register`
- **Form:** The frames as the map names them: The register of institutions, diplomacy and formal public speech [V-doc: map row].
- **Use:** Situation: institutions, diplomacy, formal public speech.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** formal writing. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `institutional-and-diplomatic-register`; block as reviewed in `reviews/tr.md`].

### `cross-cultural-mediation`
- **Form:** The frames as the map names them: Mediating between Turkish and other norms of address, hospitality, directness and the formulas of the moment [V-doc: map row].
- **Use:** Situation: mediating norms of address, hospitality, directness and formulas.
- **Pitfalls:** Choosing a form from the wrong point of the register scale for the situation, or treating a casual or regional form as an error [I; generic line written in the migration, not seen by the reviewers].
- **Teach and prove:** mediation role-plays. Mastery: 2 accepted. Mastery evidence: profile O (see Mastery profiles).
- **Sources:** Map row: CEFR. [V-doc: `docs/curriculum/tr.md`, row `cross-cultural-mediation`; block as reviewed in `reviews/tr.md`].

---

## Sources

- The map, `docs/curriculum/tr.md`: every concept row's source, the contrast notes per native
  language, the judgement calls and the references (Göksel and Kerslake 2005; Lewis 2000;
  Kornfilt 1997; Zimmer and Orgun 1992; Lewis 1999; TDK *Yazım Kılavuzu*), all cited from memory
  [I] [V-doc].
- `docs/curriculum/can-do.md` (the can-do ids and the no-invented-sentences rule) [V-doc];
  `docs/curriculum-map.md` §2 item 3 and §8 (the mastery rule) [V-doc];
  `docs/languages/tr.md` (§2.3 engine and casing, §6 sensitivity) [V-doc].
- Data lines in the entries: FrequencyWords 2018 `tr_full.txt`, counted on 9 December 2026
  [V computed]; the file, its licence and its checksum are in `frequency/tr.md`.
- The review record: `docs/curriculum/reviews/tr.md` [V-doc].
