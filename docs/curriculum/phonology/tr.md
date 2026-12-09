# Turkish (tr): pronunciation and phoneme notes

```gate
language: tr
variety: Standard Turkish (Türkiye Türkçesi), the educated speech of Istanbul as heard on national media; TDK spelling (as in the map header)
inventory_source: Zimmer, K. & Orgun, O. (1992), "Turkish", Journal of the International Phonetic Association 22, Illustrations of the IPA, reprinted in the Handbook of the IPA (1999), pp. 154–158 [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09] (page range from the Wikipedia reference list; the primary text itself [I, not opened: no readable copy reachable on 2026-12-09]); Göksel & Kerslake (2005) pp. 5–11 [I]; tables via Wikipedia "Turkish phonology", which cites both [V, secondary, read 2026-12-09]
pronunciation_concepts: 23
written_by: session 8 migration agent, 2026-12-09, from the interim notes/tr.md §3 (author and resolver, 9 Dec 2026), the map's pronunciation inventory notes and the 23 pronunciation blocks
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.3 on 9 December 2026 from the interim
`notes/tr.md` §3 and its pronunciation blocks, which both AI reviewers checked (`reviews/tr.md`:
A12 added the [β]/[w] allophone of *v* and compound stress; A13 and B12 fixed the *gidiyom*
ranks). The migration added a secondary source for the inventory tables (Wikipedia, read today,
citing Zimmer and Orgun and Göksel and Kerslake), the minimal-pair lines, and the common-error
lines of the 16 concepts whose interim block had none (each marked "written in the migration").
AI only; no native speaker or phonetician checked this file.

**Evidence tags.** [V] read today at the named URL; [V, secondary] read today in a secondary
source that cites the primary; [V computed] computed from a named file; [V-doc] another Okiri
document; [I] the writers' knowledge (Zimmer and Orgun, Göksel and Kerslake as they know them,
not opened).

## Inventory

**Vowels.** Eight vowels, a symmetric grid of front/back, rounded/unrounded and high/low
(`eight-vowels`); the same grid drives vowel harmony, so the pronunciation card and the harmony
card share one picture [I]. No phonemic diphthongs [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09].

| | Front unrounded | Front rounded | Back unrounded | Back rounded |
|---|---|---|---|---|
| Close (high) | /i/ *i* | /y/ *ü* | /ɯ/ *ı* | /u/ *u* |
| Open (low) | /e/ *e* | /œ/ *ö* | /a/ *a* | /o/ *o* |

Source: Wikipedia, "Turkish phonology", vowel table "Istanbul Turkish", citing Zimmer and Orgun
(1999) p. 155 and Göksel and Kerslake (2005) pp. 9–11,
https://en.wikipedia.org/wiki/Turkish_phonology [V, secondary, read 2026-12-09]. The same page
notes that /ɯ/ has been described as close back or close central, that /e, o, œ/ are phonetically
mid, and that most speakers lower /e/ before coda /m, n, l, r/ [V, secondary]. Not taught as
contrasts.

**Length.** No native vowel-length contrast; long vowels in Arabic and Persian loans (often
unmarked, some with a circumflex) and compensatory length from *ğ* after back vowels
(`circumflex-and-loan-vowel-length`, `soft-g`) [I]. **Geminate consonants** contrast with single
ones and are spelt double (`double-consonants`) [I].

**Consonants.**

| | Labial | Dental/alveolar | Postalveolar | Palatal | Velar | Glottal |
|---|---|---|---|---|---|---|
| Nasal | m | n | | | | |
| Plosive/affricate, voiceless | p | t | tʃ *ç* | (c) | k | |
| Plosive/affricate, voiced | b | d | dʒ *c* | (ɟ) | ɡ | |
| Fricative, voiceless | f | s | ʃ *ş* | | | h |
| Fricative, voiced | v | z | ʒ *j* | | | |
| Approximant | | (ɫ) l | | j *y* | (ɰ) *ğ* | |
| Tap | | ɾ *r* | | | | |

Source: Wikipedia, "Turkish phonology", table "Consonant phonemes of Standard Turkish", citing
Zimmer and Orgun (1999) pp. 154–155 [V, secondary, read 2026-12-09]. Bracketed sounds are
allophones or marginal. Main allophones, from the same page [V, secondary] and the interim notes
[I]:
- *k, g* are fronted to [c, ɟ] next to front vowels in native words; in loans and proper nouns the
  palatal and velar values contrast and may be marked by a circumflex on the vowel (*kâr*
  against *kar*), a use the page calls increasingly archaic [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09].
- *l* is clear next to front vowels and velarised [ɫ] next to back vowels [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]; in loans the
  clear *l* can occur with back vowels [I].
- *v* is labiodental [v], weakened to bilabial [β̞] between vowels when at least one is rounded and to
  [β] before or after a rounded vowel; some speakers use only a bilabial allophone [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]. The
  page lists no [w] and not the words *tavuk*, *dövmek*; [w] and those examples stay [I] (review A12).
  An allophone ASR and TTS must accept.
- *r* is a tap, frequently devoiced word-finally and before voiceless consonants (word-final
  [ɾ̞̊], which non-Turkish ears may take for [ʃ]) [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09].
- *ğ* has no consonant of its own in the standard: it lengthens a preceding back vowel and is a
  glide or silent between front vowels; Zimmer and Orgun transcribe it /ɣ/, the page calls it "a debatable phoneme" (/ɰ/ or /ɣ/) and says it lengthens a preceding vowel word-finally and before a consonant, and is zero between vowels [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]; it
  never starts a word (the page: it "appears only after a vowel") [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09].
- /t, d, n, s, z/ are dental [V, secondary]; aspiration is not contrastive [I].

**Tone and pitch accent.** No lexical tone. Whether Turkish word prominence is stress or pitch
accent is debated in the literature (Wikipedia, "Stress or pitch?" section [V, secondary]); for
teaching it is treated as stress.

## Sound and spelling

- **Nearly one letter, one sound.** The Latin alphabet of 1928, 29 letters, no *q, w, x*
  (`alphabet-and-spelling-aloud`) [I]. Reading aloud is therefore an A1 skill and the reading gate
  needs no separate script track *(judgement)*.
- **The reading traps** (`c-c-s-letters`): *c* is /dʒ/, *ç* /tʃ/, *ş* /ʃ/, *j* /ʒ/ (rare, mostly
  loans).
- **ı and i are separate letters with separate capitals**: *I/ı* and *İ/i* (`dotless-i`). Casing
  must use Turkish rules, not the default Unicode mapping [V: Unicode SpecialCasing.txt has `tr`
  conditional mappings for U+0049, U+0069 and U+0130, re-read 2026-12-09, map Sources].
- **ğ** (`soft-g`): lengthening or a glide, never a hard *g*.
- **The circumflex** (*â, î, û*) marks a long vowel or a fronted *k, g, l* in some loans
  (*kâr/kar*, *hâlâ/hala*); usage is inconsistent in print and online, so it is taught at A2 and a
  missing circumflex is accepted in informal answers (`circumflex-and-loan-vowel-length`) [I].
- **Unwritten:** stress, the fronted *k/g/l* of loans without a circumflex, and the [β]/[w]
  allophone of *v*.
- **Double letters** are pronounced long (`double-consonants`).
- **Words written apart:** the question particle *mi* and the conjunction *de/da* are written as
  separate words, which matters for stress and for ASR output [I] (`question-particle-mi`,
  `coordinating-conjunctions`, `orthography-and-norm-points`).
- **Reading aids and their fading** (old notes §1, row S3, as resolved) *(judgement)*: no reading
  aid is a concept, because the spelling is close to phonemic. The aids are UI: (1) suffix-boundary
  display in tap-to-learn (stem and endings coloured), shown on every word at A1, on new or long
  chains only at A2–B1, on tap only from B2; (2) a stress mark on the exceptions of
  `word-stress-and-exceptions` (place names, loans, unstressable endings), faded by B1.

## Prosody

- **Word stress:** mostly word-final, moving rightward as endings are added
  (`word-stress-and-exceptions`). Most words are accented on the last syllable [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]. Exceptions: place names with their own pattern (Sezer stress:
  antepenultimate when the antepenult is heavy and the penult light, Wikipedia "Turkish
  phonology", citing Sezer 1981 [V, secondary]), many loans, some adverbs, noun compounds (stress
  on the first member, `noun-compounds-si`; the page: compound nouns usually keep the accent on the first element [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]), and unstressable endings that put stress on the
  syllable before them (*-ma* negative, *mi*, the copula endings, *-ca*, *-la*, *-dır*: listed as pre-accenting by the page
  [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkish_phonology, read 2026-12-09]; *-ken*: the page says nothing on its stress, [I]; `stress-shifting-suffixes`) [I].
- **Rhythm:** full vowels in unstressed syllables (no English-style reduction) [I].
- **Sentence stress:** the focused word right before the verb carries the nuclear accent and the
  verb after it is deaccented (`focus-stress`) [I].
- **Intonation:** falling statements; yes/no questions with *mi* have their pitch peak on the
  syllable before *mi* and then fall; question-word questions fall; lists rise on non-final items
  (`question-intonation`, `intonation-patterns`); surprise, irony and politeness by melody
  (`expressive-intonation`) [I].

## Connected speech

`spoken-turkish-reductions` (A1, produced in casual speech) and `connected-speech-reductions`
(B1, recognition) [I]:
- *-iyor* reduced to *-iyo* before consonants and at the end (*-iyom*, *-iyosun*); *bir* to *bi*;
  *napıyosun*; contracted futures (*gelcem*, from A2 with `future-acak`);
- syllable-final *r* lost in frequent words; vowel loss in short endings; *n* → *m* before *b*;
  vowels merging around *ğ*; *h* weakened.

**Subtitles spell the full forms.** In FrequencyWords `tr_full` the full *gidiyorum* ranks 498
and *bilmiyorum* 96, while *gidiyom* ranks 247,516 raw (245,142 after the *İ* fold) and
*bilmiyom* about 272,000 [V computed; the *gidiyom* figures re-run by the resolver on 9 Dec 2026,
ties ordered as in the file]. The spoken forms must be modelled from speech (pool captions and
transcripts), never from the subtitle list (`frequency/tr.md`).

**Hard contrasts per native language** (feeding the contrast notes in the map; old notes §3) [I]:
- **en:** *ı*, *ö*, *ü*; reading *c* as /k/ or /s/; aspirating where Turkish does not care
  (accepted); final *r*; English-style vowel reduction in unstressed syllables; question rise
  instead of the *mi* contour.
- **es:** five-vowel system (no *ı, ö, ü*); the letters *c*, *ş*, *j*; Spanish *h* is silent and
  Spanish *j* is /x/, so learners may drop Turkish *h* or over-velarise it; tap *r* shared
  (positive); geminates simplified.
- **zh-Hans:** pinyin letter values interfere (*c* = /tsʰ/, *j* = /tɕ/, *ü* shared but *i* after
  sibilants differs); the voicing contrast *b/p, d/t, g/k* is aspiration in Mandarin;
  syllable-final consonants (Mandarin allows only *n, ng*) and clusters; final *r*.
- **hi:** *ö, ü* absent; *ı* close to a central vowel (partial); voicing contrast present
  (positive); geminates present (positive); retroflex habits on *t, d* to be avoided.
- **pt-BR:** palatalised *t, d* before *i* must not carry over; nasal vowels before *m, n* must
  not appear; *ı* absent; final *-e* and *-o* raising must not carry over.
- **fr:** *ö, ü* present (positive); uvular *r* to be replaced by a tap (accepted at first);
  phrase-final stress close to Turkish word-final stress (positive); nasal vowels to be avoided.

## Varieties

- **Taught:** Standard Turkish as spoken in Istanbul and on national media [I] (map header).
- **Accepted, never marked wrong:** regional pronunciation (Black Sea, Eastern and Southeastern,
  Aegean), Cypriot and Balkan Turkish and the Turkish of the diaspora; heard in feed clips from B2
  without penalty (`regional-pronunciation-recognition`), recognised in depth at C1–C2
  (`dialect-pronunciation`, `regional-accents`) [I]. These are full varieties of Turkish, never
  presented as deviations; Azerbaijani, Turkmen and the other Turkic languages are related
  languages, not dialects, and are out of scope (map header).
- **Final *r*** variants and the [β]/[w] allophone of *v* are accepted either way [I].
- Clips are tagged by region so that regional speech never counts as standard-variety evidence
  against the learner *(judgement)*.

## Concept notes

One entry per pronunciation concept of the map (23). Pronunciation concepts are excluded from
level-up (owner decision D8). Minimal pairs are labels or single words; the meanings are [I]
unless tagged.

### `eight-vowels`
- **Target:** *a e ı i o ö u ü* in a 2×2×2 grid (front/back, rounded/unrounded, high/low). Map row: a, e, ı, i, o, ö, u, ü: front and back, rounded and unrounded, the system vowel harmony is built on.
- **Common errors:** all six: *ı* merged with *i* or a schwa; *ö* and *ü* said as *o* and *u* (en, es, pt-BR, hi; fr and zh-Hans partly positive); en: vowel reduction in unstressed syllables, where Turkish keeps full vowels [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** *ı/i*, *u/ü*, *o/ö*, *ı/u* in one-syllable words (labels only in the card). *kır/kir* (map row `dotless-i`), *on/ön*, *kul/kül*, *bal/bel*: labels for the grid's front/back and rounded/unrounded contrasts [I].
- **Scoring:** transcript-only today (did the ASR hear the intended word); phoneme scoring later.
- **Sources:** Map row: ZO [I]; GK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `dotless-i`
- **Target:** *ı* (close back unrounded) versus *i*; capitals *I* and *İ*. Map row: ı is a close back unrounded vowel, separate from i; the capitals are I and İ; mixing them changes the word (kır and kir).
- **Common errors:** all six: *ı* heard as *i* or a schwa; en: as the vowel of "the"; es, pt-BR, fr: as *i*.
- **Minimal pairs:** *kır/kir* (map row), *kıl/kil*, *sınır/sinir*; the capitals *I/İ* in casing items [I].
- **Scoring:** discrimination and transcript match; casing of *I/İ* checked in typing items.
- **Sources:** Map row: ZO [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `front-rounded-vowels`
- **Target:** *ö, ü* versus *o, u* and each other. Map row: ö and ü kept apart from o and u and from each other.
- **Common errors:** en, es, pt-BR, hi, zh-Hans (zh has *ü* for one: partial positive); fr: positive.
- **Minimal pairs:** *on/ön*, *kul/kül*, *son/sön* [I].
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: ZO [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `soft-g`
- **Target:** *ğ* is not a consonant to articulate: it lengthens a preceding back vowel, is a glide between front vowels, and never begins a word. Map row: ğ is never a hard g: after a back vowel it lengthens the vowel (dağ), between front vowels it sounds like a light y (değil); no word starts with it.
- **Common errors:** all: saying a hard *g*; es: a Spanish fricative *g* (accepted at first, noted).
- **Minimal pairs:** No word pairs: items contrast *dağ* and *değil* (map row labels) and *soğuk* [I] with a hard-*g* reading of the same word [I].
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: ZO [I]; GK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `c-c-s-letters`
- **Target:** *c* /dʒ/, *ç* /tʃ/, *ş* /ʃ/, *j* /ʒ/ (rare). Map row: c is the j of jam, ç the ch of church, ş the sh of ship, j the s of measure (rare, mostly in loans): the main reading traps.
- **Common errors:** en, fr, es, pt-BR: *c* read as /k/ or /s/; zh-Hans (pinyin *c* = /tsʰ/): strong negative transfer.
- **Minimal pairs:** *cam/çam*, *su/şu* (the *su/şu* pair is attested as an ASCII twin in FrequencyWords `tr_full` [V computed, 9 Dec 2026, notes §4 as reviewed]) [I for meanings].
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: ZO [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `word-stress-and-exceptions`
- **Target:** default final stress moving with endings; exceptions: most place names (Sezer stress), many loans, some adverbs, noun compounds (stress on the first member, `noun-compounds-si`), before unstressable endings. Map row: Stress usually on the last syllable, moving as endings are added; exceptions are many place names (Ankara), loanwords, some adverbs, noun compounds (stress on the first member), and the syllable before -ma/-me and mi.
- **Common errors:** en, hi: stress on the root instead of the last syllable; es, pt-BR: penultimate habit; fr: positive (phrase-final stress); all: final stress put on place names and loans that have their own pattern [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Stress pairs by label: *gelme* with stress on the root (don't come) against *gelme* with final stress (coming), the pair `stress-shifting-suffixes` teaches; place names such as *Ankara* against regular final stress [I].
- **Scoring:** feedback only.
- **Sources:** Map row: ZO [I]; GK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `spoken-turkish-reductions`
- **Target:** *bi* for *bir*; *-iyo, -iyom, -iyosun*; *napıyosun*. The contracted future (*gelcem*) is introduced with `future-acak` at A2, not here. Recognised from the start; produced in casual tasks; never required, never in formal writing. Map row: bi for bir, -iyo, -iyom and -iyosun for -iyor, -iyorum and -iyorsun, napıyosun: heard from the start, produced in casual speech, never required in writing; the contracted future (gelcem) comes with future-acak at A2.
- **Common errors:** all: not recognising *-iyo*, *-iyom*, *bi* in clips, or treating them as errors; producing them in formal writing; zh-Hans, hi: inserting vowels into the reduced clusters [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Full and reduced pairs, not minimal pairs: *bir/bi*, *geliyorum/geliyom*, *ne yapıyorsun/napıyosun* (labels from the map row) [I].
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: STC [I]; frequency *(judgement)*; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `alphabet-and-spelling-aloud`
- **Target:** 29 letters, letter names (*a, be, ce, çe, …*), no *q, w, x* (said by their foreign names in email addresses). Map row: The 29 letters and their names, no q, w or x, and the symbols needed to spell an email address.
- **Common errors:** en, fr, es, pt-BR: English or native letter names in spelling (*c* named as in English); all: *ı* and *i* named alike; q, w, x missing when spelling email addresses [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Letter-name pairs: *ce/çe*, *se/şe*, *ı/i*, *ge/yumuşak ge* [I].
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: TDK [I]; CEFR; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `question-intonation`
- **Target:** yes/no question peak on the syllable before *mi*, then fall; question-word questions fall. Map row: The pitch peak sits on the syllable before mi, not on mi; question-word questions need no mi and fall.
- **Common errors:** en, es, fr, pt-BR, hi: a final rise on *mi* or on the last word instead of the peak on the syllable before *mi*; zh-Hans: pitch used as word tone [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Contour pairs by label, not words: the same word with and without *mi*; a yes/no question against a question-word question (which falls) [I].
- **Scoring:** feedback only.
- **Sources:** Map row: GK [I]; ZO [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `typing-turkish-letters`
- **Target:** typing *ç ğ ı İ ö ş ü*: iOS Turkish keyboard (separate *ı* key; long press elsewhere), Turkish Q and F layouts; the answer field carries a Turkish key row. graded answers need the letters; chat without them is accepted in informal tasks with a note (`informal-messages`). Map row: Typing ç, ğ, ı, İ, ö, ş and ü on the iOS Turkish keyboard (long press, and the separate ı key) and the Turkish Q and F layouts, keeping I and İ apart when capitalising, and when chat without Turkish letters is accepted.
- **Common errors:** auto-capitalisation on a non-Turkish keyboard turns *i* into *I* (should be *İ*); the grader folds case with Turkish rules (§3).
- **Minimal pairs:** ASCII twins that are real words: *su/şu*, *ise/işe*, *don/dön* [V computed, FrequencyWords `tr_full`, 9 Dec 2026, as reviewed]; casing *I/ı* and *İ/i*.
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: TDK [I]; `docs/languages/tr.md` §2.3 [V-doc]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `circumflex-and-loan-vowel-length`
- **Target:** *â, î, û* for long vowels or palatal *k, g, l* in some loans (*kâr/kar*, *hâlâ/hala*); unmarked long vowels in Arabic and Persian loans. Map row: The circumflex marks a long vowel or a palatal consonant in some loans (kâr and kar, hâlâ and hala); long vowels in Arabic and Persian loans heard, not marked in spelling.
- **Common errors:** all: reading *â* as a different vowel; ignoring the palatal *k, g, l* before it; en, fr: carrying the source pronunciation of Arabic and Persian loans; dropping the circumflex in typing (accepted) [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** *kâr/kar*, *hâlâ/hala* (map); *kâr* (profit) against *kar* (snow) is also the example of Wikipedia "Turkish phonology", citing Zimmer and Orgun [V, secondary, read 2026-12-09].
- **Scoring:** missing circumflex accepted in typing; length feedback only.
- **Sources:** Map row: ZO [I]; TDK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `stress-shifting-suffixes`
- **Target:** unstressable endings (*-ma* negative, *mi*, copula endings, *-ken*, *-ca*, *-la*, *-dır*) put stress before them. Map row: Endings that are never stressed and put the stress before them: negative -ma/-me, mi, the person endings of the copula, -ken, -ca in adverbs.
- **Common errors:** all: stressing the unstressable endings (*-ma* negative, *mi*, the copula endings, *-ken*, *-dır*) like any other ending; en, hi: root stress [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Negative *-ma* against verbal noun *-ma* by stress (the *gelme* pair) [I].
- **Scoring:** feedback only.
- **Sources:** Map row: GK [I]; ZO [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `focus-stress`
- **Target:** sentence stress on the preverbal focus; the verb after it is low. Map row: The focused word before the verb carries the sentence stress and the verb after it is said low.
- **Common errors:** en, es, fr, pt-BR: sentence stress on the last word or the verb; zh-Hans: no deaccenting of the verb after the focus [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not word pairs: the same words with different preverbal focus, shown by label in question-answer items [I].
- **Scoring:** Feedback only, not scored: transcript matching cannot see stress or pitch, so the ASR transcript shows only whether the intended words were heard (owner decision D8).
- **Sources:** Map row: GK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `double-consonants`
- **Target:** geminate versus single consonants, held for about twice as long [I]. Map row: A doubled letter is a held consonant (anne, elli, dikkat): said longer, never simplified, and spelt as heard.
- **Common errors:** en, fr, es, pt-BR, zh-Hans: simplify geminates; hi: positive (geminates exist).
- **Minimal pairs:** *eti/etti*; frequent words with double letters (*anne*, *elli*) against their single-consonant misreading [I].
- **Scoring:** transcript-only; length feedback later.
- **Sources:** Map row: ZO [I]; GK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `connected-speech-reductions`
- **Target:** syllable-final *r* dropped, merged vowels around *ğ*, *n* → *m* before *b*, short-ending vowels lost, *h* weakened. Map row: Dropped and merged sounds of fast speech (r dropped at the end of a syllable, ğ vowels merged, n becoming m before b, the vowel of a short ending lost), recognised and never required.
- **Common errors:** all: missing words in fast speech because syllable-final *r* drops (*bi* for *bir*, *-iyo* for *-iyor*), *n* becomes *m* before *b*, and short vowels go; never an error in production, but a listening gap [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Slow and fast pairs: *İstanbul* with [mb], *bir şey* against *bişey* [I].
- **Scoring:** recognition only; never required.
- **Sources:** Map row: ZO [I]; STC [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `intonation-patterns`
- **Target:** statements, *mi* questions, lists, surprise, politeness. Map row: Falling statements, the mi question, lists, and the melody of surprise and politeness.
- **Common errors:** en, es, fr, pt-BR: final rises on yes/no questions and flat lists; all: misreading polite or surprised tunes as neutral [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: contours, not segments; items use labelled audio [I].
- **Scoring:** Feedback only, not scored: transcript matching cannot see stress or pitch, so the ASR transcript shows only whether the intended words were heard (owner decision D8).
- **Sources:** Map row: GK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `loanword-pronunciation`
- **Target:** French and English loans pronounced and spelt the Turkish way; foreign names. Map row: French and English loans said and spelt the Turkish way (otobüs, şoför, kuaför), and foreign names.
- **Common errors:** fr, en: native pronunciation of the loan.
- **Minimal pairs:** Loan and source pairs by label: *otobüs*, *şoför*, *kuaför* against their French sources (map row) [I].
- **Scoring:** Transcript-only today (did the ASR hear the intended word); phoneme scoring later (owner decision D8).
- **Sources:** Map row: TDK [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `regional-pronunciation-recognition`
- **Target:** Black Sea, Eastern, Aegean features as heard on media. Map row: Regionally coloured speech on national media and in series (Black Sea, Eastern, Aegean), recognised and never marked wrong.
- **Common errors:** all: treating regional vowels and consonants as errors, or failing to map them to the standard word; the grader must never mark them wrong [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: recognition of varieties [I].
- **Scoring:** recognition only; never marked wrong.
- **Sources:** Map row: ZO [I]; [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `reading-aloud-fluency`
- **Target:** stress and rhythm across long words and phrases. Map row: Fluent rhythm and stress across long suffix chains when reading aloud.
- **Common errors:** all: breaking long words at morpheme boundaries, stress on the root, and pauses inside noun phrases; zh-Hans, hi: inserted vowels in clusters [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: phrase-level rhythm [I].
- **Scoring:** Feedback only, not scored: transcript matching cannot see stress or pitch, so the ASR transcript shows only whether the intended words were heard (owner decision D8).
- **Sources:** Map row: ZO [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `expressive-intonation`
- **Target:** irony, surprise, emphasis, attitude. Map row: Intonation for irony, surprise, emphasis and attitude.
- **Common errors:** all: missing irony and surprise carried by melody; en: reading flat delivery as neutral [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: contours, not segments [I].
- **Scoring:** Feedback only, not scored: transcript matching cannot see stress or pitch, so the ASR transcript shows only whether the intended words were heard (owner decision D8).
- **Sources:** Map row: CEFR; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `dialect-pronunciation`
- **Target:** Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan features. Map row: Recognising the main regional pronunciations: Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan Turkish.
- **Common errors:** all: not following Black Sea, Eastern, Cypriot or Balkan features in clips; never produced or graded [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: recognition of varieties [I].
- **Scoring:** recognition only.
- **Sources:** Map row: [I]; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `prosody-for-precision`
- **Target:** stress and melody for fine distinctions. Map row: Full control of stress and melody for fine distinctions of meaning.
- **Common errors:** all: focus and stress placed without control in long sentences, changing what is in focus [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: phrase-level prosody [I].
- **Scoring:** Feedback only, not scored: transcript matching cannot see stress or pitch, so the ASR transcript shows only whether the intended words were heard (owner decision D8).
- **Sources:** Map row: CEFR; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

### `regional-accents`
- **Target:** following regional speech at natural speed. Map row: Following regional speech at natural speed.
- **Common errors:** all: losing the thread at natural speed in regional speech; recognition only [I; written in the migration from the interim notes §3, not seen by the reviewers].
- **Minimal pairs:** Not applicable: recognition of varieties [I].
- **Scoring:** comprehension only.
- **Sources:** Map row: CEFR; interim notes block and §3 as reviewed [V-doc: `notes/tr.md` before the migration, `reviews/tr.md`].

## Speech technology notes

- **ASR:** the owner's Omnilingual-based route covers Turkish (`tur_Latn`, CER 2.1 per the
  results table cited in `docs/languages/tr.md` S6) [V-doc]. Risks for grading [I]: ASR output may
  normalise spoken forms to standard spelling or the reverse; it may drop the space before *mi* or
  *de*; casing of *I/İ* in transcripts must go through the Turkish casing layer before any
  comparison (`frequency/tr.md`, Build). Accuracy on reduced forms and regional speech: not
  measured.
- **Pronunciation assessment:** Azure's pronunciation-assessment locales do not include tr-TR
  [V Azure Speech language support, learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support, read 2026-12-09: 33 pronunciation-assessment locales listed, tr-TR not among them], so there is no commercial
  phoneme-scoring benchmark. Scoring today is transcript-only (did the ASR hear the intended
  word); the vowel contrasts *ı/i*, *ö/o*, *ü/u* and the letters *c/ç/ş* are the first candidates
  for phoneme scoring later *(judgement)*. Reliable today: *ı* against *i*, *ö/ü* against *o/u*,
  *c/ç/ş* against their English readings, *ğ* not said as *g*; with care: vowel length after *ğ*
  and in loans, final-*r* variants (accepted either way); feedback only: stress, the question
  contour, focus stress, regional variants, fast-speech reductions (map, "What can be scored
  automatically") *(judgement)*.
- **TTS:** MMS-TTS `tur` is CC BY-NC 4.0 [V-doc: `docs/languages/tr.md` S7] and cannot be used
  commercially. Commercial voices must be checked for (a) stress on place names and loans, (b) the
  *mi* question contour, (c) *ğ* lengthening, (d) reading of the circumflex, (e) geminates, (f)
  compound stress, (g) the [β]/[w] allophone of *v*. A 50-item TTS acceptance list built from the
  concept ids above is an owner item (`reviews/tr.md`, owner row O10) [I]. Not measured.
- **Numbers, abbreviations, loanwords** [I]: numbers in digits take endings after an apostrophe
  (*5'te*), and abbreviations harmonise with the spoken letter names (*TDK'ye*), so TTS must read
  the ending with the right harmony; content should spell out numbers in Say-it lines and avoid
  abbreviations in audio. Not measured.
- **What the pronunciation card must show:** the vowel grid (shared with harmony); the four
  reading-trap letters (*c ç ş ğ*) with audio; *ı* against *i* in both cases (*I/ı*, *İ/i*); stress
  marked only on exceptions (faded by B1); the *mi* question curve; geminates held; spoken
  reductions shown beside the full form, labelled "speech", never as an error.

## Sources

- Wikipedia, "Turkish phonology" (consonant and vowel tables, allophones of *k, g, l, v*, *ğ*,
  Sezer stress, the stress-or-pitch section), read 2026-12-09 at
  https://en.wikipedia.org/wiki/Turkish_phonology (raw wikitext) [V, secondary]. It cites Zimmer
  and Orgun (1999), Göksel and Kerslake (2005), Sezer (1981).
- Zimmer, K., & Orgun, O. (1992). Turkish. *Journal of the International Phonetic Association*
  22, Illustrations of the IPA; reprinted in the *Handbook of the International Phonetic
  Association* (1999) [I, not opened].
- Göksel, A., & Kerslake, C. (2005). *Turkish: A Comprehensive Grammar*. Routledge [I].
- Unicode SpecialCasing.txt, https://www.unicode.org/Public/UCD/latest/ucd/SpecialCasing.txt, re-read 2026-12-09 (map Sources) [V]: `tr` rows for U+0049 (to U+0131), U+0069 (to U+0130) and U+0130 (to U+0069).
- Azure Speech language support, https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support, read 2026-12-09 [V].
- FrequencyWords 2018 `tr_full.txt`, counted 9 December 2026 (`frequency/tr.md`) [V computed].
- Okiri: `docs/curriculum/tr.md` (pronunciation inventory notes, contrast notes);
  `docs/languages/tr.md` (S6, S7, §2.3) [V-doc].
