# Indonesian (id): teaching notes, completeness check and frequency plan

**Status:** resolved, 9 December 2026 (session 8, languages B): author draft, two independent AI
reviews and the resolver's fixes (`docs/curriculum/reviews/id.md`). Documents only; nothing
here changes code. Format: `docs/curriculum/notes/README.md`. The concept map is
`docs/curriculum/id.md` (221 concepts after the author's and the resolver's revisions; passes
`validate.py`). The
readiness brief is `docs/languages/id.md`.

**Variety taught (from the map).** Standard Indonesian (*baku*, EYD V spelling, KBBI VI) for
reading, writing and formal speech, taught together with neutral colloquial Indonesian (KBBI
label *cak*) from A1; Jakarta-only forms (*gue*/*lo*, *-in*, accidental *ke-*, prokem) are
recognised from A1 and produced optionally from A2–B2. Regional accents, Malaysian Malay,
literary markers and old spellings are recognition only.

**AI only.** These notes were written by an AI author. No native speaker has checked them and
none is promised; two independent AI reviewers stand in (`docs/curriculum/reviews/id.md`). What they cannot settle is logged in §5, not hidden.

**No invented Indonesian sentences.** Forms appear only as labels: morphemes, particles, affixes,
function words and single citation forms (`can-do.md` §3). Item types are described, not
written out.

**What was verified today (9 December 2026).**
- [V] FrequencyWords README and LICENSE files, and the Indonesian 2018 list `id_50k.txt`,
  downloaded from GitHub (§4, §6).
- [V] wordfreq README (Indonesian row and licence section).
- [V] UD_Indonesian-GSD and UD_Indonesian-CSUI `LICENSE.txt` files.
- [V] Licence fields on PyPI for nlp-id 0.1.24.0, PySastrawi 1.2.1 and Stanza 1.15.1; Stanza's
  LICENSE file; IndoCollex's LICENSE file; the CC BY-SA 4.0 legal code (plain-text version).
- [V] Leipzig Corpora Collection: the download page returned an anti-bot challenge; the file
  `ind_news_2022_10K.tar.gz` downloaded, but it carries no licence file, so its licence is
  **not** verified.
- [V computed] ranks and coverage computed from `id_50k.txt` (§4).
- Resolver, 9 December 2026 [V]: KBBI VI entries *dong*, *sih*, *deh* (labels); EYD V pages
  *Huruf Vokal* and *Partikel*; the OPUS legacy OpenSubtitles 2018 page (§4.1, §6).
- Everything else about Indonesian grammar and sound is [I] (my knowledge) or [V-doc] (from
  the map or the brief, which recorded KBBI VI and EYD V look-ups on 8 December 2026).

---

## §1 Completeness check

One row per checklist item (`notes/README.md` §5). "Added" means added to the map today.

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `zero-copula`, `ada-existential`, `basic-prepositions-di-ke-dari`, `formal-copulas` | Zero copula in speech; *adalah*/*ialah*/*merupakan* recognition at A1, produced from B2 |
| G2 | Nominal marking | `no-plural-and-reduplication`, `numeral-classifiers`, `demonstratives-ini-itu`, `possession-and-nya`, `nya-functions`, `quantifiers`; **added: `si-and-sang`** | No gender or case. Definiteness by *-nya*, *itu* and *tersebut*; the personal articles *si*/*sang* were missing |
| G3 | Pronouns, pro-drop | `personal-pronouns`, `kami-vs-kita`, `demonstratives-ini-itu`, `possession-and-nya`, `sendiri-and-diri`, `pronoun-clitics-ku-mu`, `jakarta-gue-lo`, `address-terms` | Subject and object drop is taught from A1 in `personal-pronouns` (recognised and accepted, with a mastery item) and supported by `address-terms` (titles replace "you"); fast-speech ellipsis stays in `ellipsis-in-speech` (C1). Corrected by the resolver (reviewer B5) |
| G4 | Verb agreement | `no-verb-inflection` | N/A as morphology: verbs never agree; the concept teaches that |
| G5 | Present / non-past | `no-verb-inflection`, `time-words-not-tense` | |
| G6 | Past / perfective | `time-words-not-tense`, `belum-pernah-masih`, `telling-what-you-did` | |
| G7 | Future / intention | `time-words-not-tense` (*akan*, *mau*), `modal-words-mau-bisa-harus` | |
| G8 | Aspect | `time-words-not-tense`, `belum-pernah-masih`; **added: `frequency-and-habit-words`, `aspect-telah-sempat-baru`** | Habitual and the finer aspect words (*telah*, *sempat*, *baru*, *telanjur*) were missing |
| G9 | Negation | `negation-tidak-nggak-bukan`, `juga-and-pun`; **added: `negative-pronouns-and-scope`** | Negative pronouns (*apa-apa*, *tidak ada yang*) and scope were missing |
| G10 | Questions | `yes-no-questions`, `question-words`, `particle-ya-and-tags` | Indirect questions under G20 |
| G11 | Imperatives | `imperatives-and-ayo`, `polite-requests`, `written-focus-particles` | *-lah* as softener in writing |
| G12 | Modality | `modal-words-mau-bisa-harus`, `guessing-and-advice-words`, `hedging-adverbs` | |
| G13 | Comparison | `comparatives`, `se-prefix-uses`, `ter-prefix` | |
| G14 | Quantity | `numeral-classifiers`, `numbers-time`, `quantifiers`, `large-numbers-and-figures`; **added: `ordinals-fractions-and-approximates`** | Ordinals, fractions and *puluhan*-type approximates were missing |
| G15 | Space, motion | `basic-prepositions-di-ke-dari`, `directions-vocab`; **added: `place-nouns-atas-bawah-dalam`** | Locative nouns after *di*/*ke*/*dari* were missing |
| G16 | Time | `time-words-not-tense`, `time-clauses`, `days-months-seasons`, `numbers-time`; **added: `frequency-and-habit-words`** | Frequency and duration |
| G17 | Coordination | `conjunctions-and-sequence`, `everyday-connectors` | |
| G18 | Adverbial subordination | `kalau-and-waktu`, `purpose-untuk-and-biar`, `time-clauses`, `concession-and-condition`, `formal-clause-linking`, `cause-and-consequence` | Result *sehingga* and *oleh karena itu* are now in the map row of `formal-clause-linking` (resolver, reviewer B7) |
| G19 | Relative clauses | `yang-the-one`, `yang-relative-clauses`; **added: `relatives-whose-and-where`** | *-nya* "whose" and the *di mana* calque were missing |
| G20 | Complements, reported speech | `reporting-bilang-and-bahwa`; **added: `embedded-questions`** | |
| G21 | Conditionals | `kalau-and-waktu`, `concession-and-condition`; **added: `counterfactual-conditionals`** | Counterfactuals marked by *sudah*/*tadi*, not by verb form |
| G22 | Voice and valency | `men-prefix`, `ber-prefix`, `di-passive`, `object-focus`, `ter-prefix`, `ke-accidental-colloquial`, `suffix-kan`, `suffix-i`, `memper-verbs`, `reciprocal-and-rhyming-doubles`, `choosing-the-voice` | The core of Indonesian grammar; well covered |
| G23 | Mood, evidentials | `hopes-plans-ambitions` (*semoga*), `reporting-bilang-and-bahwa` (*katanya*), `hedging-adverbs` (*konon*) | N/A as morphology: no grammatical mood; optative and hearsay are lexical |
| G24 | Non-finite forms, serial verbs | `verb-chains` (**re-levelled B2 → A2**), `nominal-style`, `purpose-untuk-and-biar`, `time-clauses` (*sambil*) | No infinitive or participle; bare verbs and nominalisations do the work |
| G25 | Information structure | `object-focus`, `choosing-the-voice`, `nya-exclamations-and-topics`, `written-focus-particles`, `contrastive-emphasis`; **added: `yang-clefts-and-fronting`** | The *yang* cleft and predicate fronting were missing |
| G26 | Word formation | `root-word-families`, `word-building`, `stacked-affixes`, `doubling-for-meaning`, `pe-and-an-nouns`, `ke-an-nouns`, `acronyms-and-blends`, `reciprocal-and-rhyming-doubles`; **added: `compounds-and-their-spelling`, `borrowed-affixes`; resolver added `adverbs-dengan-secara-and-se-nya`** | Adverb formation (*dengan*/*secara*, *se-...-nya*) was missing (reviewer A4) |
| G27 | Discourse particles | `particle-ya-and-tags`, `discourse-particles`, `written-focus-particles`, `particle-intonation` | |
| G28 | Ellipsis, cohesion | `ellipsis-in-speech`, `written-cohesion`, `nya-functions`; **added: `tersebut-and-written-reference`** | *tersebut* is among the commonest words of news [I] |
| G29 | Honorific morphology | `address-terms`; **added: `beliau-and-respectful-reference`** | N/A as morphology: politeness is lexical (titles, *beliau*), not affixal |
| G30 | Literary, archaic | `literary-forms-recognition`, `old-spellings-and-classical-texts`, `literary-and-journalistic-register` | Recognition only |

### Pronunciation (P)

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments, hard contrasts | `six-vowels`, `two-e-sounds`, `final-k-glottal-stop`, `digraphs-ng-ny-kh-sy`, `r-sound`, `loanword-sounds`; **added: `unaspirated-stops-and-final-h`** | Aspiration was only in the contrast notes |
| P2 | Stress, length, tone | `even-stress` | Not a tone language; no length contrast; stress disputed and never scored |
| P3 | Connected speech | `connected-speech-reductions`, `diphthongs-ai-au-ei-oi`, `nasal-prefix-colloquial` | |
| P4 | Intonation | `question-intonation`, `particle-intonation`, `contrastive-emphasis`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, `six-vowels`, `two-e-sounds`, `large-numbers-and-figures`, `acronyms-and-blends`, `broadcast-pronunciation` | The one ambiguity is the letter *e* |
| P6 | Regional accents | `regional-accent-recognition`, `regional-accents` | Recognition |

### Vocabulary (V)

| # | Area | Covered by | Note |
|---|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 used | |
| V2 | Lemma target per level | Map §1 and §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+ | Planning numbers; bands in §4 below |
| V3 | Word formation, collocation | `root-word-families`, `word-building`, `verb-noun-collocations`, `stacked-affixes`; **added: `borrowed-affixes`** | |
| V4 | Culture-bound vocabulary | `family-vocab` (relative-age siblings), `address-terms`, `food-drink-vocab`, `everyday-religious-formulas`; **added: `holidays-and-calendar-vocab`** | Holidays of six recognised faiths, *mudik*, *THR* |

### Register (R)

| # | Area | Covered by | Note |
|---|---|---|---|
| R1 | Address and politeness | `address-terms`, `greetings-politeness`, `polite-requests`, `jakarta-gue-lo`; **added: `beliau-and-respectful-reference`** | |
| R2 | Spoken vs written, online | `formal-and-colloquial-pairs`, `informal-messages`, `formal-register`, `online-tone-and-register` | The baku/colloquial gap is the map's backbone |
| R3 | Varieties, code-switching | `code-switching-with-english`, `regional-languages-in-indonesian`, `malaysian-malay-recognition`, `indonesia-malaysia-differences`, `social-meaning-of-variation` | |
| R4 | Strong language, taboo | `strong-language-awareness`; **added: `taboo-topics-and-sara`** | Taboo topics (SARA) needed their own concept |

### Script and orthography (S)

| # | Area | Covered by | Note |
|---|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, `di-joined-or-apart`, `written-focus-particles`, `acronyms-and-blends`, `old-spellings-and-classical-texts`; **added: `eyd-spelling-and-capitals`** | Latin script, EYD V; no script track |
| S2 | Typing and input | N/A: standard keyboard; no required diacritics (*ê* optional and equal to *e*); chat abbreviations live in `informal-messages` | Brief §2.3 |
| S3 | Reading aids and fading | `six-vowels` introduces the aid (A1); `two-e-sounds` tests it before the fade (reviewer B8) | The only aid is the schwa/é mark on word cards and the register badge on tap cards; the vowel mark fades at B1 *(judgement)* |

### Recognition-only ids (for `ConceptTaxonomy.recognitionOnlyIds`)

Set `productive = false` for: `literary-forms-recognition`, `old-spellings-and-classical-texts`,
`malaysian-malay-recognition`, `regional-accent-recognition`, `regional-accents`,
`strong-language-awareness`, `taboo-topics-and-sara`, `legal-and-official-formulas`,
`regional-languages-in-indonesian`, `titles-and-acronyms-in-the-news` (resolver, reviewer B6).
`formal-copulas` is **productive from B2** (recognised from A1 inside `zero-copula`). Recognition
of sub-forms inside productive concepts (*-kah*, *ku-*/*kau-* from B1, *gue*/*lo* before A2)
does not change the concept's flag.

### Language-specific needs beyond the checklist

Indonesian needs, and the map has: the affix system (`men-prefix`, `ber-prefix`, `suffix-kan`,
`suffix-i`, `ter-prefix`, `memper-verbs`, `ke-an-nouns`, `pe-and-an-nouns`,
`pe-an-and-per-an-nouns`, `stacked-affixes`); the voice system (`di-passive`, `object-focus`,
`choosing-the-voice`); reduplication (`no-plural-and-reduplication`, `doubling-for-meaning`,
`reciprocal-and-rhyming-doubles`); classifiers (`numeral-classifiers`); the spoken affix layer
(`nasal-prefix-colloquial`, `suffix-in-colloquial`, `ke-accidental-colloquial`); the
baku/colloquial pairs (`formal-and-colloquial-pairs`); particles (`particle-ya-and-tags`,
`discourse-particles`); *-nya* (`possession-and-nya`, `nya-functions`,
`nya-exclamations-and-topics`); the clusivity of "we" (`kami-vs-kita`); acronyms
(`acronyms-and-blends`, `titles-and-acronyms-in-the-news`); and the Malay boundary
(`indonesia-malaysia-differences`, `malaysian-malay-recognition`). Not applicable: tones, noun
classes, case, gender, evidential morphology, honorific verb morphology. Ideophones are marginal
in Indonesian [I] and sit inside `doubling-for-meaning` (sound-symbolic doubles) rather than in
their own concept *(judgement)*.

---

## §2 Grammar and usage notes, per concept

221 blocks, one per concept id, grouped by level then category in map order. Native-language
abbreviations: en, es, zh (Simplified Chinese), hi, pt (Brazilian Portuguese), fr. All
linguistic claims are [I] unless tagged.

**Mastery evidence.** Every non-pronunciation block names a countable criterion; pronunciation
blocks say how they are scored. Where the author gave none, the resolver added the category
default (reviewer B1) *(judgement)*: grammar 8 of 10 recognition and 4 of 5 productive items;
vocabulary 80% recall plus recognition in 8 of 10 clip taps; phrasing the task done in 4 of 5
attempts with frame and register scored; register 8 of 10 scene choices; recognition-only 7 of
10 comprehension items.

**Feed-path evidence (defaults; reviewer B2)** *(judgement)*. A learner who works mainly through
the feed shows mastery this way unless a block says otherwise:
- **grammar:** tap-card look-ups of the form plus an in-clip comprehension check on it (who did
  what, when, which sense); two correct clip checks on different days count as one test item;
- **vocabulary:** a tap on the word in a clip, then later recall of it in review;
- **phrasing and register:** a Say-it or reply task triggered from a clip that shows the
  situation, scored as in the block;
- **recognition-only and Jakarta-form concepts:** a short **Feed:** line in the block says what
  counts.

### A1

#### `no-verb-inflection` · A1 · grammar
- **Form:** one verb form for all persons, numbers and times; no endings, no auxiliaries of agreement.
- **Meaning and use:** who acts is shown by a pronoun, name or title; when, by context or a time word (`time-words-not-tense`).
- **Typical errors:** es, pt, fr, hi learners try to mark person or tense (adding a time word to every clause, or inventing endings); en learners over-use *sudah* as a past tense.
- **Teach and test:** contrast card (one form, many subjects) before any verb list; recognition (pick the person from the pronoun, not the verb), then productive tile ordering. Mastery: no spurious markers across 20 productive items.

#### `svo-word-order` · A1 · grammar
- **Form:** subject, verb, object; time words at the start or end of the clause.
- **Meaning and use:** the default for statements in both registers; voice changes (A2–B1) move the object first.
- **Typical errors:** hi learners put the verb last; zh learners place time words between subject and verb, which is also possible in Indonesian, so accept it.
- **Teach and test:** tile ordering with three to four tiles; accept either time-word position. Mastery: 90% correct order in tile and typed tasks.

#### `head-first-noun-phrase` · A1 · grammar
- **Form:** noun, then adjective, owner, number-free modifiers, then *ini*/*itu*.
- **Meaning and use:** every noun phrase; the most persistent early error for en, zh and hi learners.
- **Typical errors:** en, zh, hi put the describer first; es, pt, fr transfer correctly for adjectives but not for owners.
- **Teach and test:** colour-coded tiles (noun first), then mixed tile tasks with adjective, owner and demonstrative together. Mastery: correct order with two modifiers.

#### `personal-pronouns` · A1 · grammar
- **Form:** *saya*, *aku*, *kamu*, *Anda*, *dia*, *ia* (written), *kami*, *kita*, *mereka*; recognition of *gue*, *lo*/*lu* (KBBI *cak* [V-doc: map]) and of *kau*/*engkau* (songs, prayers, subtitles: *kau* is rank 2 in the subtitle list [V-doc: §4.1]).
- **Meaning and use:** one form for subject, object and owner. *saya* is the safe "I" with strangers; *aku* with friends and family; *Anda* is for ads, forms and announcements, rarely face to face. **Pro-drop:** subject and object are left out whenever context shows who is meant, from the first exchanges [I]; omission is recognised and accepted from A1 (resolver, 9 Dec 2026, reviewer B5).
- **Typical errors:** en learners use *kamu* to elders and *Anda* in conversation; everyone over-uses pronouns where Indonesians use names, titles or nothing.
- **Teach and test:** pronoun card with a register badge; situational choice items (who is speaking to whom); short exchanges with no pronoun where the learner picks who did what. Mastery: correct register choice in 8 of 10 scene items and the right doer in 8 of 10 pronoun-free exchanges; a dropped pronoun is never marked wrong.

#### `kami-vs-kita` · A1 · grammar
- **Form:** *kita* (listener included) vs *kami* (listener excluded).
- **Meaning and use:** standard distinction; Jakarta speech often uses *kita* for both, so *kita* is never marked wrong for exclusive "we" in casual tasks.
- **Typical errors:** en, es, pt, fr have one "we"; zh speakers map to their inclusive/exclusive pair if they use it; hi has no clusivity distinction in standard speech [I].
- **Teach and test:** picture items (who is in the group); productive choice only in formal tasks. Mastery: correct *kami* in formal-letter items.

#### `zero-copula` · A1 · grammar
- **Form:** subject followed directly by a noun, adjective or place; *adalah* recognised only.
- **Meaning and use:** everyday statements of identity and description need no "be"; *adalah* belongs to definitions and formal writing (`formal-copulas`, B2).
- **Typical errors:** es, pt, fr, en learners insert *adalah* everywhere; hi learners look for a sentence-final copula.
- **Teach and test:** contrast card (with and without *adalah*, register badge); error spotting on over-used *adalah*. Mastery: no inserted copula in 10 spoken-style items.

#### `ada-existential` · A1 · grammar
- **Form:** *ada*; negative *tidak ada* / *nggak ada*.
- **Meaning and use:** "there is", "have", "be present / be in"; also answers "is X there?".
- **Typical errors:** en learners use *punya* for existence; es, pt, fr learners confuse it with a copula.
- **Teach and test:** shop and room scenes (is there / is there not); recall the negative pair. Mastery: correct use in existence, possession and presence items.

#### `negation-tidak-nggak-bukan` · A1 · grammar
- **Form:** *tidak* (written), *nggak* / *enggak* (spoken; KBBI lists *enggak* with variant *nggak* [V-doc: map]), *tak* (short, written and songs), *bukan*; chat spellings *gak*, *ga* read only.
- **Meaning and use:** *tidak*/*nggak* negate verbs and adjectives; *bukan* negates nouns and corrects ("not X but Y") and is the tag "right?".
- **Typical errors:** all groups use *tidak* before nouns; en learners over-use *bukan* as "no".
- **Teach and test:** two-column sort (verb/adjective vs noun); accept *tidak* and *nggak* everywhere. Mastery: correct *bukan*/*tidak* split in 9 of 10 items.

#### `time-words-not-tense` · A1 · grammar
- **Form:** *sudah*/*udah*, *sedang*/*lagi*, *akan*/*mau*, *tadi*, *kemarin*, *besok*, *nanti*.
- **Meaning and use:** aspect and time by words, added only when context does not make time clear; *lagi* is the spoken progressive.
- **Typical errors:** en, es, pt, fr learners mark every past clause with *sudah*; zh learners map *sudah* onto *le* (close but not identical).
- **Teach and test:** timeline cards; choose the word or none. Mastery: appropriate omission as well as use.

#### `yes-no-questions` · A1 · grammar
- **Form:** rising intonation; *apa* (formal *apakah*) at the start; tags *ya*, *kan*, *nggak*; written *-kah* recognised.
- **Meaning and use:** intonation alone is the commonest spoken pattern; answers use *ya*, *iya*, *tidak*/*nggak*, *belum*, or repeat the verb.
- **Typical errors:** en learners answer with *ya* alone where repeating the verb is natural; learners treat *belum* (not yet) as rude rather than polite.
- **Teach and test:** listening items on intonation; reply-choice items. Mastery: natural short answers, including *belum*.

#### `question-words` · A1 · grammar
- **Form:** *apa*, *siapa*, *di mana*, *ke mana*, *dari mana*, *kapan*, *kenapa*/*mengapa*, *bagaimana*/*gimana*, *berapa*, *yang mana*.
- **Meaning and use:** in speech often left in the answer slot; *di*/*ke*/*dari mana* choose location vs direction.
- **Typical errors:** en, es, fr learners say *di mana* for "where to"; all front the word every time (accepted).
- **Teach and test:** match the question word to the answer type; accept both positions. Mastery: correct *di*/*ke*/*dari* choice.

#### `no-plural-and-reduplication` · A1 · grammar
- **Form:** bare noun for one or many; full doubling with a hyphen (EYD [V-doc: map]); *banyak*, *semua*, numerals.
- **Meaning and use:** doubling signals plurality or variety and is not used after a number or *banyak*.
- **Spelling note (A1, from `eyd-spelling-and-capitals`):** a double is written with a hyphen; a missing hyphen is a spelling note, not an error (reviewer B10).
- **Typical errors:** en, es, pt, fr learners double after numbers or *banyak*; zh learners are already comfortable with bare plurals.
- **Teach and test:** error spotting (number plus double); recognition of doubled forms in signs. Mastery: no doubling after a quantity word.

#### `numeral-classifiers` · A1 · grammar
- **Form:** *orang*, *buah*, *ekor*, *lembar*, *biji*, *batang*; *se-* for one (*seorang*, *sebuah*, *seekor*).
- **Meaning and use:** standard counting; speech often uses *satu* or drops the classifier (accepted). Builds on `numbers-time` (prerequisite order fixed, reviewer B3).
- **Typical errors:** zh learners transfer their larger set (positive, but over-specify); en, es, pt, fr, hi learners omit classifiers (accepted in speech, noted in writing).
- **Teach and test:** picture counting with the three core classifiers first. Mastery: *orang*/*buah*/*ekor* correct in writing tasks.

#### `demonstratives-ini-itu` · A1 · grammar
- **Form:** *ini*, *itu* after the noun or alone; spoken emphatic *nih*, *tuh* (KBBI *cak* [V-doc: map]); *sini*, *situ*, *sana* for places.
- **Meaning and use:** *itu* also marks a known referent ("the"); *nih*/*tuh* hand things over or point in speech.
- **Typical errors:** en learners put *ini* first; all confuse *sini*/*situ*/*sana*.
- **Teach and test:** distance pictures; tile order. Mastery: noun-first order with *ini*/*itu*.

#### `possession-and-nya` · A1 · grammar
- **Form:** thing + owner; *-nya* joined (EYD [V-doc: map]); *-ku*, *-mu* recognised; spoken *punya* recognised.
- **Meaning and use:** *-nya* = his/her/its, and also "the" (A2, `nya-functions`).
- **Typical errors:** en, hi, zh learners put the owner first; learners write *-nya* apart.
- **Teach and test:** family-tree items; spelling check on joined *-nya*. Mastery: correct order and joined spelling.

#### `modal-words-mau-bisa-harus` · A1 · grammar
- **Form:** *mau*, *ingin* (written), *bisa*, *boleh*, *harus*, *perlu*, *pengin* (spoken, recognised).
- **Meaning and use:** before the bare verb; *bisa* covers ability and possibility; *boleh* permission; *mau* also "about to".
- **Typical errors:** en learners use *bisa* for permission requests where *boleh* is the polite form; fr, es learners look for a conjugated modal.
- **Teach and test:** situational choice (can / may / must). Mastery: *boleh* vs *bisa* in permission items.

#### `imperatives-and-ayo` · A1 · grammar
- **Form:** bare verb; *tolong*, *coba*, *jangan*, *ayo*, *yuk*, *silakan*, *mari*.
- **Meaning and use:** bare imperatives are blunt; *tolong* for favours, *silakan* for "go ahead", *jangan* for prohibition.
- **Typical errors:** en learners use *silakan* as "please" for requests (it offers; it does not ask).
- **Teach and test:** sort by function (asking, offering, forbidding, inviting). Mastery: *tolong* vs *silakan* distinction.

#### `basic-prepositions-di-ke-dari` · A1 · grammar
- **Form:** *di*, *ke*, *dari*, *dengan* / spoken *sama*, *untuk*, *pada* (written); *di*/*ke*/*dari* written apart (EYD [V-doc: map]).
- **Meaning and use:** location, direction, source; *sama* as "with" is colloquial and accepted.
- **Typical errors:** hi learners look for postpositions; en learners use *di* for direction.
- **Teach and test:** map items (where, to where, from where). Mastery: correct choice in 9 of 10.

#### `particle-ya-and-tags` · A1 · grammar
- **Form:** *ya* (softener, tag, "yes"), *kan* ("right?"), tag *nggak*.
- **Meaning and use:** *ya* softens requests and checks agreement in almost every polite turn.
- **Typical errors:** learners omit *ya* and sound curt; over-use of *kan* can sound presumptuous.
- **Teach and test:** pairs of turns with and without *ya*; learner picks the politer one. Mastery: *ya* in request items.

#### `verbs-as-whole-words` · A1 · grammar
- **Form:** frequent verbs as units, both prefixed and bare (*makan*, *minum*, *pergi*, *membeli*/*beli*).
- **Meaning and use:** spoken Indonesian drops *meN-* on frequent verbs; both are accepted before the prefix is taught (A2).
- **Typical errors:** learners treat the prefixed and bare form as different verbs.
- **Teach and test:** paired word cards; listening recognition of both. Mastery: links the two forms in recognition.

#### `adjective-predicates` · A1 · grammar
- **Form:** subject + adjective; intensifiers *sangat* (before), *sekali* (after), *banget* (after, spoken), *agak*, *kurang*, *terlalu*.
- **Meaning and use:** no copula; position of the intensifier depends on the word.
- **Typical errors:** en learners place *sekali* before the adjective; mixing *sangat* and *sekali* in one phrase.
- **Teach and test:** placement tiles. Mastery: correct position for *sangat*/*sekali*/*banget*.

#### `yang-the-one` · A1 · grammar
- **Form:** *yang* + adjective or noun phrase, as a chunk.
- **Meaning and use:** picking out "the big one", "the red one" in shops and menus.
- **Typical errors:** omitting *yang* (understood); putting it before the noun.
- **Teach and test:** shop scenes with two options; choose and say. Mastery: *yang* chunk in transaction tasks.

#### `place-nouns-atas-bawah-dalam` · A1 · grammar
- **Form:** *di*/*ke*/*dari* + *atas*, *bawah*, *dalam*, *luar*, *depan*, *belakang*, *samping*, *sebelah*, *antara*, *dekat*; added today.
- **Meaning and use:** Indonesian expresses on, under, in, behind with a preposition plus a place noun; the noun can stand alone in answers.
- **Typical errors:** en, es, fr learners treat *atas* as a preposition and drop *di*; hi learners place it after the noun.
- **Teach and test:** room picture items, then direction items with *ke*. Mastery: correct *di* + place noun in 9 of 10.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** the core high-frequency words for people, things and daily life not covered by a themed id.
- **Size and band:** ~300 lemmas from rank band 1–1,000 (§4), colloquial and standard members of a pair counted once.
- **Each entry carries:** root, register badge (*baku* / *cakapan* / *Jakarta*), the paired form where one exists, the schwa/é vowel on every *e*, and a Malaysian-only flag where relevant.
- **Teach and test:** word taps in feed clips, spaced recall; mastery = recall plus recognition in a clip.

#### `numbers-time` · A1 · vocabulary
- **Scope:** *satu* to *sepuluh*, *se-*, *belas*, *puluh*, *ratus*, *ribu*, *juta*; clock times with *jam*/*pukul*; *setengah* before the hour (confirmed [I] by AI reviewer A and the resolver); rupiah with a dot for thousands (EYD [V-doc: map]).
- **Size and band:** ~40 items; pinned to the top of the list regardless of rank.
- **Each entry carries:** figure, word, spoken short forms (prices often said with *ribu* dropped in markets [I]).
- **Order:** taught before `numeral-classifiers`, which now depends on it (resolver, reviewer B3); no prerequisite.
- **Teach and test:** dictation of prices and times; *setengah* rule tested explicitly (en, es, pt learners read "half past"). Mastery: 9 of 10 prices and times.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, siblings by relative age (*kakak*, *adik*), children, spouse, grandparents, in-laws; the same words used as address terms.
- **Size and band:** ~30 lemmas; band 1–2,000.
- **Each entry carries:** gender-neutral sibling terms with the optional *laki-laki*/*perempuan*; the address use.
- **Teach and test:** family-tree items; en, es, fr learners look for "brother/sister" words. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** rice, noodles, common dishes, drinks, tastes (*pedas*, *manis*), ordering words, *bungkus* for takeaway.
- **Size and band:** ~60 lemmas; band 1–3,000, with dish names pinned.
- **Each entry carries:** whether the item is a dish name (not translated), the halal context where relevant.
- **Teach and test:** warung and delivery-app scenes. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, household objects, including the *kamar mandi* and *kos* room.
- **Size and band:** ~40 lemmas; band 1–3,000.
- **Each entry carries:** compound nouns as one entry.
- **Teach and test:** picture labelling with `place-nouns-atas-bawah-dalam`. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours, often after *warna*; *tua*/*muda* for dark/light.
- **Size and band:** ~15 lemmas.
- **Each entry carries:** noun-first order note.
- **Teach and test:** shop items with `yang-the-one`. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; *sakit* + body part for pain (A2 health).
- **Size and band:** ~30 lemmas; band 1–3,000.
- **Each entry carries:** schwa/é marking (several body words contain *e*).
- **Teach and test:** picture labelling; listening. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday clothes, *batik*, *kebaya*, *sarung*, *jilbab*/*kerudung* by name; verbs of wearing with *pakai* and *ber-* (recognised).
- **Size and band:** ~30 lemmas.
- **Each entry carries:** religious-dress items tagged for respectful presentation.
- **Teach and test:** picture items; shop dialogues. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** heat, rain, *banjir*, *musim hujan*, *musim kemarau*; no four-season system.
- **Size and band:** ~20 lemmas.
- **Each entry carries:** the tropical-climate setting note.
- **Teach and test:** forecast cards; en, es, pt, fr learners look for four seasons. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** *warung*, *pasar*, *minimarket*, *masjid*, *gereja*, *stasiun*, *puskesmas*, *apotek*, *bank*, *sekolah*; the most frequent *ke-...-an* sign nouns (health, cleanliness, security) recognised as whole words (reviewer A14).
- **Size and band:** ~40 lemmas; band 1–3,000.
- **Each entry carries:** sign forms and common acronyms (recognised; full treatment B1–B2).
- **Teach and test:** sign reading; map tasks. Mastery: 8 of 10 signs matched to the place.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *kiri*, *kanan*, *lurus*, *belok*, *dekat*, *jauh*, *sebelah*, *perempatan*.
- **Size and band:** ~20 lemmas.
- **Each entry carries:** pairing with `imperatives-and-ayo`.
- **Teach and test:** route-following listening tasks. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs; *pe-* words recognised as job words before `pe-and-an-nouns`.
- **Size and band:** ~30 lemmas.
- **Each entry carries:** root link where the job word is derived.
- **Teach and test:** introduce-yourself scenes. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days (*Senin* to *Minggu*), months, *hari ini*, *minggu depan*; dates in day–month–year order.
- **Size and band:** ~30 items, pinned.
- **Each entry carries:** capitalisation of day and month names.
- **Teach and test:** calendar dictation; en learners write month first. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** frequent adjectives and opposites (*besar*/*kecil*, *mahal*/*murah*, *enak*, *capek*, *gede* spoken).
- **Size and band:** ~60 lemmas from band 1–1,000.
- **Each entry carries:** paired colloquial form where one exists, register badge.
- **Teach and test:** opposite pairs; description tasks. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verbs, each with spoken and written forms (*bikin*/*membuat*, *pakai*/*memakai*).
- **Size and band:** ~80 lemmas from band 1–1,000.
- **Each entry carries:** root, prefixed form, bare spoken form, nasal spoken form where common.
- **Teach and test:** clip taps; recall of both forms. Mastery: recognition of the prefixed and bare form as one verb.

#### `six-vowels` · A1 · pronunciation
- **Contrast:** *a*, *i*, *u*, *o*, schwa and *é*; the letter *e* writes both mid vowels; EYD V gives one optional diacritic, *ê* for the schwa [V, read 9 Dec 2026, ejaan.kemendikdasmen.go.id/eyd/penggunaan-huruf/huruf-vokal/].
- **Scoring:** transcript-only today (word recognised or not); phoneme scoring on Omnilingual later.
- **Minimal-pair family:** schwa vs *é* in otherwise identical spellings (labelled by meaning on the card, A2 `two-e-sounds`).
- **Card shows:** the vowel on every *e* word (*ê* for schwa, an Okiri-only *é* badge for the mid vowel, labelled as a learner aid, not EYD); **introduces the S3 reading aid at A1** (reviewer B8), faded at B1 *(judgement)*.

#### `full-final-a` · A1 · pronunciation
- **Contrast:** final *-a* as a full [a] vs the reduced Malaysian final vowel.
- **Scoring:** feedback only for learners coming from Malay; never an error otherwise.
- **Minimal-pair family:** none; an accent marker, not a meaning contrast.
- **Card shows:** a note for learners who studied Malaysian Malay.

#### `final-k-glottal-stop` · A1 · pronunciation
- **Contrast:** word-final *k* in native words = glottal stop; final *p*, *t* unreleased.
- **Scoring:** transcript-only; a released *k* rarely blocks recognition, so feedback only.
- **Minimal-pair family:** final glottal stop vs open vowel (word with and without final *k*).
- **Card shows:** the glottal symbol on final *k*.

#### `digraphs-ng-ny-kh-sy` · A1 · pronunciation
- **Contrast:** *ng* and *ny* single nasals, also word-initially; *kh*, *sy* in Arabic loans, often said *k*/*h* and *s* (both accepted).
- **Scoring:** word-initial *ng* scored once phoneme scoring exists; today transcript-only.
- **Minimal-pair family:** *ng* vs *n* initial; *ng* vs *ngg* medial.
- **Card shows:** the digraph highlighted as one sound.

#### `r-sound` · A1 · pronunciation
- **Contrast:** tapped or trilled *r*, pronounced in every position.
- **Scoring:** feedback only; en, fr, pt (uvular or approximant *r*) and zh learners helped with audio.
- **Minimal-pair family:** *r* vs *l*.
- **Card shows:** "pronounce final *r*".

#### `even-stress` · A1 · pronunciation
- **Contrast:** light stress, often penultimate unless the vowel is schwa; phrase-final prominence.
- **Scoring:** never scored (placement disputed in the literature [I]).
- **Minimal-pair family:** none.
- **Card shows:** a phrase-level contour, not word stress marks.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** Indonesian letter names differ from English (*ce*, *je*, *ka*, *ki* for q, *fe* for v, *ye* for y; EYD [V-doc: map]).
- **Scoring:** transcript match of spelled letters.
- **Minimal-pair family:** *e* vs *i* names (en learners confuse them).
- **Card shows:** the letter-name table; email and plate dictation.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise on statement-form yes/no questions; level or falling contour with a question word.
- **Scoring:** not scored; feedback only.
- **Minimal-pair family:** statement vs question with identical words (described, not written).
- **Card shows:** contour line.

#### `unaspirated-stops-and-final-h` · A1 · pronunciation
- **Contrast:** unaspirated *p*, *t*, *k* (en, hi, zh learners aspirate); *h* audible between like vowels and lightly at word end; added today.
- **Scoring:** feedback only; aspiration does not change meaning.
- **Minimal-pair family:** none in Indonesian; the contrast is accent, not meaning.
- **Card shows:** "no puff of air" hint for en, hi, zh speakers.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, forms, class.
- **Frame (labels):** name with *nama*; origin with *dari*; residence with *tinggal di*; job; asking back with a title rather than *kamu*.
- **Register boundary:** *saya* with strangers; *aku* among peers.
- **Teach and test:** scripted role play with an AI partner; mastery = complete exchange with correct address term.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, hobbies, music.
- **Frame (labels):** *suka*, *nggak suka*, *senang*, intensifiers *banget*/*sekali*.
- **Register boundary:** *banget* spoken; *sekali*/*sangat* written.
- **Teach and test:** preference cards; short spoken answer. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** warung, market, minimarket, delivery app.
- **Frame (labels):** *mau*, *berapa*, *yang* + choice, *bungkus*, *kurang* for bargaining, *pas* for exact money.
- **Register boundary:** titles (*Pak*, *Bu*, *Mas*, *Mbak*) to the seller.
- **Teach and test:** scene simulation; mastery = order, price and payment completed.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, Indonesian form fields (*nama*, *NIK*/passport, *alamat*, *kode pos*).
- **Frame (labels):** *tadi*, *suka*, emoji reactions; *wkwk* recognised.
- **Register boundary:** chat spelling read but not required.
- **Teach and test:** fill a form; write a two-line post. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, number, price, time or place.
- **Frame (labels):** *kata*, *di*, *jam*, number words.
- **Register boundary:** neutral.
- **Teach and test:** listen to a notice, tell a third person; mastery = all key facts relayed.

#### `greetings-politeness` · A1 · register
- **Situation:** greetings by time of day (*pagi*, *siang*, *sore*, *malam*), *halo*, *apa kabar*, *terima kasih*, *sama-sama*, *maaf*, *permisi*.
- **Frame:** *permisi* to pass or interrupt; *maaf* to apologise.
- **Register boundary:** religious greetings recognised here, taught at A2 (`everyday-religious-formulas`).
- **Teach and test:** time-of-day choice items; the *siang*/*sore* boundary is fuzzy [I], so accept both near 3 pm. Mastery: the right register choice in 8 of 10 scene items.

#### `address-terms` · A1 · register
- **Situation:** speaking to anyone older, unknown or of standing.
- **Frame:** *Bapak*/*Pak*, *Ibu*/*Bu*, *Mas*, *Mbak*, *Kak*, *Bang*, *Dik*, *Om*, *Tante* used where English says "you"; *Anda* in ads and forms. Because the title replaces "you", the pronoun itself is often dropped (see `personal-pronouns`).
- **Register boundary:** *Mas*/*Mbak* are Javanese in origin and very common in Jakarta; *Bang* (*abang*) is Betawi and everyday Jakarta usage (ojek drivers, vendors) as well as Malay/Sumatran; *Kak* is spreading as a gender-neutral term in shops and online service; *Om*/*Tante* to older strangers, common in cities and in Chinese-Indonesian settings [I, all]; *kamu* only to friends and younger people.
- **Spelling note (A1, from `eyd-spelling-and-capitals`):** titles used in address are written with a capital (*Bapak*, *Ibu*, *Pak*, *Bu*) [I; EYD huruf kapital not re-read]; graded as a spelling note, not an error.
- **Teach and test:** scene choice items; mastery = no *kamu* to elders in 10 scenes and the right title for 8 of 10 listeners.

#### `formal-and-colloquial-pairs` · A1 · register
- **Situation:** every day; the gap between written and spoken Indonesian.
- **Frame:** the pair table (*tidak*/*nggak*, *sudah*/*udah*, *saja*/*aja*, *bagaimana*/*gimana*, *seperti*/*kayak*, *membuat*/*bikin*), KBBI *cak* [V-doc: map].
- **Register boundary:** both accepted in any answer; formal tasks show the *baku* form as the model.
- **Teach and test:** paired cards with register badge; listening items in colloquial speech. Mastery: recognises both members of the top 30 pairs.

### A2

#### `men-prefix` · A2 · grammar
- **Form:** *meN-* with allomorphs *me-*, *mem-*, *men-*, *meng-*, *meny-*, *menge-*; root-initial *p*, *t*, *k*, *s* drop (*meny-* + root without *s*); *menge-* before one-syllable roots.
- **Meaning and use:** active transitive and many intransitive verbs; the voice that keeps the doer first; dominant in writing.
- **Typical errors:** all groups keep the dropped consonant or pick the wrong nasal; looking up the prefixed form in a dictionary.
- **Teach and test:** root-finding drills (strip the prefix, restore the consonant), then forming. Mastery: root recovered for 18 of 20 prefixed verbs, including *k*/*p*/*t*/*s* loss.

#### `ber-prefix` · A2 · grammar
- **Form:** *ber-* (*be-* before *r* and some roots, *bel-* in one fixed word).
- **Meaning and use:** intransitive activity, having or wearing, doing together, and state.
- **Typical errors:** learners add an object after a *ber-* verb; confuse *ber-* and *meN-* forms of one root.
- **Teach and test:** sort *ber-* vs *meN-* by whether there is an object. Mastery: correct choice in pair items.

#### `di-passive` · A2 · grammar
- **Form:** *di-* + root (plus *-kan*/*-i*), doer with *oleh* or spoken *sama*, often omitted.
- **Meaning and use:** used when the patient is the topic, with third-person or unspecified doers; very common in signs, news and speech.
- **Typical errors:** en, fr, es learners avoid it; learners use *di-* with first- or second-person doers (B1 `object-focus` fixes this).
- **Teach and test:** sign and notice reading; transform active to *di-* in topic-shift items. Mastery: recognition in authentic signs; production with third-person doers.

#### `di-joined-or-apart` · A2 · grammar
- **Form:** *di-* joined to verbs; *di* written apart before places (EYD [V-doc: map]).
- **Meaning and use:** a spelling rule that also marks the grammar; native writers often slip.
- **Typical errors:** all groups, and natives online; graded as a spelling note, not a grammar error (brief §2.3).
- **Teach and test:** proofreading items. Mastery: correct spacing in 9 of 10.

#### `suffix-kan` · A2 · grammar
- **Form:** *-kan* on verbs and adjectives, with *meN-* or *di-*.
- **Meaning and use:** causative (make something X), benefactive (do for someone), and in requests with *tolong*.
- **Typical errors:** over-use with intransitive meanings; confusion with *-i* (B1).
- **Teach and test:** pairs of root and *-kan* form with meaning choice. Mastery: causative and benefactive readings recognised.

#### `ter-prefix` · A2 · grammar
- **Form:** *ter-*.
- **Meaning and use:** accidental action, resulting state, ability in negatives, and the superlative with adjectives.
- **Typical errors:** reading every *ter-* as superlative; en learners miss the accidental sense.
- **Teach and test:** sort by sense with picture support. Mastery: correct sense in context for 8 of 10.

#### `belum-pernah-masih` · A2 · grammar
- **Form:** *belum*, *pernah*, *tidak pernah*, *masih*, *baru*.
- **Meaning and use:** not yet (polite, leaves the door open), ever/never, still, just.
- **Typical errors:** answering "no" where *belum* is expected (sounds final or rude); en learners use *pernah* for "once upon a time" only.
- **Teach and test:** reply-choice items (is it *belum* or *tidak*?). Mastery: *belum* in experience and plan questions.

#### `yang-relative-clauses` · A2 · grammar
- **Form:** noun + *yang* + clause; the relativised noun must be subject, so objects need a *di-* or object-focus verb.
- **Meaning and use:** who, which, that; very frequent in writing.
- **Typical errors:** zh, hi, en learners put the clause before the noun; all use an active verb when the noun is the object.
- **Teach and test:** combining items (two facts into one noun phrase). Mastery: correct voice inside the clause.

#### `comparatives` · A2 · grammar
- **Form:** *lebih ... daripada*/spoken *dari*, *kurang*, *paling*, *ter-*, *sama ... dengan*, *se-*.
- **Meaning and use:** comparison, superlative, equality.
- **Typical errors:** omitting *lebih*; double marking *paling* + *ter-*.
- **Teach and test:** compare two items; ranking three. Mastery: all three degrees.

#### `conjunctions-and-sequence` · A2 · grammar
- **Form:** *dan*, *tapi*/*tetapi*, *atau*, *karena*/spoken *soalnya*, *jadi*, *terus*, *habis itu*, *lalu*.
- **Meaning and use:** joining clauses; *terus* and *habis itu* dominate spoken narration.
- **Typical errors:** clause-initial *dan* over-used by en learners.
- **Teach and test:** joining tasks with spoken and written variants. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `kalau-and-waktu` · A2 · grammar
- **Form:** *kalau*/*jika*/*apabila* (if), *waktu*/*ketika*/spoken *pas* (when).
- **Meaning and use:** conditions and time clauses with no verb change; *kalau* also "as for" and "when (future)".
- **Typical errors:** en, es, fr look for a tense shift; confusing *kalau* and *waktu* for future "when".
- **Teach and test:** choose the connector by meaning. Mastery: correct choice in 8 of 10. *pas* flagged for AI-reviewer and corpus check (§5 item 9).

#### `nya-functions` · A2 · grammar
- **Form:** *-nya* as object pronoun, owner, definite marker, and in fixed words (*kayaknya*, *katanya*).
- **Meaning and use:** one of the most frequent forms in the language.
- **Typical errors:** reading every *-nya* as "his/her".
- **Teach and test:** tap-to-explain items on authentic text; classify the function. Mastery: correct function in 8 of 10.

#### `doubling-for-meaning` · A2 · grammar
- **Form:** full doubling for intensity, manner and "every"; words that exist only doubled; sound-symbolic doubles.
- **Meaning and use:** meaning varies with the root class.
- **Typical errors:** treating every double as plural.
- **Teach and test:** sense classification with context. Mastery: correct sense in 8 of 10.

#### `juga-and-pun` · A2 · grammar
- **Form:** *juga*; *pun* (even, also), written apart; *pun* after question words for "any" (*apa pun*, *siapa pun*). EYD V's joined list [V, read 9 Dec 2026, ejaan.kemendikdasmen.go.id/eyd/penulisan-kata/partikel/]: *adapun*, *andaipun*, *ataupun*, *bagaimanapun*, *biarpun*, *jikapun*, *kalaupun*, *kendatipun*, *maupun*, *meskipun*, *sekalipun*, *sementangpun*, *sungguhpun*, *walaupun*.
- **Meaning and use:** *juga* is spoken and written; *pun* mainly written.
- **Typical errors:** joining *pun* outside the list; writing *bagaimanapun* apart by analogy with *apa pun*.
- **Teach and test:** spelling and placement items. Mastery: 8 of 10 spellings correct, including *bagaimanapun*.

#### `purpose-untuk-and-biar` · A2 · grammar
- **Form:** *untuk*, *buat* (spoken), *supaya*, *agar*, *biar* (spoken).
- **Meaning and use:** in order to (with a verb), for (with a noun), so that (with a clause).
- **Typical errors:** *untuk* with a full clause; *biar* in formal writing. *biar* flagged for AI-reviewer and corpus check (§5 item 9).
- **Teach and test:** connector choice by register. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `pe-and-an-nouns` · A2 · grammar
- **Form:** *peN-* (doer, tool), *-an* (result, thing).
- **Meaning and use:** reading aid: word families from one root.
- **Typical errors:** assuming every *pe-* word is a person.
- **Teach and test:** guess the meaning from root plus affix. Mastery: 7 of 10 unseen derived nouns.

#### `nasal-prefix-colloquial` · A2 · grammar
- **Form:** bare nasal *ng-*, *ny-*, *m-*, *n-* on the root, following the *meN-* sound rules (KBBI *ngomong* *cak* [V-doc: map]).
- **Meaning and use:** the commonest verb form in casual video; recognised from A2, produced only in casual tasks.
- **Typical errors:** failing to find the root; producing it in formal writing.
- **Teach and test:** listening root-finding; the tap card shows root and *meN-* form. Mastery: root found for 8 of 10 heard forms.
- **Feed:** tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.

#### `negative-pronouns-and-scope` · A2 · grammar
- **Form:** *tidak ada yang*, doubled *apa-apa*/*siapa-siapa* after a negative, *sama sekali*, *bukan* placed before the negated part; added today.
- **Meaning and use:** nobody, nothing, not at all; and correcting one element.
- **Typical errors:** es, pt, fr learners look for a negative pronoun word; en learners use *tidak* + *siapa* without doubling.
- **Teach and test:** answer-transform items ("nothing" answers); scope items with *bukan*. Mastery: 8 of 10.

#### `frequency-and-habit-words` · A2 · grammar
- **Form:** *selalu*, *sering*, *biasanya*, *kadang-kadang*, *jarang*, *tidak pernah*; *setiap*/*tiap*; *selama*; spoken habitual *suka* recognised; added today.
- **Meaning and use:** habits and frequency without a verb form; *suka* as "tend to" is colloquial [I].
- **Typical errors:** reading spoken *suka* as "like"; en learners place the adverb after the verb.
- **Teach and test:** routine descriptions; placement tiles. Mastery: routine description with three frequency words.

#### `ordinals-fractions-and-approximates` · A2 · grammar
- **Form:** *pertama*; *ke-* + numeral after the noun (figure form *ke-2*); *setengah*, *seperempat*, *per*; *puluhan*, *ratusan*, *ribuan*; *kedua-duanya*, *ketiganya*; added today.
- **Meaning and use:** dates, floors, rankings, recipes and news numbers.
- **Typical errors:** placing the ordinal before the noun; confusing *kedua* (second / both).
- **Teach and test:** floor and ranking items; recipe fractions. Mastery: 8 of 10. The hyphen rule for *ke-* with figures is [I] (verify in EYD V).

#### `verb-chains` · A2 · grammar
- **Form:** two verbs in a row without a linker (motion verb + activity verb is the commonest type).
- **Meaning and use:** everyday speech; re-levelled B2 → A2 today because it appears in the simplest narration.
- **Typical errors:** en learners insert *dan* or *untuk* everywhere (accepted, but noted as heavy).
- **Teach and test:** listening recognition, then productive narration. Mastery: natural chains in `telling-what-you-did`.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, discounts (*diskon*), cash, QR payment (*QRIS* [I]), e-wallets, receipts, quantities; the commonest *ke-...-an* too-X forms (too big, too small, too expensive) as recognised whole words ahead of `ke-an-nouns` (reviewer A3).
- **Size and band:** ~50 lemmas; band 1,000–3,000.
- **Each entry carries:** loan spelling, register.
- **Teach and test:** checkout scenes; price dictation. Mastery: 8 of 10 prices taken down correctly and 80% recall of the set.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** *kereta*, *KRL*, *bus*, *ojek*, ride-hailing, ferries, flights, tickets, announcements.
- **Size and band:** ~60 lemmas.
- **Each entry carries:** Malaysian flag where meaning differs (*kereta* is "car" in Malaysia [I]).
- **Teach and test:** announcement listening. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, *puskesmas*, *klinik*, *apotek*, *sakit* + body part, *masuk angin* as a culture-bound complaint.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** culture note for culture-bound conditions.
- **Teach and test:** pharmacy role play. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** the day's routine with *ber-* verbs and time words; *mandi*, *sholat*/*salat* (recognised).
- **Size and band:** ~40 lemmas.
- **Each entry carries:** *ber-*/bare verb pairing.
- **Teach and test:** describe a day. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, badminton, football, *nongkrong*, going out.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** register badge for colloquial items.
- **Teach and test:** preference and invitation tasks. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance, character; polite euphemisms for weight and age.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** politeness note on body comments (common in Indonesian small talk [I], but learners should not imitate it with strangers).
- **Teach and test:** describe a person card. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** feelings with *ter-* states, spoken *kesel*, *bete*, *seneng*; *malu* (shy/ashamed) as a culture-weighted word.
- **Size and band:** ~40 lemmas.
- **Each entry carries:** register badge.
- **Teach and test:** emotion-matching clips. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** forest, sea, volcano, plants, animals, doubled names.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** whether the name is only doubled.
- **Teach and test:** picture labelling; documentary clips. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `holidays-and-calendar-vocab` · A2 · vocabulary
- **Scope:** national days; *Lebaran*/*Idulfitri*, *Natal*, *Nyepi*, *Waisak*, *Imlek*; *puasa*, *mudik*, *THR*, *cuti bersama*; Islamic month names recognised; added today.
- **Size and band:** ~40 items, pinned.
- **Each entry carries:** which community observes it; respectful framing.
- **Teach and test:** calendar items and news headlines; reviewed for religious balance (map §6 item 8). Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `two-e-sounds` · A2 · pronunciation
- **Contrast:** schwa vs *é* in words spelled alike (EYD V's *ê* examples [V, read 9 Dec 2026]).
- **Scoring:** transcript-only today: a wrong vowel can yield a different word, which the transcript reveals; phoneme scoring later.
- **Minimal-pair family:** homographs differing only in the *e* vowel.
- **Card shows:** the vowel mark; **tests** the S3 reading aid that `six-vowels` introduces, before the fade at B1.

#### `diphthongs-ai-au-ei-oi` · A2 · pronunciation
- **Contrast:** written *ai*, *au*, *ei*, *oi*; spoken monophthongs *e*, *o* for final *-ai*, *-au* (EYD [V-doc: map]; CJI [I]).
- **Scoring:** both accepted.
- **Minimal-pair family:** none; a register marker.
- **Card shows:** both pronunciations with badge.

#### `loanword-sounds` · A2 · pronunciation
- **Contrast:** *f*, *v*, *z* in loans (*v* usually said as *f*); clusters kept or broken; English insertions said the English way.
- **Scoring:** feedback only.
- **Minimal-pair family:** *f*/*p* in older loans (variant spellings).
- **Card shows:** the common variants.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** short messages and spoken accounts.
- **Frame (labels):** *dan*, *tapi*, *karena*, *jadi*, *terus*.
- **Register boundary:** *terus* spoken; *lalu* written.
- **Teach and test:** join three facts; mastery = two different connectors used correctly.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining softly.
- **Frame (labels):** *yuk*, *ayo*, *mau nggak*, *boleh*; *nanti* as a non-committal deferral; *belum* + *tahu* as a soft not-yet answer (labels replace the clause-like frames, reviewer A13).
- **Register boundary:** indirect refusal is the norm [I]; a flat *tidak* sounds harsh.
- **Teach and test:** decline-with-reason role play; mastery = soft refusal with a reason in 4 of 5 role plays.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering and paying in apps; confirmation messages.
- **Frame (labels):** *pesan*, *bayar*, *kirim*, *konfirmasi*, *resi*.
- **Register boundary:** app language is neutral-formal; chat with sellers is colloquial.
- **Teach and test:** read a confirmation, answer questions. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or announcement.
- **Frame (labels):** *katanya*, *kata* + person, *yang penting*.
- **Register boundary:** neutral.
- **Teach and test:** listen, summarise in one line. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared tasks.
- **Frame (labels):** *gimana kalau*, *menurut kamu*, *setuju*, *bagi*.
- **Register boundary:** peer register; *Anda* never used here.
- **Teach and test:** collaborative task with the AI partner. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** recounting the day or weekend.
- **Frame (labels):** *udah*, *tadi*, *kemarin*, *terus*, *habis itu*; verb chains.
- **Register boundary:** spoken narration.
- **Teach and test:** picture-sequence narration; mastery = five events in order.

#### `polite-requests` · A2 · register
- **Situation:** asking for things and favours.
- **Frame:** *tolong* + verb (*-kan*), *minta*, *bisa ... nggak*, *boleh*, softeners *ya*, *dong*, *sebentar*; *silakan*/*tolong* + a *di-* verb (with *-nya* on the object) as a polite request or offer (reviewer A12) [I].
- **Register boundary:** *dong* is intimate and can sound pushy to strangers [I].
- **Teach and test:** request scenes by interlocutor; recognising the *di-* request form in service clips. Mastery: right softener for the listener in 8 of 10 scenes.

#### `informal-messages` · A2 · register
- **Situation:** chat and social media.
- **Frame:** chat spellings (*gak*, *yg*, *dgn*, *udh*, *bgt*), *wkwk*, emoji, English insertions.
- **Register boundary:** accepted in informal-message tasks only.
- **Teach and test:** read chat threads; write a reply. Spellings flagged for AI-reviewer and corpus check (§5 item 9). Mastery: the right register choice in 8 of 10 scene items.

#### `everyday-religious-formulas` · A2 · register
- **Situation:** greetings and formulas heard daily (*Insyaallah*, *Alhamdulillah*, *Assalamualaikum*) and those of other faiths.
- **Frame:** recognition first; when a learner may use them.
- **Register boundary:** never in jokes; never assumed of the learner's faith.
- **Teach and test:** recognition and appropriate-response items; reviewed by AI reviewers for balance across faiths. Mastery: the right register choice in 8 of 10 scene items.

#### `indonesia-malaysia-differences` · A2 · register
- **Situation:** online material from Malaysia.
- **Frame:** frequent differing words and false friends; Indonesian produced, Malaysian recognised.
- **Register boundary:** Malaysian words flagged, not marked as grammar errors.
- **Teach and test:** sort words by country; mastery = no Malaysian forms in production.

#### `jakarta-gue-lo` · A2 · register
- **Situation:** peers, online, Jakarta settings.
- **Frame:** *gue*, *lo*/*lu* (KBBI *cak* [V-doc: map]); *aku*/*kamu* as the safe informal pair.
- **Register boundary:** brash to elders and outside Jakarta [I]; peer scenes only.
- **Teach and test:** scene-appropriateness items. Mastery: the right register choice in 8 of 10 scene items.
- **Feed:** tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.

#### `beliau-and-respectful-reference` · A2 · register
- **Situation:** talking about elders, teachers, officials; added today.
- **Frame:** *beliau*; *Bapak*/*Ibu* + name in the third person.
- **Register boundary:** *dia* for people of standing sounds disrespectful [I]; *beliau* never for oneself or for children.
- **Teach and test:** choose the reference form by person; news listening. Mastery: the right register choice in 8 of 10 scene items.

### B1

#### `suffix-i` · B1 · grammar
- **Form:** *-i* with *meN-*/*di-*.
- **Meaning and use:** acting on a location or person (locative/goal object), repeated action; contrasts with *-kan*, which moves or causes the object.
- **Typical errors:** swapping *-i* and *-kan* on the same root (the most common affix error at B1 [I]).
- **Teach and test:** minimal-meaning pairs on one root with picture support. Mastery: correct choice in 8 of 10.

#### `memper-verbs` · B1 · grammar
- **Form:** *memper-*, *memper-...-kan*, *memper-...-i*; passive *diper-*.
- **Meaning and use:** make more X (with adjectives), treat as, make happen; formal register.
- **Typical errors:** reading *memper-* as *meN-* + *per-* root.
- **Teach and test:** recognition first; production in formal writing tasks. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `ke-an-nouns` · B1 · grammar
- **Form:** *ke-...-an*.
- **Meaning and use:** abstract nouns from adjectives and verbs; adversative "be affected by" (caught by rain, left behind); and on adjectives, **too X** (too big, too expensive), everyday in shops and clothing in both registers (resolver, 9 Dec 2026, reviewer A3) [I].
- **Typical errors:** missing the adversative sense; reading the too-X form as an abstract noun.
- **Teach and test:** classify abstract noun vs adversative vs too-X reading; the too-X forms already met as whole words in `shopping-money-vocab` are the bridge. Mastery: 8 of 10.

#### `pe-an-and-per-an-nouns` · B1 · grammar
- **Form:** *peN-...-an* (process, from *meN-* verbs), *per-...-an* (from *ber-* verbs or roots).
- **Meaning and use:** the process and result nouns of news and forms.
- **Typical errors:** confusing the two shapes; wrong nasal.
- **Teach and test:** link noun to verb family. Mastery: correct verb partner for 8 of 10.

#### `object-focus` · B1 · grammar
- **Form:** object first, then a pronoun doer (or its clitic *ku-*/*kau-*) directly before the bare verb; no *di-* with first or second person.
- **Meaning and use:** topicalised object with a pronoun doer; frequent in speech and writing; the joined *ku-*/*kau-* doers are recognised here (songs, captions, writing) [I].
- **Typical errors:** *di-* with *saya*; inserting a word between pronoun and verb.
- **Teach and test:** transform items with pronoun doers; error spotting. Mastery: no *di-* + first-person doer in 10 items.

#### `ke-accidental-colloquial` · B1 · grammar
- **Form:** spoken *ke-* (sometimes *ke-...-an*) for *ter-*; *kena* + verb for an unpleasant event.
- **Meaning and use:** recognised from B1, produced optionally in casual tasks.
- **Typical errors:** confusing with the preposition *ke*.
- **Teach and test:** listening items with *ter-* equivalents shown on the card. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.
- **Feed:** tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.

#### `suffix-in-colloquial` · B1 · grammar
- **Form:** *-in* replacing *-kan* and *-i* on spoken verbs; the Jakarta *-an* on adjectives and verbs for "more X" or "get on with it" (recognised, reviewer A12) [I; CJI].
- **Meaning and use:** Jakarta speech and online; never in formal writing.
- **Typical errors:** using it in formal tasks; failing to map it back to *-kan* or *-i*.
- **Teach and test:** listening root and suffix recovery; register-choice items. Mastery: standard form recovered for 8 of 10 *-in* verbs; *-in* never produced in formal tasks.
- **Feed:** tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.

#### `reporting-bilang-and-bahwa` · B1 · grammar
- **Form:** *kata*, *bilang* (spoken), *mengatakan*, *bahwa* (written, often omitted in speech), *katanya*.
- **Meaning and use:** reported speech with no tense or person shift beyond pronouns; *katanya* for hearsay.
- **Typical errors:** en, es, fr learners shift time words; overusing *bahwa* in speech.
- **Teach and test:** report a short exchange. *bilang* flagged for AI-reviewer and corpus check (§5 item 9). Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `time-clauses` · B1 · grammar
- **Form:** *waktu*, *ketika*, *sebelum*, *sesudah*/*setelah*, *sejak*, *sampai*, *sambil*, *selama*.
- **Meaning and use:** temporal subordination without verb change; *sambil* for simultaneous action.
- **Typical errors:** *sejak* vs *selama* confusion.
- **Teach and test:** timeline items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `concession-and-condition` · B1 · grammar
- **Form:** *walaupun*, *meskipun*, *biarpun* (joined, EYD [V-doc: map]), *kalau nggak*, *seandainya*, *andaikan*.
- **Meaning and use:** although, otherwise, hypotheses.
- **Typical errors:** adding *tapi* after *walaupun* (common in speech too [I]; accepted in speaking, noted in writing).
- **Teach and test:** connector choice; writing tasks. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `reciprocal-and-rhyming-doubles` · B1 · grammar
- **Form:** *saling*; doubled verbs with affixes for "each other"; rhyming and partial doubles; *ber-...-an* for many doers or scattered action (recognised, reviewer A12).
- **Meaning and use:** reciprocity, variety, playful pairs, crowds arriving or running.
- **Typical errors:** using *saling* with a reflexive meaning.
- **Teach and test:** recognition in context. Mastery: meaning type (each other, variety, many doers) chosen for 8 of 10 forms.

#### `quantifiers` · B1 · grammar
- **Form:** *semua*, *setiap*, *tiap*, *beberapa*, *sebagian*, *segala*, *para*.
- **Meaning and use:** before nouns; *para* only for people.
- **Typical errors:** doubling after a quantifier.
- **Teach and test:** cloze items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `se-prefix-uses` · B1 · grammar
- **Form:** *se-* for one, as ... as, the same, as soon as; *se-...-nya* adverbs are in `adverbs-dengan-secara-and-se-nya`.
- **Meaning and use:** multiple senses from one prefix.
- **Typical errors:** reading every *se-* as "one".
- **Teach and test:** sense classification. Mastery: sense chosen for 8 of 10 *se-* words.

#### `nya-exclamations-and-topics` · B1 · grammar
- **Form:** adjective + *-nya* (exclamation); topic *-nya* in *masalahnya*, *sebenarnya*, *rupanya*.
- **Meaning and use:** spoken emphasis and framing.
- **Typical errors:** reading these as possessives.
- **Teach and test:** tap-to-explain on clips. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `guessing-and-advice-words` · B1 · grammar
- **Form:** *mungkin*, *kayaknya*, *sepertinya*, *pasti*, *harusnya*, *sebaiknya*, spoken *mending*.
- **Meaning and use:** epistemic and advisory modality.
- **Typical errors:** *pasti* over-used for "probably". *mending* flagged for AI-reviewer and corpus check (§5 item 9).
- **Teach and test:** certainty scale items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `sendiri-and-diri` · B1 · grammar
- **Form:** *sendiri*, *diri*, *diri sendiri*, *dirinya*.
- **Meaning and use:** own, by oneself, the self (reflexive).
- **Typical errors:** using *sendiri* for "alone" vs "oneself" interchangeably.
- **Teach and test:** sense items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `pronoun-clitics-ku-mu` · B1 · grammar
- **Form:** *-ku*, *-mu* joined; *ku-*, *kau-* joined before a bare verb, and the free *kau*/*engkau*, recognised from B1 (moved from C1 by the resolver, 9 Dec 2026, reviewer A2; EYD writes them joined [V-doc: map]).
- **Meaning and use:** casual speech, chat, songs, social captions; *ku-*/*kau-* + bare verb is also the written object-focus form with a first- or second-person doer. Productive with *aku*/*kamu*, never with *saya*; *ku-*/*kau-* are recognised, not required in production.
- **Typical errors:** mixing *saya* with *-ku*; reading *ku-* + verb as a noun.
- **Teach and test:** register-consistency items; song-lyric and caption lines where the learner names the doer of a *ku-*/*kau-* verb. Mastery: no *saya* + *-ku* mixes in 10 items and the doer named in 8 of 10 *ku-*/*kau-* lines.

#### `aspect-telah-sempat-baru` · B1 · grammar
- **Form:** *telah*, *sempat*, *baru*, *telanjur* (often spelt *terlanjur*), spoken *keburu*; added today.
- **Meaning and use:** written perfect, "managed to / had the chance", "just / only then", "already past undoing", "before one could".
- **Typical errors:** using *telah* in casual speech; missing *sempat*'s opportunity sense.
- **Teach and test:** recognition in news (*telah*) and vlogs (*sempat*, *keburu*). The spelling *telanjur* vs *terlanjur* to be checked in KBBI [I]. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `si-and-sang` · B1 · grammar
- **Form:** *si*, *sang*, *kaum*; added today.
- **Meaning and use:** *si* before a name or adjective in familiar speech, nicknames and stories; *sang* for honour, irony or literary weight.
- **Typical errors:** using *si* for elders (disrespectful [I]); reading *sang* as neutral.
- **Teach and test:** recognition in folk tales and news; register items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `relatives-whose-and-where` · B1 · grammar
- **Form:** *yang* + noun + *-nya* (whose); *tempat*; headless *yang*; *di mana*/*yang mana* as relatives; added today.
- **Meaning and use:** the *di mana* relative is common in news speech and translation but discouraged by style guides [I]; understood, not modelled.
- **Typical errors:** en, es, fr learners calque "where/which" relatives.
- **Teach and test:** combining items; editing items that replace the calque. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `embedded-questions` · B1 · grammar
- **Form:** *apakah* / spoken *apa* (whether); question words in place after *tahu*, *tanya*, *lupa*; added today.
- **Meaning and use:** indirect questions without word-order change.
- **Typical errors:** en learners invert or add *bahwa*.
- **Teach and test:** report a question; mastery = 8 of 10.

#### `yang-clefts-and-fronting` · B1 · grammar
- **Form:** noun + *yang* cleft; fronted predicate; *-lah* on the fronted part (written); added today.
- **Meaning and use:** "it is X who", contrastive focus, headline style.
- **Typical errors:** missing the focus reading; zh learners transfer their own cleft (close).
- **Teach and test:** answer "who did it" items; recognition of fronted predicates in clips. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `eyd-spelling-and-capitals` · B1 · grammar
- **Form:** capitals for titles and address *Bapak*/*Ibu*; hyphens in doubles and before figures and capitals; loanword spelling; italics for foreign words; dot and comma in numbers; added today.
- **Meaning and use:** the S1 orthography concept for writing tasks. Hyphen and number rules are [V-doc: map, EYD V read 8 Dec]; capitals and italics are [I].
- **Typical errors:** English capitalisation habits; missing hyphens in doubles.
- **Teach and test:** proofreading items; graded as spelling notes. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `adverbs-dengan-secara-and-se-nya` · B1 · grammar
- **Form:** *dengan* + adjective and *secara* + adjective for manner; circumfix *se-...-nya* (*secepatnya*, *sebaiknya*, *sebenarnya*, *setidaknya*, *sebisanya*); *ber-* + doubled time word (*berjam-jam*, *bertahun-tahun*). Added by the resolver, 9 Dec 2026 (reviewer A4; G26).
- **Meaning and use:** *dengan* is the everyday manner link; *secara* is very frequent in news and formal speech [I]; *se-...-nya* gives "as X as possible" and sentence adverbs; *ber-* + double gives "for hours/years on end".
- **Typical errors:** en learners put a bare adjective where writing wants *dengan* or *secara*; *se-...-nya* read as "one"; *secara* over-used in speech.
- **Teach and test:** sort by meaning (manner, as X as possible, sentence adverb, duration); register-choice items for *dengan* vs *secara*. Mastery: 8 of 10 sorted and *secara* kept out of casual tasks.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, offices, applications, schools, universities, *skripsi*, *magang*.
- **Size and band:** ~80 lemmas; band 2,000–4,000.
- **Each entry carries:** acronym links where relevant.
- **Teach and test:** job-ad reading; interview role play. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** devices, apps, online services; English loans in Indonesian spelling and the English forms in use.
- **Size and band:** ~60 lemmas.
- **Each entry carries:** whether the Indonesian coinage or the English form is more common [I, check on the list].
- **Teach and test:** app-instruction reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** *kos*, *kontrakan*, deposits, utilities, *RT*/*RW* neighbourhood units.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** culture note on *RT*/*RW*.
- **Teach and test:** rental ad reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** *KTP*, *KK*, permits, banks, forms, official letters.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** acronym expansion.
- **Teach and test:** form filling; notice reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `false-friends` · B1 · vocabulary
- **Scope:** look-alikes per native language (en, es, pt, fr loans with shifted meaning; Malaysian look-alikes).
- **Size and band:** ~20 per native language.
- **Each entry carries:** the native language it applies to; built with reviewers, not intuition.
- **Teach and test:** meaning-choice items. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `root-word-families` · B1 · vocabulary
- **Scope:** one root and its derived family, to guess unknown words.
- **Size and band:** the top 200 productive roots.
- **Each entry carries:** root, affixed members, transparent vs own-meaning flag (counting rule, map §3).
- **Teach and test:** guess-the-meaning of unseen derived words. Mastery: 7 of 10.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** dropped first syllables, *gitu*/*gini*, *emang*, fused forms.
- **Scoring:** recognition only; full or reduced production accepted.
- **Minimal-pair family:** full vs reduced form of the same word.
- **Card shows:** the full form under the reduced one.

#### `particle-intonation` · B1 · pronunciation
- **Contrast:** pitch on *ya*, *kan*, *dong*, *sih* changes the attitude read.
- **Scoring:** not scored; feedback only.
- **Minimal-pair family:** same particle with rising vs falling pitch (described).
- **Card shows:** contour per particle use.

#### `discourse-particles` · B1 · phrasing
- **Situation:** almost every spoken turn.
- **Frame (labels):** *sih*, *dong*, *kok*, *deh*, *kan*, *lho*/*loh*, *nih*, *tuh*, *kek*; spoken *-lah* after verbs and particles for giving in or settling a matter (recognised; reviewer A12). KBBI labels re-read today [V, 9 Dec 2026]: *dong* *cak*, *sih* *cak*, *deh* *Jk* (Melayu Jakarta).
- **Register boundary:** spoken and chat only; never in formal writing. *deh* is Jakarta-labelled, so it is recognised everywhere and produced only in casual tasks.
- **Teach and test:** clip-based "what does the particle add" items; mastery = attitude identified for 7 of 10.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** buying time in speech.
- **Frame (labels):** *apa namanya*, *gitu*, *kayak*, *eh*, *anu*.
- **Register boundary:** spoken only.
- **Teach and test:** speaking tasks scored on fluency, not filler count. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `idioms` · B1 · phrasing
- **Situation:** everyday fixed expressions.
- **Frame (labels):** idioms by citation form only on cards; body-part idioms (*besar kepala*, *panjang tangan*) are a large family [I].
- **Register boundary:** each idiom badged.
- **Teach and test:** meaning-choice from clips. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling a story or film plot.
- **Frame (labels):** time clauses, *pertama*, *terus*, *akhirnya*.
- **Register boundary:** spoken and written variants.
- **Teach and test:** picture-sequence retell. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and asking for opinions.
- **Frame (labels):** *menurut saya*, *rasanya*, *kayaknya*, *setuju*.
- **Register boundary:** *menurut saya* neutral; *kayaknya* casual.
- **Teach and test:** opinion with one reason. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining reasons and results.
- **Frame (labels):** *karena*, *soalnya*, *jadi*, *makanya*, *akibatnya*.
- **Register boundary:** *soalnya*, *makanya* spoken.
- **Teach and test:** reason-result chains. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shops, offices, a *kos*, online stores.
- **Frame (labels):** *maaf*; *ada* + the problem noun; *ter-* for what happened (prerequisite since the resolver pass, reviewer B9), with the accidental *ke-* accepted; *tolong*.
- **Register boundary:** indirectness; open anger loses face [I].
- **Teach and test:** complaint role play; mastery = problem, cause and requested fix all stated, with an address term and no bare imperative, in 4 of 5 role plays.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans and wishes.
- **Frame (labels):** *semoga*, *mudah-mudahan*, *berharap*, *pengin*, *rencana*.
- **Register boundary:** *pengin* spoken (AI-reviewer and corpus check, §5 item 9).
- **Teach and test:** short plan description. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments and replies.
- **Frame (labels):** *setuju*, *maksudnya*, *kak* as online address.
- **Register boundary:** *kak* is the default polite online address [I].
- **Teach and test:** reply to a comment thread. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a clear, short text.
- **Frame (labels):** *intinya*, *jadi*, *katanya*.
- **Register boundary:** neutral.
- **Teach and test:** summary scored on key facts. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame (labels):** *maksudnya*, *jadi*, *ya*, *gimana*, *sekali lagi*.
- **Register boundary:** neutral.
- **Teach and test:** repeat-back tasks. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame (labels):** *katanya*; *bilang* after a third-person subject; address terms for both sides (labels replace the clause-like frame, reviewer A13).
- **Register boundary:** keeps each side's address term.
- **Teach and test:** three-party simulation; mastery = the main point relayed with each side's address term kept, in 4 of 5 simulations.

#### `formal-register` · B1 · register
- **Situation:** formal emails and letters.
- **Frame:** *Bapak*/*Ibu*/*Anda*, standard forms only, letter layout, *dengan hormat*.
- **Register boundary:** no colloquial forms or particles.
- **Teach and test:** write a formal email; graded for register. Mastery: the right register choice in 8 of 10 scene items.

#### `code-switching-with-english` · B1 · register
- **Situation:** urban youth, work, social media.
- **Frame:** recognising English insertions, their frequency and social meaning.
- **Register boundary:** never required of the learner; mixed clips tagged.
- **Teach and test:** listening; no production target. Mastery: the right register choice in 8 of 10 scene items.

#### `titles-and-acronyms-in-the-news` · B1 · register
- **Situation:** news reports.
- **Frame:** *Presiden*, *Menteri*, *Gubernur*, *Bapak*/*Ibu* before names, institution acronyms (EYD [V-doc: map]).
- **Register boundary:** recognition.
- **Teach and test:** headline reading. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item).
- **Recognition only** (`productive = false` in the app; list in §1).
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

### B2

#### `stacked-affixes` · B2 · grammar
- **Form:** combinations such as *ke-...-an* with a prefixed base, *di-per-...-kan*, negated abstract nouns.
- **Meaning and use:** dense written vocabulary; reading back to the root.
- **Typical errors:** stripping in the wrong order.
- **Teach and test:** stepwise root-recovery items. Mastery: 8 of 10.

#### `formal-copulas` · B2 · grammar
- **Form:** *adalah*, *ialah*, *merupakan*, *yaitu*/*yakni*.
- **Meaning and use:** definitions, formal writing and broadcast; *ialah* mainly before definitions [I].
- **Typical errors:** using them in speech; *adalah* before adjectives.
- **Teach and test:** formal-writing tasks; error spotting in spoken-style text. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `nominal-style` · B2 · grammar
- **Form:** *peN-an*, *per-an*, *ke-an* nominalisations with *melakukan*, *mengadakan*.
- **Meaning and use:** reports and news.
- **Typical errors:** over-nominalising in speech; unpacking failures in reading.
- **Teach and test:** rewrite between verbal and nominal style. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `formal-clause-linking` · B2 · grammar
- **Form:** *sedangkan*, *sementara*, *sekalipun*, *seolah-olah*, *seakan-akan*, *agar*, *supaya*, *padahal*; result *sehingga*, *oleh karena itu* (now in the map row, reviewer B7).
- **Meaning and use:** written cohesion and argument.
- **Typical errors:** *sehingga* used for purpose rather than result.
- **Teach and test:** connector choice in formal paragraphs. Mastery: 8 of 10 connectors right, with no purpose *sehingga*.

#### `written-focus-particles` · B2 · grammar
- **Form:** *-lah*, *-kah*, *-tah* joined; *pun* apart except in EYD V's list of fourteen joined conjunctions [V, read 9 Dec 2026; list under `juga-and-pun`].
- **Meaning and use:** emphasis and question focus in writing; *-lah* softens imperatives. Spoken *-lah* is in `discourse-particles`.
- **Typical errors:** spacing; over-use of *-lah*.
- **Teach and test:** proofreading and recognition. Mastery: 8 of 10 spacing decisions right in a proofreading task.

#### `choosing-the-voice` · B2 · grammar
- **Form:** active, *di-*, object focus, *ter-*, spoken *ke-*.
- **Meaning and use:** keeping the topic first across sentences.
- **Typical errors:** en learners default to active and break topic continuity.
- **Teach and test:** paragraph rewriting for topic continuity. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `large-numbers-and-figures` · B2 · grammar
- **Form:** *ribu*, *juta*, *miliar*, *triliun*, *persen*; dot for thousands, comma for decimals (EYD [V-doc: map]).
- **Meaning and use:** news figures read aloud.
- **Typical errors:** reading *5,5* as five thousand five hundred; English *billion* vs *miliar*.
- **Teach and test:** dictation of news figures. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `hedging-adverbs` · B2 · grammar
- **Form:** *barangkali*, *kemungkinan besar*, *rupanya*, *tampaknya*, *agaknya*, *konon* (*seakan-akan* moved to `formal-clause-linking`, reviewer A11).
- **Meaning and use:** hedges and hearsay in writing.
- **Typical errors:** register mismatch.
- **Teach and test:** certainty scale with formal items. Mastery: 8 of 10 placed on the scale.

#### `counterfactual-conditionals` · B2 · grammar
- **Form:** *seandainya*, *andaikan*, *kalau saja* + *sudah*/*tadi*; *pasti*, *tentu*, *mungkin* in the result; added today.
- **Meaning and use:** unreal and past-unreal conditions without verb change.
- **Typical errors:** es, pt, fr learners look for a mood; en learners miss that context and *sudah* carry the meaning.
- **Teach and test:** interpret real vs unreal readings from context; produce with the markers. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `tersebut-and-written-reference` · B2 · grammar
- **Form:** *tersebut*, *hal ini*, *hal itu*, *berikut*, anaphoric *-nya*; added today.
- **Meaning and use:** written reference chains in news and reports.
- **Typical errors:** using *tersebut* in speech; missing the antecedent in reading.
- **Teach and test:** resolve-the-reference items on news text. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `compounds-and-their-spelling` · B2 · grammar
- **Form:** compounds written apart; the fixed joined list; compounds joined when circumfixed; added today.
- **Meaning and use:** spelling and word formation in writing (EYD *gabungan kata* rules [I], to verify).
- **Typical errors:** joining open compounds; splitting circumfixed ones.
- **Teach and test:** proofreading items. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and press vocabulary, reporting verbs.
- **Size and band:** ~150 lemmas; band 3,000–6,000 (written sources weigh more here, §4).
- **Each entry carries:** formal register badge.
- **Teach and test:** news clip comprehension. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** institutions, *DPR*, *MPR*, parties, elections, regional autonomy.
- **Size and band:** ~150 lemmas.
- **Each entry carries:** acronym expansion; SARA flag where relevant.
- **Teach and test:** headline and article reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, jobs market, prices, finance, trade, *UMKM*.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** loan vs native coinage.
- **Teach and test:** business news. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, floods, earthquakes, volcanoes, energy, health research.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** domain tag.
- **Teach and test:** explainer clips (Kok Bisa? type). Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** film, *sinetron*, music, literature, reviews, *wayang*, *gamelan*.
- **Size and band:** ~100 lemmas.
- **Each entry carries:** culture note.
- **Teach and test:** review reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `word-building` · B2 · vocabulary
- **Scope:** forming and understanding unseen words from affixes.
- **Size and band:** productive affix-root combinations, not a list.
- **Each entry carries:** n/a (skill concept).
- **Teach and test:** coinage interpretation; mastery = 7 of 10 unseen forms.

#### `acronyms-and-blends` · B2 · vocabulary
- **Scope:** syllable blends and acronyms read as words (EYD *singkatan dan akronim* [V-doc: map]).
- **Size and band:** ~150 high-frequency items, counted as lemmas from B2.
- **Each entry carries:** expansion, spoken form, domain.
- **Teach and test:** expand-the-acronym items. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `borrowed-affixes` · B2 · vocabulary
- **Scope:** Sanskrit *-wan*/*-wati*, *-man*, *pra-*, *pasca-*; Arabic *-i*/*-iah*; Dutch or English *-isme*, *-isasi*, *-is*, *non-*; and *antar-*, a native bound form from *antara*, taught beside them, not as a loan (reviewer A6) [I, all origins].
- **Size and band:** ~15 affixes with ~5 high-frequency words each.
- **Each entry carries:** origin layer and register.
- **Teach and test:** meaning-from-affix items on unseen words. Mastery: meaning chosen for 7 of 10 unseen words.

#### `contrastive-emphasis` · B2 · pronunciation
- **Contrast:** moving prominence; particles and *pun* for contrast or correction.
- **Scoring:** not scored; feedback only.
- **Minimal-pair family:** same words, different focus (described).
- **Card shows:** prominence marking.

#### `broadcast-pronunciation` · B2 · pronunciation
- **Contrast:** careful news-reader speech: full diphthongs, clear finals, few reductions.
- **Scoring:** optional; never required.
- **Minimal-pair family:** casual vs broadcast forms.
- **Card shows:** both forms.

#### `argument-connectors` · B2 · phrasing
- **Situation:** argumentative speech and writing.
- **Frame (labels):** *selain itu*, *namun*, *meskipun demikian*, *oleh karena itu*, *kesimpulannya*.
- **Register boundary:** written-formal.
- **Teach and test:** structured paragraph. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and countering.
- **Frame (labels):** *memang ... tetapi*, *di sisi lain*, *sebaliknya*.
- **Register boundary:** neutral-formal.
- **Teach and test:** for-and-against writing. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** group discussion.
- **Frame (labels):** *silakan*, *bagaimana menurut*, *ada tambahan*.
- **Register boundary:** titles for elders even in discussion.
- **Teach and test:** moderated AI-group simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame (labels):** modal words, *agak*, *cenderung*, particles.
- **Register boundary:** spoken and written variants.
- **Teach and test:** rewrite a blunt claim. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `online-collaboration` · B2 · phrasing
- **Situation:** online group work.
- **Frame (labels):** *setuju dengan*, *menambahkan*, *maksud saya*.
- **Register boundary:** neutral; *kak* address.
- **Teach and test:** collaborative thread task. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without loss of face.
- **Frame (labels):** *mungkin*, *tapi*, *kalau menurut saya*, *maaf*.
- **Register boundary:** direct refusal avoided [I].
- **Teach and test:** disagreement role play scored on politeness. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying and self-correction.
- **Frame (labels):** *maksudnya*, *dengan kata lain*, *eh*, *maksud saya*.
- **Register boundary:** neutral.
- **Teach and test:** paraphrase tasks. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on complex arguments.
- **Frame (labels):** *menurut*, *bahwa*, *disebutkan*.
- **Register boundary:** formal.
- **Teach and test:** article summary scored on arguments. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays and talks.
- **Frame (labels):** *pertama*, *kedua*, *akhirnya*, *jadi*.
- **Register boundary:** formal.
- **Teach and test:** outline and essay. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** formal writing.
- **Frame (labels):** *mengambil keputusan*, *melakukan*, *mengadakan*, *memberikan*.
- **Register boundary:** formal.
- **Teach and test:** collocation cloze. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, minutes, work email.
- **Frame:** standard forms, formal copulas, nominal style.
- **Register boundary:** no particles or colloquial forms.
- **Teach and test:** write minutes; graded for register. Mastery: the right register choice in 8 of 10 scene items.

#### `jakarta-slang-and-prokem` · B2 · register
- **Situation:** films, TV, youth media.
- **Frame:** prokem and youth words (KBBI *cak* entries [V-doc: map]); Hokkien-origin number slang [I].
- **Register boundary:** dates fast; list refreshed every six months.
- **Teach and test:** recognition from clips; optional production in peer scenes. Mastery: the right register choice in 8 of 10 scene items.
- **Feed:** tap-card look-ups plus an in-clip check that the standard form is recovered; production only in casual Say-it tasks.

#### `taboo-topics-and-sara` · B2 · register
- **Situation:** conversation and online; added today.
- **Frame:** SARA (ethnicity, religion, race, inter-group relations), euphemisms, avoidance strategies.
- **Register boundary:** recognition and awareness only; content on these topics is on the never-auto list (brief §0 [V-doc]).
- **Teach and test:** scenario judgement items; reviewed by both AI reviewers. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item).
- **Recognition only** (`productive = false` in the app; list in §1).
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

### C1

#### `legal-and-official-formulas` · C1 · grammar
- **Form:** formulas of notices, contracts, regulations, court reports (*menimbang*, *mengingat*, *memutuskan* as section labels [I]).
- **Meaning and use:** reading official documents.
- **Typical errors:** reading formulaic markers as content.
- **Teach and test:** structure-mapping on a regulation excerpt (recognition). Mastery: 7 of 10 comprehension items correct (recognition only; no productive item).
- **Recognition only** (`productive = false` in the app; list in §1).
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `ellipsis-in-speech` · C1 · grammar
- **Form:** dropped subjects, objects and affixes.
- **Meaning and use:** fast conversation; context fills the gaps.
- **Typical errors:** losing track of reference.
- **Teach and test:** who-did-what items on fast clips. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `literary-forms-recognition` · C1 · grammar
- **Form:** *maka*, *adapun*, *hatta*; literary pronoun forms (*dikau*, *engkau* in verse). The everyday *ku-*/*kau-* verb forms moved to B1 (`pronoun-clitics-ku-mu`).
- **Meaning and use:** old and ceremonial texts, literature. **Recognition only.**
- **Typical errors:** reading *maka* as "so" in every case.
- **Teach and test:** comprehension items on literary excerpts. Mastery: the function of the marker identified in 7 of 10 excerpts.
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** university and specialist vocabulary.
- **Size and band:** ~500 lemmas; band 5,000–8,000.
- **Each entry carries:** domain tag; loan layer.
- **Teach and test:** academic text reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *peribahasa*, *pantun*.
- **Size and band:** ~100 proverbs by citation; pantun as form.
- **Each entry carries:** meaning, usage context.
- **Teach and test:** meaning and context matching. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms of different origin and register.
- **Size and band:** ~100 sets.
- **Each entry carries:** register and connotation.
- **Teach and test:** best-fit choice. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `loanword-layers` · C1 · vocabulary
- **Scope:** Sanskrit, Tamil, Arabic, Persian, Portuguese, Dutch, Chinese, Javanese, English layers (Tamil and Persian added, reviewer A11).
- **Size and band:** illustrative sets per layer.
- **Each entry carries:** origin tag (verify each etymology [I]).
- **Teach and test:** origin and register sorting; hi and pt learners benefit (map §5). Mastery: layer chosen for 7 of 10 words.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, impatience, warmth.
- **Scoring:** not scored.
- **Minimal-pair family:** none.
- **Card shows:** contour examples by label.

#### `regional-accent-recognition` · C1 · pronunciation
- **Contrast:** Javanese-influenced (*medok*), Sundanese, Batak/Medan, Makassar, Balinese, Ambonese, Papuan accents.
- **Scoring:** recognition only; accents never marked wrong.
- **Minimal-pair family:** n/a.
- **Card shows:** accent tag on clips.
- **Recognition only** (`productive = false` in the app; list in §1).
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** debate, persuasion, holding the floor.
- **Frame (labels):** formal connectors, rhetorical questions.
- **Register boundary:** formal-neutral.
- **Teach and test:** debate simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining customs to outsiders.
- **Frame (labels):** *gotong royong*, *mudik*, *musyawarah* as citation forms.
- **Register boundary:** neutral.
- **Teach and test:** explain-to-a-visitor task. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural colloquial use.
- **Frame (labels):** idioms, slang.
- **Register boundary:** register badges.
- **Teach and test:** natural-use judgement. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy, social media.
- **Frame (labels):** particles, intonation.
- **Register boundary:** spoken and online.
- **Teach and test:** literal vs ironic reading. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame (labels):** open questions, summaries.
- **Register boundary:** titles for seniors.
- **Teach and test:** moderated simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** stories with timing.
- **Frame (labels):** sequence words, *ceritanya*.
- **Register boundary:** spoken.
- **Teach and test:** told story scored on structure. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining several sources.
- **Frame (labels):** reporting verbs, *menurut*.
- **Register boundary:** formal.
- **Teach and test:** multi-source summary. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** stand-up, sketches, memes.
- **Frame (labels):** *plesetan*, puns.
- **Register boundary:** satire can be political; tag.
- **Teach and test:** explain-the-joke items. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame (labels):** connectors, reference words (`tersebut-and-written-reference`).
- **Register boundary:** formal.
- **Teach and test:** cohesion rating. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `register-switching` · C1 · register
- **Situation:** moving between formal, neutral and colloquial in one exchange.
- **Frame:** pair table, address terms, particles.
- **Register boundary:** the full range.
- **Teach and test:** multi-party scene. Mastery: the right register choice in 8 of 10 scene items.

#### `online-tone-and-register` · C1 · register
- **Situation:** online writing.
- **Frame:** tone markers, chat spelling, emoji.
- **Register boundary:** platform-dependent.
- **Teach and test:** adapt one message to three platforms. Mastery: the right register choice in 8 of 10 scene items.

#### `strong-language-awareness` · C1 · register
- **Situation:** films, comments.
- **Frame:** rude words and softened forms by citation, strength scale.
- **Register boundary:** never taught for use.
- **Teach and test:** strength-ranking recognition only. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item).
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literature and journalism.
- **Frame:** style markers.
- **Register boundary:** written.
- **Teach and test:** register identification. Mastery: the right register choice in 8 of 10 scene items.

#### `regional-languages-in-indonesian` · C1 · register
- **Situation:** Javanese, Sundanese, Betawi words in everyday Indonesian.
- **Frame:** recognised and placed by region. **Recognition only.**
- **Register boundary:** respectful; these are languages in their own right.
- **Teach and test:** region tagging of words in clips. Mastery: region tagged for 7 of 10 words.
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `malaysian-malay-recognition` · C1 · register
- **Situation:** Malaysian and Singapore clips.
- **Frame:** differing words, pronouns, final *a*.
- **Register boundary:** recognition only.
- **Teach and test:** comprehension of tagged `ms` clips. Mastery: 7 of 10 comprehension items correct (recognition only; no productive item).
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

### C2

#### `old-spellings-and-classical-texts` · C2 · grammar
- **Form:** pre-1972 spellings: *oe* = *u*, *dj* = *j*, *tj* = *c*, *j* = *y*, *nj* = *ny*, *sj* = *sy*, *ch* = *kh*; classical Malay excerpts.
- **Meaning and use:** names, older print, history. **Recognition only.**
- **Typical errors:** "correcting" names.
- **Teach and test:** match an old-spelling name or word to its modern spelling (multiple choice; no free transliteration). Mastery: 8 of 10 matched.
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `stylistic-choice` · C2 · grammar
- **Form:** voice, affix and order choices.
- **Meaning and use:** style and emphasis.
- **Typical errors:** monotone style.
- **Teach and test:** rewrite for effect. Mastery: 8 of 10 recognition items and 4 of 5 productive items correct.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation across near-synonyms and loan layers.
- **Size and band:** sets, not counts.
- **Each entry carries:** connotation tag.
- **Teach and test:** nuance judgement. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary, archaic, specialist words.
- **Size and band:** band 8,000–12,000+.
- **Each entry carries:** domain, register.
- **Teach and test:** literary reading. Mastery: 80% recall of the set and the word recognised in 8 of 10 clip taps.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** fine prosodic meaning.
- **Scoring:** not scored.
- **Minimal-pair family:** n/a.
- **Card shows:** contour notes.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** regional Indonesian at natural speed, including eastern varieties of Malay.
- **Scoring:** recognition only.
- **Minimal-pair family:** n/a.
- **Card shows:** region tags.
- **Feed:** a clip-triggered comprehension check counts as evidence; no Say-it task.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to pantun, films, songs, memes.
- **Frame (labels):** allusion by citation.
- **Register boundary:** varies.
- **Teach and test:** explain the allusion. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding towards agreement.
- **Frame (labels):** *musyawarah*, *mufakat*.
- **Register boundary:** formal.
- **Teach and test:** consensus simulation. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant, register, irony.
- **Frame (labels):** analysis vocabulary.
- **Register boundary:** formal.
- **Teach and test:** text analysis. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification.
- **Frame (labels):** hedges, intensifiers.
- **Register boundary:** all.
- **Teach and test:** precision rewrite. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `genre-conventions` · C2 · phrasing
- **Situation:** speeches to reviews.
- **Frame (labels):** genre openings and closings, including the formal address formulas of speeches (recognised).
- **Register boundary:** genre-specific.
- **Teach and test:** genre conversion. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads.
- **Frame (labels):** de-escalation moves.
- **Register boundary:** online.
- **Teach and test:** reply to a hostile comment. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** smooth restructuring.
- **Frame (labels):** repair markers.
- **Register boundary:** spoken.
- **Teach and test:** fluency under constraint. Mastery: the task completed in 4 of 5 attempts, scored on the frame used and the register fitting the listener.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what accents, Jakarta speech, English mixing signal.
- **Frame:** sociolinguistic awareness.
- **Register boundary:** analysis, not production.
- **Teach and test:** discuss variation in clips. Mastery: the right register choice in 8 of 10 scene items.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, ceremonies, diplomacy.
- **Frame:** formulas and protocol of address.
- **Register boundary:** formal.
- **Teach and test:** ceremonial speech analysis. Mastery: the right register choice in 8 of 10 scene items.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between Indonesian communities and with Malaysia.
- **Frame:** explaining norms, avoiding SARA pitfalls.
- **Register boundary:** sensitive; reviewed.
- **Teach and test:** mediation scenarios. Mastery: the right register choice in 8 of 10 scene items.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged; the vendor facts are [V-doc: `docs/languages/id.md` §0, §4], which read
them on 8 December 2026.

**Inventory.**
- **Vowels (6):** *a*, *i*, *u*, *o*, *é* (mid front) and schwa; the letter *e* writes both mid
  vowels, the optional *ê* marks schwa (EYD V [V-doc: map]). No phonemic length.
- **Diphthongs:** *ai*, *au*, *oi*, *ei* (EYD V [V-doc: map]); final *-ai*/*-au* are often
  monophthongs in speech (`diphthongs-ai-au-ei-oi`).
- **Consonants:** *p*, *b*, *t*, *d*, *k*, *g*, glottal stop (written final *k* in native words,
  and between some vowels), *c* and *j* (palatal affricates), *m*, *n*, *ny*, *ng*, *s*, *h*, *r*
  (tap or trill), *l*, *w*, *y*; loan sounds *f*, *v* (usually said *f*), *z*, *sy*, *kh*.
- **Prosody:** no tone; no lexical pitch accent; word stress light and its placement disputed
  (`even-stress`), so it is never scored. Phrase-final prominence and intonation carry questions,
  focus and attitude.

**Hard contrasts per native language** (concept ids in brackets).
- **en:** aspirated *p*/*t*/*k*
  (`unaspirated-stops-and-final-h`), released final *k* (`final-k-glottal-stop`), initial *ng*
  (`digraphs-ng-ny-kh-sy`), *r*, schwa vs *é* (`two-e-sounds`), stress-timed rhythm.
- **es:** schwa is new; final glottal stop is new; *r* transfers well.
- **zh:** dropping final consonants; *r* and *l*; carrying lexical tone onto syllables (none is
  needed; pitch is phrase-level only).
- **hi:** aspirated and retroflex stops must not carry over; schwa familiar (positive).
- **pt:** palatalised *t*/*d* before *i*, nasal vowels and reduced final *a* must not carry over
  (`full-final-a`).
- **fr:** uvular *r*; silent *h* habit; initial *ng*.

**Connected speech.** Fast-speech reductions and fused forms (`connected-speech-reductions`),
the spoken nasal prefix (`nasal-prefix-colloquial`), monophthongised diphthongs. All recognised,
none required.

**Intonation.** Statement-form yes/no questions rise (`question-intonation`); particles carry
pitch that changes their attitude (`particle-intonation`); focus and correction
(`contrastive-emphasis`); attitude (`expressive-intonation`, `prosody-for-precision`).

**Script–sound mapping.** Near one-to-one: *c* is an affricate (not *k* or *s*), *j* an
affricate, *y* a glide, *ng* and *ny* single nasals, final *k* a glottal stop. The one real
ambiguity is *e*. Numbers, acronyms and abbreviations need reading rules
(`large-numbers-and-figures`, `acronyms-and-blends`); old spellings (*oe*, *dj*, *tj*) survive
in names (`old-spellings-and-classical-texts`).

**What ASR and TTS can and cannot do.**
- **ASR:** ElevenLabs Scribe puts Indonesian in its best accuracy bucket; Deepgram Nova-3 has
  an `id` model and lists Indonesian in multilingual code-switching; Omnilingual `ind_Latn` has
  CER 1.8 in Meta's table [V-doc: brief §0]. Untested: how each transcribes colloquial forms
  (may normalise *nggak* to *tidak* or the reverse [I]); Jakarta-English mixing; acronyms.
- **Pronunciation assessment:** Azure's assessment list does not include `id-ID` [V-doc: brief
  §0], so scoring is Okiri's own. Transcript-only today; phoneme scoring on Omnilingual later.
- **TTS:** ElevenLabs (several models list Indonesian; 60+ library voices) and Azure (six `id-ID`
  voices) [V-doc: brief §0]. Risk: the *e* homographs (schwa vs *é*) may be read with the wrong
  vowel [I]; numbers with dot/comma and acronyms need pre-normalisation [I]. Every TTS item with
  an *e*-homograph or a figure needs an AI listening check before publishing *(judgement)*.

**What the pronunciation card must show.** The word with the *e* vowel marked (schwa or *é*);
the glottal stop on final *k*; *ng*/*ny* as one sound; the spoken variant with a register badge
where it differs (diphthong, reduction); a "no puff of air" hint for en, hi and zh speakers; a
phrase contour for question and particle items; never word-stress marks.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source (licence checked at the source today)

**FrequencyWords, Indonesian 2018 list** (Hermit Dave), `content/2018/id/id_50k.txt`,
https://github.com/hermitdave/FrequencyWords, downloaded 9 December 2026 [V].
- **Licence, quoted from the repository README (read 9 December 2026):** "MIT License for
  code." / "CC-by-sa-4.0 for content." The repository `LICENSE` file is the MIT licence text
  ("Copyright (c) 2016 Hermit Dave"), which covers the generator code. The word lists are
  therefore **CC BY-SA 4.0** [V].
- **Upstream:** the README states the 2018 lists were generated from OPUS OpenSubtitles 2018
  [V]. The URL the README gives (http://opus.nlpl.eu/OpenSubtitles2018.php) returned 404 to
  reviewer B today; the live page is https://opus.nlpl.eu/legacy/OpenSubtitles-v2018.php
  [V, read 9 Dec 2026 by the resolver]. That page asks users to "add a link to
  http://www.opensubtitles.org/ to your website and to your reports" and to cite P. Lison and
  J. Tiedemann, 2016 (the LREC 2016 OpenSubtitles paper [I]); both go into the credits plan (§4.6). OPUS itself gives no formal licence for the
  subtitle text [V-doc: `vocabulary-frequency-plan.md` §1.1]. Okiri uses word counts (facts),
  not the subtitle text, which is the same position the French plan takes for Lexique
  *(judgement; a lawyer question, §5)*.
- **What the file is [V computed, from `id_50k.txt`]:** 50,000 word forms with counts, 54,684,802
  tokens in total, no apostrophes, lower case, not lemmatised, clitics not split (*padaku*,
  *melakukannya* are separate forms), and chat or misspelt forms included (*yg*, *disini*).
  MD5 of the file as downloaded: `6e15e6cb530ff762f72a1b069fe18b7f`.
- **Coverage [V computed]:** the top 1,000 forms cover 77.1% of the tokens in the 50k list; 2,000
  cover 83.7%; 3,000, 87.2%; 5,000, 91.0%; 8,000, 94.0%; 12,000, 96.0%. These are forms, not
  lemmas, and the denominator is the 50k list, not the whole corpus.
- **Register skew [V computed]:** the list reflects translated film and TV subtitles, which are
  written in standard Indonesian:
  - rank 1 *aku*, rank 2 *kau*, rank 18 *anda*, rank 30 *adalah*: translationese pronouns and
    copulas are far above their weight in real conversation [I];
  - *tidak* is rank 4 (1,072,190); the spoken *nggak* is rank 1,197 (4,555), *gak* 848 (6,615),
    *enggak* 7,937 (386), together about 1.1% of *tidak*;
  - *sudah* is rank 28 while *udah* is rank 2,779; *saja* 32 vs *aja* 1,986; *gue* is 866.
  
  So the list is a good **standard-lemma** ranking and a poor guide to the colloquial layer. This
  is exactly the gap the map's policy (both layers from A1) depends on.
- **Why it is still the primary source:** it is the largest Indonesian list found today with a
  commercial-use licence stated at the source (wordfreq, also CC BY-SA 4.0, is smaller for
  Indonesian and has no "Large" list; reviewer B12, B14). Its colloquial blind spot is handled by the pair-merge rule (4.4): a colloquial form
  takes the rank of its standard partner, and the pool captions (4.2) re-rank as they grow.

### 4.2 Fallback and cross-checks

| Source | Licence checked today | Role |
|---|---|---|
| **wordfreq** `id` (Robyn Speer) | README read [V]: code Apache; data "may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license". Indonesian has 3 sources: Wikipedia, subtitles and Twitter [V]. The README says the data is "unlikely to be updated again" and asks that it not be converted to CSV [V] | **Fallback** and cross-check, queried through the library on the server; never exported to a CSV |
| **Okiri pool captions** | Okiri's own counts; storing transcripts needs the terms review in `backend-clip-pool.md` [V-doc: brief §2.1] | **Re-ranking source** for the colloquial layer as soon as it reaches ~3M tokens (brief target) |
| **Leipzig Corpora Collection** `ind_news_2022_10K` | Download page returned an anti-bot challenge; the tarball downloaded (build date 2023-02-14, 183,136 tokens [V computed from its meta file]) but contains **no licence file**. CC BY is reported elsewhere [I] | **Not cleared.** Would clear with the licence page read at the source or written confirmation from Leipzig |
| **UD Indonesian GSD and CSUI** | `LICENSE.txt` of both: "Creative Commons License Attribution-ShareAlike 4.0 International" [V] | Too small to rank; gold data to evaluate the lemmatiser |
| **BabelSpeech colloquial set, Common Voice, FLEURS** | See brief §2.1 (gated or speech-first) [V-doc] | Colloquial spot checks only, after provenance checks |

### 4.3 Lemmatiser and segmenter

| Tool | Licence (checked today) | Role |
|---|---|---|
| **nlp-id** 0.1.24.0 (kumparan) | PyPI licence field "MIT" and classifier "OSI Approved :: MIT License" [V] | **Candidate lemmatiser**; test on colloquial text before adoption |
| **PySastrawi** 1.2.1 | PyPI "MIT" [V] | Fallback root finder (known to over-stem [I]; never the lexicon) |
| **Stanza** 1.15.1 | Code Apache-2.0 (LICENSE file and PyPI [V]); Indonesian models trained on UD GSD/CSUI, which are CC BY-SA 4.0 [V] | Standard-text lemmatiser if the model-licence question (§5) is settled |
| **IndoCollex** | MIT (LICENSE file, "Copyright (c) 2021 Haryo Akbarianto Wibowo") [V] | Seed patterns for the colloquial normaliser |
| **MALINDO Morph** | Conflicting listings [V-doc: map, `ms.md`] | Not used until cleared |
| **Clitic splitter** | Okiri's own code | Splits *-nya*, *-ku*, *-mu*, *-lah*, *-kah*, *-tah*; *ku-*/*kau-* on verbs, **only under the lexical guard of rule 2 in 4.4** (reviewer A1) |

### 4.4 Normalisation rules *(judgement; matches map §3 and brief §2.3)*

1. Unicode NFC, lower case; *ê* = *e*.
2. Split clitics before counting (*padaku* counts as *pada* + *-ku*), **with a lexical guard**
   (resolver, reviewer A1). A clitic string is split only when (a) the whole form is not a KBBI
   headword and (b) the remaining stem is one. Many frequent roots end in the same letters and
   must never be split: *-lah* (*sekolah*, *masalah*, *jumlah*, *salah*, *telah*, *Allah*),
   *-tah* (*pemerintah*, *perintah*, *entah*), *-kah* (*langkah*, *nikah*), *-ku* (*buku*,
   *aku*, *suku*, *saku*), *-mu* (*ilmu*, *tamu*, *jamu*) [I]. Lexicalised *-nya* words count as
   their own lemmas: *sebenarnya*, *biasanya*, *akhirnya*, *rupanya*, *katanya*, *kayaknya*,
   *tampaknya*, *sepertinya*, *setidaknya*. **Check before adoption:** compare the top 2,000
   forms before and after splitting; any root whose rank falls sharply is added to the
   exception list.
3. Repair spacing variants of *di* and *ke* before places (*disini* counts as *di* + *sini*).
4. Map chat spellings to their standard form (*yg*, *dgn*, *bgt*, *gak*, *ga*).
5. **Pair merge:** the standard and neutral colloquial forms are one lemma (*tidak*/*nggak*/
   *enggak*/*gak*; *sudah*/*udah*; *saja*/*aja*); KBBI *cak* labels and IndoCollex seed the
   table; the lemma takes the higher rank of its members.
6. Nasal-prefix and *-in* forms count with their standard derived form.
7. Doubles: plural or intensive doubles count with the base; lexicalised doubles are own lemmas.
8. Derived words: transparent root + taught affix counts as known; own-meaning derivatives are
   own lemmas (map §3).
9. Exclude numbers, personal names, English insertions (tagged span list) and interjections
   (*oh*, *hei*, *yeah*); flag Malaysian-only forms.
10. Down-weight film-genre artefacts (*membunuh*, *mati*, *tuhan* rank in the top 200 [V
    computed], above their weight in learner life) by blending with pool captions when available.

### 4.5 Rank bands per level

Cumulative lemma targets from the map (planning numbers, not research findings):

| Level | Cumulative lemmas | Band after normalisation | Pinned hand lists added on top |
|---|---|---|---|
| A1 | ~1,000 | ranks 1–1,000 | numbers, classifiers, pronouns, address titles, days and months, *ya*, *kan*, *nih*, *tuh* (with `particle-ya-and-tags`; reviewer B15) |
| A2 | ~2,000 | 1,001–2,000 | the colloquial members of the top 500 pairs, religious formulas, holidays |
| B1 | ~3,000 | 2,001–3,000 | particles (*sih*, *dong*, *kok*, *deh*, *lho*) with `discourse-particles` |
| B2 | ~5,000 | 3,001–5,000 | acronyms and blends counted as lemmas from here |
| C1 | ~8,000+ | 5,001–8,000 | regional words, Malaysian look-alikes (recognition) |
| C2 | ~12,000+ | 8,001–12,000+ | literary and archaic words |

The 50k form list will yield fewer lemmas than forms once clitics are split and pairs merged;
whether it reaches 12,000 lemmas is to be computed after lemmatisation (§5). **wordfreq is not
a C2 fallback** (reviewer B14): it has no "Large" Indonesian list, its small lists cover only
words seen at least once per million [V-doc: reviewer B's read of the wordfreq README, 9 Dec
2026], and only 26,248 forms of `id_50k.txt` reach that threshold [V computed by reviewer B].
If the lemma yield is under ~12,000, the C2 band stays below 12k lemmas until the pool captions
are large enough or the Leipzig larger corpora clear their licence.

### 4.6 Share-alike consequence

The CC BY-SA 4.0 legal code (plain-text version at creativecommons.org, read 9 December 2026
[V]), Section 3(b): "In addition to the conditions in Section 3(a), if You Share Adapted Material
You produce, the following conditions also apply. 1. The Adapter's License You apply must be a
Creative Commons license with the same License Elements, this version or later, or a BY-SA
Compatible License."

Applied as in `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side ranks only** (Supabase `word_frequency`, clients receive "teach next" and band
  shares): nothing is shared, so share-alike is not triggered; attribution kept as good practice.
  Confidence as in `vocabulary-frequency-plan.md` §1.2 row A [V-doc]: **high** for copyright,
  **medium** for the database right if clients eventually receive ranks for thousands of lemmas
  through per-clip payloads ("insubstantial portions add up"; reviewer B13).
- **Why this departs from that plan's §1.3 item 6** (which advises against raw FrequencyWords
  and wordfreq): no lemmatised, commercially licensed Indonesian list exists, so the raw form
  list is lemmatised and cleaned in-house (4.3, 4.4) rather than used raw *(judgement)*.
- **A derived rank table bundled in the app:** release that file, and only that file, under CC
  BY-SA 4.0, credit Hermit Dave's FrequencyWords and OpenSubtitles via OPUS (with a link to
  http://www.opensubtitles.org/ and the Lison and Tiedemann 2016 citation that the OPUS page
  asks for, also in About → Credits), say it was modified
  (lemmatised, pair-merged, re-ranked), and publish the same file DRM-free at a public URL.
- **Okiri's glosses, lessons and code** stay in separate files keyed by lemma and are not
  Adapted Material.
- **wordfreq** (also CC BY-SA 4.0) follows the same rule; its author's no-CSV request is honoured
  by querying it on the server.
- **Stanza models** trained on CC BY-SA treebanks: whether lemmas produced by the model are
  Adapted Material is open (§5); the lemmas are facts [I].

---

## §5 Open questions and owner decisions

1. **Upstream subtitle rights.** FrequencyWords is CC BY-SA 4.0 at the source, but OPUS gives no
   formal licence for OpenSubtitles text. Same exposure as the French Lexique choice; one lawyer
   question covers both.
2. **Leipzig licence.** Not verified today (anti-bot page; no licence in the tarball). If cleared
   (CC BY), it becomes the written-register cross-check with no share-alike.
3. **Stanza model licence:** does a model trained on CC BY-SA treebanks pass share-alike to its
   output? Until settled, nlp-id (MIT) is the lemmatiser of record.
4. **Lemma yield:** compute how many lemmas the 50k form list gives after normalisation (with
   the clitic guard of 4.4 rule 2); if under ~12,000, the C2 band stays short until the pool
   captions or a cleared Leipzig corpus can fill it (wordfreq cannot; reviewer B14).
5. **Colloquial ranks** depend on pool captions reaching ~3M tokens; until then, colloquial forms
   inherit their partner's rank, which over-ranks Jakarta-only items. AI reviewers should check
   the top 500 pair table.
6. **New ids** (18 by the author, 1 by the resolver): 18 are Indonesian-only;
   `yang-clefts-and-fronting` is also in `ms.md`, so 178 of 221 ids are shared and 43 are
   Indonesian-only [V computed, 9 Dec 2026]; the two descriptions of the shared id must agree.
   If the Malay map's resolver adds the same concepts, it should reuse these ids (for example `negative-pronouns-and-scope`,
   `ordinals-fractions-and-approximates`, `tersebut-and-written-reference`). `verb-chains` is now
   A2 in `id` and stays at its own level in `ms`.
7. **Index files outside this task:** `docs/curriculum/README.md` (row for id: 202) and
   `docs/languages/id.md` (202 concepts) now lag the map (221). Not edited here (out of scope for
   this task); the resolver or the index owner should update them.
8. **Spellings to check in KBBI:** *telanjur*/*terlanjur*; EYD hyphen rule for *ke-* with
   figures; EYD *gabungan kata* rules; capitals and italics rules (all [I] in these notes). The
   joined *pun* list and the vowel diacritic (*ê* only) were read at EYD V by the resolver today
   [V].
9. **Native forms flagged in the map** (map §6 item 11: *pas*, *biar*, *mending*, *bilang*,
   *pengin*, chat spellings) remain [I]. No native speaker will check them; the two AI reviewers
   and corpus evidence (pool captions, KBBI labels) are the only checks available.
10. **Religious and SARA content** (`everyday-religious-formulas`, `holidays-and-calendar-vocab`,
    `taboo-topics-and-sara`): both AI reviewers should check balance across Indonesia's
    recognised faiths; items stay on the never-auto list.

11. **Clitic-splitter guard** (4.4 rule 2): the before/after comparison of the top 2,000 forms
    is still to run.
12. **UKBI and BIPA level contents** (map reference list): not read; placement still rests on
    TBBBI/SAD order recalled by the AI author and reviewer A [I].

---

## §6 Sources

Read today, 9 December 2026 [V]:
- FrequencyWords, https://github.com/hermitdave/FrequencyWords: `README.md`, `LICENSE`,
  `content/2018/id/id_50k.txt` (raw.githubusercontent.com). `id_full.txt` returned an empty
  body (rate limit) and was not used.
- wordfreq README, https://github.com/rspeer/wordfreq (raw `README.md`): Indonesian row,
  "License" section and the CSV question.
- UD_Indonesian-GSD and UD_Indonesian-CSUI, https://github.com/UniversalDependencies:
  `LICENSE.txt` and `README.md`.
- Leipzig Corpora Collection: https://wortschatz.uni-leipzig.de/en/download/Indonesian (anti-bot
  challenge); https://downloads.wortschatz-leipzig.de/corpora/ind_news_2022_10K.tar.gz
  (downloaded; meta file read; no licence file).
- PyPI JSON for nlp-id, PySastrawi and stanza (https://pypi.org/pypi/<name>/json); Stanza
  `LICENSE` (https://github.com/stanfordnlp/stanza); IndoCollex `LICENSE`
  (https://github.com/haryoa/indo-collex).
- CC BY-SA 4.0 legal code, https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt.
- Read by the resolver: KBBI VI entries https://kbbi.kemendikdasmen.go.id/entri/dong, …/sih,
  …/deh (labels *cak*, *cak*, Melayu Jakarta); EYD V pages
  https://ejaan.kemendikdasmen.go.id/eyd/penggunaan-huruf/huruf-vokal/ and
  …/eyd/penulisan-kata/partikel/; OPUS https://opus.nlpl.eu/legacy/OpenSubtitles-v2018.php.

[V computed] from `id_50k.txt` and the Leipzig meta file: ranks, counts, coverage, MD5 (§4.1).

[V-doc]: `docs/curriculum/id.md` (map, including its KBBI VI and EYD V look-ups of 8 December
2026); `docs/languages/id.md` (brief: vendors, sources, engine notes); `docs/curriculum/can-do.md`;
`docs/curriculum/notes/README.md`; `docs/vocabulary-frequency-plan.md` §1;
`docs/content-sources/by-language/asian.md` §6; `docs/curriculum/ms.md` (id comparison).

[I] reference grammars, as cited in the map and not re-read today: Alwi et al., *Tata Bahasa Baku
Bahasa Indonesia* (TBBBI); Sneddon, Adelaar, Djenar and Ewing, *Indonesian: A Comprehensive
Grammar* (SAD); Sneddon, *Colloquial Jakartan Indonesian* (CJI).
