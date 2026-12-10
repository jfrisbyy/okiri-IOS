# German (de): pronunciation and phoneme notes

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It implements `docs/languages/STANDARD.md` §2.3 for German and goes deeper than the map's
"Pronunciation inventory notes" (`docs/curriculum/de.md` §4), which it supersedes as the working
reference for the pronunciation card. It names sounds with IPA, labels and single words only; it
contains no target-language example sentences.

```gate
language: de
variety: German Standard German (Bundesdeutsch), neutral standard pronunciation of the reference pronunciation dictionaries; Austrian and Swiss Standard German accepted (map header)
inventory_source: Kohler, Klaus J. (1999), "German", Handbook of the International Phonetic Association, Cambridge University Press, pp. 86–89 (first published as Kohler 1990, "German", Journal of the IPA 20(1): 48–50, doi:10.1017/S0025100300004084) [V Kohler 1990, doi.org/10.1017/S0025100300004084, read 2026-12-09: the Cambridge Core PDF of the 3-page illustration was read as page scans (consonant table, vowel table and chart, conventions, recorded passage)]; phoneme tables as summarised from Kohler 1999, Mangold 2005 (Duden 6), Krech et al. 2009 and Dudenredaktion/Kleiner/Knöbl 2015 in Wikipedia "Standard German phonology" (https://en.wikipedia.org/wiki/Standard_German_phonology) [V, secondary, read 2026-12-09]
pronunciation_concepts: 23
```

**Sources used in this file** (keys used in the tags below):
- **KOH**: Kohler, Klaus J. (1999). "German." *Handbook of the International Phonetic Association*,
  pp. 86–89. Cambridge University Press. ISBN 0-521-65236-7. First published as Kohler (1990),
  *Journal of the IPA* 20(1): 48–50, doi:10.1017/S0025100300004084. The 1990 article (3
  pages, a scanned PDF at the DOI) was read on 2026-12-09 [V Kohler 1990, doi.org/10.1017/S0025100300004084,
  read 2026-12-09]; the 1999 Handbook was not read, so page numbers such as "KOH:88" come from WP's
  citations [V, secondary: WP]. Kohler 1990 describes "many educated Germans in the North".
- **WP**: Wikipedia, "Standard German phonology",
  https://en.wikipedia.org/wiki/Standard_German_phonology, read 2026-12-09. A secondary source; it
  summarises KOH, Mangold (2005, Duden vol. 6, 6th ed.), Krech et al. (2009, *Deutsches
  Aussprachewörterbuch*), Dudenredaktion, Kleiner & Knöbl (2015, Duden vol. 6, 7th ed.), Wiese
  (1996, *The Phonology of German*) and Moosmüller, Schmid & Brandstätter (2015). Facts and example
  words taken from it are tagged [V, secondary: WP].
- **WP-CH**: Wikipedia, "Swiss Standard German", https://en.wikipedia.org/wiki/Swiss_Standard_German,
  read 2026-12-09, for the ss-for-ß spelling. [V, secondary: WP-CH]
- **DA**: the pronunciation dictionaries: Krech, Stock, Hirschfeld & Anders (2009), *Deutsches
  Aussprachewörterbuch*, de Gruyter, ISBN 978-3-11-018202-6; Dudenredaktion, Kleiner & Knöbl
  (2015), *Das Aussprachewörterbuch* (Duden 6, 7th ed.), ISBN 978-3-411-04067-4. Not consulted
  directly. [I] (references confirmed in WP's bibliography [V, secondary: WP])
- **MSB**: Moosmüller, Schmid & Brandstätter (2015), "Standard Austrian German", *Journal of the
  IPA* 45(3): 339–348, doi:10.1017/S0025100315000055. Known through WP. [V, secondary: WP]
- **WIE**: Wiese, Richard (1996), *The Phonology of German*, Oxford University Press. Known
  through WP. [V, secondary: WP]
- **GToBI**: the German ToBI intonation conventions (Grice, Baumann and colleagues). Not read. [I]
- **MAP**: `docs/curriculum/de.md` §2, §4 and §5. [V-doc] The map's own source keys HW (Hentschel &
  Weydt), VWB (*Variantenwörterbuch des Deutschen*), RdR (Rat für deutsche Rechtschreibung) and GI
  (Goethe-Institut) are used here as defined in the map's §7. [I]
- **CFG**: `backend/supabase/functions/_shared/config.ts` (`CONFIG.speak.routing`,
  `TTS_ROUTING_CONFIG`) and `ios/tools/languages/acceptance.py` (R4 TTS table). [V-doc]

Scoring baseline for every entry: owner decision **D8** (`docs/curriculum-map.md`): transcript
matching is accepted for practice now; phoneme-level scoring is to be built; pronunciation stays
out of the level-up requirement until it exists [V-doc]. "Transcript matching" below means: the
recogniser's text for the learner's attempt is compared with the target words. It catches an error
only when the error turns the word into a different word the recogniser writes down, and the
recogniser's language model often "repairs" a near miss to the intended word, so most accent
errors pass unseen [I].

---

## Inventory

### Monophthongs

Source: WP's table, after Dudenredaktion, Kleiner & Knöbl (2015:34), with KOH, Mangold (2005) and
Krech et al. (2009) for the allophone notes [V, secondary: WP].

| | Front unrounded short | Front unrounded long | Front rounded short | Front rounded long | Central | Back short | Back long |
|---|---|---|---|---|---|---|---|
| Close | ɪ | iː | ʏ | yː | | ʊ | uː |
| Close-mid | | eː | | øː | (ə) | | oː |
| Open-mid | ɛ | (ɛː) | œ | | (ɐ) | ɔ | |
| Open | | | | | a, aː | | |

Notes:
- Long vowels are tense, short vowels lax; the length/tenseness pairs are /iː ɪ/, /yː ʏ/, /uː ʊ/,
  /eː ɛ/, /øː œ/, /oː ɔ/, and /aː a/ differ mainly in length. Lax vowels need a following
  consonant [V, secondary: WP].
- /ə/ (schwa) occurs only in unstressed syllables; some analyses treat it as an allophone of /ɛ/
  [V, secondary: WP].
- /ɐ/ is the vocalic realisation of /ər/ (the ending *-er*) everywhere except most of Switzerland;
  a 2020 study cited by WP finds it not distinct from unstressed [a] in northern Standard German,
  so *Oper* and *Opa* rhyme for many speakers [V, secondary: WP].
- /ɛː/ (spelled *ä*) is disputed: many speakers merge it with /eː/, and many authors regard the
  contrast as a spelling pronunciation [V, secondary: WP]. Okiri accepts the merger (MAP §4).
- Unstressed tense short vowels [i y u e ø o] occur in loanwords and unstressed open syllables
  [V, secondary: WP].

### Diphthongs

| Diphthong | Spelling | Notes |
|---|---|---|
| /aɪ̯/ | *ei*, *ai* (*ey*, *ay* in names) | realised [äɪ] to [aɛ] [V, secondary: WP] |
| /aʊ̯/ | *au* | realised [äʊ] to [aɔ] [V, secondary: WP] |
| /ɔɪ̯/ | *eu*, *äu* | realised [ɔʏ] to [ɔœ] [V, secondary: WP] |
| (/ʊɪ̯/) | *ui* | only in a few interjections, e.g. *pfui* [V, secondary: WP] |

Phonetic diphthongs ending in [ɐ̯] arise from r-vocalisation after any stressable vowel (*wir*
[viːɐ̯], *Tür*, *Uhr*) [V, secondary: WP, after KOH:88]. English-style [ɛɪ̯] and [ɔʊ̯] occur in
English loans for some speakers; the dictionaries prescribe /eː/ and /oː/ [V, secondary: WP].

### Consonants

Source: WP's consonant table (22 to 26 phonemes depending on the analysis) [V, secondary: WP].
Parentheses: marginal or allophonic.

| | Labial | Alveolar | Post-alveolar | Palatal | Velar/uvular | Glottal |
|---|---|---|---|---|---|---|
| Nasal | m | n | | | ŋ | |
| Plosive fortis | p | t | | | k | (ʔ) |
| Plosive lenis | b | d | | | ɡ | |
| Affricate fortis | pf | ts | tʃ | | | |
| Affricate lenis | | | (dʒ) | | | |
| Fricative fortis | f | s | ʃ | ç | (x) | h |
| Fricative lenis | v | z | (ʒ) | | | |
| Approximant | | l | | j | | |
| Rhotic | | | | | r (realised [ʁ], [ʀ], [r] or vocalised [ɐ]) | |

Main allophones [V, secondary: WP unless marked]:
- **/r/**: voiced uvular fricative [ʁ] or approximant [ʁ̞] in most areas (KOH, Mangold 2005; Kohler's
  table has [ʁ], an approximant between vowels, devoiced after voiceless plosives and fricatives,
  vocalised to [ɐ] before a consonant or word-finally, *-er* as [ɐ] [V Kohler 1990, doi.org/10.1017/S0025100300004084, read 2026-12-09]);
  uvular trill [ʀ] in conservative speech; apical trill [r] in Bavaria, much of Austria and
  Switzerland; devoiced after voiceless consonants (*treten*); vocalised to [ɐ̯] after vowels in
  the syllable coda.
- **ç ~ x ~ χ** (*ch*): [ç] after front vowels, consonants and word-initially in loans; [x] after
  /uː oː/; [χ] after /a aː/, with [x] or [χ] after /ʊ ɔ aʊ̯/ (KOH). The diminutive *-chen* is
  always [ç] (*Frauchen* vs *rauchen*). Kohler 1990 agrees: [ç] after front vowels and consonants
  within a morpheme and morpheme-initially (*Chemie*, *-chen*), [χ] after low back vowels (*Bach*,
  *doch*), [x] after high and mid back vowels (*Buch*, *hoch*) [V Kohler 1990, doi.org/10.1017/S0025100300004084, read 2026-12-09].
  His recorded passage has *-ig* as [ç] in *einig* and [ɡ] in *wenigen* [V-att Kohler 1990 recorded passage, doi.org/10.1017/S0025100300004084].
- **Fortis /p t k/**: aspirated at the start of a word or stressed syllable, weaker elsewhere;
  many southern speakers do not aspirate. Affricates are never aspirated.
- **Lenis /b d ɡ z ʒ/**: voiced in the north between voiced sounds, weakly voiced or voiceless
  after voiceless consonants (*Abwurf*, *Absicht*); voiceless lenis [b̥ d̥ ɡ̊ z̥] in the south,
  Austria and Switzerland, still distinct from fortis by aspiration or force.
- **Coda neutralisation (final devoicing)**: in northern varieties, lenis obstruents are fortis
  in the syllable coda; WP reports the process for northern Germany and not for southern Germany,
  Austria or Switzerland, where lenes are voiceless anyway. The dictionaries prescribe fortis in
  the coda [I].
- **[ʔ]**: glottal stop before vowel-initial stems and stressed vowels in careful speech
  (*Oase* twice); more frequent in the north; not usually counted as a phoneme.
- **/ŋ/**: some analyses derive it from /nɡ/; *-ng* is [ŋ] with no [ɡ] in native words.
- **/k ɡ ŋ/** are fronted next to front vowels; /k/ may be affricated [kx] in Standard Austrian
  (MSB).
- **/l/** is always clear [l].
- **/j/** ranges from fricative [ʝ] to approximant [j]; approximant in Standard Austrian (MSB).
- **/s z ts/** are laminal; /ʃ/ is strongly lip-rounded.

### Tone and pitch

German has no lexical tone and no lexical pitch accent. Pitch serves word and sentence accent and
intonation (see Prosody) [I].

---

## Sound and spelling

German spelling is close to phonemic from letters to sounds; the hard direction is sounds to
letters (vowel length, *ß* vs *ss*, *ä* vs *e*, noun capitals) [I]. Rules a learner needs, all [I]
unless marked:

**Vowel length from spelling.**
- A vowel followed by a double consonant letter (*ss*, *tt*, *mm*, *ck* for kk, *tz* for zz) is
  short: *Bett*, *Mitte*, *Sack*.
- A vowel before two or more different consonants is usually short (*Hand*), with frequent
  exceptions where the second consonant belongs to an ending or the word is old (*Mond*, *Obst*,
  *Arzt*, *Erde*).
- Before *ch* and *sch* (single sounds spelled with digraphs), length is not shown by spelling:
  *Buch*, *hoch* long; *Bach*, *doch* short [I].
- *h* after a vowel (Dehnungs-h) is silent and marks length: *Kuh*, *fahren*.
- *ie* is long /iː/; doubled *aa*, *ee*, *oo* are long.
- A vowel in an open syllable or before a single consonant in an inflected stem is usually long
  (*Tag*/*Tage*, *Weg*).
- Exceptions: short vowel before one consonant in many function words (*das*, *mit*, *in*, *ob*,
  *von*, *hat*, *um*, *man*); long vowel in *Weg* but short in *weg*.

**Letters and letter groups.**

| Spelling | Sound | Note |
|---|---|---|
| *ä* | /ɛ/ short, /ɛː/ or /eː/ long | /ɛː/–/eː/ merger accepted [V, secondary: WP] |
| *ö*, *ü* | /œ øː/, /ʏ yː/ | *y* in Greek loans is also /ʏ yː/ |
| *ae*, *oe*, *ue* | substitutes for *ä ö ü* | when umlauts are unavailable; in names (*Goethe*) the substitute keeps the umlaut value |
| *ei*, *ai* | /aɪ̯/ | not /iː/ (the English reading trap) |
| *ie* | /iː/ | except across a stem boundary or in loans (*Familie* [-iə]) |
| *eu*, *äu* | /ɔɪ̯/ | |
| *au* | /aʊ̯/ | |
| *ch* | [ç] or [x]/[χ] | see `ich-and-ach-sounds`; word-initial in loans varies [ç]/[k]/[ʃ] (*China*, *Chemie*) [V, secondary: WP] |
| *chs* | /ks/ | in the same morpheme: *sechs*, *Fuchs* |
| *-ig* (word-final) | [ɪç] north (prescribed by Siebs), [ɪɡ̊] south (voiceless lenis) | both accepted (MAP) |
| *sch* | /ʃ/ | |
| *sp*, *st* stem-initial | /ʃp/, /ʃt/ | /sp/, /st/ inside a stem and in the north-west dialect area |
| *s* | /z/ before a vowel (north), /s/ elsewhere | southern standard /s/ before vowels accepted |
| *ß* | /s/ after a long vowel or diphthong | Swiss spelling writes *ss* throughout [V, secondary: WP-CH] |
| *z*, *tz* | /ts/ | |
| *pf* | /pf/ | |
| *v* | /f/ in native words | /v/ in many loans (*Vase*, *Klavier*) |
| *w* | /v/ | |
| *j* | /j/ | /dʒ/ or /ʒ/ in loans (*Job*, *Journal*) |
| *qu* | /kv/ | |
| *ng*, *nk* | /ŋ/, /ŋk/ | |
| *h* | /h/ at the start of a syllable, silent after a vowel | |
| *th*, *ph*, *rh* | /t/, /f/, /r/ | Greek and older spellings |
| *-tion* | /tsjoːn/ | stressed |
| *c* | /k/ or /ts/ in loans | |

**Diacritics.** The umlaut is the only diacritic; it marks a different vowel phoneme, not stress
or length. *ß* (Eszett) is a letter, not a diacritic; capital ẞ exists and is rarely used [I].

**Capitals.** All nouns are capitalised; this has no pronunciation value but helps learners find
nouns when reading aloud [I].

---

## Prosody

**Word stress** [V, secondary: WP unless marked]:
- Traditionally described as falling on the first stem syllable; recent analyses place main
  stress within the last three syllables, regularly on the penultimate, modified by syllable
  weight (loans such as *Elefant*, *Pinguin*).
- Stressed suffixes include *-ei*, *-ion*, *-al*; unstressed ones include *-ung*, *-heit*,
  *-isch*. Verbs in *-ieren* are stressed on *-ier-* [I].
- Inseparable prefixes (*be-*, *ge-*, *er-*, *ver-*, *zer-*, *ent-*, *emp-*) are unstressed;
  separable prefixes (*ab-*, *auf-*, *ein-*, *vor-*) carry the stress; *über-*, *unter-*, *um-*,
  *durch-* can be either, and stress then distinguishes words (*umschreiben*).
- Compounds stress the first element as a rule [I].

**Rhythm.** Stress-timed: unstressed syllables are compressed and reduced to schwa, syllabic
consonants or nothing [I].

**Sentence accent.** The nuclear accent falls on the last new or contrastive content word,
typically inside the verb bracket rather than on the final verb [I]. Function words take weak
forms when unaccented (*ein*, *es*, *haben*) [I].

**Intonation** [I; conventions: GToBI]:
- Statements and neutral W-questions end in a fall.
- Yes/no questions and statement-form questions typically rise; W-questions can rise when
  friendly or as echo questions.
- Continuation (lists, before a following clause) is level or slightly rising.
- Modal particles (*ja*, *doch*, *mal*, *halt*) are normally unaccented; accented *doch* or *ja*
  changes meaning (MAP: `contrastive-focus-accent`).

---

## Connected speech

All [I] unless marked; heard in the feed, taught for recognition (`connected-speech-reductions`):
- **No linking across a vowel onset.** The glottal stop blocks the resyllabification that French
  and Spanish make; in fast and southern speech it is often dropped [V, secondary: WP].
- **Schwa elision in *-en*:** *-en* becomes a syllabic nasal [n̩]; after labials it assimilates to
  [m̩] (*haben* [haːbm̩] or further [haːm]), after velars to [ŋ̍] (*sagen*).
- **Reduced function words:** *ist* → *is*, *nicht* → *nich*, *ein*/*eine* → *'n*/*'ne*, *es* → *'s*
  (*geht's*), first-person *-e* dropped (*hab*, *geh*). The written contractions *im*, *am*,
  *zum*, *zur*, *ins*, *beim* are standard; spoken ones such as *aufm*, *mitm* are not written in
  standard texts.
- **Place assimilation:** *n* before labials and velars (*anbieten*, *ungefähr*) takes the place
  of the next consonant.
- **Degemination:** identical consonants across a word or morpheme boundary are said once, long
  (*mit Tee*, *Handtuch*).
- **Devoicing of lenes after voiceless sounds** (*Abwurf* [ˈapv̥ʊʁf]) [V, secondary: WP].
- **r-vocalisation** across the board in coda position (see Inventory).
- **Merged forms in colloquial speech** (*haben wir* as one word, *weiß nicht* as one word) are
  frequent in films and vlogs; transcripts of the feed often normalise them to the full forms.

---

## Varieties

- **Taught (German Standard German):** the neutral standard of the pronunciation dictionaries
  (DA), uvular r, [ç] in *-ig*, voiced *s* before vowels, glottal onsets, coda devoicing (MAP).
  Germans regard northern (Hanover-area) speech as closest to the standard [V, secondary: WP].
- **Accepted: Austrian Standard German** (MSB, via WP) [V, secondary: WP]: back [ɑ(ː)] for
  /a aː/; voiceless lenes /b d ɡ z/; /k/ affricated before front vowels; approximant /j/; laxed
  long vowels before r (*Lehrer* [ˈlɛɐ̯ʁɐ]); r absorbed after /a/ (*rar*); alveolar r common;
  uvular [χ] after /ɔ/. *-ig* as [ɪɡ̊], a voiceless lenis (WP: not merged with the fricative in Austro-Bavarian and Alemannic and the corresponding standard varieties) [V Standard German phonology, en.wikipedia.org/wiki/Standard_German_phonology, read 2026-12-09]. Also [I]: final stress in some loans (*Kaffee*).
- **Accepted: Swiss Standard German:** *ss* for *ß* in spelling [V, secondary: WP-CH]; alveolar
  trill r and less r-vocalisation [V, secondary: WP]; [x] for *ch* after front vowels in many
  speakers, [ɪɡ̊] for *-ig* [V, secondary: WP], initial stress on many loanwords (*Büro*), full vowels in unstressed
  syllables, no aspiration of /p t k/ for many speakers [I].
- **Regional colouring of the German standard** (recognition at C2): western (Rhineland,
  west-central) [ʃ]/[ɕ] for /ç/, with hypercorrect [ç] for /ʃ/ (*Fisch*) [V, secondary: WP,
  "Western varieties", re-read 2026-12-09]; the northern and central fricative for final *g*
  other than in *-ig* (*Krieg*, *lag*), which WP calls substandard [V, secondary: WP, re-read
  2026-12-09]; Berlin and
  Rhineland [j] for *g* [I]; Saxon lenis-fortis merger and vowel shifts [I]; northern monophthong
  /eː/ for *ä*, and short /a/ before r merging with long [V, secondary: WP].
- **Dialects** (Low German, Bavarian, Alemannic, Swiss German) are not production targets; they
  enter at C1 as `dialect-awareness` (a register concept, not covered here) (MAP) [V-doc].

---

## Concept notes

### `vowel-length`

- **Target:** Each of /iː ɪ/, /yː ʏ/, /uː ʊ/, /eː ɛ/, /øː œ/, /oː ɔ/ and /aː a/ kept apart by length
  and, except for /a/, by tenseness; spelling cues read correctly (double consonant = short; *h*,
  *ie*, doubled vowel = long) [V, secondary: WP; spelling cues I].
- **Common errors:** en: quality without length, or English diphthongs for /eː oː/ [I]. es, pt-BR:
  five-vowel systems with no length; long and short merged, usually on the short side [I]. fr: no
  phonemic length; /ɪ ʊ/ heard as /i u/ [I]. zh-Hans: no length contrast; lax /ɪ ʏ ʊ/ new [I].
  hi: Hindi has a short/long contrast, a positive transfer, but Hindi short vowels are more central,
  so check quality for /ɛ ɔ/ [I].
- **Minimal pairs:** *Staat* – *Stadt*, *Miete* – *Mitte*, *Ofen* – *offen*, *Beet* – *Bett*,
  *Höhle* – *Hölle*, *Hüte* – *Hütte*, *bieten* – *bitten*, *Wahl* – *Wall* [I].
- **Scoring:** Transcript matching catches a length error only when both members are common words
  the recogniser knows and the context does not pull it back (*Miete*/*Mitte* in isolation);
  inside a phrase the language model usually writes the intended word, so the error passes [I].
  Phoneme scoring (D8, planned) could score length reliably in isolated minimal pairs (MAP §4
  judgement).
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; DA [I]; MAP §4, §5 [V-doc]; native-language notes [I].

### `umlauts`

- **Target:** Front rounded /yː ʏ øː œ/ (tongue as for /iː ɪ eː ɛ/, lips rounded) and *ä* as /ɛ/ or
  /ɛː/~/eː/; umlaut alternations in plurals and stem changes heard and read [V, secondary: WP].
- **Common errors:** en, es, pt-BR, hi: *ü* → /u/ or /i/, *ö* → /o/ or /e/; lips not rounded or
  tongue pulled back [I]. zh-Hans: pinyin *ü* [y] is a good model for /yː/ (positive); /ø œ/ have
  no Mandarin model [I]. fr: French /y ø œ/ transfer directly (positive); risk only in length
  [I].
- **Minimal pairs:** *Tür* – *Tier*, *Küste* – *Kiste*, *lügen* – *liegen*, *schon* – *schön*,
  *lesen* – *lösen*, *Mutter* – *Mütter*, *Bruder* – *Brüder*, *Ähre* – *Ehre* (merged for many
  speakers) [I; *Ähre*/*Ehre* V, secondary: WP].
- **Scoring:** Transcript matching catches umlaut errors that produce another word (*schon* for
  *schön*, *Mutter* for *Mütter*), but grammar context (a plural article) often makes the
  recogniser write the intended form [I]. *ä*/*e* is never scored (merger accepted). Phoneme
  scoring (D8, planned): umlaut vs plain vowel is one of the reliably scorable contrasts (MAP §4
  judgement).
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; MAP §4, §5 [V-doc]; native-language notes [I].

### `ich-and-ach-sounds`

- **Target:** *ch* as [ç] after front vowels, consonants, in *-chen* and in *-ig*; as [x]/[χ] after
  /a o u au/; final *-ig* as [ɪç] (north) or [ɪɡ̊] (south), both accepted [V, secondary: WP;
  acceptance policy V-doc: MAP]. Only the suffix *-ig* takes the fricative (prescribed by Siebs);
  in Austro-Bavarian and Alemannic standard it is a lenis [ɪɡ̊]. Final *g* elsewhere is [k]
  (*Tag*); the fricative for it (*Krieg* with [ç], *lag* with [x]), frequent in central and
  northern Germany, is substandard: recognise, do not teach, and do not accept *Tag* as [taːx]
  as a target form [V, secondary: WP "Standard German phonology", re-read 2026-12-09].
- **Common errors:** en: [k] or [ʃ] for both; [h] [I]. es: [x] (Spanish *j*) fine for *ach*
  (positive), but used for *ich* too [I]. fr: [ʃ] for [ç] (*ich* like French *iche*); *ach* new
  [I]. zh-Hans: pinyin *x* [ɕ] is close to [ç] and *h* [x] to *ach* (positive), but learners
  pick by spelling, not context [I]. hi: [ʃ] for [ç]; [x] known from Urdu loans (positive) [I].
  pt-BR: [ʃ] for [ç]; the Brazilian *rr* [x]~[h] helps for *ach* [I].
- **Minimal pairs:** *Kuchen* [x] – *Kuhchen* [ç] (allophones split by a morpheme boundary) [I];
  *rauchen* – *Frauchen* [V, secondary: WP]; *Kirche* – *Kirsche*, *mich* – *misch* ([ç] vs [ʃ]);
  *Bach* – *back* ([x] vs [k]) [I].
- **Scoring:** Transcript matching cannot see the wrong allophone ([x] for [ç] still yields *ich*)
  and usually not [ʃ] for [ç] in context; it can catch *Kirsche* for *Kirche* in isolation [I].
  *-ig* as [ɪɡ̊] must never be marked wrong. Phoneme scoring (D8, planned): ich vs ach vs [k] is
  scorable (MAP §4 judgement).
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; DA [I]; MAP §1 variety, §4, §5 [V-doc].

### `final-devoicing`

- **Target:** Lenis /b d ɡ v z ʒ/ said as fortis [p t k f s ʃ] at the end of a word or syllable
  (*Hund* [hʊnt], *Tag* [taːk]), with the voiced value back in inflected forms (*Hunde*, *Tage*)
  [V, secondary: WP for the northern standard; DA prescription I].
- **Common errors:** en, fr, pt-BR: voiced finals kept (English and French contrast them) [I].
  zh-Hans: a vowel added after the final consonant, or the consonant dropped [I]. es: Spanish
  allows few final obstruents; finals weakened or dropped [I]. hi: voiced finals kept, often with
  breathy release [I]. All: reading from spelling (*d* = [d]).
- **Minimal pairs:** homophones that show the neutralisation: *Rad* – *Rat*, *Bund* – *bunt*,
  *Tod* – *tot*, *seid* – *seit*; alternations *Hund* – *Hunde*, *Tag* – *Tage*, *Kind* – *Kinder*
  [I].
- **Scoring:** Invisible to transcript matching: a voiced final yields the same word [I]. Phoneme
  scoring (D8, planned) can score it (MAP §4 judgement). Southern and Swiss speakers have
  voiceless lenes anyway [V, secondary: WP]; do not penalise weak voicing.
- **Sources:** WP [V, secondary]; KOH [I; Kohler 1990 read 2026-12-09, silent on this entry]; DA [I]; MAP §4, §5 [V-doc].

### `uvular-and-vocalised-r`

- **Target:** Consonantal /r/ before vowels as uvular [ʁ]/[ʁ̞] (alveolar trill or tap accepted);
  vocalised [ɐ̯] after vowels in the coda (*wir*, *Uhr*) and [ɐ] in the ending *-er*
  [V, secondary: WP; acceptance V-doc: MAP].
- **Common errors:** en: English approximant [ɹ] in all positions, and *-er* as [ɚ] [I]. es, hi:
  alveolar tap or trill (accepted) but pronounced in the coda instead of vocalised [I]. pt-BR: tap
  [ɾ] between vowels and [x]/[h] for the strong r; coda r pronounced (tap, [h] or retroflex in some
  regions) rather than vocalised [I].
  zh-Hans: retroflex [ɻ] for r; r–l confusion for some speakers [I]. fr: French [ʁ] transfers
  (positive); coda r over-pronounced [I].
- **Minimal pairs:** *Rand* – *Land*, *Rippe* – *Lippe* (r vs l) [I]; ending *gute* – *guter* (schwa
  vs [ɐ]) [I]; *Oper* – *Opa* (merged in northern speech) [V, secondary: WP].
- **Scoring:** Transcript matching accepts any r realisation (good: an alveolar r is accepted by
  policy). It can catch r–l swaps when they change the word, and *-e*/*-er* errors only when the
  recogniser does not fix the ending from grammar [I]. Phoneme scoring (D8): vocalised r "with
  care" (MAP §4 judgement).
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; MAP §4, §5 [V-doc].

### `sound-spelling-patterns`

- **Target:** Reading *ei*/*ie*, *eu*/*äu*, *au*, *sch*, stem-initial *sp*/*st*, *z*, *v*, *w*, *j*,
  *ß* and *qu* with their German values (see Sound and spelling) [I].
- **Common errors:** en: *ei*/*ie* swapped by English habit, *w* as [w], *v* as [v], *j* as [dʒ],
  *z* as [z] [I]. es, pt-BR: *b*/*v*/*w* confused; *z* as [s] or [θ]; *j* as [x] (es) or [ʒ]
  (pt-BR) [I]. fr: *h* silent, *j* as [ʒ], *u* as [y], *eu* as [ø] [I]. zh-Hans: pinyin values
  (*z* [ts] matches, but *ei* as [ei], *ch* as [tʂʰ], *j* as [tɕ]) [I]. hi: *w*/*v* one sound
  [ʋ]; *z* as [z] or [dʒ] [I].
- **Minimal pairs:** *Lied* – *Leid*, *Wien* – *Wein*, *Wetter* – *Vetter* ([v] vs [f]), *Wein* – *fein*,
  *Heute* (single example for *eu*), *Stein* ([ʃt]) [I].
- **Scoring:** Transcript matching catches spelling-pronunciation errors that produce another
  word (*Leid* for *Lied*) and some that produce non-words (the recogniser then writes something
  else) [I]. Read-aloud items are the best fit for transcript matching today.
- **Sources:** WP [V, secondary]; DA [I]; MAP §5 [V-doc]; native-language notes [I].

### `word-stress-first-syllable`

- **Target:** Main stress on the first stem syllable of native words, on separable prefixes, not on
  inseparable prefixes, and on stressed loan suffixes (*-ion*, *-ei*, *-ieren*, *-al*)
  [V, secondary: WP; *-ieren* I].
- **Common errors:** fr: phrase-final stress, words said evenly [I]. es, pt-BR: penultimate stress
  carried over to compounds and prefixed verbs [I]. en: stress on inseparable prefixes by analogy
  [I]. zh-Hans: tones mapped onto stressed syllables, all syllables full length [I]. hi: weight-
  based stress placement, often on a heavy later syllable [I].
- **Minimal pairs:** *August* (month, final stress) – *August* (name, initial stress); *modern*
  (to rot, initial) – *modern* (modern, final); *Tenor* (gist) – *Tenor* (singer) [I].
- **Scoring:** Transcript matching almost never sees stress: the word is transcribed the same
  [I]. Phoneme/prosody scoring (D8, planned) could score stress position (MAP §4 judgement).
- **Sources:** WP [V, secondary]; DA [I]; MAP §4 [V-doc].

### `alphabet-and-spelling-aloud`

- **Target:** Letter names, including *ä*, *ö*, *ü* (said as the vowel) and *ß* (*Eszett*), *v*
  (*fau*), *w* (*we*), *j* (*jot*), *y* (*Ypsilon*), *q* (*ku*); the symbols for an email address
  (*at*, *Punkt*, *Bindestrich*, *Unterstrich*) [I].
- **Common errors:** en: *e* and *i* swapped (English letter names), *a* as [eɪ], *j* as [dʒeɪ], *v*
  and *w* swapped [I]. es, pt-BR: *e*/*i* fine; *v*, *w*, *j*, *z* named the Spanish or Portuguese
  way [I]. fr: *e*/*i* fine, *j*, *g*, *u* named the French way [I]. zh-Hans, hi: English letter
  names carried over [I].
- **Minimal pairs:** letter names *e* – *i*, *g* – *j* (*ge* – *jot*), *v* – *w* (*fau* – *we*) [I].
- **Scoring:** Recognisers transcribe spelled letters inconsistently (as letters, as words or
  merged); transcript matching of spelled sequences is unreliable and not measured [I]. Prefer
  listening items (pick the letters heard) for this concept.
- **Sources:** DA [I]; GI Start Deutsch 1 task type [I]; MAP [V-doc].

### `question-intonation`

- **Target:** Rising melody on yes/no questions and on statement-form questions; fall on neutral
  W-questions; a friendlier rise on W-questions recognised [I; GToBI conventions I].
- **Common errors:** en: generally similar (positive) [I]. es, pt-BR, fr: statement-form questions
  with a rise transfer well; W-questions given a rise by default [I]. zh-Hans: the question
  particle carries the question, so the final rise is missing; tones may distort the contour [I].
  hi: a final rise on yes/no questions exists (positive), contour shape differs [I].
- **Minimal pairs:** the same single word said as statement (fall) and as question (rise), e.g.
  *Kaffee* [I]. No segmental pairs.
- **Scoring:** Not visible to transcript matching (punctuation in a transcript is the recogniser's
  guess) [I]. Feedback only (MAP §4 judgement); scored as comprehension (statement or question?)
  in listening items.
- **Sources:** GToBI [I]; DA [I]; MAP §4 [V-doc].

### `glottal-stop-onsets`

- **Target:** A glottal stop before vowel-initial words and stems, including after prefixes and in
  compounds (*beachten*, *Spiegelei*), with no linking from the preceding consonant
  [V, secondary: WP for the onset rule; examples I].
- **Common errors:** fr: liaison and enchaînement carried over (consonant linked to the next
  vowel) [I]. es, pt-BR: resyllabification across words [I]. en: weaker, optional glottal onsets;
  linking r and linking consonants [I]. zh-Hans: a glottal onset exists before vowel-initial
  syllables (positive) [I]. hi: mostly fine; linking in fast speech [I].
- **Minimal pairs:** *vereisen* – *verreisen* (glottal stop vs r after the prefix);
  *Spiegelei* (egg) vs the reading *Spiegel* + *lei* [I].
- **Scoring:** Mostly invisible to transcript matching; *vereisen*/*verreisen* can be caught in
  isolation [I]. Phoneme scoring (D8, planned): presence of the glottal stop scorable (MAP §4
  judgement). It is optional in southern and fast speech [V, secondary: WP]: never mark a missing
  glottal stop wrong in connected speech.
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; MAP §4, §5 [V-doc].

### `schwa-and-reduced-endings`

- **Target:** Unstressed *e* as [ə]; *-en* as [ən] or syllabic [n̩]; *-er* as [ɐ]; hearing *-e*,
  *-en*, *-er* apart, since they mark case, number and person [V, secondary: WP; grammar link
  V-doc: MAP].
- **Common errors:** es, pt-BR, hi: full [e] for schwa; pt-BR: nasal vowel for *-en* [I]. fr:
  French schwa dropped or rounded; *-en* nasalised [I]. en: *-er* as [ɚ] [I]. zh-Hans: endings
  dropped or a full vowel added [I].
- **Minimal pairs:** *Lehre* – *Lehrer* – *lehren*; *gute* – *guten* – *guter*; *bitte* – *bitten* –
  *bitter* [I].
- **Scoring:** Transcript matching can catch a wrong ending when the recogniser keeps it, but the
  language model often writes the grammatical ending regardless of what was said; ending errors
  are better tested in typed items than in speech [I]. Phoneme scoring: "with care" (MAP §4
  judgement).
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; MAP §4, §5 [V-doc].

### `affricates-and-clusters`

- **Target:** *pf* and *z*/*tz* as single affricates [pf], [ts]; long onset and coda clusters
  (*Strumpf*, *Herbst*, *sprechen*) without inserted or prothetic vowels [V, secondary: WP for
  the affricates; clusters I].
- **Common errors:** es: prothetic *e* before *sp*/*st* [I]. pt-BR: vowels inserted
  inside clusters and after final consonants [I]. hi: prothetic or epenthetic vowels; *z* as [z]
  or [dʒ] [I]. zh-Hans: inserted vowels in clusters and after codas; pinyin *z* [ts] helps for *z*
  [I]. en: *pf* reduced to [f], *z* as [z] [I]. fr: *pf* reduced to [f]; *z* as [z] [I].
- **Minimal pairs:** *Pfund* – *Fund*, *Zoll* – *soll*, *Zahl* – *Saal* [I].
- **Scoring:** Transcript matching catches [f] for [pf] and [z] for [ts] when another word results
  (*Fund*, *soll*); an inserted vowel sometimes makes the recogniser write a different or wrong
  word, sometimes not [I]. Phoneme scoring: epenthetic vowels scorable (MAP §4 judgement).
- **Sources:** WP [V, secondary]; KOH [I; Kohler 1990 read 2026-12-09, silent on this entry]; MAP §4, §5 [V-doc].

### `s-sounds`

- **Target:** [z] before vowels in the northern and central standard, [s] in the south, Austria and
  Switzerland (both accepted); [s] elsewhere; spelling *ß* after long vowels and diphthongs, *ss*
  after short ones; Swiss *ss* throughout [V, secondary: WP and WP-CH; acceptance V-doc: MAP].
- **Common errors:** es: no [z]; *s* always [s] (accepted as southern) and *z* letter read as [s]
  or [θ] [I]. en, fr, pt-BR: *s*/*ss* spelling misread, *ß* read as *B* [I]. zh-Hans, hi: [z]
  unfamiliar or replaced by [dz]/[dʒ] [I].
- **Minimal pairs:** *reisen* – *reißen*, *weisen* – *weißen*, *Muse* – *Muße* ([z] vs [s]);
  *Masse* – *Maße*, *Busse* – *Buße* (short vowel + *ss* vs long vowel + *ß*) [I].
- **Scoring:** [s] for [z] is accepted, so nothing to catch in production. In writing, *ss*/*ß*
  must be normalised so that Swiss spelling is never marked wrong (map header) [V-doc: MAP].
  Vowel length in *Masse*/*Maße* is scored as `vowel-length`.
- **Sources:** WP [V, secondary]; WP-CH [V, secondary]; RdR [I]; MAP §1, §4 [V-doc].

### `aspirated-fortis-plosives`

- **Target:** Fortis /p t k/ aspirated [pʰ tʰ kʰ] at the start of a word or stressed syllable, lenis
  /b d ɡ/ unaspirated, so the initial contrast is carried mainly by aspiration (the Inventory
  section above) [V, secondary: WP]. Unaspirated fortis and voiceless lenes of southern, Austrian
  and Swiss speakers are accepted [V, secondary: WP; acceptance V-doc: MAP].
- **Common errors:** es, fr, pt-BR: unaspirated /p t k/, heard by German listeners as /b d ɡ/
  [I]. zh-Hans: pinyin *p t k* vs *b d g* is an aspiration contrast (positive), but learners may
  pick by German letter values from English [I]. hi: aspiration is phonemic in Hindi (positive);
  risk of breathy-voiced stops for *b d g* [I]. en: aspiration as in English (positive); after
  *s* (*sp*, *st* read as [sp], [st]) see `sound-spelling-patterns` [I].
- **Minimal pairs:** *Paar* – *Bar*, *Tank* – *Dank*, *Kasse* – *Gasse*, *Tier* – *dir*, *Pein*
  – *Bein* [I].
- **Scoring:** Transcript matching catches an unaspirated stop only when the recogniser writes the
  lenis word (*Bar* for *Paar*) in isolation; in context the language model usually restores the
  intended word [I]. Mastery proof is a scored listening-discrimination item (which word did you
  hear); Say-it is feedback only until phoneme scoring (D8) exists.
- **Sources:** WP [V, secondary]; KOH [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300004084, read 2026-12-09]; DA [I]; MAP §4 [V-doc]; native-language notes [I].

### `sentence-stress-and-rhythm`

- **Target:** Stress-timed rhythm; the main accent on the last new content word; weak forms of
  unaccented articles, pronouns and auxiliaries (*ein*, *es*, *hat*) [I].
- **Common errors:** es, fr, pt-BR (syllable-timed or phrase-final accent): even syllables, full
  vowels in function words [I]. zh-Hans: every syllable full and toned [I]. hi: syllable-timed
  tendency [I]. en: similar stress-timing (positive), but English accent placement rules carried
  over [I].
- **Minimal pairs:** no segmental pairs; single forms to contrast: *ein* full vs weak [n̩], *hat*
  full vs weak [I].
- **Scoring:** Not visible to transcript matching [I]. Feedback only (MAP §4 judgement).
- **Sources:** DA [I]; MAP §4 [V-doc].

### `connected-speech-reductions`

- **Target:** Recognising, not producing, the reductions in Connected speech: *-en* as [n̩]/[m̩],
  *is*, *nich*, *'n*, *'s*, dropped first-person *-e*, spoken contractions (*aufm*), assimilation
  and degemination [I].
- **Common errors:** (in listening) all native languages: failing to find word boundaries, missing
  weak *'n*/*'s*, hearing *haben* reduced as a different word [I]. fr, es, pt-BR: expecting
  linked syllables rather than glottal breaks, then over-segmenting [I]. zh-Hans, hi: syllabic
  consonants not heard as syllables [I].
- **Minimal pairs:** recognition pairs, single forms: *im* – *in*, *am* – *an* (merged article
  forms) [I]; full vs reduced *haben*, *nicht* [I].
- **Scoring:** Recognition only (map row): scored as listening comprehension, never in speech
  production [V-doc: MAP]. Feed transcripts normalise reductions to the full spelling, which helps
  reading but hides the reduction [I].
- **Sources:** WP [V, secondary] for lenis devoicing; DA [I]; MAP §4 [V-doc].

### `intonation-patterns`

- **Target:** Terminal fall; level or slightly rising continuation in lists and before a following
  clause; rising echo questions [I; GToBI I].
- **Common errors:** fr: rising continuation at every phrase end transfers partly (positive), but
  final fall weak [I]. es, pt-BR: wide pitch range, rise-fall patterns [I]. zh-Hans: tones over-
  ride the phrase contour [I]. hi: rising patterns on focused items carried over [I]. en: close
  (positive) [I].
- **Minimal pairs:** labels only: one-word answer with fall (final) vs level (more to come) [I].
- **Scoring:** Not visible to transcript matching; feedback only (MAP §4 judgement).
- **Sources:** GToBI [I]; DA [I]; MAP §4 [V-doc].

### `contrastive-focus-accent`

- **Target:** Moving the main accent to the word that is contrasted or corrected; accented
  particles with their own meaning (accented *doch*, *ja*, *schon*, *auch*) vs the unaccented
  modal use [I].
- **Common errors:** fr, es, pt-BR: contrast by word order or cleft instead of accent; accent left
  at phrase end [I]. zh-Hans: contrast by particles or word order; little pitch expansion [I].
  hi: focus particles (*hī*, *bhī*) used instead of accent; transfer to German *auch* partly
  positive [I]. en: similar mechanism (positive) [I].
- **Minimal pairs:** single words said accented vs unaccented: *doch*, *ja*, *schon* [I].
- **Scoring:** Not visible to transcript matching [I]. Test as comprehension (which meaning was
  meant?) in listening items; production feedback only.
- **Sources:** HW (modal particles, map) [I]; DA [I]; MAP [V-doc].

### `variable-prefix-stress`

- **Target:** Prefix *über-*, *unter-*, *um-*, *durch-* (and *wieder-*) stressed when separable,
  unstressed when inseparable, with different meanings [V, secondary: WP for the rule and
  *umschreiben*].
- **Common errors:** all native languages: stress by habit on one pattern; es, pt-BR, fr: stress
  placed later; en: stress on the stem by analogy with English verbs [I].
- **Minimal pairs:** *umschreiben* (rewrite, prefix stress) – *umschreiben* (paraphrase, stem
  stress) [V, secondary: WP]; *übersetzen* (ferry across – translate), *umfahren* (knock down –
  drive round), *wiederholen* (fetch back – repeat), *durchschauen* [I].
- **Scoring:** Not visible to transcript matching (same spelling) [I]. Test via meaning choice in
  listening; production feedback only until prosody scoring exists (D8).
- **Sources:** WP [V, secondary]; DA [I]; MAP [V-doc].

### `expressive-intonation`

- **Target:** Pitch range, accent shape and timing for surprise, irony, impatience and emphasis;
  accented and unaccented particles (*ja*, *doch*, *halt*, *eben*, *mal*) [I].
- **Common errors:** all: native expressive contours transferred (e.g. es and pt-BR wide rises,
  zh-Hans flattened by tones, fr phrase-final rises); particles accented where they should be
  weak [I].
- **Minimal pairs:** single words with contrasting contours: *so* (fall: conclusion; rise: query),
  *ja* (neutral vs surprised rise-fall) [I].
- **Scoring:** Not scored; feedback only (MAP §4 judgement). Listening items ask what attitude was
  meant.
- **Sources:** GToBI [I]; HW [I]; MAP [V-doc].

### `standard-variety-pronunciation`

- **Target:** Following Austrian and Swiss standard pronunciation: back [ɑ(ː)], voiceless lenes,
  alveolar r, [ɪɡ̊] for *-ig*, [k] for initial *ch* in loans (*China*, *Chemie*), Swiss initial
  stress on loans and Austrian final stress in some (*Kaffee*) [V, secondary: WP for AT vowels,
  lenes, r, *ch*; I for loan stress and *-ig*].
- **Common errors:** (in listening) misparsing [ɪɡ̊] as *-ik*, not recognising [k] in *Chemie*,
  hearing voiceless lenes as fortis (*Dank*/*Tank*) [I].
- **Minimal pairs:** single words in two varieties: *König* ([ç] vs [k]), *Chemie* ([ç]/[k]/[ʃ])
  [V, secondary: WP for *Chemie*], *Büro*, *Kaffee* (stress) [I].
- **Scoring:** Recognition only (map description): scored in listening. In production these forms are accepted,
  never marked wrong (map header) [V-doc: MAP]. Recogniser accuracy on Austrian and Swiss speech
  is not measured [I].
- **Sources:** WP [V, secondary]; MSB [V, secondary: WP]; VWB [I]; MAP [V-doc].

### `prosody-for-precision`

- **Target:** Full control of accent placement, phrasing and melody to signal scope and fine
  meaning differences (e.g. scope of *nur*, *auch*, *nicht* by accent) [I].
- **Common errors:** residual native prosody at C2: flat or over-wide range, accent on the last
  word by default, missing phrasing breaks before subordinate clauses [I].
- **Minimal pairs:** single focus words said with and without accent: *nur*, *auch*, *nicht* [I].
- **Scoring:** Not scored automatically; feedback only. A future LLM-judged reading task would need
  prosody features the recogniser does not output (not measured) [I].
- **Sources:** GToBI [I]; DA [I]; MAP [V-doc].

### `regional-accents`

- **Target:** Following regionally coloured standard speech at natural speed: western (Rhineland,
  west-central) ([ʃ]/[ɕ] for [ç], hypercorrect [ç] for [ʃ]), Berlin and Rhineland [j] for *g*, Saxon, Bavarian,
  Austrian and Swiss accents [V, secondary: WP for the western *ch* merger; others I].
- **Common errors:** (in listening) mishearing merged *ch*/*sch* (*Kirche*/*Kirsche*,
  *Fisch* with [ç]), not recognising southern r and unaspirated stops, lexical regionalisms taken
  for errors [I].
- **Minimal pairs:** *Kirche* – *Kirsche* (merged in the west), *Fisch* [fɪç] (hypercorrect)
  [V, secondary: WP]; *gut* with [j] (Berlin) [I].
- **Scoring:** Recognition only, as listening comprehension; never a production target (the map
  description ends "recognition only") [V-doc: MAP].
- **Sources:** WP [V, secondary]; VWB [I]; MAP [V-doc].

---

## Speech technology notes

Okiri's stack for German, from its own configuration [V-doc: CFG]: text to speech through
ElevenLabs (German is in the Eleven v4 language list read 2026-12-09, and in the cheap Flash v2.5
list used for per-learner text); speech recognition live through Deepgram Nova-3 `multi`
(`recognisers.de = "liveTagged"`), and German is an accepted ElevenLabs Agents language. Nothing
below has been measured on this stack; every item is [I] and "not measured" unless marked.

**Text to speech (what to avoid in content).**
- **Numbers.** German says units before tens (*einundzwanzig*); ordinals are written as a digit and
  a period (*3.*) and must be read with the right case ending (*dritte*, *dritten*), which TTS
  often gets wrong or reads as a cardinal. Dates (*3.10.*), times (*15:30*, *halb vier*), decimal
  commas (*2,5*) and thousand separators (*1.000*) are misread or read the English way. Write
  numbers out in learner content where the spoken form is taught. Not measured.
- **Abbreviations.** *z. B.*, *d. h.*, *usw.*, *bzw.*, *ca.*, *Nr.*, *Str.*, *Hbf.*, *Std.* may be
  spelled out letter by letter or read as a word. Initialisms vary: some are spelled (*ADAC*,
  *BMW*), some read as words (*NATO*). Expand abbreviations in TTS text. Not measured.
- **Homographs and variable stress.** *umfahren*, *übersetzen*, *modern*, *August*, *Tenor*,
  *Montage*, *Weg*/*weg* and similar cannot be voiced right without context; items for
  `variable-prefix-stress` and `word-stress-first-syllable` need checked or forced pronunciations
  (phoneme tags or respelling). Not measured.
- **Compounds.** Long compounds can be mis-segmented (stress or glottal stop at the wrong
  boundary, *Spiegelei*-type). Check every compound used in a pronunciation item by ear.
- **Loanwords and anglicisms.** English loans (*Handy*, *Meeting*, *downloaden*) and French loans
  (*Restaurant*, *Garage*) are voiced with a German or full foreign pronunciation unpredictably;
  `anglicisms-and-denglisch` audio needs a check.
- **Variety.** ElevenLabs German voices are, as far as known, German-German; Austrian and Swiss
  standard voices are not guaranteed. `standard-variety-pronunciation` and `regional-accents`
  need real recordings from the feed (licensed clips) rather than synthetic voices. Not measured.
- **Minimal-pair items.** A TTS voice may blur length and umlaut contrasts in isolated words; each
  minimal-pair item's audio needs an AI listening check (recogniser round trip at minimum) before
  publication.

**Speech recognition (what transcript matching can and cannot trust).**
- **Repair by the language model.** The recogniser writes the most likely word, so learner errors
  in length, umlaut, *ch*, final devoicing and endings are often transcribed as the intended
  word: false passes. This is the main limit of D8 transcript matching for German.
- **Number and format normalisation.** Spoken numbers come back as digits or words depending on
  settings; times, dates and ordinals vary. Normalise both sides before matching.
- **Spelling normalisation.** Match *ß* = *ss* (Swiss spelling), case-insensitively (noun
  capitals). *das*/*dass* is a common transcript confusion and must not count as a
  pronunciation error (they are homophones).
- **Code-switching.** Nova-3 `multi` tags languages per word; German words with English cognates
  (*Hand*, *Arm*, *Name*, *Bus*) may be tagged English when the learner's accent is strong, and
  anglicisms may come back in English spelling. Not measured.
- **Accents.** Recognition accuracy for learners with es, pt-BR, zh-Hans or hi accents, and for
  Austrian and Swiss speakers, is not measured. Southern and alveolar r, voiceless *s* and *-ig*
  as [ɪɡ̊] are accepted by policy and should not cause failures; whether the recogniser copes is
  not measured.
- **Spelled letters** (`alphabet-and-spelling-aloud`) and single-word utterances are the weakest
  case for any recogniser (no context); use listening items or longer prompts. Not measured.
- **Reduced speech in the feed.** Feed transcripts (native or machine) normalise reductions and
  dialect to standard spelling; clip difficulty scores should not treat a normalised transcript
  as evidence that the speech was standard. Not measured.
