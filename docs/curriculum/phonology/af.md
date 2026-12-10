# Afrikaans (af): pronunciation and phoneme notes

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It implements `docs/languages/STANDARD.md` §2.3 for Afrikaans and goes deeper than the map's
"Pronunciation inventory notes" (`docs/curriculum/af.md` §4), which it supersedes as the working
reference for the pronunciation card. It names sounds with IPA, labels and single words only; it
contains no target-language example sentences.

```gate
language: af
variety: Standard Afrikaans (Standaardafrikaans), educated speech as heard on RSG and kykNET, AWS 2017 spelling (map header)
inventory_source: Wissing, D., "Afrikaans phonology – segment inventory", Taalportaal, v1.0 May 2020 (https://www.taalportaal.org/taalportaal/topic/pid/topic-14610909940908011) [V, outline and authorship read 2026-12-09]; phoneme tables as summarised from Wissing 2016, Donaldson 1993 and Lass 1987 in Wikipedia "Afrikaans phonology" (https://en.wikipedia.org/wiki/Afrikaans_phonology) [V, secondary, read 2026-12-09]; Donaldson, A Grammar of Afrikaans (1993), ch. 1 "Pronunciation", pp. 1–35 [I, not read]
pronunciation_concepts: 20
```

**Sources used in this file** (keys used in the tags below):
- **TP**: Wissing, Daan. "Afrikaans phonology – segment inventory." *Taalportaal*, Dutch Language
  Institute, version 1.0, May 2020,
  https://www.taalportaal.org/taalportaal/topic/pid/topic-14610909940908011 (marked "This is a
  beta version" on the page). Read 2026-12-09: the
  page's outline (vowels /i y e ø ɛ ɑ a ɔ u ə œ/, plus /o/ among "the diphthongised long vowels
  /e/, /ø/ and /o/", diphthongs /əi œy œu/, consonants /p b t d k g
  m n ŋ r l s x f v ɦ j ʋ/), author and version. The per-segment subpages were not read. [V]
- **WP**: Wikipedia, "Afrikaans phonology", https://en.wikipedia.org/wiki/Afrikaans_phonology,
  read 2026-12-09. A secondary source; it summarises Wissing (2016, Taalportaal), Donaldson (1993),
  Lass (1984, 1987), De Villiers (1976), Collins and Mees (2003) and Coetzee et al. (2018). Facts
  taken from it are tagged [V, secondary: WP]. Example words quoted from it are tagged the same way.
- **DON**: Donaldson, Bruce C. (1993). *A Grammar of Afrikaans*, ch. 1 "Pronunciation",
  pp. 1–35. Berlin: Mouton de Gruyter. ISBN 978-3-11-013426-1. Not read today. [I]
- **COE**: Coetzee, A. W.; Beddor, P. S.; Shedden, K.; Styler, W.; Wissing, D. (2018). "Plosive
  voicing in Afrikaans: Differential cue weighting and tonogenesis." *Journal of Phonetics*. Known
  only through WP. [V, secondary: WP]
- **JIPA check**: a Crossref search of *Journal of the International Phonetic Association* titles
  (ISSN 0025-1003) for "Afrikaans Illustrations of the IPA" on 2026-12-09 returned no Afrikaans
  illustration (https://api.crossref.org/works). [V] That none exists at all is [I].
- **AWS**: *Afrikaanse Woordelys en Spelreëls*, 11th ed., 2017 [V-doc: `docs/curriculum/af.md` §7,
  itself V, secondary].
- **BRIEF**: `docs/languages/af.md` (readiness brief; its own sources S1–S16). [V-doc]
- **MAP**: `docs/curriculum/af.md`. [V-doc]

---

## Inventory

**Approach.** Phonemes in slashes, main allophones in brackets. Where scholars disagree on the
symbol (several Afrikaans vowels have been transcribed in three or four ways), the table follows
WP, and the alternative is noted. Okiri's pronunciation card uses these symbols internally only;
learners see spelling and plain-language labels *(judgement)*.

### Monophthongs

Source: WP "Monophthong phonemes" table, citing Wissing 2016 [V, secondary: WP]. Parentheses mark
marginal phonemes (few words, loans or allophones).

| | Front unrounded | Front rounded | Central | Back rounded | Back (open) |
|---|---|---|---|---|---|
| Close | /i/ (/iː/) | /y/ (/yː/) | | /u/ (/uː/) | |
| Mid | /ɛ/ (/ɛː/) | | /ə/ (/əː/) · /œ/ (/œː/) | /ɔ/ (/ɔː/) | |
| Near-open | (/æ/, /æː/) | | | | |
| Open | /a/ | | | | /ɑː/ |

Main allophones and facts a learner hears [all V, secondary: WP]:
- /y/ tends to merge with /i/ as [i]; /u/ is weakly rounded.
- /ɛ, ɛː, ɔ, ɔː/ vary between mid and close-mid ([e, eː, o, oː]).
- /œ/ is weakly rounded and many speakers merge it with /ə/, even in formal speech (noted since
  the 1920s). Okiri accepts both *(judgement)*.
- /a/ is open near-front (older sources: [ɐ] or [ä]); /ɑː/ is open back or near-back, rounded
  [ɒː] for some younger northern speakers.
- Close vowels are phonetically long before /r/; /iː/ and /uː/ are phonemic only in *spieël* and
  *koeël*.
- /ɛ/–/ɛː/ contrast: WP gives a single minimal pair, *pers* – *pêrs*; before /rt, rd, rs/ the short–long
  contrast of /ɛ/ and /ɔ/ is neutralised to the long vowel. The pair conflicts with that
  neutralisation note and with current spelling [I, disputed: WP after Donaldson 1993 gives *pers* – *pêrs* 'press – purple'; af.wiktionary gives *pers* /pɛrs/ for both 'press' and 'purple' (https://af.wiktionary.org/wiki/pers, read 2026-12-09); owner check against AWS 2017 or the WAT, map §6], so it is not used in teaching or scoring
  until checked (resolver, 2026-12-09).
- /æ/ occurs in a few English loans (*pêl*) and as a regional allophone of /ɛ/ before /k, χ, l, r/
  (former Transvaal and Free State).
- Unstressed *a* can be a schwa (*vanaand*).
- Short /a/ and long /ɑː/ vary in some words (*hamer*; *aan* with short /a/ is standard).

Nasalised vowels (from /ns/, see `nasal-vowels-before-s`): [ãː, ɑ̃ː, ɛ̃ː, ɔ̃ː, (œ̃ː)]; Collins and
Mees analyse short /ɑ̃, ɛ̃, ɔ̃/ as phonemes [V, secondary: WP].

### Diphthongs

Source: WP "Diphthong phonemes" table and its example words [V, secondary: WP]; TP lists /əi/,
/œy/, /œu/ as the diphthongs and treats spelled *ee*, *eu*, *oo* as "diphthongised long vowels"
/e/, /ø/, /o/ [V: TP outline].

| Spelling | Phoneme (WP) | Alternative symbol | WP example |
|---|---|---|---|
| *ee*, *eë* | /ɪə/ | /e/ (TP), [eə] or [iə] (DON) | *weet*, *reël* |
| *oo* | /ʊə/ | /o/ (TP), [oə] or [uə] (DON) | *brood* |
| *eu* | /ɪø/ (/ʏə/ in WP's comparison table) | /ø/ (TP), [øə] (DON) | *seun* |
| *ei*, *y* | /əɪ̯/ | [æɛ̯] (Wissing's measurement: 65% diphthongal) | *hy* |
| *ui* | /œɪ̯/ | /œy/ (TP) | *huis* |
| *ou* | /œʊ̯/ | /œu/ (TP), older [ou] | *koud* |
| *ai* | /aɪ̯/ | | *baie* |
| *oi* (loans) | /ɔɪ̯/ | | *goiing* |

"Long diphthongs" (vowel + glide): *ieu* /iu/, *oei* /ui/, *ooi* /oːi/, *eeu* /eu/ (said like *ieu*),
*aai* /ɑːi/ [V, secondary: WP].

Realisation of /ɪə, ʊə/ varies: falling or rising diphthongs, two short vowels, or short or
half-long monophthongs [ɪ, ʊ] in weakly stressed syllables; Boland speakers may use monophthongs
[V, secondary: WP, after Lass 1987, Donaldson 1993, De Villiers 1976]. The older monophthongal
[eː, øː, oː] is described as at least partly outdated [V, secondary: WP]. The taught target is the
gliding standard (MAP `diphthongs`).

Diminutive "false diphthongs": before the diminutive *-tjie* / *-ie* /ki/, the vowel of a
monosyllabic noun becomes a closing diphthong, and /ɛn, ən, œn, ɔn, an/ become diphthong + [ɲ]
[V, secondary: WP]. This is why *puntjie* and *puintjie* nearly merge [V, secondary: WP].

### Consonants

Source: WP "Consonant phonemes" table [V, secondary: WP]; cross-checked against the consonant list
in the TP outline [V: TP], which writes the dorsal fricative /x/ and the labial approximant /ʋ/.

| | Labial | Alveolar | Postalveolar | Dorsal | Glottal |
|---|---|---|---|---|---|
| Nasal | m | n | | ŋ | |
| Plosive, voiceless | p | t | tʃ | k | |
| Plosive, voiced | b | d | (dʒ) | (ɡ) | |
| Fricative, voiceless | f | s | ʃ | χ (TP: /x/) | |
| Fricative, voiced | v (TP: /ʋ/) | (z) | (ʒ) | | ɦ |
| Approximant | (w) | l | j | | |
| Trill | | r | | | |

Main allophones [all V, secondary: WP]:
- All word-final obstruents are devoiced (`final-devoicing`).
- /p, t, k, tʃ/ are unaspirated.
- /χ/ is most often uvular, a fricative [χ] or a voiceless trill [ʀ̥] (the trill especially
  word-initially before a stressed vowel); velar [x] occurs in a few very formal styles and rarely
  before front vowels.
- /ɡ/ occurs mostly in loans, and as an allophone of /χ/ between /r/ and schwa (*berg* – *berge*).
- /v/ is described by some as an approximant [ʋ]; [w] is its allophone after obstruents (*kwaad*).
- /dʒ, z, ʒ/ occur only in loans (*budjie*, *Zoeloe*, *visueel*).
- /k/ is fronted before front vowels and in diminutives in *-djie*, *-tjie*.
- /n/ assimilates to [m] or [ɱ] before labials and to [ŋ] before /k, χ/.
- /l/ is velarised [ɫ], most audibly after vowels.
- /r/ is an alveolar trill [r] or tap [ɾ]; in parts of the former Cape Province it is uvular, a
  trill [ʀ] (also tapped) or a fricative [ʁ].
- /ɦ/ is voiced (breathy) and is pronounced (*huis*).

### Tone and pitch

Afrikaans has no lexical tone or pitch accent [I: DON]. One change in progress is relevant:
studies report that the voicing contrast of word-initial plosives (*b* vs *p*, *d* vs *t*) is
turning into a pitch difference on the following vowel, most among younger and female speakers
[V, secondary: WP citing COE]. Okiri does not teach this; it matters for scoring (see
`final-devoicing` and Speech technology notes).

---

## Sound and spelling

Afrikaans spelling (AWS 2017) is close to phonemic and far more regular than English; most traps
are letters that differ from English or Dutch values [I].

**Vowel letters and syllable type** [I: DON; AWS rules as known to the author]:
- A single vowel letter in a closed syllable is short (*kat*, *bed*, *bok*); a doubled letter
  spells the long vowel in a closed syllable (*kaart*, *weet*, *brood*); in an open syllable the
  single letter is long (plural pairs such as *maan* – *mane*). A consonant is doubled to keep a
  vowel short before an ending (*kat* – *katte*).
- *i* in a closed syllable is a schwa, not [ɪ]: *kind* /kənt/ [V, secondary: WP]. *ie* is /i/
  (*dief*) [V, secondary: WP].
- *e* is /ɛ/ in stressed closed syllables and /ə/ unstressed; *ee* is /ɪə/ (`diphthongs`).
- *u* is /œ/ (often [ə]); *uu* is /y/ [V, secondary: WP].
- *oe* is /u/ (*boek*) [V, secondary: WP]; *oo* is /ʊə/.
- *ei* and *y* spell the same sound /əɪ̯/ (*hy*) [V, secondary: WP]; spelling must be learnt word
  by word [I].
- *ui* /œɪ̯/, *ou* /œʊ̯/, *eu* /ɪø/, *ai* /aɪ̯/; long diphthongs *aai*, *ooi*, *oei*, *eeu*, *ieu*
  [V, secondary: WP].

**Diacritics** [I: AWS as known; examples V, secondary: WP]:
- Circumflex (*ê, ô, û, î*) marks a long, often open vowel: *sê*, *rûe*, *wîe*. It
  distinguishes *se* (possessive particle) from *sê* [I]. (*pêrs* is not used here: [I, disputed: WP after Donaldson 1993 gives *pers* – *pêrs* 'press – purple'; af.wiktionary gives *pers* /pɛrs/ for both 'press' and 'purple' (https://af.wiktionary.org/wiki/pers, read 2026-12-09); owner check against AWS 2017 or the WAT, map §6].)
- Diaeresis (*ë, ï, ö, ü*) marks a new syllable: *reël*, *spieël*, *koeël*, and many plurals
  (*-ë*) [I].
- Acute accent marks emphasis in writing (*dié*, *én*) and some loans [I].
- The apostrophe in *'n* (the indefinite article, a schwa) and in contractions; at the start of a
  sentence the word after *'n* is capitalised, not *'n* itself [I: AWS rule as known].
- Typed answers without diacritics get a gentle note, not a fail (MAP header) [V-doc: MAP].

**Consonant letters** [V, secondary: WP, except where marked]:
- *g* is /χ/ (*goed*); *ch* in loans; *g* as /ɡ/ only after *r* before schwa and in loans; *ng*
  /ŋ/, *nk* /ŋk/ [I].
- *v* is /f/ in native words (*vier*); *w* is /v/ (*water*), [w] after a consonant (*kwaad*); *v*
  may be /v/ in some loans (*visueel*).
- *j* is /j/ (*ja*) [I]; *sj* is /ʃ/ (*Sjina*); *tj* in loans and names is /tʃ/, but the
  diminutive *-tjie* is [ki] or [ci].
- *sk* is /sk/ (*skool*), never [sx] as in Dutch.
- *-sie* /si/ (*aksie*), where Dutch writes *-tie*.
- *z* only in loans (*Zoeloe*); native words write *s* (*suid*).
- *h* is pronounced, voiced [ɦ] (*huis*).
- Final *d*, *b* and *g* are written but devoiced (*hond*, *goed*) [I for the examples].
- *ae* is [ɑː] or [ɑːɦə].

**Irregular or unpredictable spellings** [I]: *ei* vs *y*; *v* vs *f* (both /f/: *vier*, *fiets*);
loans that keep foreign spelling and sound (English words in everyday Afrikaans); names. The
article *'n* and the numeral *een* differ in spelling and sound (`schwa-and-weak-n`).

---

## Prosody

**Word stress** [I: DON]:
- Native simple words: stress on the root, usually the first syllable (*tafel*, *water*).
- Prefixes *be-*, *ge-*, *ver-*, *ont-*, *her-* are unstressed; the root takes the stress.
- Separable particles take the stress (*opstaan*, *aankom*); inseparable prefixed verbs stress
  the root; a few verbs differ only by stress (`compound-and-prefix-stress`).
- Compounds: main stress on the first element in most noun compounds.
- Loans from French, Latin and Dutch often keep final or penultimate stress (*hotel*, *musiek*,
  *universiteit*); suffixes such as *-eer*, *-ie* (in *-sie*), *-teit*, *-is* attract or fix
  stress.
- Stress is free in the sense that it is not fixed to one syllable for all words, so it is learnt
  with each loan [I].

**Rhythm** [I]: stress-timed, like Dutch and English; unstressed syllables reduce to schwa
(`schwa-and-weak-n`, `weak-forms`).

**Tone**: none lexically (see Inventory, Tone and pitch) [I: DON]. The tonogenesis reported by
COE concerns pitch after initial plosives, not word tone [V, secondary: WP].

**Intonation** [I: DON; no instrumental source read today]:
- Statements: falling at the end.
- Yes/no questions (verb first) and statement-form questions: rising at the end.
- Question-word questions: usually falling; rising makes them friendlier or an echo.
- Lists and unfinished clauses: level or slightly rising (continuation).
- The sentence-final *nie* of double negation is unstressed and low, so the melody falls on the
  last stressed word before it [I].
- Focus: the main accent moves to the word contrasted or corrected (`contrastive-focus-accent`).
- Tags such as *nè* and *hè* rise [I].

---

## Connected speech

All items below concern recognition first; production is taught from A2 (`weak-forms`,
`nasal-vowels-before-s`) and fast-speech reductions are recognition-only at B1 (MAP
`connected-speech-reductions`).

- **Final devoicing** across the board, also inside phrases [V, secondary: WP]; a final consonant
  may be revoiced before a voiced sound in the next word [I].
- **Nasal place assimilation**: /n/ to [m] or [ɱ] before labials, to [ŋ] before /k, χ/
  [V, secondary: WP].
- **n-deletion with nasalisation before s**: *dans* [dãːs] is the norm in monosyllables; *mens*
  [mɛ̃ːs]; *spons* [spɔ̃ːs]; common words such as *Afrikaans* vary, rarer words keep [n]; *guns*
  more often keeps [n] [V, secondary: WP]. Also before *f* (MAP), not checked [I].
- **Hiatus and g-loss**: historic intervocalic *g* has dropped in many words [I] (spelling
  alternations such as *dag* – *dae*, *oog* – *oë*, *hoog* – *hoë* are listed on the grammar page: [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]); the hiatus is filled by a
  weak [ɦ] or glide in some sequences (*ae*, *ûe*, *wîe*) [V, secondary: WP].
- **Diminutive diphthongisation** before *-tjie* / *-ie* (see Inventory) [V, secondary: WP].
- **Vowel shortening** of long *aa* in frequent words (*aan* with short /a/ is standard) [V,
  secondary: WP].
- **Weak forms** [I: DON]: *'n* is always [ə]; unstressed *die* reduces towards [di] or [də];
  *het*, *is*, *nie* lose stress and may lose their vowel or consonant in fast speech; written
  informal contractions reflect this (*dis*, *hy's*, *ek's*) [I].
- **Final t after consonants**: *t* after *s*, *f*, *g* (*-st*, *-ft*, *-gt*) is often dropped in
  speech, and historic final *t* is already gone in the spelling of many words (Dutch *best*,
  Afrikaans *bes*) [V, secondary: WP for the spelling; I for the speech process].
- **English and Afrikaans mixing**: switches inside a phrase keep each language's sounds; learners
  hear English words with Afrikaans r and vowels and vice versa (MAP
  `english-in-everyday-afrikaans`) [I].

---

## Varieties

**Taught**: Standard Afrikaans as above (gate block) [V-doc: MAP]. Reference recordings are standard
(BRIEF: all six ElevenLabs library voices are `af-standard`) [V-doc: BRIEF].

**Accepted in grading, taught for recognition** (MAP header) and what a learner hears:

| Variety or group | Sound features | Evidence |
|---|---|---|
| Standard, northern (former Transvaal, Free State) | [æ] for /ɛ/ before /k, χ, l, r/; rounded [ɒː] for /ɑː/ among some younger speakers | [V, secondary: WP] |
| Boland (Western Cape interior) | Monophthongs for *ee*, *oo* ([iː, uː] or [ɪ, ʊ]) | [V, secondary: WP, after Lass, Donaldson, De Villiers] |
| Swartland, Malmesbury and parts of the former Cape Province | Uvular r, trill or fricative (*bry*) | uvular r in the former Cape Province [V, secondary: WP]; the name *bry* and the Swartland/Malmesbury localisation [I] |
| Kaaps (Cape Town communities) | Frequent English-Afrikaans mixing in phonology and vocabulary; vowel and intonation differences from the standard; the author does not reliably know the segmental details | [I]; to document from the *Kaaps Woordeboek* team's published material (MAP §7) |
| Northern Cape (Orange River) Afrikaans | Distinct vowels and intonation; details not known reliably to the author | [I] |
| Namibian Afrikaans | Close to the standard in sound, with lexical differences | [I] |
| General, all groups | /œ/–/ə/ merger; unrounded onset of *ui* (merging towards *y*, judged non-standard); short /a/ in some *aa* words | [V, secondary: WP] |
| Younger speakers | Initial *b/p*, *d/t* distinguished partly by pitch | [V, secondary: WP citing COE] |

Policy (MAP; *judgement*): no regional or community feature is marked wrong in speech; none is
taught for production. Kaaps is never imitated with TTS (BRIEF) [V-doc: BRIEF]; Kaaps and regional
listening material at C1 comes from real recordings.

---

## Concept notes

### `g-sound`

- **Target:** Spelled *g* (and *ch* in loans) as a voiceless back fricative: uvular [χ] (standard,
  most speakers) or velar [x]; word-initially often a voiceless uvular trill [ʀ̥]. Never a plosive
  [ɡ] except after *r* before schwa and in loans [V, secondary: WP].
- **Common errors:** en: plosive [ɡ] from English spelling (the main intelligibility issue [I]);
  or [h]. es: Spanish *j* [x] is close and acceptable (positive) [I]. zh-Hans: pinyin *h* [x] is
  close (positive) [I]. hi: [ɡ] from Devanagari habits; [ɣ] or [x] known from Urdu loans helps
  [I]. pt-BR: the Brazilian *rr* / initial *r* [x]~[h] helps; risk of [h] that is too weak [I].
  fr: [ɡ]; the French uvular *r* [ʁ] is a good starting point, unvoiced [I].
- **Minimal pairs:** *gat* – *kat* (hole – cat) [I]; *goed* – *hoed* (good – hat) [I]; Alternation *berg* [χ] – *berge* [ɡ]
  [V, secondary: WP].
- **Scoring:** Transcript matching catches [ɡ] or [k] only when it turns the word into another
  word the recogniser knows (*gat* heard as *kat*); [h] for [χ] usually still transcribes as the
  intended word, so it is not caught. Uvular vs velar is never scored. Phoneme-level scoring
  (MMS/Omnilingual, BRIEF §4) is planned, not built [V-doc: BRIEF; D8 in
  `docs/curriculum-map.md`].
- **Sources:** WP [V, secondary]; TP outline lists the dorsal fricative /x/ [V]; DON pp. 13–15
  [I]; native-language notes [I].

### `r-sound`

- **Target:** Alveolar trill [r] or tap [ɾ] in all positions, including after vowels (Afrikaans is
  not r-dropping) [V, secondary: WP; non-dropping I]. Uvular [ʀ] or [ʁ] accepted (MAP).
- **Common errors:** en: approximant [ɹ], and dropping r after vowels (non-rhotic English) [I].
  es: trill and tap match (positive) [I]. zh-Hans: retroflex pinyin *r* or [l] [I]. hi: Hindi
  tap/trill matches (positive) [I]. pt-BR: [x]/[h] for initial r or a retroflex/approximant coda
  r in some accents [I]. fr: uvular [ʁ], accepted (MAP) [V-doc: MAP].
- **Minimal pairs:** *ry* – *ly* (ride – suffer) [I]; *rok* – *lok* (dress – lure) [I].
- **Scoring:** Transcript matching catches r/l confusions that create another word and a dropped
  r only where it changes the word; trill vs approximant is invisible in a transcript.
  Intelligibility only; uvular never marked wrong (MAP §4) [V-doc: MAP].
- **Sources:** WP [V, secondary]; TP outline "The trill /r/" [V]; DON [I]; MAP §4 policy [V-doc].

### `vowels-and-length`

- **Target:** The short vowels /i, y, u, ɛ, ə, œ, ɔ, a/ against long /ɑː/ and the long open
  *ê* /ɛː/ and *ô* /ɔː/; long *ee*, *oo*, *eu* as glides (`diphthongs`); *i* in closed syllables
  as schwa; spelled length rules (Sound and spelling) [V, secondary: WP; I for teaching order].
- **Common errors:** en: [ɪ] for *i* in *kind* instead of schwa; English diphthongs for *a* and
  *o*; tense vs lax rather than long vs short [I]. es: five-vowel system, so /ə/, /œ/, /y/ and
  length are new; *e* and *ê* merged [I]. zh-Hans: length not phonemic; /œ/ and /y/ partly known
  from pinyin *ü* (positive for /y/) [I]. hi: length is phonemic in Hindi (positive), but
  qualities differ; schwa known from Hindi (positive) [I]. pt-BR: open/closed *e*, *o* familiar
  (positive for *ê*, *ô*); no length; final unstressed vowel raising must not carry over [I]. fr:
  /y/, /œ/, /ə/ familiar (positive); no phonemic length in French [I].
- **Minimal pairs:** *man* – *maan* (man – moon) [I]; *tak* – *taak* (branch – task) [I];
  *se* – *sê* (/sə/ – /sɛː/, possessive particle – say) [I]; *kat* [a] – *kaart* [ɑː] (cat – map;
  near pair, adds r) [V, secondary: WP]. (*pers* – *pêrs* removed 2026-12-09: [I, disputed: WP after Donaldson 1993 gives *pers* – *pêrs* 'press – purple'; af.wiktionary gives *pers* /pɛrs/ for both 'press' and 'purple' (https://af.wiktionary.org/wiki/pers, read 2026-12-09); owner check against AWS 2017 or the WAT, map §6].)
- **Scoring:** Transcript matching catches length errors only in true minimal pairs (*man* heard
  as *maan*). Quality errors that do not change the word (English [ɪ] in *kind*) pass. Because
  *se* – *sê* differ only in a diacritic, the transcript comparison must not strip diacritics
  for this concept *(judgement)*.
- **Sources:** WP monophthong table and notes [V, secondary]; TP outline [V]; DON pp. 2–8 [I].

### `diphthongs`

- **Target:** *ei* = *y* /əɪ̯/ (one sound, two spellings); *ui* /œɪ̯/; *ou* /œʊ̯/; *eu* /ɪø/;
  *ee* /ɪə/ and *oo* /ʊə/ as centring glides in the standard; long diphthongs *aai*, *ooi*,
  *oei*, *eeu*, *ieu* [V, secondary: WP].
- **Common errors:** en: English [eɪ] for *ee* and [oʊ] for *oo*; [aɪ] for *y* (reading *y* as
  in English *my*); *ui* as English [uː] or [wiː] [I]. es: *ui* as Spanish [wi]; *ei* as Spanish
  [ei] (close; acceptable) [I]. zh-Hans: *ou* as pinyin *ou* [oʊ] (close) [I]. hi: monophthongs
  [eː], [oː] for *ee*, *oo* (the older standard, accepted with a note) [I]. pt-BR: *ou* as [o];
  *ei* as [e] (monophthongised as in Brazilian speech) [I]. fr: *ui* as French [ɥi]; *ou* as [u]
  (reading French spelling); *eu* as [ø] monophthong (accepted, older standard) [I].
- **Minimal pairs:** *by* – *bui* (bee – mood) [I]; *brood* – *bruid* (bread – bride) [I];
  *sy* – *sou* (she – would) [I]; *neus* – *nies* (nose – sneeze) [I]; *puntjie* – *puintjie*
  (point – rubble; near-merger, recognition only) [V, secondary: WP].
- **Scoring:** Transcript matching catches diphthong swaps that make another word (*by*/*bui*);
  *ei*/*y* spelling choice is a writing issue, not speech. Monophthongal [eː, oː] usually still
  transcribes as the intended word: not caught, and accepted (older standard) *(judgement)*.
- **Sources:** WP diphthong table and notes after Lass 1987, Donaldson 1993 [V, secondary]; TP
  outline lists /əi/, /œy/, /œu/ and diphthongised long /e ø o/ [V]; DON pp. 8–12 [I].

### `letters-v-w-j`

- **Target:** Spelling-to-sound values, not new sounds: *v* = [f] in native words; *w* = [v]
  ([w] after a consonant, *kwaad*); *j* = [j] [V, secondary: WP; j: I].
- **Common errors:** en: [v] for *v*, [w] for *w*, [dʒ] for *j* (English letter values) [I]. es:
  *v* as [b]/[β]; *j* as [x] (Spanish letter values) [I]. zh-Hans: *j* as pinyin [tɕ]; *w* as
  [w] [I]. hi: *v*/*w* merged in Hindi [ʋ] (positive for *w*); *j* as [dʒ] [I]. pt-BR: *j* as
  [ʒ]; *w* as [w] [I]. fr: *j* as [ʒ]; *w* as [w] or [v] [I].
- **Minimal pairs:** *fyn* – *wyn* (fine – wine) [I]; *jaar* – *gaar* (year – done/cooked) [I];
  *vier* – *fier* (four – proud) are homophones, both [fir] [I].
- **Scoring:** Transcript matching catches [w]-for-*w* only if the recogniser hears a different
  word, which is rare; [dʒ] for *j* often yields a non-word, caught as a mismatch. Read-aloud
  items are better checked by listening tasks than by speech scoring *(judgement)*.
- **Sources:** WP consonant notes and Dutch–Afrikaans comparison [V, secondary]; AWS [I]; DON [I].

### `schwa-and-weak-n`

- **Target:** Unstressed *e* (and *i* in closed syllables) as schwa [ə]; the article *'n* as [ə]
  alone, never [ən] or [æn] [V, secondary: WP for schwa values; I for *'n*].
- **Common errors:** en: *'n* as English "an" or "un"; full vowels in unstressed syllables
  (spelling pronunciation) [I]. es: full [e] for every *e* [I]. zh-Hans: schwa close to pinyin
  *e* (positive), but final *-e* syllables dropped or stressed [I]. hi: schwa familiar (positive)
  [I]. pt-BR: final *-e* as [i] (Brazilian raising) [I]. fr: French schwa known (positive) but
  dropped where Afrikaans keeps it [I].
- **Minimal pairs:** *'n* [ə] – *een* [ɪən] (a – one) [I]; *'n* – *en* (a – and; *en* is [ɛn] or
  reduced [ən]) [I].
- **Scoring:** Transcript matching cannot hear schwa quality; it catches *'n* said as *een* (a
  different word). *'n* said as "an" may be transcribed as *en*, which is ambiguous; flag, do not
  fail *(judgement)*.
- **Sources:** WP vowel notes [V, secondary]; TP outline "central vowels /ə/ and /œ/" [V]; DON
  [I].

### `final-devoicing`

- **Target:** Word-final *d*, *b*, *g* (and any obstruent) voiceless: *hond* ends in [t]; final
  *g* is [χ] [V, secondary: WP]. Plosives in general unaspirated [V, secondary: WP].
- **Common errors:** en: voiced final [d] and [b]; aspirated [pʰ tʰ kʰ] at the start of words [I].
  es: final consonants weakened or dropped [I]. zh-Hans: inserted vowel after the final
  consonant, or the consonant dropped [I]. hi: aspirated or retroflex stops carried over; final
  voicing kept [I]. pt-BR: epenthetic [i] after final consonants [I]. fr: voiced finals kept
  [I].
- **Minimal pairs:** Final devoicing creates homophones, so the learner contrasts are
  alternations: *hond* [t] – *honde* [d] [I]; *berg* [χ] – *berge* [ɡ] [V, secondary: WP]. No
  word pair distinguishes final [d] from [t] in the standard (both are [t]) [I].
- **Scoring:** Not catchable by transcript matching: a voiced final still transcribes as the
  intended word. Inserted vowels sometimes produce a different word and are then caught.
  Aspiration is feedback only (MAP §4) [V-doc: MAP].
- **Sources:** WP obstruent notes [V, secondary]; TP outline (the Dutch side of Taalportaal lists
  Final devoicing as a process; the Afrikaans process pages were not read) [V]; DON pp. 13–15 [I].

### `alphabet-and-spelling-aloud`

- **Target:** Letter names in the Afrikaans values (the vowels a, e, i, o, u said with their
  Afrikaans sounds; *g* named with [χ]; *j* named "jee" [I]; *v* named "vee" with [f] [I]); how to
  name the diacritics (*kappie* for the circumflex, *deelteken* for the diaeresis, *aksent* for
  the acute) [I]; the symbols needed to spell an email address (*@* is often *by* or the English
  "at"; *punt* for the dot) [I].
- **Common errors:** en: English letter names (especially *a*, *e*, *i*, *g*, *j*, *y*) [I]. es,
  pt-BR, fr: their own letter names, often close for vowels, misleading for *g*, *j*, *h*, *w*
  [I]. zh-Hans: English letter names learnt at school [I]. hi: English letter names [I].
- **Minimal pairs:** Letter names that learners confuse: *e* – *i*, *g* – *h*, *v* – *f* [I];
  spelled words that differ only by a diacritic: *se* – *sê* [I] (*pers* – *pêrs* removed
  2026-12-09, disputed; see `vowels-and-length`).
- **Scoring:** Transcript matching of single letters is unreliable for any recogniser (short,
  out-of-context sounds) *(judgement; not measured)*; check spelling-aloud through
  listen-and-type items instead.
- **Sources:** AWS [I]; letter names and diacritic names [I], to verify against AWS or the WAT;
  the *pers* entry of af.wiktionary [V, read 2026-12-09] for the removed pair.

### `question-intonation`

- **Target:** Rise at the end of yes/no questions (verb first) and of statement-form questions;
  fall at the end of neutral question-word questions [I: DON].
- **Common errors:** en: similar system (positive); risk of uptalk on statements [I]. es, pt-BR,
  fr: similar rise on yes/no questions (positive); French learners may rely on rise alone without
  verb-first order [I]. zh-Hans: questions marked by particles, not pitch; learners may keep
  lexical tones on Afrikaans words [I]. hi: yes/no questions with *kyā* or a rise; rise is
  familiar [I].
- **Minimal pairs:** Not a word-level contrast. Melody labels on the same word string: fall
  (statement) – rise (question). Single-word cue: *ja* falling (assent) – *ja* rising (query or
  "yes?") [I].
- **Scoring:** Transcript matching cannot see intonation at all. Feedback only (MAP §4)
  [V-doc: MAP]; the comprehension side is testable by listening items (is it a question?).
- **Sources:** DON [I]; MAP §4 [V-doc]. No instrumental study of Afrikaans intonation read today.

### `nasal-vowels-before-s`

- **Target:** In *ns* after a vowel, *n* is replaced by nasalisation and lengthening: *dans*
  [dãːs], *mens* [mɛ̃ːs], *spons* [spɔ̃ːs]; common *Afrikaans* either way; rare words keep [n]
  [V, secondary: WP]. Both forms accepted (MAP).
- **Common errors:** en: always a full [n] (accepted, but sounds bookish in common words); no
  nasal vowel [I]. es: full [n] (accepted) [I]. zh-Hans: [n] said, or nasal coda [ŋ] [I]. hi:
  nasal vowels exist in Hindi (positive) [I]. pt-BR: nasal vowels exist (positive) [I]. fr:
  nasal vowels exist (positive); risk of French vowel qualities [ɑ̃] for [ãː] [I].
- **Minimal pairs:** *mens* – *mes* (person – knife) [I]; *dans* – *das* (dance – tie) [I];
  *gans* – *gas* (goose – gas) [I]. The nasalisation and length carry the contrast when [n] is
  dropped.
- **Scoring:** Transcript matching catches only a lost nasalisation that yields the other word
  (*mens* heard as *mes*). Both [n] and nasal-vowel forms must transcribe as the target word;
  recogniser behaviour on nasalised forms is not measured.
- **Sources:** WP "Nasalized vowels" [V, secondary, after Collins and Mees 2003]; TP outline
  (Dutch side lists n-deletion) [V]; DON [I].

### `weak-forms`

- **Target:** Recognise and produce the reduced forms of high-frequency function words in
  running speech: *'n* [ə]; *die*, *het*, *is*, *nie*, *en*, *te* unstressed with schwa or a lost
  segment; informal written contractions (*dis*, *hy's*) [I: DON].
- **Common errors:** en: full forms everywhere (spelling pronunciation), and stressing the final
  *nie* [I]. es, pt-BR, fr: full vowels in function words [I]. zh-Hans: every syllable equally
  strong (syllable-timed habit) [I]. hi: reduction is familiar in Hindi speech; risk of stressing
  postpositions [I].
- **Minimal pairs:** Labels, not pairs: strong form – weak form of the same word (*het* [ɦɛt] –
  weak [ət]; *is* [əs] – weak [s] as in *dis*) [I].
- **Scoring:** Transcript matching passes both strong and weak forms (the recogniser normalises
  to the written word), so it cannot check reduction; full forms are never marked wrong.
  Recognition is tested through listening items.
- **Sources:** DON [I]; reductions as described in Connected speech [I].

### `word-stress`

- **Target:** Root stress in native words (usually first syllable); unstressed prefixes *be-*,
  *ge-*, *ver-*, *ont-*, *her-*; stressed separable particles; final or late stress in many loans
  (*hotel*, *musiek*, *universiteit*) [I: DON].
- **Common errors:** en: English stress on cognates (*universiteit* stressed like "university");
  stress on *ge-* or *be-* [I]. es, pt-BR: penultimate default carried over [I]. zh-Hans: equal
  syllables; stress cued by tone-like pitch [I]. hi: weak stress, syllable weight rules [I]. fr:
  final stress in every word (wrong for native words) [I].
- **Minimal pairs:** No frequent native minimal pair outside prefixed verbs, which are handled in
  `compound-and-prefix-stress` [I]. Placement examples: *tafel* (first) – *hotel* (final) [I].
- **Scoring:** Transcript matching does not register stress; a misstressed word still
  transcribes as itself. Phoneme or prosody scoring needed; feedback only today (D8).
- **Sources:** DON [I]; MAP §4 [V-doc].

### `connected-speech-reductions`

- **Target:** Recognition (not production) of fast-speech forms: dropped final *t*, merged
  function words, *g*-loss and glides in hiatus, nasal vowels, reduced *nie* and *het*, and
  Afrikaans–English switches in one phrase (Connected speech) [I: DON; V, secondary: WP for
  assimilation and nasalisation].
- **Common errors:** All native languages: failing to segment words in fast speech; expecting
  the written form [I]. en speakers may over-rely on English words in mixed speech and miss the
  Afrikaans grammar around them [I]. zh-Hans and hi learners: final consonant clusters dropped
  in speech are harder to restore [I].
- **Minimal pairs:** Not applicable (recognition of reductions). Labels: full – reduced (*dit
  is* – *dis*, written contraction) [I].
- **Scoring:** Not scored in speech (production not required); tested with dictation and
  listening items scored against the written transcript.
- **Sources:** DON [I]; WP [V, secondary]; MAP placement *(judgement)* [V-doc].

### `intonation-patterns`

- **Target:** Fall on statements and commands; continuation rise or level pitch on lists and
  unfinished clauses; echo-question rise (repeating to check) [I: DON].
- **Common errors:** en: close system (positive), but English tag-question habits [I]. es, pt-BR:
  broadly similar; wider pitch range in some accents [I]. fr: rising continuation at every phrase
  end (French phrase-final rise) can sound like a question [I]. zh-Hans: lexical tones laid on
  words [I]. hi: rising-falling Hindi contours [I].
- **Minimal pairs:** Melody labels only: fall – continuation rise – echo rise on the same words
  [I].
- **Scoring:** Not visible in a transcript; feedback only (MAP §4) [V-doc: MAP].
- **Sources:** DON [I].

### `contrastive-focus-accent`

- **Target:** Move the main accent to the contrasted or corrected word; written emphasis uses an
  acute accent on short words (*dié*, *én*) [I: DON; AWS].
- **Common errors:** en: similar (positive) [I]. fr: uses clefts instead of accent [I]. es,
  pt-BR: word order or extra words instead of accent [I]. zh-Hans: particles or *shì* clefts
  [I]. hi: particles (*hī*) [I].
- **Minimal pairs:** Label pairs: the same word string with the accent on different words (no
  example sentences in this file). Written single-word pairs: *die* – *dié* (the – this/that,
  emphatic) [I].
- **Scoring:** Not visible in a transcript (even *dié* is transcribed as *die*); feedback only.
- **Sources:** DON [I]; AWS [I].

### `compound-and-prefix-stress`

- **Target:** Main stress on the first element of noun compounds; separable verbs stress the
  particle, inseparable ones the root, so some verbs differ only by stress: *voorkom* (occur –
  prevent), *oorkom* (happen to – overcome), *ondergaan* (set, sink – undergo) [I: DON].
- **Common errors:** en: stress on the second element of compounds; no awareness of stress-only
  pairs [I]. fr: final stress [I]. es, pt-BR: penultimate stress on long compounds [I].
  zh-Hans, hi: equal or weight-based stress [I].
- **Minimal pairs:** *VOORkom* – *voorKOM*; *OORkom* – *oorKOM*; *ONdergaan* – *onderGAAN*
  (capitals mark stress; meanings as in Target) [I].
- **Scoring:** Transcript matching cannot tell the members of a pair apart (same spelling).
  Feedback only; meaning tested through comprehension items.
- **Sources:** DON [I]; pairs to verify against the WAT [I].

### `expressive-intonation`

- **Target:** Pitch range, height and timing for surprise, irony, impatience and warmth;
  interjections and tags (*ag*, *nè*, *hè*) [I].
- **Common errors:** All: flat delivery in a second language; carrying over native-language
  emotional contours (wide range in pt-BR and es, narrow in some en varieties) [I]. zh-Hans:
  tones on Afrikaans words [I].
- **Minimal pairs:** Labels only: neutral – surprised – ironic readings of one word (*ja*,
  *nee*) [I].
- **Scoring:** Not visible in a transcript; feedback only, no automatic scoring planned.
- **Sources:** [I]; no Afrikaans study of expressive intonation read today.

### `regional-phonology-recognition`

- **Target:** Recognise the features in Varieties: uvular r; [æ] for *e* before *k, g, l, r*
  in northern speech; Boland monophthongs for *ee* and *oo*; Kaaps sound and mixing patterns;
  Northern Cape and Namibian speech [V, secondary: WP for the first three; I for the rest].
- **Common errors:** All: taking a regional form for a different word (uvular r heard as *g*,
  since both are uvular) [I]; treating Kaaps as "wrong" Afrikaans (policy, MAP) [V-doc: MAP].
- **Minimal pairs:** Variant pairs of one word: alveolar [r] – uvular [ʀ] in *rooi* [I];
  [ɛ] – [æ] in *ver* [V, secondary: WP gives *ver* with /æː/]; [ɪə] – [iː] in *weet* [I].
- **Scoring:** Recognition only, through listening items; no speech scoring. Regional forms in
  learners' speech are accepted.
- **Sources:** WP [V, secondary]; MAP header and §6 [V-doc]; Kaaps details to source from the
  *Kaaps Woordeboek* team [I].

### `prosody-for-precision`

- **Target:** Combine accent placement, phrasing and pitch to separate readings (scope of *nie*,
  restrictive vs non-restrictive clauses, irony vs literal) at C2 [I].
- **Common errors:** All: relying on word choice alone; accent on the wrong word in double
  negation [I].
- **Minimal pairs:** Label pairs only (same words, different phrasing or accent) [I].
- **Scoring:** Not scored automatically; assessed through comprehension and owner-approved
  rubric items *(judgement)*.
- **Sources:** [I]; `cando.c2.phonology` [V-doc: `docs/curriculum/can-do.md`].

### `regional-accents`

- **Target:** Follow regional and community varieties (Kaaps, Swartland, Northern Cape,
  Namibian, northern standard) at natural speed [V-doc: MAP].
- **Common errors:** All: dependence on the standard voices used in TTS; Kaaps vocabulary and
  code-mixing at speed [I].
- **Minimal pairs:** Not applicable; uses the variant pairs in `regional-phonology-recognition`
  [I].
- **Scoring:** Listening comprehension only; real recordings, never TTS imitations (BRIEF)
  [V-doc: BRIEF].
- **Sources:** MAP [V-doc]; BRIEF [V-doc]; WP [V, secondary].

---

## Speech technology notes

**What the stack supports** [V-doc: BRIEF, citing vendor pages read 8 December 2026]:
- TTS: ElevenLabs v4, v4 Turbo and v3 support Afrikaans; Multilingual v2 and Flash v2.5 do not.
  Six library voices, all standard. Azure `af-ZA-AdriNeural`, `af-ZA-WillemNeural`. No MMS-TTS.
- ASR: ElevenLabs Scribe puts Afrikaans in its "Good" bucket (> 10% to ≤ 20% WER); Deepgram
  Nova-3 lists Afrikaans, also in its multilingual code-switching set; Azure `af-ZA` STT.
  Omnilingual `afr_Latn` CER 4.7. Azure pronunciation assessment does not include `af-ZA`.
- No Afrikaans voice or recogniser has been measured by Okiri on these pitfalls. Every item below
  is **not measured** unless stated.

**Known or expected pitfalls** (all [I], not measured) and how content avoids them:
- **Numbers.** Afrikaans says units before tens (*een-en-twintig*) and writes compound numbers
  with hyphens or as one word; decimal comma; space as thousands separator; *R* for rand (prices
  such as R50). TTS may read digits in English or with Dutch forms. Content: write numbers in
  words in audio scripts, or verify each numeric clip by ear and ASR round trip.
- **Times and dates.** *half* + hour means thirty minutes before that hour (as in Dutch);
  24-hour times may be read as English. Content: spell times out in scripts.
- **Abbreviations.** *bv.*, *d.w.s.*, *ens.*, *mnr.*, *mev.*, *dr.*, *nl.*, *m.a.w.*, *SAUK* may be
  read letter by letter, in English, or skipped. Content: expand in TTS scripts.
- **The article *'n*.** May be read as the letter "n" or as *en*/[ən]; the apostrophe may break
  tokenisation. ASR transcripts may write *n*, *'n* or *en*. Content: listen to every *'n* in a
  new voice; scoring normalises *'n*, *’n* and *n* *(judgement)*.
- **Diacritics.** ASR output may drop *ê, ë, ô* or use precomposed and decomposed characters
  differently. Scoring normalises Unicode (NFC) and, except for `vowels-and-length` pairs, ignores
  diacritics *(judgement)*.
- **Dutch bleed.** Models trained on much more Dutch than Afrikaans may give Dutch values: voiced
  [ɣ] for *g*, [ʋ] for *w*, monophthong *ee*/*oo*, [ɛi] for *y*, [sx] for *sk*, Dutch stress.
  Language ID may label Afrikaans audio as Dutch. Content: review each voice once on a fixed list
  of the sounds in Concept notes; force the language code in ASR calls.
- **English loans and code-switching.** English words in Afrikaans text (common in speech) may be
  read with Afrikaans letter values, and Afrikaans words in mixed speech may be transcribed as
  English. Content: mark English spans in scripts; prefer Deepgram's code-switching mode for
  learner speech (BRIEF) [V-doc: BRIEF for the option].
- **Homophones in ASR.** Pairs such as *vier* – *fier* and the two *laat* words cannot be
  separated by ASR; never score them as distinct.
- **Variety.** All TTS voices are standard; there is no Kaaps or regional voice (BRIEF)
  [V-doc: BRIEF]. ASR accuracy on Kaaps, Northern Cape and Namibian speech is unknown; regional
  learner speech may get lower ASR scores, so pronunciation scoring stays out of level-up (D8)
  and regional features are never marked wrong.
- **Young speakers' pitch-based plosive contrast** (COE) could confuse recognisers trained on
  voicing cues [I, an inference from V, secondary: WP]; not measured.
- **Proper nouns and place names** (Khoekhoe, isiXhosa and English origins, with clicks in some
  names) are likely to be mispronounced [I]. Content: avoid them in TTS items or record them.

**What to measure first** *(judgement)*: a 100-item list covering each concept's minimal pairs,
read by each TTS voice and round-tripped through each ASR route; this is the same set the brief's
"native-rated test set" plan needs [V-doc: BRIEF].
