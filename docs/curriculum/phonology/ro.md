# Romanian (ro): pronunciation and phoneme notes

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
Written to `docs/languages/STANDARD.md` §2.3 for the map `docs/curriculum/ro.md` (20 pronunciation
concepts). It deepens the map's §4 "Pronunciation inventory notes" and the pronunciation lines of
its §5 contrast notes; it does not change the map.

**How to read the tags.** [V] = read today, 9 December 2026, at the URL given in §Sources at the
end. [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026] = read today in the
Wikipedia article "Romanian phonology", which cites the primary reference named next to the tag;
the primary itself was not opened (the resolver re-read the article on 9 December 2026; the
reviews are in `docs/curriculum/reviews/ro.md`). [V-doc] = from another Okiri
document (named). [I] = the author's knowledge, unverified, to be checked. Minimal pairs are single
words or written units (including hyphenated clitic groups), never sentences.

```gate
language: ro
variety: Standard Romanian (limba română literară) as spoken in Romania and the Republic of Moldova, taught in its real spoken form; Moldovan pronunciation accepted (map header)
inventory_source: Chițoran, I. (2001), The Phonology of Romanian: A Constraint-based Approach, Mouton de Gruyter, pp. 7 and 10, with Sarlin, M. (2014), Romanian Grammar, 2nd ed., ch. "Sounds of Romanian and their spelling" [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; tables and citations read 9 December 2026 at https://en.wikipedia.org/wiki/Romanian_phonology; primaries not opened]; no JIPA "Illustrations of the IPA" article for Romanian was found [I: search incomplete, 9 December 2026, see Sources]
pronunciation_concepts: 20
```

**On the inventory source.** A search today for a Journal of the IPA "Illustrations of the IPA"
article on Romanian found none; Cambridge's free-content listing pages returned by the search name
other languages, and the unofficial full list (richardbeare.github.io) could not be read in full
(truncated fetch), so the absence is not confirmed [I: search incomplete, 9 December 2026]. So the inventory below rests on Chițoran (2001), the
standard modern phonology of Romanian in English, as tabulated and cited by the Wikipedia article
read today [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]. Before the pronunciation card ships, one reviewer pass should open
Chițoran (2001) pp. 7–11 and the GBLR phonology chapter (Academia Română, *Gramatica de bază a
limbii române*, 2010/2016) [I] and confirm the tables; DOOM3 (2021) is the norm for spelling and
for the stress of individual words where it marks it [I].

---

## Inventory

### Vowels

Seven monophthongs [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Chițoran 2001, p. 7; vowel chart from Sarlin 2014, p. 18].

| Height | Front | Central | Back |
|---|---|---|---|
| Close | /i/ ⟨i⟩ | /ɨ/ ⟨î, â⟩ | /u/ ⟨u⟩ |
| Mid | /e/ ⟨e⟩ | /ə/ ⟨ă⟩ | /o/ ⟨o⟩ |
| Open | | /a/ ⟨a⟩ | |

Notes:
- /ə/ is phonetically open-mid and somewhat retracted, [ɜ̠] [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Sarlin 2014].
- Unstressed vowels keep their quality; there is no English- or Portuguese-style reduction to
  schwa, and /ə/ itself occurs in stressed syllables [I] (map §4 [V-doc: `docs/curriculum/ro.md`]).
- Stress drives alternations in the stem: stressed /e̯a/, /o̯a/, /a/ against unstressed /e/, /o/,
  /ə/ [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, stress section]. Learners meet these as vowel changes
  inside one word's forms (single-word illustrations in §Concept notes are [I]).
- No phonemic vowel length and no nasal vowels [I].

### Glides, diphthongs and triphthongs

[V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, diphthong section, citing Chițoran 2001 for the analysis.]

- **Glides:** /j/ (written ⟨i⟩, ⟨e⟩ before a vowel) and /w/ (written ⟨u⟩, ⟨o⟩ before a vowel);
  the non-syllabic front and back mid vowels [e̯], [o̯] in ⟨ea⟩, ⟨oa⟩.
- **Rising diphthongs:** /e̯a/, /e̯o/, /e̯u/, /ja/, /je/, /jo/, /ju/, /o̯a/, /we/, /wa/, /wə/, /wɨ/.
- **Falling diphthongs:** /aj/, /aw/, /ej/, /ew/, /ij/, /iw/, /oj/, /ow/, /uj/, /uw/, /əj/,
  /əw/, /ɨj/, /ɨw/.
- **Triphthongs:** /e̯aj/, /e̯aw/, /e̯o̯a/, /jaj/, /jaw/, /jej/, /jew/, /joj/, /jow/, /o̯aj/,
  /waj/, /waw/, /wəj/, /jo̯a/; /juj/ and /o̯aw/ sporadically.
- **Analysis note:** the traditional school view counts all of these as diphthongs; Chițoran
  treats only /e̯a/ and /o̯a/ as true diphthongs, the rest as glide–vowel sequences. For teaching
  the distinction does not matter; Okiri teaches the sequences as heard [I].

### Consonants

[V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Chițoran 2001, p. 10, as tabulated on the page read today. The page's text says
"twenty consonant phonemes" while its table shows 22 symbols including the glides /j/, /w/: the 20
below are the non-glide consonants.]

| | Labial | Dental / alveolar | Postalveolar | Velar | Glottal |
|---|---|---|---|---|---|
| Nasal | /m/ | /n/ | | | |
| Plosive, voiceless | /p/ | /t/ | | /k/ ⟨c, ch, k⟩ | |
| Plosive, voiced | /b/ | /d/ | | /ɡ/ ⟨g, gh⟩ | |
| Affricate, voiceless | | /t͡s/ ⟨ț⟩ | /t͡ʃ/ ⟨c + e, i⟩ | | |
| Affricate, voiced | | | /d͡ʒ/ ⟨g + e, i⟩ | | |
| Fricative, voiceless | /f/ | /s/ | /ʃ/ ⟨ș⟩ | | /h/ |
| Fricative, voiced | /v/ | /z/ | /ʒ/ ⟨j⟩ | | |
| Lateral | | /l/ | | | |
| Trill | | /r/ | | | |

Main allophones:
- **Palatalised consonants** [Cʲ] before an underlying word-final /i/ that is not pronounced as a
  syllable (the `final-non-syllabic-i` concept); /s/, /t/, /d/ in that position surface as [ʃʲ],
  [t͡sʲ], [zʲ] [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Chițoran 2001, p. 11]. This is how plural and second-person endings
  are heard.
- **/n/ → [ŋ]** before /k/, /ɡ/, /h/ [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- **/h/ → [x]** word-finally and before consonants; **/h/ → [ç]** before [i] and [j] and for final
  underlying /hi/ [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- **/r/:** listed as an alveolar trill [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]; in running speech it is very often a single
  tap [ɾ], with a full trill in emphatic or initial position [I]. Uvular r is idiosyncratic, not
  standard [I].
- **/t/, /d/** (with /t͡s/, /s/, /z/) are apico-dental; **/n/, /l/, /r/** are alveolar rather than dental [V Romanian phonology (Wikipedia), en.wikipedia.org, read 2026-12-09; corrected from "/t/, /d/, /n/ are dental"; the page places them in a dental/alveolar column and marks only /t t͡s d s z/ as apico-dental, so "apico-" for /n l r/ is not stated: Q2 2026-12-09] (map §5 Hindi note [V-doc], which concerns /t/ and /d/ only).
- **/l/** is clear (not velarised) in all positions [I].
- Voiceless plosives are unaspirated [I].
- A non-syllabic labial marker /ʷ/ existed in Old Romanian and survives in some local speech; no
  longer common [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].

### Tone and pitch accent

None. Romanian has free lexical stress, not tone or pitch accent [I]; stress is covered in
§Prosody.

---

## Sound and spelling

Romanian spelling is close to phonemic; most learner errors come from a handful of rules [I].

**Letters and diacritics (`letters-and-diacritics`).**
- 31 letters: the 26 Latin letters plus ⟨ă, â, î, ș, ț⟩; ⟨k, q, w, x, y⟩ appear mainly in loans
  and names [I].
- ⟨ă⟩ = /ə/; ⟨î⟩ and ⟨â⟩ = /ɨ/ (one sound, two letters); ⟨ș⟩ = /ʃ/; ⟨ț⟩ = /t͡s/ [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- **î or â** (the 1993 Academy rule, kept in DOOM3): ⟨î⟩ at the start and end of a word and at the
  start of a compound element (e.g. *neînțeles*, *preaînalt*), ⟨â⟩ elsewhere inside a word [V Romanian phonology (Wikipedia), en.wikipedia.org, read 2026-12-09; î at word beginnings and ends, â elsewhere, î kept in prefixed forms such as *neînțeles*; *preaînalt* and the 1993 label not on the page], and
  the verb forms *sunt*, *suntem*, *sunteți* replace *sînt* [I] (map [V-doc]). The special
  treatment of *român* belonged to the 1964–1993 rule, not the current one (`older-spellings`) [I].
- **Comma below, not cedilla:** ⟨ș, ț⟩ are U+0219 and U+021B; the look-alikes ⟨ş, ţ⟩ (U+015F,
  U+0163, cedilla) are legacy encodings still common in older digital text [I]. Okiri produces the
  comma letters and accepts both from learners (map §6.5 [V-doc]).

**c and g (`c-and-g-spelling`).**

| Spelling | Sound | Before |
|---|---|---|
| c | /k/ | a, ă, â, î, o, u, consonants, word-finally |
| ce, ci | /t͡ʃ/ | e, i |
| che, chi | /k/ (palatalised [kʲ] [I]) | e, i |
| g | /ɡ/ | a, ă, â, î, o, u, consonants |
| ge, gi | /d͡ʒ/ | e, i |
| ghe, ghi | /ɡ/ ([ɡʲ] [I]) | e, i |

[V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; for the letter–sound values; the table layout is the author's, I.] The ⟨h⟩ in
*ch*, *gh* and the ⟨i⟩ in *ci*, *gi* before another vowel (*ciorbă*, *giulgiu*) are often silent
diacritics of the consonant, not sounds of their own [I].

**The letter i (`final-non-syllabic-i`).** ⟨i⟩ has three values [V Romanian phonology (Wikipedia), en.wikipedia.org, read 2026-12-09; /i/ and /j/ both spelled ⟨i⟩ in the tables, and the word-final palatalisation rule]:
1. syllabic /i/ (*vin*, *mic*);
2. the glide /j/ before or after a vowel (*iar*, *mai*);
3. word-final after a consonant, no syllable at all: only palatalisation of the consonant
   (*lupi* [lupʲ], *pomi* [pomʲ]) [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; for the rule; transcriptions I]. Two letters
   ⟨-ii⟩ give one syllabic [i] plus the palatal glide (*pomii*), three ⟨-iii⟩ appear in
   articulated plurals (DOOM3 *copiii*, syllabified *-pi-ii*) [V: dexonline, DOOM3 entry for
   *copil*].

**The letter e.** Word-initial ⟨e⟩ in the personal pronouns (*el*, *ea*, *ei*, *ele*, *eu*) and
in forms of *a fi* (*este*, *e*, *eram*, *ești*) is said with a /j/ glide: [jel] [V-att Wikipedia "Romanian phonology" example text transcription of *El*, en.wikipedia.org, read 2026-12-09], [jeste] [I].
Elsewhere, initial ⟨e⟩ is a plain vowel (*elev*, *ecran*) [I]. ⟨ea⟩ = /e̯a/; ⟨eo⟩,
⟨eu⟩ glide sequences [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].

**The letter x.** /ks/ mostly, /ɡz/ in some words beginning *ex-* + vowel (*examen*, *exact*) [I].

**Irregular or learned spellings** [I]: loans keep their source spelling (*week-end*, *site*,
*show*, *jazz*) and are said approximately as in the source language; *whisky* and *week-end* vary
between /wi/ and /uj/ in dictionaries [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]. Names and abbreviations: see §Speech
technology notes.

**What spelling does not show** [I]: word stress (never marked in ordinary text), the hiatus or
diphthong status of ⟨ie⟩, ⟨ia⟩ in some words, the initial glide of *el*, *este*, and whether
⟨e⟩, ⟨o⟩ before ⟨a⟩ are glides.

---

## Prosody

**Word stress (`word-stress`, `stress-and-meaning-pairs`).**
- Free and unmarked in writing; usually on the last syllable of the stem (root plus derivational
  suffixes, inflections excluded), with lexically marked penultimate stress in some words
  [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, stress section].
- Stress shifts inside paradigms (verb conjugation, noun declension), and stress triggers the
  vowel alternations listed in §Inventory [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- Secondary stress on alternate syllables from the first, not next to the primary [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- Homographs differing in stress exist and are occasionally marked with an acute in print; the
  Wikipedia page gives *súflă* (blows) against *suflắ* (blew) [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]. Others commonly cited
  (all [I]): *cópii* (copies) / *copíi* (children); *ácele* (the needles) / *acéle* (those);
  *módele* (fashions) / *modéle* (models); *véselă* (crockery) / *vesélă* (cheerful, f.).
- Most common stress patterns for learners: penultimate in words ending in a vowel, final in many
  words ending in a consonant, but with many exceptions; therefore every word is taught with its
  stress [I].

**Rhythm (`sentence-stress-and-rhythm`).** Romanian is syllable-timed, like most Romance languages [V Romanian phonology (Wikipedia), en.wikipedia.org, read 2026-12-09; corrected from "between stress-timed and syllable-timed"]; unstressed vowels are not reduced, so it sounds more even than English [I].
Clitics (*mi*, *îl*, *l-*, *s-*, *se*) are unstressed and lean on the verb [I].

**Intonation (`question-intonation`, `expressive-intonation`, `prosody-for-precision`).**
[V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, intonation section.]
- Declaratives and yes/no questions have the same word order; intonation alone marks the
  question.
- Neutral yes/no question: pitch rises up to the last stressed syllable; unstressed syllables
  after it often fall. In Transylvanian speech the peak often comes at the start of the question.
- Alternative ("or") questions: rise on the first option, fall on the second.
- Wh-questions: high pitch on the first word (the question word), then a gradual fall.
- Echo (repeat) questions and tag questions: rising.
- Unfinished utterances: a smaller rise than yes/no questions.
- Requests, commands and surprise use other patterns (not described on the page read; the map's
  `expressive-intonation` content needs a cited source before it is authored [I]).

This resolves the map's judgement call §6.6 in part: the map's description of
`question-intonation` ("peaking on the last stressed word") matches the secondary source read
today; a phonetician-level primary source is still to be opened.

---

## Connected speech

(`high-frequency-spoken-forms`, `connected-speech-elision`, `fast-speech-reductions`.)

- **Written elision with the hyphen.** Romanian writes many elisions: *într-o*, *dintr-un*,
  *n-am*, *s-a*, *l-am*, *mi-a*, *nu-i* [I] (map [V-doc]). The hyphen joins two words into one
  phonological word; the learner hears one unit [I].
- **Homophones created by the hyphen** [I]: *s-a* / *sa*, *i-a* / *ia*, *l-a* / *la*, *ne-a* /
  *nea*. Listening is ambiguous; spelling separates them. This matters for transcript scoring
  (§Speech technology notes).
- **Vowel sequences across word boundaries** are often merged in fast speech (a word-final vowel
  before an initial vowel), beyond the cases the spelling writes [I].
- **e for este** and the initial glide: *e* [je] is the everyday form of *este* [I].
- **Dropped -l of the definite article -ul** in casual speech (*omu'*, *băiatu'*), sometimes
  written with an apostrophe in informal text [I] (map [V-doc]).
- **Voicing assimilation** in clusters at word boundaries and inside words (e.g. /s/ → [z] before
  a voiced consonant in some prefixes: *desface* against *dezbate*, which the spelling marks) [I].
- **[ŋ]** for /n/ before velars (*bancă*, *lung*) [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- **Fast-speech reductions** heard in vlogs and talk shows [I]: shortened common words (*bine* with a weak final vowel, *acuma*/*acu'* for *acum*),
  merged clitic clusters (*mi l-a*, *ți-l*), devoiced or whispered final -i and -u after a
  consonant. These are described from knowledge only; examples in content must come from
  transcribed clips (social or feed sources) and be tagged [V-att].

---

## Varieties

**Taught:** Standard Romanian as described above; the standard reference accent is that of
national TV and radio, neither regional nor Bucharest slang [I] (map header [V-doc]).

**Accepted in grading** (`moldovan-standard-pronunciation` for educated Moldovan speech,
`regional-accents` for dialect features) [I unless tagged]:
- Educated Moldovan speech (B1, `moldovan-standard-pronunciation`): mainly closer unstressed
  vowels and Moldovan intonation [I], to be confirmed from tagged Moldovan TV clips ([V-att] when
  added). Moldovan Romanian is the same standard language; the 2023 law replacing "Moldovan"
  with "Romanian" [V-doc: map, citing RFE/RL, read 9 December 2026].
- Moldavian dialect features (C2, `regional-accents`, recognition only): unstressed final ⟨e⟩
  raised towards [i] and unstressed ⟨o⟩ towards [u]; ⟨ce⟩, ⟨ci⟩ as [ʃe], [ʃi] or a softened
  affricate, ⟨ge⟩, ⟨gi⟩ as [ʒe], [ʒi]; palatalised labials in some rural speakers (a labial before
  ⟨i⟩ heard with a palatal or velar-like onset). *îs* for *sunt* is morphology, taught in
  `regional-morphology-recognition` (C1, map). No dialectology source was read; a description of
  the Moldavian subdialect (*Tratat de dialectologie românească*) should be checked [I].
- Transylvanian features: slower tempo, the yes/no question peak at the start of the question
  [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; intonation section]; some open front vowels [I].
- Banat and Oltenia: Oltenian use of the simple past in speech (grammar, not pronunciation);
  Banat palatalisation of dentals (*frate* with a palatal [tʲ]-like stop) [I].
- Muntenian (Bucharest) speech is closest to the standard; urban casual reductions apply [I].

**Recognition only** (`regional-accents`, C2): the regional accents above at full speed;
Maramureș and Crișana features [I]. ElevenLabs library voices are labelled `ro-standard`,
`ro-transylvanian` and `ro-banat`; none is labelled Moldovan [V-doc: `docs/languages/ro.md` §4,
S9].

**Never marked wrong:** any of the accepted regional vowel or consonant qualities in a learner's
speech, as long as the word is recognisable (map §4 "feedback only" [V-doc]).

---

## Concept notes

### `central-vowels`

- **Target:** distinguish and produce /ə/ ⟨ă⟩ and /ɨ/ ⟨î, â⟩ from /a/, /e/, /i/ and /u/, in
  stressed and unstressed syllables; seven vowels, none reduced [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Chițoran 2001].
- **Common errors:** en: ⟨ă⟩ said as the full /a/ when stressed and every unstressed vowel reduced
  to schwa; /ɨ/ said as [ɪ] or [u]. es, pt-BR: /ə/ and /ɨ/ replaced by /a/ and /i/ (five or seven
  oral vowels without central ones); pt-BR also reduces final unstressed vowels. fr: ⟨ă⟩ close to
  the French schwa, but fr speakers drop it or avoid stressing it; /ɨ/ said as [y] or [ø]. zh-Hans:
  /ɨ/ close to the pinyin vowel in *zi*, *si* but used after any consonant; ⟨ă⟩ heard as pinyin
  *e* [ɤ]. hi: ⟨ă⟩ close to the Hindi short a [ə], a positive transfer; /ɨ/ is new. All [I].
- **Minimal pairs:** *rău* (bad) / *râu* (river) for /ə/–/ɨ/; *fată* (girl) / *fata* (the girl)
  and *casă* / *casa* for /ə/–/a/; *văd* (I see) / *vad* (ford) [I]. Common Voice or DOOM3 audio
  to confirm before use.
- **Scoring:** transcript matching catches these only where the pair are different words in the
  recogniser's vocabulary (*rău* / *râu*, *fată* / *fata*), and ASR language models may "correct"
  a mispronounced vowel to the expected word; so a match does not prove the vowel was right.
  Phoneme-level scoring (MMS or Omnilingual, D8) is needed for the vowel itself. Outside level-up
  (D8) [V-doc: `docs/curriculum-map.md` D8; map §4].
- **Sources:** Chițoran (2001) p. 7 and Sarlin (2014) p. 18 [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Wikipedia, Romanian
  phonology]; contrast notes from map §5 [V-doc]; pairs [I].

### `letters-and-diacritics`

- **Target:** read and type ⟨ă, â, î, ș, ț⟩ with their sounds; ⟨î⟩ at the start and end, ⟨â⟩
  inside a word; comma-below ⟨ș, ț⟩.
- **Common errors:** all: typing without diacritics (*sa*, *fata*, *tara*), which merges words;
  cedilla ⟨ş, ţ⟩ from old keyboards. en, zh-Hans, hi: ⟨ș⟩ read as /s/, ⟨ț⟩ as /t/. es, fr, pt-BR:
  ⟨ă⟩ and ⟨â⟩ read as /a/, ⟨î⟩ as /i/; pt-BR: ⟨â⟩ read as Portuguese closed [ɐ] (positive in part).
  fr: ⟨â⟩ read as French ⟨â⟩. All [I].
- **Minimal pairs:** *șa* (saddle) / *sa* (her); *țară* (country) / *tară* (tare) [I]; *fată* /
  *fata* / *fața* (girl / the girl / the face) [I].
- **Scoring:** spoken: transcript matching catches ⟨ș⟩–⟨s⟩ and ⟨ț⟩–⟨t⟩ only when the result is a
  different word; written: diacritics are fully checkable by string comparison, with cedilla
  letters normalised to comma letters before comparison [I].
- **Sources:** letter values [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology]; 1993 rule and DOOM3 [I, map
  V-doc]; Unicode code points [I].

### `c-and-g-spelling`

- **Target:** read ⟨ce, ci, ge, gi⟩ as /t͡ʃ/, /d͡ʒ/ and ⟨che, chi, ghe, ghi⟩ as /k/, /ɡ/; silent
  ⟨i⟩ in ⟨cia, cio, giu⟩.
- **Common errors:** es: ⟨ce, ci⟩ as /θe/ or /se/, ⟨ge, gi⟩ as /xe/; ⟨che⟩ as /t͡ʃe/ (Spanish
  *ch*). fr: ⟨ce⟩ as /se/, ⟨ge⟩ as /ʒe/, ⟨ch⟩ as /ʃ/. pt-BR: ⟨ce⟩ as /se/, ⟨ge⟩ as /ʒe/, ⟨ch⟩ as
  /ʃ/. en: ⟨ch⟩ as /t͡ʃ/, ⟨gh⟩ silent. zh-Hans: pinyin *c* [t͡sʰ] for ⟨c⟩, *ch* [ʈ͡ʂʰ]. hi: few
  spelling errors if taught via sound (Hindi has /t͡ʃ/, /d͡ʒ/), but English-influenced reading of
  ⟨ch⟩ applies. All [I].
- **Minimal pairs:** *gem* (jam) / *ghem* (ball of yarn); *cel* (the one, m.) / *chel* (bald) [I];
  near pair *ceai* (tea) / *chei* (keys) [I].
- **Scoring:** transcript matching catches the pairs above (different words) reliably; reading
  errors in unknown words are invisible to it. Good candidate for phoneme scoring [I].
- **Sources:** letter–sound values [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, consonant table]; pairs and
  error notes [I].

### `final-non-syllabic-i`

- **Target:** hear and produce word-final ⟨-i⟩ after a consonant as palatalisation only (no extra
  syllable), and use it to recognise plural and second-person forms; distinguish ⟨-i⟩, ⟨-ii⟩ and
  ⟨-iii⟩.
- **Common errors:** all native languages: a full extra [i] syllable (*lupi* said as two
  syllables), or no trace at all so plural and singular merge. es, pt-BR, fr, hi: the extra
  syllable is the usual error; en: dropping it. pt-BR: palatal [t͡ʃ] for ⟨ti⟩ carried over (*frați*
  is already [t͡sʲ], not [t͡ʃi]). All [I].
- **Minimal pairs:** *lup* / *lupi* (wolf / wolves); *pom* / *pomi* / *pomii* (tree / trees / the
  trees); *fi* / *fii* [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology]; *copii* / *copiii* (children / the
  children; DOOM3 syllabifies *-pi-ii*) [V: dexonline, *copil*]; *pleci* (you leave) / *plec* (I
  leave) [I].
- **Scoring:** hard. ASR often normalises singular and plural to the expected text, and the
  acoustic difference is a short palatal release; transcript matching cannot catch it reliably.
  Feedback only until phoneme scoring is tested (map §4 "with care") [V-doc; I].
- **Sources:** Chițoran (2001) p. 11 on palatalisation [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]; DOOM3 via dexonline
  [V]; error notes [I].

### `diphthongs-and-glides`

- **Target:** produce /e̯a/, /o̯a/, /ja/, /je/ as one syllable, and the /j/ onset of *el*, *ea*,
  *eu*, *este*, *e*.
- **Common errors:** es, pt-BR, fr: ⟨ea⟩ and ⟨oa⟩ split into two syllables [e.a], [o.a]; fr: ⟨oa⟩
  read as French ⟨oi⟩ /wa/. en: ⟨ea⟩ read as English /iː/. zh-Hans: ⟨ea⟩ close to pinyin *ia*,
  helpful; ⟨oa⟩ new. hi: two-syllable split. All: *el* and *este* without the initial glide
  (understood, but marks an accent). All [I].
- **Minimal pairs:** *sare* (salt) / *soare* (sun); *sta* (to stay) / *stea* (star); *car* (I
  carry) / *chiar* (even) [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, rhythm section]; *e* (is) / *ea*
  (she) [I].
- **Scoring:** transcript matching catches the listed pairs (different words); a split ⟨ea⟩ that
  ASR still maps to the right word is invisible [I].
- **Sources:** diphthong inventory and pairs [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, citing Chițoran
  2001]; glide in *el*, *este* [I].

### `word-stress`

- **Target:** learn and produce each word's stress; know that stress moves in some verb and noun
  forms.
- **Common errors:** fr: final stress everywhere. es, pt-BR: Spanish or Portuguese stress of a
  cognate carried over (often right, sometimes wrong); stress read from Spanish written accents.
  en: stress on the first syllable of long words; reduced unstressed vowels. zh-Hans: all syllables
  equal, or tone-like pitch per syllable. hi: stress on heavy syllables by Hindi rules. All [I].
- **Minimal pairs:** *súflă* / *suflắ* (blows / blew) [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]; verb pairs of the same type
  with present against simple past [I]; see `stress-and-meaning-pairs`.
- **Scoring:** transcript matching cannot see stress unless the wrong stress makes a different
  word; ASR usually maps misplaced stress to the right word. Stress scoring needs acoustic
  analysis; map §4 lists stress "on known words" as scorable by phoneme scoring, untested
  [V-doc; I].
- **Sources:** stress rules [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, stress section]; DOOM3 for
  per-word stress [I].

### `high-frequency-spoken-forms`

- **Target:** recognise and produce the everyday reduced forms: *e* for *este*, *nu-i*, *n-am*,
  *s-a*, *l-am*, *mi-a*, dropped -l in *-ul* (*îs* is regional, `regional-morphology-recognition`).
- **Common errors:** all: over-careful full forms (*nu este*, *nu am*) where speech uses the
  short ones (understood, sounds bookish); not hearing *e* as a word at all; es, pt-BR, fr:
  mapping *e* to "and". All [I].
- **Minimal pairs:** *e* / *ea* [I]; *s-a* / *sa* and *l-a* / *la* (homophones, spelling only) [I];
  *nu-i* / *nu* [I].
- **Scoring:** transcript matching accepts both full and reduced forms if the target set lists
  both (normalise hyphenated clitics against full forms before comparison); the reduction itself
  is not scored [I].
- **Sources:** map row and §1 spoken-forms policy [V-doc: `docs/curriculum/ro.md`]; forms [I];
  examples for content must be [V-att] from transcribed clips.

### `alphabet-and-spelling-aloud`

- **Target:** say letter names including ⟨ă, â, î, ș, ț⟩ and the symbols of an email address.
- **Common errors:** all: naming ⟨â⟩ and ⟨î⟩ identically and not being understood (they are
  distinguished as "â din a" and "î din i") [I]; en, es, fr, pt-BR: own letter names for ⟨j⟩,
  ⟨g⟩, ⟨h⟩, ⟨y⟩, ⟨w⟩. All [I].
- **Minimal pairs:** letter names *a* / *ă*; *i* / *î*; *s* / *ș*; *t* / *ț* [I]. Email symbols
  as single words: *a rond* (@, informal; spelling as in the notes, to verify), *punct* (dot), *liniuță* (hyphen) [I].
- **Scoring:** letter names in isolation are poorly recognised by general ASR (short words,
  no context); use multiple-choice or typed answers, not speech scoring [I].
- **Sources:** letter names and email vocabulary [I]; DOOM3 for the official names [I].

### `question-intonation`

- **Target:** turn a statement into a yes/no question by intonation alone: rise to the last
  stressed syllable, fall on any syllables after it; wh-questions start high and fall.
- **Common errors:** en: rising to the very end even after the last stressed syllable; fr:
  final rise on the last syllable. es, pt-BR: close patterns, positive transfer [I]. zh-Hans:
  final question particle missing, so no cue; pitch on every syllable. hi: question marker *kyā*
  habit; final rise. All [I].
- **Minimal pairs:** prosodic only: the same word string as a statement and as a question; no
  segmental pair. Labels only [I].
- **Scoring:** transcript matching cannot catch intonation at all; ASR punctuation (question
  mark) is not reliable evidence. Feedback only, never scored (map §4) [V-doc].
- **Sources:** intonation patterns [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology, intonation section]; errors
  [I].

### `vowel-hiatus-and-triphthongs`

- **Target:** say triphthongs (*-eai*, *-oai*, *-iau*) as one syllable and vowels in hiatus (*idee*,
  *ideea*, *aceeași*, *fiică*) as separate syllables.
- **Common errors:** all: merging the double ⟨ee⟩ of the articulated feminine (*ideea*) into one
  vowel, losing the article; fr, pt-BR: breaking triphthongs into two syllables; en: inserting a
  [j] or [w] glide in every hiatus. All [I].
- **Minimal pairs:** *idee* / *ideea* (an idea / the idea) [I]; *fi* / *fii* [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- **Scoring:** ASR usually outputs the expected form whether or not the article vowel is
  pronounced; transcript matching cannot catch the missing hiatus vowel reliably [I].
- **Sources:** triphthong list [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology]; examples from the map row
  [V-doc]; hiatus pairs [I].

### `connected-speech-elision`

- **Target:** hear hyphenated elisions (*într-o*, *dintr-un*, *s-a*, *mi-am*) as one word and
  produce them.
- **Common errors:** all: saying both full vowels (*în tr-o* as *în o*); es, pt-BR, fr: missing
  that *s-a* is two morphemes; zh-Hans, hi: pausing at the hyphen. All [I].
- **Minimal pairs:** *s-a* / *sa*; *i-a* / *ia*; *l-a* / *la* (homophones; the spelling, not the
  sound, differs) [I].
- **Scoring:** transcript matching must normalise hyphen variants (*s-a*, *sa*, *s a*) before
  comparison, otherwise a correct utterance fails; elision quality itself is not scored [I].
- **Sources:** map row [V-doc]; homophones and errors [I].

### `consonant-clusters`

- **Target:** say clusters such as *șt*, *sc*, *str*, *spl* and final clusters without inserted
  or prothetic vowels.
- **Common errors:** es, pt-BR: prothetic e- before s + consonant (*stea* as *estea*); hi:
  prothetic or epenthetic vowel (*is-* before *st*-); zh-Hans: vowels inserted between and after
  consonants; fr, en: few problems. All [I].
- **Minimal pairs:** *pic* / *plic*; *cec* / *cerc*; *zic* / *zinc* [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian
  phonology, rhythm section]; *sta* / *stea* [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].
- **Scoring:** an inserted vowel sometimes produces a non-word that ASR rejects or maps to
  another word; transcript matching catches some cases; map §4 lists inserted vowels as
  scorable with phoneme scoring [V-doc; I].
- **Sources:** pairs [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]; error notes [I].

### `moldovan-standard-pronunciation`

- **Target:** understand standard Romanian spoken with a Moldovan accent; never mark a learner
  wrong for it.
- **Common errors:** all: not recognising words with closer unstressed vowels. Learners from all
  six native languages are affected equally [I]. The dialect features (fricative ⟨ce, ci, ge, gi⟩,
  labial palatalisation) belong to `regional-accents`, and *îs* to the C1 grammar concept
  `regional-morphology-recognition`.
- **Minimal pairs:** recognition pairs only: standard and Moldovan broadcast realisations of the
  same word, from transcribed Moldovan clips only [V-att when added].
- **Scoring:** listening only; no production scoring. ASR accuracy on Moldovan speech is not
  measured [I]; the brief lists Moldovan broadcasters for test clips [V-doc: `docs/languages/ro.md`].
- **Sources:** variety features [I]; legal name [V-doc: map, RFE/RL]; map row [V-doc].

### `sentence-stress-and-rhythm`

- **Target:** put the main stress on new information and contrastive elements; keep clitics
  unstressed.
- **Common errors:** en: stressing pronouns and clitics; fr: phrase-final stress only; zh-Hans:
  equal stress on every syllable; es, pt-BR: close, positive transfer; hi: emphasis by particles
  rather than stress. All [I].
- **Minimal pairs:** prosodic only; no segmental pair [I].
- **Scoring:** transcript matching cannot catch it; feedback only [V-doc: map §4].
- **Sources:** rhythm and clitics [I]; secondary stress [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026].

### `stress-and-meaning-pairs`

- **Target:** read stress homographs from context and say both members.
- **Common errors:** all: reading the more frequent member in every context (*copii* always as
  children). TTS makes the same error (§Speech technology notes). All [I].
- **Minimal pairs:** *súflă* / *suflắ* [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]; *cópii* / *copíi*, *ácele* / *acéle*,
  *módele* / *modéle*, *véselă* / *vesélă* [I; check each in DOOM3 before use].
- **Scoring:** transcript matching cannot distinguish homographs (same spelling); a reading task
  must be checked acoustically or by a choice item [I].
- **Sources:** [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026; Romanian phonology]; other pairs [I].

### `fast-speech-reductions`

- **Target:** follow fast talk-show and vlog speech with dropped syllables, merged clitics and
  shortened words.
- **Common errors:** all: expecting the written form; missing clitic clusters. Not a production
  target [I].
- **Minimal pairs:** labels only: *acum* / *acu'*; *omul* / *omu'* [I].
- **Scoring:** listening comprehension only; not scored as pronunciation [I].
- **Sources:** reductions [I]; examples must be [V-att] from transcribed clips.

### `expressive-intonation`

- **Target:** recognise and use intonation for surprise, irony, impatience and warmth.
- **Common errors:** all native languages: transferring their own expressive contours; zh-Hans:
  expressive pitch conflicting with tone habits. All [I].
- **Minimal pairs:** prosodic only, none segmental [I].
- **Scoring:** feedback only, never scored (map §4) [V-doc].
- **Sources:** shared CEFR id (`can-do.md`) [V-doc]; patterns not documented on the page read
  today; a source is needed before authoring [I].

### `prosody-for-precision`

- **Target:** use stress and intonation to make fine distinctions (contrast, correction,
  hedging) at C2.
- **Common errors:** all: flat prosody under cognitive load; contrastive stress on the wrong word
  [I].
- **Minimal pairs:** prosodic only, none segmental [I].
- **Scoring:** feedback only (map §4) [V-doc].
- **Sources:** shared CEFR id [V-doc: `can-do.md`]; notes [I].

### `regional-accents`

- **Target:** follow the main regional accents (Moldova and the north-east, Transylvania, Banat,
  Oltenia, Maramureș) at speed.
- **Common errors:** all: taking regional vowel qualities, the Moldavian fricative ⟨ce, ci, ge,
  gi⟩ ([ʃ], [ʒ]), raised final ⟨e⟩ and ⟨o⟩, palatalised labials, or the Transylvanian early
  question peak for a different meaning [I].
- **Minimal pairs:** none; recognition from real clips with country and region tags [I].
- **Scoring:** listening only. ElevenLabs regional library voices (`ro-transylvanian`,
  `ro-banat`) exist for C1 listening; none for Moldova [V-doc: `docs/languages/ro.md` §4].
- **Sources:** Transylvanian question peak [V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]; other features [I].

### `older-spellings`

- **Target:** read ⟨î⟩ inside words and *sînt* (before 1993), cedilla ⟨ş, ţ⟩, and pre-1989
  Moldovan Cyrillic.
- **Common errors:** all: thinking *sînt* / *sunt* and *cînd* / *când* are different words; not
  recognising Cyrillic ⟨ы⟩ for /ɨ/ and ⟨ӂ⟩ for /d͡ʒ/ [I].
- **Minimal pairs:** spelling pairs, same sound: *sînt* / *sunt*, *cînd* / *când*, *ş* / *ș* [I].
- **Scoring:** reading only; string normalisation of old spellings to the current norm for any
  typed answer [I].
- **Sources:** 1993 rule [I, map V-doc]; Moldovan Cyrillic letters [I].

---

## Speech technology notes

What TTS and ASR are known or expected to get wrong for Romanian, and how content avoids it. No
error rate for any of these has been measured by Okiri: every item below is "not measured" unless
tagged otherwise.

**Known from the brief** [V-doc: `docs/languages/ro.md` §4, sources S1–S9]:
- ElevenLabs Scribe lists Romanian in its "Excellent (≤ 5% WER)" bucket; Omnilingual `ron_Latn`
  reports CER 1.7; Whisper v2 FLEURS WER 14.4. These are vendor or paper figures on read or
  broadcast speech, not on learner speech.
- Azure pronunciation assessment does not cover `ro-RO`; scoring must come from MMS or
  Omnilingual (D8).
- No ElevenLabs library voice is labelled Moldovan; Moldovan content needs a designed or recorded
  voice.

**Expected pitfalls (not measured, [I]):**
1. **Numbers.** Gender agreement in numerals (*unu* / *una*, *doi* / *două*, *doisprezece* /
   *douăsprezece*) and the *de* inserted from 20 upwards (*douăzeci de*) depend on the noun; TTS
   reading digits may choose the wrong gender or drop *de*. Content writes numbers in words in
   teaching items; ASR transcripts may return digits, so scoring normalises digits and words
   both ways.
2. **Abbreviations.** *dl*, *dna*, *dvs.*, *nr.*, *str.*, *lei* and *RON*, *MDL*, *etc.*, dates
   (*1 decembrie*), ordinal *al 2-lea*: TTS may spell them out letter by letter or read them as
   words. Teaching text spells them out; abbreviations appear only in reading items.
3. **Missing diacritics.** Text without diacritics (*fata* for *fată*, *fața*, *fata*) is read by
   TTS with the wrong vowel or stress, and ASR language models trained on web text may output
   undiacritised words. All TTS input is checked for diacritics; ASR output is compared after
   diacritic-insensitive matching only where the diacritic is not the skill being tested.
4. **Cedilla vs comma letters.** ⟨ş, ţ⟩ (U+015F, U+0163) and ⟨ș, ț⟩ (U+0219, U+021B) must be
   normalised before TTS and before any string comparison; some engines or fonts may treat them
   differently.
5. **Stress homographs.** TTS chooses one reading of *copii*, *acele*, *modele*; content using
   these words is checked by ear or given stress hints (where the engine supports them), and the
   minority reading is avoided in TTS-only audio.
6. **Final non-syllabic -i and ⟨-ii⟩, ⟨-iii⟩.** TTS may over-articulate or drop the palatal
   release; reference audio for `final-non-syllabic-i` should come from recorded human speech
   (Common Voice `ro`, CC0 [V-doc: brief]) rather than TTS where possible.
7. **Loanwords.** English loans (*weekend*, *mouse*, *site*, *job*, *show*) are said in Romanian
   with an approximate English pronunciation; TTS may read them with Romanian letter values or
   with full English phonology. Prefer native words in teaching audio; check loans by ear.
8. **Hyphenated clitics.** ASR may output *s-a* as *sa* or *s a*, *într-o* as *într o*; transcript
   scoring normalises hyphen and spacing variants first (§Concept notes).
9. **Variety.** ASR on Moldovan and regional accents and on learner speech is not measured; the
   brief's bake-off plan (40 Common Voice sentences, Moldovan and regional clips, 50 learner
   lines) is the place to measure it [V-doc: `docs/languages/ro.md` §4].
10. **Code-switching.** Romanian-English mixing in vlogs and the Moldovan Russian-Romanian mix
    may confuse a monolingual `ro` recogniser; clip selection for captions prefers monolingual
    segments.

---

## Sources

Read today, 9 December 2026:
- Wikipedia, "Romanian phonology", https://en.wikipedia.org/wiki/Romanian_phonology (read via
  fetch; vowel table citing Chițoran 2001 p. 7 and Sarlin 2014 p. 18; consonant table citing
  Chițoran 2001 p. 10; allophones; diphthongs and triphthongs; stress; rhythm pairs; intonation).
  Every [V: en.wikipedia.org/wiki/Romanian_phonology …] tag above refers to it.
- dexonline, entry *copil*, https://dexonline.ro/definitie/copil (DOOM3: plural *copii*,
  articulated *copiii*, syllabified *-pi-ii*). [V]
- Web search for a JIPA "Illustrations of the IPA" Romanian article (Cambridge Core listing pages
  returned, none for Romanian); https://richardbeare.github.io/marijatabain/ipa_illustrations_all.html
  fetched but truncated, so the absence is not confirmed. [I, search incomplete]

Primary references named, not opened today [I]:
- Chițoran, Ioana (2001). *The Phonology of Romanian: A Constraint-based Approach*. Berlin and
  New York: Mouton de Gruyter.
- Sarlin, Mika (2014). *Romanian Grammar*, 2nd ed. Helsinki: Books on Demand.
- Academia Română (2021). *Dicționarul ortografic, ortoepic și morfologic al limbii române*
  (DOOM3), 3rd ed. https://doom.lingv.ro
- Academia Română. *Gramatica de bază a limbii române* (GBLR), 2010 and 2016; *Gramatica limbii
  române* (GALR), 2005 and 2008.

Okiri documents [V-doc]: `docs/curriculum/ro.md` (map, §4–§6); `docs/languages/ro.md` (speech
routing §4, sources S1–S11); `docs/curriculum-map.md` (D8); `docs/curriculum/can-do.md`.
