# Jamaican Patwa (jam): pronunciation and phoneme notes

```gate
language: jam
variety: everyday urban (central) mesolect of Kingston-area speech; western and deeper realisations and English-leaning ones accepted (map decision 1)
inventory_source: APiCS Online, Jamaican (language 8), Farquharson 2013, segment features 118-291 and phonology features 118-130, read in the CLDF export (values.csv, codes.csv, parameters.csv) on 2026-12-09 [V]; JLU letters from Wikipedia "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]
pronunciation_concepts: 18
written_by: Claude (AI), session 8 (languages B), 9 Dec 2026; migrated from notes/jam.md §3 and the pronunciation blocks to docs/languages/STANDARD.md §2.3
```

**Status:** file 3 of 5 of the jam curriculum (`docs/languages/STANDARD.md` §2.3). Built in the
migration of 9 December 2026 from the interim teaching notes' §3 ("Pronunciation, tone and phoneme
notes") and the 18 pronunciation concept blocks, which two independent AI reviewers saw
(`docs/curriculum/reviews/jam.md`). New in the migration (not seen by the reviewers): the IPA
tables, which were rebuilt from the APiCS segment features read today, and the Speech technology
note on Eleven v4 (both listed under "Post-review changes" in the review file). AI only: no
Jamaican speaker or phonetician has checked any of this.

Evidence tags as in `docs/curriculum/notes/jam.md`: [V] read at a named source on the date given;
[V computed]; [V-doc] another Okiri document; [I] the author's knowledge, unverified;
*(judgement)*. No Patwa sentences: words appear as single citation forms or labels.

---

## Inventory

**Source for both tables:** APiCS Online, Jamaican (language 8), Farquharson 2013, segment
features (APiCS parameters 131–291) and phonology features 118–130, CLDF export read
2026-12-09 [V] (https://apics-online.info/contributions/8; data https://github.com/cldf-datasets/apics). The JLU column is the Cassidy/JLU spelling (Wikipedia "Cassidy/JLU orthography",
read 8 Dec 2026 [V 8 Dec, secondary]); the pairing of each JLU letter with an APiCS segment is
the author's reading [I].

**Vowels.** APiCS codes four vowel heights (F121) and no schwa (F123 "[ə] does not exist") [V].
Long counterparts are coded for three vowels (iː, aː, uː), so length is treated as contrastive for those three (an inference from the segment coding; APiCS has no separate length feature) [I]; nasal vowels are "present in a prominent way" (F122) [V].

| | Front | Central | Back |
|---|---|---|---|
| High (short) | ɪ (JLU *i*) | | ʊ (JLU *u*) |
| High (long) | iː (JLU *ii*) | | uː (JLU *uu*) |
| Higher mid | | | o (JLU *o*) |
| Lower mid | ɛ (JLU *e*) | | |
| Low (short) | | a (JLU *a*) | |
| Low (long) | | aː (JLU *aa*) | |
| Nasalised | ĩ, ɛ̃ | ã | ũ, ɔ̃ |

APiCS segments coded "exists (as a major allophone)": ɪ, ɛ, a, o, ʊ, iː, aː, uː, ĩ, ɛ̃, ã, ũ, ɔ̃ [V].
JLU also writes four gliding vowels, *ie*, *uo*, *ai*, *ou* (the cake-, boat-, bite- and
mouth-classes) [V 8 Dec, WO]; APiCS has diphthong features (parameters 295–307) but codes none of them for Jamaican, so their IPA values are not given
here [V APiCS Online Jamaican, parameters.csv and values.csv, github.com/cldf-datasets/apics, read 2026-12-09]. Nasal vowels are written *-hn* in JLU only (*ihn*, *dehn*, *wahn*, *kyaahn*).

**Consonants.**

| | Labial | Labiodental | Alveolar | Palato-alveolar | Palatal | Velar | Glottal |
|---|---|---|---|---|---|---|---|
| Plosive | p b | | t d | | | k g | ʔ |
| Affricate | | | | t͡ʃ d͡ʒ | | | |
| Fricative | | f v | s z | ʃ (ʒ in loans) | | | (h, minor allophone) |
| Nasal | m | | n | | (ɲ in loans) | ŋ | |
| Approximant | w | | ɹ, l | | j | | |

Source: APiCS segment features 131–221 for language 8 [V]: every symbol above coded "exists (as a
major allophone)" except ʒ ("exists only in loanwords", F196; F125 "[ʃ] and [ʒ] exist in a limited
way"), ɲ ("exists only in loanwords", F181; F128, from a Senegambian language, as in *nyam*) and
h ("exists only as a minor allophone", F205; F130) [V]. Neither θ nor ð exists (F127) [V]; [z] is a
major allophone (F126) [V]; both [f] and [v] are major allophones (F124) [V], with [v] "much rarer
in older varieties", where speakers used the voiced bilabial plosive (F190 comment) [V]. No
prenasalised consonants (F129) [V].

**Secondary articulations and glides.** A palatal glide after *k* and *g* before some *a* vowels
(JLU *ky*, *gy*: can't-, girl-, cart-class) [V 8 Dec, W]; a labial glide after *b* in the
boy-class (FW2 *bwoy* 95×, *bwai* 37×, bible.is removed [V computed]; phonetics [I]); *tr* and *dr*
affricated (JLU *chrii* "tree" in AP8 ex 8-140 [V]; *jr* [I]).

**Syllables.** Onsets at most moderately complex (F118); *s* + obstruent + sonorant clusters
lose the sonorant in several lects, especially conservative ones (F118 comment, straight-class)
[V]. Codas may be complex (F119) [V], and are simplified in fast speech [I].

**Tone.** No tone distinctions (F120, coded "tentatively") [V]. See Prosody.

**Hard contrasts per native language** (from the interim notes §3; details in the map's contrast
notes):
- **en:** vowel length and the glides; hearing *kyan*/*kyaahn*; not "correcting" *th*-stopping
  and *h*; no schwa reduction. Heritage learners usually hear all of this already *(judgement)*.
- **es:** short vowels transfer; long vowels, glides and nasal vowels are new; *th*-stopping is
  easy (positive transfer); *h* may be produced as Spanish *j* [I].
- **zh-Hans:** no tones to assign; final consonants and clusters; voicing contrasts *t/d*, *k/g* [I].
- **hi:** palatal *ky/gy* and stopped *t/d* are easy; dental vs retroflex transfer should not be
  scored [I]; vowel length transfers [I].
- **pt-BR:** nasal vowels transfer; *r* and *h* heard through Portuguese categories [I].
- **fr:** no schwa in Patwa; *h* present in some speech (French has none); nasal vowels transfer
  partly [I].

---

## Sound and spelling

- **Two spellings** (map decision 2). Everyday English-based spelling (the Miss Lou tradition;
  AP8 language description: ordinary writers use "an English etymological style" [V]) is the
  display default and is inconsistent: one sound, many spellings (*nuh/no*, *deh/de*,
  *cyaan/kyaan*). The **Cassidy/JLU** spelling is one symbol per sound: short vowels *i e a o u*,
  long *ii aa uu*, glides *ie uo ai ou*, nasal vowels *-hn*, digraphs *ch sh ng zh*, no diacritics
  [V 8 Dec, WO]. Both are accepted by the grader through one normalisation table (to build;
  `docs/languages/jam.md` §2) [V-doc].
- **What the learner needs:** read everyday spelling aloud with the JLU line as the sound key;
  recognise variant spellings as one word; never treat English spelling values as the sound.
- **Correspondences with English spelling** a reader meets: English *th* is *t*/*d* in Patwa (F127)
  [V]; *ky*/*gy* where English has *c*/*g* before some *a* vowels [V 8 Dec, W]; dropped or added *h*
  (F130) [V]; *chr*/*jr* in JLU for English *tr*/*dr* [V for *chr*, I for *jr*].
- **Reading-aid fading** *(judgement)*: JLU line on by default under every taught word at A1–A2,
  on tap at B1–B2, off by default at C1+ with a toggle always available; heritage learners may
  switch it off at any level (owner to confirm, notes open question 4).
- **Letter names:** English letter names in a Jamaican accent for spelling aloud [I].
- **Autocorrect:** English autocorrect "fixes" everyday spellings; the normalisation table absorbs
  it *(judgement)*.

---

## Prosody

- **No lexical tone** (APiCS F120, coded "tentatively") [V]. The comment: "Cassidy (1961: 29–32)
  treats the use of pitch and intonation to distinguish meaning in the English derived word kyahn
  which can mean 'can' or 'cannot' depending on the tone … most works have only one (and the same)
  example" [V]. Okiri teaches no tone and scores none.
- **The can/can't pair:** pitch (F120 comment) [V] together with vowel length (long *aa* in the JLU
  spelling of "can't", WO [V 8 Dec]); the exact pitch shape is [I] (Cassidy 1961 or Devonish would
  settle it; owner row in the review file). Nasality is not the cue: AP8 writes positive "can" as
  *kyahn* too (ex 8-119) [V].
- **Stress and rhythm:** unstressed syllables keep full vowels, with no schwa (F123) [V];
  stress-timed vs syllable-timed status not established [I]. Published pitch-accent analyses of
  Jamaican word prosody exist (Devonish's work is the best-known) and are contested [I].
- **Intonation:** a final rise with no other change is one of the two polar-question strategies
  APiCS codes, at an equal share with a sentence-initial *a* glossed Q (F103, ex 8-155 and 8-154)
  [V]; focus by the *a*-cleft and verb doubling carries its own prominence [I]; expressive pitch is
  central in comedy and quarrels (`expressive-intonation`, `labrish-and-tracing`) *(judgement)*.

---

## Connected speech

- **Fusion of pronouns and markers:** subject-only *ihn* and *dehn* for *im* and *dem* ("the spread
  of the nasal feature to the preceding vowel followed by the loss of the consonant", F17 comment)
  [V]; *a go* → *ago*, *guh*; *no* + *a* → *nah/naa* (NEG.PROG, AP8 ex 8-53) [V]; reduced *uda* for
  *wuda* and *ehn* for the anterior (ex 8-67) [V]; fused negative anterior *nehn* (ex 8-78) [V].
- **Cluster simplification** in codas at speed (just-, hand-, best-class) [I]; *s*-cluster sonorant
  loss in conservative lects (F118 comment) [V].
- **h loss** in central speech (F130 minor allophone; WO) [V].
- **Spelling of reductions:** everyday spelling writes some of this (*guh*, *nah*); JLU writes the
  citation forms (`connected-speech-jam`, `fast-speech-reductions`).
- In FineWeb-2 the fused subject forms are rare in writing (*ihn* 14, *dehn* 22, bible.is removed)
  [V computed], so they are learned by ear.

---

## Varieties

- **Taught:** the central/urban mesolect (map decision 1). **Accepted:** deep, western and
  English-like realisations, scored against a set rather than one target (map pronunciation
  notes; judgement call 13).
- **The continuum:** speakers move between deep Patwa and Jamaican English; the three ranges
  "cannot be systematically distinguished" [V 8 Dec, W]. Pronunciation markers along it: vowels,
  *th* vs *t/d*, presence of *h*, *v* vs *b* (F190 comment: [v] spreading where older speakers had
  the bilabial plosive) [V], *s*-clusters (F118 comment) [V].
- **West vs centre:** *h* kept in the west and dropped in central speech [V 8 Dec, WO]; APiCS codes
  geographic and urban/rural variation in phonology (F327, F330: both coded "limited", with no comment)
  [V]. Rhoticity varies along the continuum [I] (open).
- **Diaspora:** London, Toronto and New York Patwa and Patwa words in MLE (W) [V 8 Dec];
  recognition only (`diaspora-patwa-recognition`, `regional-accents`).

---

## Concept notes

### `vowel-system-jam`
- **Target:** short *i e a o u* against long *ii aa uu*, and the glides *ie uo ai ou*, with no schwa (APiCS F121, F123) [V]; length changes meaning.
- **Common errors:** en: reducing unstressed vowels to schwa; es, pt-BR, fr: ignoring length; all: monophthongs for the cake- and boat-class glides *(judgement)*.
- **Minimal pairs:** families by label: short/long *a/aa*, *i/ii*, *u/uu*; *ie* and *uo* glides against English monophthongs; no attested pair list read [I].
- **Scoring:** transcript-only today (word identity); with forced alignment on the JLU form, length and gross vowel identity (`docs/languages/jam.md` §4) [V-doc]; never scored against English vowels.
- **Sources:** APiCS language 8 F121, F123, segment features 252–291 [V, 9 Dec 2026]; Wikipedia "Cassidy/JLU orthography" [V 8 Dec]; interim notes block reviewed by A and B.

### `th-stopping`
- **Target:** English *th* corresponds to *t* and *d* (no interdental fricatives, APiCS F127) [V]; a produced English *th* is an English-leaning realisation, shown, never an error.
- **Common errors:** en, es: "correcting" *t*/*d* to *th* or treating it as "lazy English" (content rule, `docs/languages/jam.md` §6) [V-doc]; all: reading JLU *t*/*d* with English *th* *(judgement)*.
- **Minimal pairs:** the *t*/*d* family of thing-, that-class words, by label [I].
- **Scoring:** transcript cannot see it; alignment can detect *th* and only shows it.
- **Sources:** APiCS F127, segments 191–192 ("does not exist") [V, 9 Dec 2026]; map pronunciation notes [V-doc].

### `palatal-ky-gy`
- **Target:** *ky*, *gy* before some *a* vowels (can't-, girl-, cart-class) [V 8 Dec, W]; *w*-glide after *b* in the boy-class (spelling attested in FW2 [V computed], phonetics [I]); *tr*, *dr* as *chr*, *jr* (JLU *chrii*, AP8 ex 8-140 [V]; *jr* [I]); possible glide after *p* [I] (verify).
- **Common errors:** en, es, fr: dropping the *y*-glide (accepted in English-leaning speech) and not recognising *ky*/*gy* words by ear *(judgement)*; the glide is not the can/can't cue (both forms have it); all: reading JLU *ch*/*j* before *r* as unrelated words *(judgement)*.
- **Minimal pairs:** none: glide vs no glide and *chr* vs *tr* are accepted realisations, not contrasts; the *kyan*/*kyaahn* pair differs by length and pitch, not the glide, and belongs to `stress-and-rhythm-jam`.
- **Scoring:** transcript-only today; later alignment can detect glide and affrication; production accepted with or without them.
- **Sources:** Wikipedia "Jamaican Patois" [V 8 Dec]; APiCS ex 8-140 [V]; FineWeb-2 counts [V computed]; [I] as marked.

### `h-variation`
- **Target:** *h* is a minor allophone (APiCS F130, F205) [V]; dropped in central speech, kept in the west, sometimes added (WO) [V 8 Dec]. Recognition only.
- **Common errors:** en: "correcting" a missing *h* or hearing an added *h* as a different word; fr: hearing every *h* as silent *(judgement)*.
- **Minimal pairs:** none taught: the same word with and without *h* is one word.
- **Scoring:** never marked wrong in either direction.
- **Sources:** APiCS F130, F205 [V, 9 Dec 2026]; Wikipedia "Cassidy/JLU orthography" [V 8 Dec].

### `final-consonants-jam`
- **Target:** complex codas exist (APiCS F119) [V] and are simplified in fast speech (just-, hand-, best-class) [I]; the onset *s*-cluster pattern is in `continuum-pronunciation` (F118 comment) [V].
- **Common errors:** zh-Hans: dropping codas everywhere; en: hearing simplified codas as different words *(judgement)*.
- **Minimal pairs:** full vs simplified coda by label (*jus*, *han*) as accepted variants, not contrasts [I].
- **Scoring:** both full and simplified codas accepted.
- **Sources:** APiCS F118, F119 [V, 9 Dec 2026]; [I] as marked.

### `informal-spelling-conventions`
- **Target:** reading everyday English-based spelling aloud, and accepting its variants as one word (*nuh* 618, *no* 2,749, *cyaan* 53, *kyaan* 13 in FW2 without bible.is) [V computed]; spellings themselves [I].
- **Common errors:** all: looking for one correct spelling; en: English letter values; heritage learners: words known by ear not recognised in writing *(judgement)*.
- **Minimal pairs:** not applicable; "same word?" variant-equivalence pairs instead.
- **Scoring:** every common variant accepted via the normalisation table (to build) [V-doc `docs/languages/jam.md` §2].
- **Sources:** AP8 language description ("an English etymological style") [V]; FineWeb-2 counts [V computed].

### `jlu-spelling-layer`
- **Target:** one symbol per sound; long vowels doubled; nasal vowels *-hn*; digraphs *ch sh ng zh* [V 8 Dec, WO]; shown under every taught word as the sound key.
- **Common errors:** en: English values for double vowels and *-hn*; all: thinking JLU is required in writing *(judgement)*.
- **Minimal pairs:** JLU spellings that differ only in length (*a/aa*) or nasality (*wan/wahn*) [V for *wan/wahn*, AP8 F29 comment].
- **Scoring:** JLU input accepted, never required; recognition item: match JLU to audio.
- **Sources:** Wikipedia "Cassidy/JLU orthography" [V 8 Dec]; APiCS F29 comment [V, 9 Dec 2026].

### `alphabet-and-spelling-aloud`
- **Target:** English letter names in a Jamaican accent, for names, streets and number plates [I].
- **Common errors:** es, fr, pt-BR, hi: their own letter names; all: letter names heard as Patwa words *(judgement)*.
- **Minimal pairs:** not applicable.
- **Scoring:** transcript of the letters.
- **Sources:** author's knowledge [I]; map row (A1, shared id) [V-doc].

### `question-intonation`
- **Target:** a final rise with no other change marks a polar question (APiCS F103, ex 8-155) [V]; the other coded strategy, sentence-initial *a* (ex 8-154), belongs to `questions-jam`.
- **Common errors:** zh-Hans: a final particle instead of the rise; en, fr: inversion or "do" on top; all: missing that a sentence-initial *a* marks a question (F103, ex 8-154) [V]; whether the *a*-question also rises is not described, so a rise there is not marked wrong [I] *(judgement)*.
- **Minimal pairs:** statement vs question on the same words, by label (no invented sentence).
- **Scoring:** transcript cannot show it; a coarse final-rise check after alignment.
- **Sources:** APiCS F103, ex 8-154, 8-155 [V, 9 Dec 2026].

### `nasal-vowels-jam`
- **Target:** nasal vowels where a final *n* is lost: subject *ihn*, *dehn* (F17 comment) [V], the article *wahn* vs the numeral *wan* (F29 comment) [V], *kyaahn* [V 8 Dec, WO]; F122 "present in a prominent way" [V].
- **Common errors:** en, es, hi: not recognising *dehn* as the subject-only variant of *dem* (one pronoun, F17 comment) [V]; all: using nasality as the can/can't cue (AP8 writes positive "can" *kyahn* too, ex 8-119) [V]; reading *-hn* as a consonant *(judgement)*.
- **Minimal pairs:** *wan*/*wahn* (numeral vs article) [V, F29 comment]. *dem*/*dehn* is a variant pair, not a contrast: *dehn* is subject-only and *dem* occurs in every position (F17 comment) [V].
- **Scoring:** transcript-only today; later alignment on the JLU form.
- **Sources:** APiCS F17, F29, F122, nasal vowel segments 285–291 [V, 9 Dec 2026]; Wikipedia "Cassidy/JLU orthography" [V 8 Dec].

### `stress-and-rhythm-jam`
- **Target:** full vowels in unstressed syllables, no schwa (F123) [V]; pitch and length on the one well-known can/can't pair (F120 comment) [V]; rhythm type not established [I].
- **Common errors:** en: reducing unstressed vowels; zh-Hans: assigning lexical tones (none, F120) [V]; all: missing the length and pitch cue *(judgement)*.
- **Minimal pairs:** *kyan*/*kyaahn* by length and pitch (the only well-known pair, F120 comment) [V].
- **Scoring:** coarse rhythm only after alignment; no tone scored.
- **Sources:** APiCS F120 (comment citing Cassidy 1961), F123 [V, 9 Dec 2026]; pitch-accent literature [I].

### `connected-speech-jam`
- **Target:** fused and shortened markers and pronouns at normal speed: *ihn*, *dehn* (F17) [V], *ago*, *nah* (ex 8-53) [V], *uda*, *ehn* (ex 8-67) [V]; FW2 *ihn* 14, *dehn* 22 [V computed].
- **Common errors:** all: not recognising *ihn*/*dehn* as subject forms; hearing *ago* or *nah* as unknown words *(judgement)*.
- **Minimal pairs:** slow vs normal-speed renderings of the same marker sequence, by label.
- **Scoring:** the transcript shows the fused or full form; both accepted.
- **Sources:** APiCS F17, ex 8-53, 8-67 [V, 9 Dec 2026]; FineWeb-2 counts [V computed].

### `continuum-pronunciation`
- **Target:** deep, middle and English-like realisations of the same word (vowels, *th*, *h*, *v* vs *b*, *s*-clusters), hearing all three and producing the middle one; *v* for older *b* (F190 comment) [V]; sonorant loss in *s*-clusters (F118 comment) [V].
- **Common errors:** en: hearing deep realisations as errors; all: aiming at the English-like realisation as "correct" *(judgement)*.
- **Minimal pairs:** realisation families by label: *v*/*b*, *str*/*s.chr*/*s.ch* (F118 comment) [V], *th*/*t*.
- **Scoring:** against the set of realisations, showing which one the learner used (map pronunciation notes, judgement call 13).
- **Sources:** APiCS F118, F190 comments [V, 9 Dec 2026]; Wikipedia "Jamaican Patois" (continuum) [V 8 Dec].

### `fast-speech-reductions`
- **Target:** what drops at speed (vowels, codas, *h*) and what never drops (the markers themselves) [I]. Recognition only.
- **Common errors:** all: thinking markers drop at speed and missing them; reduced forms heard as new words *(judgement)*.
- **Minimal pairs:** not applicable; full vs reduced restoration items.
- **Scoring:** listening only; the only concept serving `cando.b2.phonology` (notes open question 13).
- **Sources:** author's knowledge [I]; APiCS F130 for *h* [V].

### `expressive-intonation`
- **Target:** pitch and stress for emphasis, irony and emotion in comedy, quarrels and storytelling [I].
- **Common errors:** en: English emphasis patterns; zh-Hans: hearing expressive pitch as tone; all: missing irony carried by pitch *(judgement)*.
- **Minimal pairs:** not applicable; "what attitude?" listening items.
- **Scoring:** coarse; mostly listening.
- **Sources:** author's knowledge [I]; APiCS F120 (no lexical tone) [V].

### `sung-and-chanted-patwa`
- **Target:** how deejaying and toasting rhythm reshape words [I]. Recognition only.
- **Common errors:** all: expecting sung words to keep their spoken shape; taking chanted delivery as a speech model *(judgement)*.
- **Minimal pairs:** not applicable.
- **Scoring:** listening only; song cards with at most two lyric lines (`social-song` practice) [V-doc].
- **Sources:** author's knowledge [I]; AP8 F317 (music predominantly in Jamaican) [V, 9 Dec 2026].

### `prosody-for-precision`
- **Target:** fine pitch and rhythm control for contrastive focus and stance [I].
- **Common errors:** all: flat prosody that loses focus; en: English stress patterns that shift focus *(judgement)*.
- **Minimal pairs:** not applicable.
- **Scoring:** not machine-scorable today; listening and self-assessment.
- **Sources:** author's knowledge [I].

### `regional-accents`
- **Target:** parish and diaspora accents at full speed. Recognition only.
- **Common errors:** all: stereotyping an accent or treating one as correct *(judgement)*.
- **Minimal pairs:** not applicable.
- **Scoring:** listening only (identify-the-region items).
- **Sources:** APiCS F327, F330 (geographic and urban/rural phonological variation coded) [V, 9 Dec 2026]; Wikipedia "Jamaican Patois" (diaspora) [V 8 Dec].

---

## Speech technology notes

- **Speech synthesis.** ElevenLabs' models page lists "Jamaican Creole (jam)" among the Eleven v4
  and v4 Turbo languages (https://elevenlabs.io/docs/overview/models, read 2026-12-09) [V]. This
  supersedes the readiness brief's "ElevenLabs lists no Patwa" (`docs/languages/jam.md` §4,
  written earlier) [V-doc]. Quality for Patwa is **not measured**. MMS has a `jam` TTS voice
  (CC-BY-NC: pre-commercial checks only) [V-doc `docs/languages/jam.md` §4].
- **Speech recognition.** Omnilingual ASR covers `jam_Latn` (Apache-2.0; the published CER is very
  likely on read-Bible speech) and MMS has a `jam` ASR adapter (CC-BY-NC) [V-doc
  `docs/languages/jam.md` §4]. No real-speech accuracy figure exists: not measured. ASR output is
  JLU-like (the MMS `jam` vocabulary has no *q* or *x* and counts long vowels as letter pairs)
  [V-doc map decision 2], so transcripts must pass a JLU → everyday converter before display.
- **What content should avoid** *(judgement)*: numbers and prices written as digits in TTS input
  (read them as words to fix the variety), English abbreviations (spell them out), and English
  loanwords with English spelling in JLU-trained ASR checks; give Patwa TTS lines in everyday
  spelling with a JLU check, since a JLU-trained model may read everyday spellings with English
  values [I].
- **What alignment can score:** vowel length, nasal vowels, the *kyan*/*kyaahn* pair, palatal
  glides, gross vowel identity; **what it cannot:** fine intonation, rhythm, regional colour.
  **Never scored as errors:** English *th*, presence or absence of *h*, English-leaning vowels
  (map pronunciation notes) [V-doc]. Pronunciation stays outside level-up (D8).
- **The pronunciation card shows:** everyday spelling (display), the JLU line (sound key), audio
  (TTS or a licensed recording; no native rating is assumed, and the voice source is shown in
  credits), the accepted realisation set (deep, middle, English-like) with the middle one marked as
  target, the realisation the learner produced, and for the *kyan*/*kyaahn* pair an explicit
  "listen for length and pitch" cue.
