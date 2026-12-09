# Danish (da): pronunciation and phoneme notes

```gate
language: da
variety: Standard Danish (rigsdansk), the modern standard based on educated Copenhagen speech; regionally coloured standard speech accepted, stød never marked wrong
inventory_source: Grønnum, N. (1998). Illustrations of the IPA: Danish. Journal of the International Phonetic Association 28(1-2): 99-105, https://doi.org/10.1017/S0025100300006290 [V, PDF read 2026-12-09]; cross-checked with Wikipedia "Danish phonology" [V, secondary, read 2026-12-09]
pronunciation_concepts: 24
written_by: Claude (session 7 language agent), 2026-12-09
```

**What this file is.** The pronunciation and phoneme notes for Danish (STANDARD §2.3): the
inventory, sound and spelling, prosody, connected speech, varieties, one entry for each of the 24
pronunciation concepts of the map (`docs/curriculum/da.md`), and the speech technology notes. It
goes deeper than the map's §4 ("Pronunciation inventory notes"), which stays the short summary.

**Sources read today (2026-12-09).**
- **JIPA:** Grønnum, N. (1998). "Danish". *Illustrations of the IPA*, Journal of the
  International Phonetic Association 28(1-2): 99-105. The PDF was downloaded from Cambridge Core
  (`citation_pdf_url` of https://doi.org/10.1017/S0025100300006290) and read in full as extracted
  text. The extraction garbles many IPA symbols, so the **keywords** (Danish words, glosses,
  counts and statements) are [V]; where a symbol had to be reconstructed from the garbled text it
  is cross-checked against WIKI below or tagged [I].
- **WIKI:** Wikipedia, "Danish phonology" (raw wikitext read 2026-12-09,
  https://en.wikipedia.org/wiki/Danish_phonology), which cites Basbøll (2005), Grønnum (2005) and
  others. Tagged [V, secondary] because it is a tertiary summary of the references it cites.
- **WIKI-STØD:** Wikipedia, "Stød" (raw wikitext read 2026-12-09,
  https://en.wikipedia.org/wiki/St%C3%B8d), for the stød pairs it cites from Riad (2003) and for
  the dialect distribution it cites from the University of Copenhagen dialect site. [V, secondary]
- **Not read today:** Basbøll, H. (2005), *The Phonology of Danish* (OUP); Grønnum, N. (2005),
  *Fonetik og fonologi: Almen og dansk* (3rd ed., Akademisk Forlag); Den Danske Ordbog
  (ordnet.dk returned HTTP 401 to a script today). Claims from them are [I] unless WIKI quotes them.

**Ground rules kept.** No invented Danish sentences. Danish appears as single words, morphemes
and labels; the only multi-word strings are two-word phrases quoted from JIPA (marked [V]).
Every pair below is either quoted from a source read today or tagged [I].

---

## Inventory

### Consonants

Broad phonetic chart of Grønnum (1998: 99-100) [V, JIPA], symbols cross-checked with WIKI [V,
secondary]. The keyword is the JIPA example word for that sound.

| Manner | Bilabial / labiodental | Alveolar | Alveolo-palatal | Palatal | Velar | Uvular | Glottal |
|---|---|---|---|---|---|---|---|
| Plosive, aspirated | pʰ *pat* | tˢ (aspirated, affricated) | | | kʰ *kat* | | |
| Plosive, unaspirated (voiceless) | b *bat* | d | | | g *gat* | | |
| Nasal | m *mat* | n *nat* | | | ŋ *længe* | | |
| Fricative | f *fat*, v *vat* | s *sat* | ɕ *sjat* | | | | h *hat* |
| Approximant | w *hav* (syllable-final) | ð *mad* (soft d) | | j *ja* | | ʁ *rat* | |
| Lateral approximant | | l *ladt* | | | | | |
| Vocalised r (non-syllabic vowel) | | | | | | ɐ̯ *bær* (JIPA writes ʌ̯) | |

Notes, all from JIPA p. 99-100 [V] unless tagged otherwise:
- **Phonemes.** Taking morphological alternation into account, the consonant sounds manifest 15
  phonemes: /p t k b d g f s h v m n l r j/ [V, JIPA]. WIKI, following Basbøll (2005), counts
  at least 17, adding /ŋ/ and /ð/ as phonemes [V, secondary]. For teaching, Okiri uses the
  **phonetic** chart above, since learners must hear and produce [ð], [ŋ], [w] and [ɐ̯] whatever
  their phonemic analysis *(judgement)*.
- **Distribution.** [ð ŋ w] do not occur before the vowel in a syllable; [pʰ tˢ kʰ h v ʁ] do not
  occur after it [V, JIPA]. /ŋ/ occurs only after short vowels [V, secondary, WIKI citing
  Basbøll 2005: 75].
- **Lenis plosives.** In a narrower transcription the aspirated plosives are [b̥ʰ d̥ˢ g̊ʰ], since
  they are lenis; b, d, g are voiceless unaspirated [b̥ d̥ g̊] [V, JIPA]. The Danish contrast is
  therefore **aspiration**, not voicing. In some non-Copenhagen standard varieties /t/ is
  aspirated without the affrication [V, secondary, WIKI citing Grønnum 2005: 303].
- **Approximants.** [v] has no frication noise (narrowly [ʋ]); the soft d and the r are
  approximants, narrowly [ð̞] and [ʁ̞] [V, JIPA]. The soft d is a velarised laminal alveolar
  approximant, acoustically close to the vowels [ɯ] and [ɨ], and is often perceived by non-natives
  as [l] [V, secondary, WIKI citing Grønnum 2003 and Haberland 1994].
- **Clusters.** After /p t k/, /l j r/ are devoiced ([l̥ ç~ɕ χ]), and /tj/ is normally an
  affricate [tɕ] [V, secondary, WIKI citing Basbøll 2005: 65-66, Grønnum 2005: 148].
- **Glottal stop insertion** (*sprængansats*): a word-initial vowel after a vowel may be preceded
  by [ʔ] [V, secondary, WIKI citing Grønnum on lex.dk]. Not to be confused with stød.
- English loans can have syllable-initial [w] and [ɹ], outside the native inventory [V,
  secondary, WIKI citing Basbøll 2005: 63].

### Vowels

"In stressed syllables Danish has 16 distinct monophthongal vowel sounds, most of which can occur
both short and long; long vowels may occur with or without stød", plus schwa in unstressed
syllables only; "there are 18 (19) falling diphthongs, and as many rising diphthongs as there are
[j]+vowel sequences" [V, JIPA p. 100]. The vowel sounds manifest **10 vowel phonemes**
/i e ɛ a y ø œ u o ɔ/ [V, JIPA p. 101]. WIKI, following Basbøll (2005), counts 26 vowel phonemes
(14 short, 12 long), about 20 qualities, and 30 stressed vowels once stød is counted [V,
secondary]. The counts differ by analysis, not by facts; learners need the **sounds** *(judgement)*.

Monophthongs with the JIPA keywords (p. 101) [V, JIPA for the words; the IPA symbols are
reconstructed from a garbled text extraction and matched to WIKI's phoneme table, so the symbol
column is [V, secondary]]:

| Sound (broad) | Short keyword | Long keyword |
|---|---|---|
| i | *lidt* 'suffered' | *mile* 'miles' |
| e (raised, e̝) | *lidt* 'little' (adverb) | *mele* 'meal' (verb) |
| ɛ | *let* 'light' | *mæle* 'utter' |
| æ | *bær* 'berry' | *male* 'paint' |
| a | *ladt* 'loaded' | |
| ɑ | *lak* 'lacquer' | *karpe* 'carp' |
| y | *tyst* 'silent' | *syne* 'inspect' |
| ø | *øst* 'east' | *føne* 'blow dry' |
| œ | *høns* 'hens' | *høne* 'hen' |
| ɶ (open front rounded) | *røst* 'voice', *grøn* 'green' | *røbe* 'disclose' |
| u | *du* 'you' | *mule* 'muzzle' |
| o | *jo* 'yes' | *mole* 'pier' |
| ɔ | *på* 'on' | *måle* 'measure' |
| ɒ | *vor* 'our' | *årle* 'early' |
| ʌ | *så* 'then' | |
| ə (unstressed only) | | |

JIPA lists *røst* and *grøn* on two separate rows (two open rounded qualities); the extraction
does not let me read which symbol each carries [I]. Allophony that matters for learners
[V, secondary, WIKI citing Basbøll 2005 and Grønnum 2005]:
- vowels next to /r/ are lowered (e.g. /ɛ/ is fully open [a] after /r/; some speakers lower
  /i y u/ after /r/; /uː/ after /r/ merges with /oː/ for many speakers born after 1975, a merger
  later studies find incomplete);
- /a/ is front, near [æ] or [ɛ]: British English listeners identified Danish /a/ as English /ɛ/ in
  93% of cases (Jensen and Mees 2012).

**Diphthongs** [V, JIPA p. 101-102]: falling diphthongs end in [j], [w] or [ɐ̯]. JIPA keywords:
[aj] *mig* 'me', [ɔj] *møg* 'dung', [iw] *ivrig*, [ew] *peber* 'pepper', *evne*, [aw] *savne*,
[ɔw] *tov* 'rope', [iɐ̯] *birk*, [æɐ̯] *bær*, [uɐ̯] *hurtig* 'fast', [oɐ̯] *sort* 'black', and others.
Rising diphthongs are [j] plus any vowel (*jysk*, *jøde*). Phonologically the [ɐ̯] diphthongs are
vowel plus /r/; [j] comes from /j/ or /g/, [w] from /v/, /b/ or /g/ [V, JIPA, citing Basbøll 1975].

### Tones and pitch accent

Danish has no lexical tone and no tonal word accent. Its counterpart to the Swedish and Norwegian
word accents is the contrast between modal and creaky voice, **stød** [V, JIPA p. 99]. Some
southern dialects have a pitch accent instead of stød (see Varieties) [V, secondary, WIKI-STØD].

---

## Sound and spelling

The rules a learner needs. Spelling-to-sound is regular in direction "sound to likely spellings"
much less than "spelling to likely sound" [I]. Forms are single words; tags per line.

**Letters and diacritics.**
- The alphabet adds **æ, ø, å** after z [V, JIPA p. 99: "extended with æ, ø, å"]. *aa* is the
  pre-1948 spelling of å, kept in names (*Aarhus*, *Aalborg*) [V lex.dk Retskrivningsreformen i 1948, lex.dk/retskrivningsreformen_i_1948, read 2026-12-09]; it alphabetises as å [I].
- Danish has no diacritics on native words; *é* is optional for stress in a few words and loans
  (*allé*, *idé*) [I].

**Vowels.**
- One letter, several sounds: *a* can be [æ], [a] or [ɑ] (*male*, *ladt*, *lak*) [V, JIPA
  keywords]; *e* can be [e], [ɛ] or schwa; *i* in *lidt* can be [i] or [e] (two words spelled
  alike) [V, JIPA p. 101]; *o* can be [o] or [ɔ] (*jo*, *tov*) [V, JIPA]; *u* can be [u] or [o]
  [I]; *y* can be [y] or [ø] [I].
- Before and after *r* the vowel is lower or more open than the letter suggests [V, secondary,
  WIKI].
- **Length in spelling.** A double consonant after the vowel marks it short (*lak* versus a
  lengthened stem) [I]; a single consonant plus vowel usually signals a long vowel, with many
  exceptions in frequent monosyllables [I]. Length can change in derived forms: *hus* (long) and
  *huslig* (short), *skib* (long) and *skibsfart* (short) [V, JIPA p. 103].

**Consonants.**
- **Silent h** before v and j: *hv-* and *hj-* are [v] and [j] (*hvalen* sounds like *valen* apart
  from stød; *hvæsen* like *væsen*) [V, JIPA p. 103 stød table, where these pairs differ only in
  stød].
- **Soft d** [ð] after a vowel in most words (*mad*) [V, JIPA keyword]; **silent d** after l, n,
  r and in *-ds*, *-dt* clusters in many words (*kold*, *land*, *bord*) [I]; written *dt* after a
  short vowel is the unaspirated stop (*ladt*, the JIPA keyword for [l]) [V, JIPA keyword; rule I].
- **g after a vowel** becomes [j] after front vowels or [w] after back vowels, or is silent: *mig*
  is [maj] [V, JIPA p. 101]; *dag*, *bog*, *pige* [I].
- **v after a vowel** becomes [w]: *hav* [hɑw] 'ocean' [V, JIPA keyword]; *peber* has [ew] [V,
  JIPA]; silent v in some frequent words (*selv*, *halv*, *have* in speech) [I].
- **r after a vowel** is vocalised to [ɐ̯] and colours the vowel (*bær*) [V, JIPA]; the ending
  *-er* is a single vowel sound [ɐ] [V, secondary, WIKI: /ɐ/ from the fusion of |ər|, |rə|, |rər|].
- **b, d, g** are written for the unaspirated, voiceless series, **p, t, k** for the aspirated one;
  word-finally the written difference often disappears in speech (*gat* versus *kat* keeps it at
  the start) [V, JIPA keywords; no aspirated plosive occurs after a vowel and obstruents are strongly lenited syllable-finally; [V Grønnum 1998 JIPA p. 99-100, doi.org/10.1017/S0025100300006290, read 2026-12-09]].
- **sj** is [ɕ] (*sjat*) [V, JIPA keyword]; **ng** is [ŋ] (*længe*) [V, JIPA keyword]; **nk** is
  [ŋk] [I].
- **Silent or weak endings:** final unstressed *-e* is schwa, often assimilated or lost (see
  Connected speech); final *-t* in the neuter adjective and the definite *-et* is [d̥] or [ð]
  depending on the word [I].

**Irregular high-frequency spellings** (taught as listening targets in
`high-frequency-spoken-forms`) [I]: *jeg*, *mig*, *dig*, *sig* (all with [aj]); *det* ([de]);
*hvad* ([va]); *og* and *at* (often both [ɔ] or [ʌ]); *af* ([a]); *også*, *meget*, *noget*, *have*,
*sige*, *tage*, *give*, *blive*, *lige*.

---

## Prosody

**Word stress.** "Stress is free in Danish, but its lexical distinctive function is limited":
location is largely predictable from phonology and morphology, with "a maximum of perhaps 20-30
minimal stress pairs", e.g. *billigst* / *bilist*, *August* / *august*, *tekniker* / *teknikker*
[V, JIPA p. 103-104]. Native words stress the first syllable; the prefixes *be-* and *ge-* are
unstressed (JIPA's predictable examples include *be'kende*, *ge'bærde*), and so is the frequent
*for-* (*forstå*, *fortælle*) [I; V-doc: `docs/curriculum/da.md`, `word-stress-first-syllable`]; derivational suffixes
such as *-inde* and *-ist* and many loans take final or penultimate stress (*maler'inde*,
*trompe'tist*, *me'lasse*) [V, JIPA p. 104]. Three degrees of stress are distinguished (primary,
secondary, unstressed) [V, secondary, WIKI citing Basbøll 2005: 87].

**Unit accent (stress reduction in phrases).** "Stress reduction in syntactic phrases is pervasive
in Danish": the verb loses stress when it governs a noun without a determiner, *købe hus*,
*læse bøger*, against *købe huset*, *læse bogen* where both words keep stress; in names only the
surname is stressed [V, JIPA p. 104]. The verb also loses its stød when it loses its stress [V,
secondary, WIKI].

**Stød.** "Stød is a kind of creaky voice. It occurs in long vowels and in phonetically voiced
(sonorant) consonants." For stød to occur in a stressed syllable, the vowel must be long, or a
short vowel must be followed by a voiced consonant that carries the stød; short vowel plus
voiceless consonant cannot have stød. It is distinctive, "although ... its presence or absence in
a word is to a very large extent predictable from phonological and morpho-syntactic structure"
[V, JIPA p. 103]. Vowels with stød tend to be a little shorter [V, secondary, WIKI citing
Haberland 1994]. Stød alternates inside paradigms: *gul* with stød, *gule* without [V, secondary,
WIKI-STØD citing Riad 2003: 265].

**Length.** Vowel length is distinctive but "lost or added under certain morpho-syntactic
conditions" (*hus* / *huslig*), so JIPA treats it as prosodic [V, JIPA p. 103].

**Intonation.** Danish intonation is hierarchical: the stress-group pattern (a stressed syllable
and the unstressed ones after it) rides on the prosodic-phrase contour, which rides on the
utterance contour [V, JIPA p. 104]. In Copenhagen standard the stressed syllable is low and the
next unstressed syllable high, then the pitch falls gradually; successive peaks get lower across
the utterance; declaratives have a steep overall fall and questions a more level contour, other
types in between [V, secondary, WIKI citing Grønnum 1998b and Grønnum and Tøndering 2007].
Jutlandic varieties often rise to the peak on the stressed syllable itself [V, secondary, WIKI
citing Grønnum 1994]. Questions are marked first by word order (`questions-hv-and-verb-first`)
and tags; the melody difference is smaller than many learners expect [I].

**Rhythm.** Unstressed syllables are heavily reduced (schwa assimilation, below) and phrase-level
destressing is pervasive, so Danish sounds fast and "swallowed" to learners [I].

---

## Connected speech

- **Schwa assimilation.** "Assimilation of [ə] is pervasive in Danish, not only in spontaneous
  speech but also in distinct speech styles." Schwa assimilates to a neighbouring vowel or to a
  sonorant consonant, which then becomes syllabic [V, JIPA p. 102]. JIPA keywords: to a vowel,
  *die*, *due*; to a sonorant, *bade*, *hule*, *måne*, *dame*, *spidde*, *kulde*, *komme*,
  *vende*, *længe*, *hyldet*, *gammel* [V, JIPA]. A syllabic nasal takes the place of the
  preceding consonant: *lappen* with [m̩], *lakken* with [ŋ̍] [V, secondary, WIKI citing Grønnum
  2005: 302].
- **Syllable loss.** "Complete elision, with loss of a syllable, also occurs, although not as
  frequently": *skabe* becomes one syllable, *passe* becomes [pʰas] [V, JIPA p. 102]; after a long
  vowel the lost syllable may be kept as vowel lengthening (*håbe*) [V, secondary, WIKI citing
  Grønnum 2005: 187].
- **-er, -ere, -rer** fuse to [ɐ] [V, secondary, WIKI]; so plural, present tense and agent
  endings sound alike [I].
- **Glide loss.** /j/ is dropped after /iː yː/ (and possibly /eː øː/), /v/ after /uː/ (and
  possibly /oː/) [V, secondary, WIKI citing Grønnum 2005: 296].
- **Assimilation across words.** /n/ before /k g/ may become [ŋ] across a word boundary (*han*
  before *kommer*) [V, secondary, WIKI].
- **Destressing.** Verbs before bare objects, first names before surnames, and pronouns lose
  stress and stød (see Prosody) [V, JIPA].
- **Reduced function words** in fast speech, e.g. *det er* and *jeg har* fusing, *ikke* reduced to
  one syllable, *de* and *det* merging [I]. These are listening targets
  (`connected-speech-reductions`), never production targets.
- **Glottal stop insertion** before a vowel-initial word after a vowel (*sprængansats*), more in
  careful speech [V, secondary, WIKI].
- The JIPA transcription of "The North Wind and the Sun" (p. 104) shows most of these processes
  in running read speech [V, JIPA]; it is citable reference material for writers, not learner
  content.

---

## Varieties

- **Taught:** the standard of the greater Copenhagen area, which "serves well as the standard
  language" [V, JIPA p. 99], as in the map header (*rigsdansk*, educated Copenhagen speech, as on
  DR and TV 2 news [I]).
- **Stød regions** [V, secondary, WIKI-STØD citing the University of Copenhagen dialect site]:
  most of Jutland and Zealand have stød; Southern Jutlandic, southernmost Funen, southern
  Langeland and Ærø have a pitch accent instead; south of the *stødgrænse* (central South Jutland,
  southern Funen, central Langeland, Lolland-Falster, Møn, southern Zealand and Bornholm) there is
  neither stød nor pitch accent; Zealandic dialects often have more stød than the standard;
  Western Jutland has a second, glottal-stop-like "V-stød". Hence the map's rule: **stød is never
  marked wrong** (`stoed-in-production`) *(judgement, map policy)*.
- **Consonants by region:** /t/ without affrication in some non-Copenhagen standard varieties [V,
  secondary, WIKI citing Grønnum 2005: 303]; an alveolar trilled r is rare, non-standard, mostly
  older speakers in parts of Jutland [V, secondary, WIKI citing Torp 2001].
- **Intonation by region:** Jutlandic varieties place the stress-group peak on the stressed
  syllable, Copenhagen after it [V, secondary, WIKI]; Bornholm and Funen melodies are distinct
  [I]. Learners hear these from B1 (`intonation-patterns`) and follow them at C1
  (`regional-standard-pronunciation`).
- **Change in progress (younger Copenhagen speech):** /uː/ and /oː/ merging after /r/, /ɛ/
  merging with /ɑ/ before labials and coronals and diphthongising before velars, /aː/
  diphthongising [V, secondary, WIKI citing Grønnum 2005, Ejstrup 2010, Petersen et al. 2021].
  Both older and younger values are accepted in grading *(judgement)*.
- **Multiethnolect** of younger urban speakers: recognition only at C1
  (`dialect-and-multiethnolect-awareness`); features not described here [I].
- **Accepted in grading:** any regionally coloured standard speech, with or without stød, with
  regional melody *(judgement, map policy)*.

---

## Concept notes

Scoring follows owner decision **D8**: pronunciation concepts never count for level-up; the
pronunciation card gives Practice-level feedback [V-doc: `docs/curriculum/da.md` §1 summary table,
"pronunciation excluded, D8"]. "Transcript matching" below means: the learner's recording is run
through speech recognition and the transcript compared with the target word, which catches only
errors that change the recognised word [V-doc: `docs/languages/da.md` §4, MMS-based scoring at the
Practice level]. Phone-level scoring (MMS or Omnilingual alignment) is planned, not built [V-doc:
`docs/languages/da.md` §4 and step 11].

Native-language codes: en, es, zh-Hans, hi, pt-BR, fr. All error claims are [I] unless tagged.

### `vowel-inventory`
- **Target:** hear and produce the stressed vowel qualities of the Inventory table (16 in JIPA),
  short and long, including the front rounded y, ø, œ and the three a-sounds [æ a ɑ]; know that one
  letter maps to several sounds [V, JIPA].
- **Common errors:** en: diphthongises long vowels, replaces front rounded vowels with [u] or
  [ɜ]; hears /a/ as English /ɛ/ [V, secondary, WIKI citing Jensen and Mees 2012]. es and pt-BR:
  map everything onto five (seven) vowels, no front rounded vowels; pt-BR nasalises before nasal
  consonants. zh-Hans: has [y] (pinyin ü) but not ø or œ; merges e and ɛ. hi: no front rounded
  vowels; long-short pairs are a positive transfer. fr: front rounded vowels are a positive
  transfer; nasal vowels must not carry over. All learners: read the letter, not the sound.
- **Minimal pairs:** *mile*, *mele*, *mæle*, *male* (long i, e, ɛ, æ) [V, JIPA p. 101 keywords];
  *mule*, *mole*, *måle* (long u, o, ɔ) [V, JIPA]; *lidt* 'suffered' / *lidt* 'a little' (same
  spelling, i against e) [V, JIPA]; *syne* / *føne* vowel heights [V, JIPA keywords].
- **Scoring:** transcript matching catches a vowel error only when it turns the word into another
  word the recogniser knows (*mile* said as *mele*); it cannot grade near-misses or rounding. The
  map lists vowel quality in minimal pairs as reliably scorable once phone-level scoring exists
  [V-doc: `da.md` §4]; not measured for Danish [I].
- **Sources:** Grønnum 1998 (JIPA) p. 100-101 [V]; WIKI "Danish phonology", Vowels [V, secondary];
  Basbøll 2005 ch. on vowels [I].

### `soft-d`
- **Target:** the soft d [ð̞] after vowels (*mad*), a velarised approximant, not a fricative and
  not [d]; silent d after l, n, r in the frequent words where spelling keeps it [V, JIPA for
  [ð]; [V, secondary, WIKI for the phonetic value]; silent-d words [I].
- **Common errors:** all: pronounce written d as [d]. Non-natives often perceive it as [l] [V,
  secondary, WIKI citing Haberland 1994, Grønnum 2003]. en: English voiced th is a partial bridge
  but too fricative and too dental; es: Spanish intervocalic [ð̞] is a positive transfer; pt-BR:
  [d] or [dʒ]; zh-Hans: [l] or [t]; hi: dental or retroflex [d̪ ɖ]; fr: [d] or [l].
- **Minimal pairs:** *mad* / *mat* (soft d against t) [I, pair; both words are JIPA keywords, V];
  *bad* / *bat* [I]. Silent d: *land*, *kold* (single words to hear, no pair) [I].
- **Scoring:** transcript matching catches [d] versus soft d only when the recogniser outputs a
  different word; a hard [d] in *mad* is likely still recognised as *mad* [I]. The map lists
  soft d versus hard d as scorable with phone-level scoring [V-doc: `da.md` §4]; not measured.
- **Sources:** JIPA p. 99-100 [V]; WIKI Consonants (soft d) [V, secondary]; Grønnum 2005 p. 121
  [I].

### `vocalised-r`
- **Target:** uvular approximant [ʁ̞] before a vowel (*rat*); after a vowel, the non-syllabic
  vowel [ɐ̯] (*bær*), which lowers the vowel before it; *-er* as one vowel [ɐ] [V, JIPA; WIKI].
- **Common errors:** en: English [ɹ] in both positions; r-less speakers drop it after vowels and
  miss the vowel colouring. es and hi: trilled or tapped [r]; pt-BR: the initial guttural r is a
  partial bridge (positive), the tapped r after vowels is not; zh-Hans: retroflex [ɻ]; fr: uvular
  r is a positive transfer, but French keeps a consonantal r after vowels. All: say *-er* as two
  sounds.
- **Minimal pairs:** *rat* / *hat* (r against h at the start) [V, JIPA keywords; pairing I]. For
  the vocalised r after a vowel no attested pair was found today; *bær* is the JIPA keyword for
  [ɐ̯] [V, JIPA], to be heard as a single word [I for any pair].
- **Scoring:** transcript matching cannot hear a wrong r type if the word is recognised; English
  [ɹ] usually still yields the right word [I]. "With care" in the map's scoring list [V-doc:
  `da.md` §4]; not measured.
- **Sources:** JIPA p. 99-100 [V]; WIKI Consonants (r) and Schwa-assimilation (/ɐ/) [V, secondary].

### `sound-spelling-patterns`
- **Target:** the rules in "Sound and spelling": silent h in hv- and hj-, soft g and v after
  vowels, double consonant = short vowel, silent or weakened final letters, sj = [ɕ], ng = [ŋ].
- **Common errors:** all: spelling pronunciation, the main source of unintelligibility [I]. en:
  pronounces hv as [hw] or [v] (fine) but sounds silent d and g; es and pt-BR: read every letter
  with Romance values (*j* as [x] or [ʒ]); zh-Hans: pinyin values for j, q, x, z; hi: reads via
  English-style spelling; fr: silent final letters are a positive habit, but French rules for
  which letters are silent do not carry over.
- **Minimal pairs:** *hvalen* / *valen* and *hvæsen* / *væsen*: differ only in stød, showing the
  h is silent [V, JIPA p. 103]; *kat* / *gat* (spelling k against g) [V, JIPA keywords].
- **Scoring:** transcript matching catches spelling pronunciations that change the word (rare);
  most spelling pronunciations are still recognised, so feedback here is listening and
  choose-the-sound items, not audio scoring *(judgement)*.
- **Sources:** JIPA p. 99-103 [V]; WIKI [V, secondary]; RO spelling rules [I].

### `high-frequency-spoken-forms`
- **Target:** recognise (and, at ease, use) the normal spoken forms of the most frequent words:
  *jeg*, *mig*, *dig* with [aj]; *det*, *hvad*, *og*, *at*, *af*, *også*, *meget*, *noget*, *have*,
  *sige*, *tage*, *ikke*, as listed in the map [I]. *mig* = [maj] is attested in JIPA (p. 101) [V].
- **Common errors:** all: expect the written form and fail to recognise the spoken one; produce
  every letter, which sounds stilted though intelligible [I]. Romance and Hindi speakers add vowels
  to final consonants; zh-Hans speakers drop final consonants instead [I].
- **Minimal pairs:** homophones rather than pairs: *og* / *at* (often the same reduced vowel) [I];
  *mig* / *maj*: same [aj] diphthong, but *maj* (May) normally has stød and *mig* has none, so
  they are a stød pair rather than homophones [I; *mig* [maj] without stød V, JIPA p. 101].
- **Scoring:** recognition only in practice: listening items (hear the word, pick its spelling).
  Transcript matching of the learner's own speech accepts both the full and the reduced form, so
  it cannot and should not penalise either *(judgement)*.
- **Sources:** JIPA p. 101 [V]; map `da.md` intro, policy 1 [V-doc]; frequency of the forms to be
  confirmed from Dynaword `spont` counts [V-doc: `da.md` §6, call 1].

### `stoed-awareness`
- **Target:** hear the creaky-voice stød at the end of a long vowel or on a voiced consonant after
  a short vowel, and know it can distinguish words [V, JIPA p. 103]. Not graded in production.
- **Common errors:** all: do not hear it at all, or hear it as a glottal stop [I]; zh-Hans: may
  hear it as a tone (third tone creak) [I]; en: confuses it with the glottal stop of some English
  varieties [I]; learners from stød-less teaching materials think it is optional (it is regionally,
  see Varieties) [V, secondary, WIKI-STØD].
- **Minimal pairs:** *hun* / *hund* 'she' / 'dog' [V, secondary, WIKI-STØD citing Riad 2003];
  *ven* / *vend* 'friend' / 'turn!' [V, JIPA p. 103]; *ham* 'him' / *ham* 'slough' [V, JIPA].
- **Scoring:** cannot be scored today: stød is a voice-quality feature and transcript matching
  ignores it (the recogniser outputs the same spelling or picks from context) [I]; the map makes
  it feedback-only [V-doc: `da.md` §4]. Listening items (which word did you hear) are the proof.
- **Sources:** JIPA p. 103 [V]; WIKI-STØD [V, secondary]; Basbøll 1985 and 2005 [I].

### `plosive-aspiration`
- **Target:** word-initial p, t, k aspirated [pʰ tˢ kʰ] (t affricated in Copenhagen), b, d, g
  voiceless unaspirated [b̥ d̥ g̊]; the contrast is aspiration [V, JIPA p. 99-100; WIKI].
- **Common errors:** es, pt-BR, fr, hi: unaspirated p, t, k, which Danes hear as b, d, g; and
  voiced b, d, g, which sound foreign but intelligible [I]. hi: has an aspiration contrast
  (positive), but its t and d are dental or retroflex, not alveolar. zh-Hans: Mandarin has the
  same aspiration contrast (pinyin p/b, t/d, k/g), a strong positive transfer, though without the
  t affrication [I]. en: aspiration is a positive transfer; English learners may under-aspirate
  after s or not affricate t [I].
- **Minimal pairs:** *pat* / *bat*, *kat* / *gat* [V, JIPA p. 100 keywords; pairing I]; *tak* /
  *dag* is not a clean pair (vowel and final differ) [I].
- **Scoring:** transcript matching catches it when the recogniser turns *kat* into *gat* or *pat*
  into *bat*; context bias in the recogniser often hides the error [I]. Not measured.
- **Sources:** JIPA p. 99-100 [V]; WIKI Consonants [V, secondary]; Grønnum 2005 p. 303-305 [I].

### `consonant-clusters`
- **Target:** initial clusters (*s* + stop: *sk-*, *sp-*, *st-*; *s* + stop + *r*: *skr-*, *spr-*,
  *str-*; stop or *f* + *l* or *r*) and final clusters (*-st*, *-sk*, *-nd*, *-lt*) said with no
  added vowel; the past endings *-ede* and *-te* keep their syllable count [I]. Danish allows these
  clusters at the start and end of words [I]; the *sk*, *sp*, *st* onsets are unaspirated after *s*
  [I].
- **Common errors:** es: a prothetic *e* before *s* + consonant (*eskole*-like) [V-doc: `da.md`
  §5]; pt-BR: an *i*-like vowel after final and cluster consonants [V-doc: `da.md` §5]; zh-Hans:
  vowels inserted inside clusters and after final consonants, or final consonants dropped
  [V-doc: `da.md` §5]; hi: a short vowel before *s* + consonant or inside clusters [I]; fr and en:
  most clusters are a positive transfer [I].
- **Minimal pairs:** labels for listening contrast, not true pairs: *skole* against an added-vowel
  rendering (syllable count 2 against 3); *stå* (one syllable) [I]. No cited minimal pairs.
- **Scoring:** transcript matching catches an added vowel only when the recogniser outputs a
  different word or an extra syllable; a phone-level scorer is expected to catch prothesis and
  epenthesis once built, not measured [I; V-doc: `da.md` §4]. Feedback only (D8).
- **Sources:** contrast notes [V-doc: `docs/curriculum/da.md` §5]; PHON [I]; added in the review
  resolution (finding B8) [V-doc: `docs/curriculum/reviews/da.md`].

### `word-stress-first-syllable`
- **Target:** first-syllable stress in native words; unstressed *be-*, *for-* and *ge-* (*for-*
  [I], the others JIPA); stress on
  *-inde*, *-ist* and on many loans; know that stress rarely distinguishes words [V, JIPA p.
  103-104].
- **Common errors:** fr: final stress, or even stress on all syllables [I]; es and pt-BR: stress
  on the penultimate as in Romance, especially in loans [I]; hi: weight-based stress, often
  correct on native words [I]; zh-Hans: equal syllable weight, no reduction of the unstressed
  ones [I]; en: positive transfer on native words; English stress on cognate loans differs
  (*August* the name against *august* the month) [V, JIPA for the pair].
- **Minimal pairs:** *billigst* / *bilist*; *August* / *august*; *tekniker* / *teknikker* [V, JIPA
  p. 103-104].
- **Scoring:** stress position is expected to be scorable once phone-level scoring exists; not
  measured [V-doc: `da.md` §4]; transcript matching catches it only in the few stress pairs [I]. Not measured.
- **Sources:** JIPA p. 103-104 [V]; WIKI Prosody: Stress [V, secondary].

### `alphabet-and-spelling-aloud`
- **Target:** letter names A to Å, including æ, ø, å, and the symbols to spell an email address
  (at, dot, hyphen, underscore) [I].
- **Common errors:** en: English letter names (e, i, a, y differ) [I]; es, pt-BR, fr: Romance
  letter names for e, i, j, y [I]; zh-Hans: pinyin letter values [I]; all: confuse y with ø and æ
  with e in letter names [I].
- **Minimal pairs:** letter names that learners confuse: *e* / *i*, *y* / *ø*, *æ* / *e* (names of
  letters) [I].
- **Scoring:** transcript matching is unreliable for isolated letter names: recognisers return
  words or nothing for single letters [I]; use dictation (hear, type) instead *(judgement)*. Not
  measured.
- **Sources:** JIPA p. 99 (alphabet with æ, ø, å) [V]; letter names [I], to verify in RO.

### `question-intonation`
- **Target:** questions marked mainly by word order and tags; a level contour in questions against
  the steeply falling declarative contour; statement-form questions and the tag *ikke* with a
  modest rise [V, secondary, WIKI citing Grønnum and Tøndering 2007, for level against falling];
  size of the tag rise [I].
- **Common errors:** en, es, pt-BR, fr: a strong final rise on every question, which sounds
  surprised or insistent in Danish [I]; zh-Hans: may rely on a final particle and flat pitch; hi:
  rising question intonation with a final particle habit [I].
- **Minimal pairs:** none segmental: the contrast is melody over the same words, and Okiri does
  not write example sentences; contrast pairs come from cited audio, not text *(judgement)*.
- **Scoring:** not scorable by transcript; intonation is feedback-only [V-doc: `da.md` §4].
- **Sources:** JIPA p. 104 (hierarchical intonation) [V]; WIKI Intonation [V, secondary];
  Grønnum 1992 [I].

### `schwa-and-reduced-endings`
- **Target:** unstressed *-e*, *-en*, *-er*, *-ene*, *-ede* as schwa, assimilated schwa, syllabic
  consonants or [ɐ]; the grammar carried by context [V, JIPA p. 102; WIKI].
- **Common errors:** es, pt-BR, hi: full [e] in every ending [I]; fr: French [ə] is close but
  learners keep it as a full syllable [I]; zh-Hans: drops the final consonant of *-en*, *-er* [I];
  en: English reduction is a partial positive transfer, but English speakers add r-colouring to
  *-er* [I].
- **Minimal pairs:** endings to hear as single words: *bade*, *hule*, *måne*, *dame*, *komme*,
  *vende* (schwa assimilated) [V, JIPA p. 102]; *lappen*, *lakken* (syllabic m and ŋ) [V,
  secondary, WIKI]; noun forms with and without *-en*/*-er* as pairs [I].
- **Scoring:** transcript matching catches a missing ending only when the recogniser outputs the
  other form; reduced but correct endings are usually recognised [I]. Not measured.
- **Sources:** JIPA p. 102 [V]; WIKI Schwa-assimilation [V, secondary]; Grønnum 2005 p. 186-187,
  301-302 [I].

### `soft-g-and-v`
- **Target:** g after a vowel as [j], [w] or silent; v after a vowel as [w]; the resulting
  diphthongs [aj ɔj iw ew aw ɔw] [V, JIPA p. 101-102].
- **Common errors:** all: pronounce [g] and [v] as written [I]; es and pt-BR: [ɣ] or [v] instead
  of a glide [I] (es, which merges *b* and *v*, may also use a *b*-like stop; pt-BR keeps a full
  fricative [v] where Danish has [w]) [I]; zh-Hans: glides are a positive transfer once the spelling is known [I]; fr: [g]
  and [v] as written [I].
- **Minimal pairs:** JIPA diphthong keywords: *mig* [aj], *møg* [ɔj], *peber* [ew], *evne*,
  *savne* [aw], *tov* [ɔw], *hav* [w] [V, JIPA]; *mig* / *maj*: same diphthong, *maj* with stød
  [I; *mig* V, JIPA p. 101].
- **Scoring:** transcript matching accepts both [g] and the glide if the word is recognised [I];
  feedback only *(judgement)*. Not measured.
- **Sources:** JIPA p. 100-102 [V]; WIKI (older [ɣ] and its modern [w] and [j]) [V, secondary].

### `vowel-length-and-double-consonants`
- **Target:** distinctive vowel length; double consonant letters after a short vowel; length
  lost or gained in derived forms [V, JIPA p. 103 for alternation].
- **Common errors:** es, pt-BR, fr: no length contrast, all vowels medium [I]; zh-Hans: no
  phonemic length [I]; hi: length is a positive transfer [I]; en: tense-lax quality instead of
  length [I]; all: lengthen the consonant (as in Italian) instead of shortening the vowel [I].
- **Minimal pairs:** *hus* / *huslig* and *skib* / *skibsfart* (length alternation in one stem)
  [V, JIPA p. 103]; *vise* / *visse*, *hvile* / *ville* [I].
- **Scoring:** "with care" in the map's list [V-doc: `da.md` §4]: duration is measurable with
  alignment, but stød shortens vowels and confuses length [V, secondary, WIKI citing Haberland
  1994, for stød shortening]; transcript matching catches it only in pairs. Not measured.
- **Sources:** JIPA p. 100-103 [V]; Grønnum and Basbøll 2001 (Phonetica 58) [I, cited in WIKI].

### `stoed-minimal-pairs`
- **Target:** recognise the stød pairs that matter in context; imitate, not graded [V-doc: map].
- **Common errors:** all: ignore stød; over-apply it as a hard glottal stop; zh-Hans: interpret
  as a tone and add it to every syllable [I].
- **Minimal pairs:** with stød first: *viser* 'shows' / *viser* 'hand of a dial'; *benet* 'the
  leg' / *benet* 'bony'; *hvalen* / *valen*; *synet* 'the vision' / *synet* 'inspected'; *køber*
  'buys' / *køber* 'buyer'; *musen* 'the mouse' / *musen* 'the Muse'; *moden* 'ripe' / *moden*
  'the fashion'; *våben* / *åben*; *ham* 'slough' / *ham* 'him'; *vend* / *ven*; *skal* 'shell' /
  *skal* 'must'; *tør* 'dry' / *tør* 'dares' [V, JIPA p. 103]. Also *hund* / *hun*, *læser*
  'reads' / *læser* 'reader', *maler* 'paints' / *maler* 'painter', *hænder* 'hands' / *hænder*
  'happens' [V, secondary, WIKI-STØD citing Riad 2003]. *mand* / *man* [I].
- **Scoring:** not scorable by transcript (same spelling in most pairs) [I]; feedback only
  [V-doc: `da.md` §4]; listening choice items are the proof.
- **Sources:** JIPA p. 103 [V]; WIKI-STØD [V, secondary]; Basbøll 1985 [I].

### `unit-accent-and-rhythm`
- **Target:** destress the verb before a bare object and inside fixed units, first names before
  surnames; the resulting rhythm [V, JIPA p. 104].
- **Common errors:** all: stress every content word equally (sounds stilted, and can sound as if
  the verb is contrasted) [I]; fr: phrase-final stress pattern carries over [I]; zh-Hans: equal
  syllable timing [I]; en: English phrasal stress is a partial positive transfer [I].
- **Minimal pairs:** phrase pairs quoted from JIPA: *købe hus* / *købe huset*; *læse bøger* /
  *læse bogen* (verb destressed in the first of each) [V, JIPA p. 104].
- **Scoring:** not scorable by transcript; feedback only [V-doc: `da.md` §4].
- **Sources:** JIPA p. 104 [V]; WIKI Prosody: Stress [V, secondary].

### `connected-speech-reductions`
- **Target:** recognise heavy reductions in fast speech: schwa assimilation, syllable loss,
  [ɐ] fusion, glide loss, n-to-ŋ across words, reduced function words (see Connected speech).
  Recognition only.
- **Common errors:** all: cannot segment words; hear a reduced form as a different word [I]. This
  is the "Danish listening wall" [V-doc: `docs/languages/da.md` risk table, itself [I]].
- **Minimal pairs:** reduced forms as single words: *skabe* (one syllable), *passe* ([pʰas]) [V,
  JIPA p. 102]; *masse*, *håbe* [V, secondary, WIKI].
- **Scoring:** recognition only; nothing graded in production [V-doc: map]. Listening items use
  real clips with captions.
- **Sources:** JIPA p. 102 [V]; WIKI Schwa-assimilation [V, secondary].

### `intonation-patterns`
- **Target:** the falling Copenhagen melody (low stressed syllable, high following syllable,
  gradual fall, declining peaks); continuation melodies; recognising regional melodies [V,
  secondary, WIKI citing Grønnum].
- **Common errors:** en, es, pt-BR, fr: their own nuclear-accent patterns, with high pitch on the
  stressed syllable [I]; zh-Hans: lexical-tone habits on single syllables [I]; hi: rising-falling
  patterns on the focus [I].
- **Minimal pairs:** none segmental; contrasts come from cited audio only *(judgement)*.
- **Scoring:** feedback only [V-doc: `da.md` §4]; an F0-contour comparison is possible but not
  built [I].
- **Sources:** JIPA p. 104 [V]; WIKI Intonation [V, secondary]; Grønnum 1992, 1998b [I].

### `contrastive-focus-accent`
- **Target:** move the main stress to the contrasted or corrected word, including restoring stress
  to a word normally destressed in a unit [I, built on JIPA p. 104 unit accent].
- **Common errors:** zh-Hans: uses particles or word order instead of stress [I]; fr: uses clefts
  instead of stress (Danish has clefts too, but also accent) [I]; es and pt-BR: shift word order
  [I]; en and hi: largely a positive transfer [I].
- **Minimal pairs:** none segmental; the contrast is *købe hus* with the verb stressed against
  destressed, which is a stress pattern, not a written difference [V, JIPA p. 104 for the phrase].
- **Scoring:** feedback only; transcript cannot carry stress [I].
- **Sources:** JIPA p. 104 [V]; GDS on focus [I].

### `stoed-in-production`
- **Target:** produce stød in frequent words (long vowel or short vowel plus sonorant), with
  feedback only; never marked wrong [V-doc: map; V, JIPA p. 103 for the conditions].
- **Common errors:** a full glottal stop instead of creaky voice [I]; stød on short vowels before
  voiceless consonants, which JIPA says is impossible [V, JIPA p. 103 for the rule; error I];
  stød kept on a destressed verb [V, secondary, WIKI: destressed verbs lose stød; error I].
- **Minimal pairs:** the pairs of `stoed-minimal-pairs`, especially *hund* / *hun*, *ven* /
  *vend*, *tør* / *tør* [V, JIPA; V, secondary, WIKI-STØD].
- **Scoring:** feedback only; never scored, because stød-less regional standards are correct
  [V, secondary, WIKI-STØD dialect distribution] and voice quality is not in the transcript [I].
- **Sources:** JIPA p. 103 [V]; WIKI-STØD [V, secondary].

### `expressive-intonation`
- **Target:** intonation for surprise, irony, impatience and emphasis, as heard in the feed [I].
- **Common errors:** all: transfer of their native attitude contours, e.g. a high final rise for
  surprise that sounds questioning in Danish [I]; irony is under-signalled in Danish speech, so
  learners miss it [I].
- **Minimal pairs:** none segmental; attested examples only from cited clips *(judgement)*.
- **Scoring:** feedback only; not scorable [V-doc: `da.md` §4].
- **Sources:** Grønnum 1992 [I]; no source read today covers attitudes.

### `regional-standard-pronunciation`
- **Target:** follow regionally coloured standard speech (Jutland, Funen, Bornholm, younger
  Copenhagen), including no stød, different stød and different melodies [V, secondary, WIKI and
  WIKI-STØD for the facts; selection is the map's].
- **Common errors:** all: treat a stød-less or Jutlandic speaker as "wrong" or as another
  language; fail to map unaffricated t or a different melody onto the standard [I].
- **Minimal pairs:** *hun* / *hund* (merged by speakers south of the *stødgrænse*) [V, secondary,
  WIKI-STØD]; *bøde* / *byde* / *gryde* (r-lowering of high vowels, a study title in WIKI's
  sources) [V, secondary, for the words; values I].
- **Scoring:** listening only; recognition items with regionally tagged clips [V-doc:
  `docs/languages/da.md` §4: regional ElevenLabs voices `da-jutlandic`, `da-zealandic` for C1].
- **Sources:** WIKI Varieties notes, WIKI-STØD dialectal variation [V, secondary]; Grønnum 1994
  [I].

### `prosody-for-precision`
- **Target:** full control of stress, stød, unit accent and melody to signal fine distinctions
  [I].
- **Common errors:** at C2 the residue is usually rhythm (too few destressed words) and melody
  (foreign nuclear accents) [I].
- **Minimal pairs:** *billigst* / *bilist* (stress) [V, JIPA]; the stød pairs of
  `stoed-minimal-pairs` [V, JIPA]; *købe hus* / *købe huset* (unit accent) [V, JIPA].
- **Scoring:** feedback only; nothing at this level is scored automatically [V-doc: `da.md` §4].
- **Sources:** JIPA p. 103-104 [V].

### `regional-accents`
- **Target:** follow regional accents and dialect-coloured speech at natural speed, with
  subtitles where needed [V-doc: map].
- **Common errors:** comprehension failure on Southern Jutlandic pitch accent, West Jutlandic
  V-stød, Bornholm melody [V, secondary, WIKI-STØD for the features; failures I].
- **Minimal pairs:** none taught; dialect forms are not production targets *(judgement)*.
  Reference: the Southern Jutlandic low-level and high-level tones correspond to standard stød and
  non-stød [V, secondary, WIKI-STØD citing Jespersen 1906].
- **Scoring:** listening only; dialect clips never count as standard-variety evidence [V-doc:
  `da.md` §1, feed media].
- **Sources:** WIKI-STØD dialectal variation [V, secondary]; University of Copenhagen dialect site
  (dialekt.ku.dk, not read today) [I].

---

## Speech technology notes

Nothing below was measured by Okiri. Vendor capability facts come from the readiness brief, which
read the vendor pages on 8 December 2026; behaviour claims are [I] until the ASR bake-off
(`docs/languages/da.md` §4) and TTS checks run.

**Capabilities (for context).** TTS: ElevenLabs v4, v4 Turbo, v3, Multilingual v2, Flash v2.5 list
Danish; library voices carry accent labels `da-copenhagen`, `da-standard`, `da-zealandic`,
`da-jutlandic`; Azure has `da-DK` voices; no MMS-TTS voice for Danish. ASR: ElevenLabs Scribe
(Danish in the "Excellent" bucket), Deepgram Nova-3 `da`, Omnilingual `dan_Latn` (CER 5.0), MMS
adapter `dan`, Whisper (FLEURS WER 13.8). [V-doc: `docs/languages/da.md` §1 and §4, sources S1-S7]

**Known or expected TTS pitfalls, and how content avoids them.**
- **Numbers.** Danish tens from 50 to 90 are score-based (*halvtreds*, *tres*, *halvfjerds*,
  *firs*, *halvfems*) and units come before tens (*femoghalvtreds*) [I]. Number expansion by
  multilingual models is not measured; risk of wrong order or Norwegian/Swedish forms [I].
  **Avoid:** write numbers as words in teaching audio scripts, or check each rendered number.
- **Number and date formats.** Decimal comma and thousands point (*1.500*, *2,5*), dates as
  *9.12.2026* or *9. december*, ordinals with a point (*9.*), clock times *kl. 14.30* [I]. A
  model may read *1.500* as one point five [I]. **Avoid:** spell out in TTS input.
- **Abbreviations.** *f.eks.*, *bl.a.*, *osv.*, *ca.*, *kr.*, *nr.*, *evt.*, *mht.*, *dvs.*,
  *kl.* [I]; expansion not measured. **Avoid:** expand in TTS input; keep the abbreviation in the
  on-screen text.
- **Stød homographs.** Pairs such as *viser*, *køber*, *maler*, *læser*, *hænder* are spelled
  alike with and without stød [V, JIPA; V, secondary, WIKI-STØD]; a TTS voice chooses one from
  context and may choose wrongly [I]. **Avoid:** never use TTS audio of a single homograph as a
  stød model; use it only in a context that disambiguates, and check.
- **Spoken forms.** TTS may produce spelling-like, over-careful forms of *jeg*, *det*, *og*, *at*,
  *af*, *meget* [I], which would teach the wrong listening target. **Avoid:** check the reduced
  forms by ear in reviewed clips; prefer real clips for `high-frequency-spoken-forms`.
- **Loanwords.** English loans (*weekend*, *computer*, *job*) keep an English-like pronunciation in
  Danish [I]; a multilingual model may switch fully to English or fully Danicise [I]. **Avoid:**
  check loans in each rendered line.
- **Variety drift.** Multilingual voices may drift towards Norwegian or Swedish vowel qualities or
  melody [I], not measured. **Avoid:** use voices labelled `da-copenhagen` or `da-standard` for
  teaching audio [V-doc: `docs/languages/da.md` §4]; regional labels only for C1 listening.
- **aa in names.** *Aarhus*, *Aalborg* must be read as å [I]; spelling-based models may read [aa].
  Not measured.

**Known or expected ASR pitfalls.**
- **Function words in fast speech** are where Danish ASR fails; the bake-off scores the top 200
  function words separately [V-doc: `docs/languages/da.md` §4, itself I]. Captions will normalise
  reduced forms to their spelling, which is correct for captions but hides reductions from the
  learner [I].
- **Stød and length** are not in the transcript: learner ASR cannot judge them (see Concept notes)
  [I].
- **Learner accents:** a learner's spelling pronunciation is often still recognised (recogniser
  context bias), so ASR under-reports learner errors [I]; and non-standard but correct regional
  speech may be mis-recognised [I]. Not measured.
- **Numbers in ASR output** may come out as digits or words inconsistently (*femoghalvtreds* or
  *55*) [I]; normalise both sides before transcript matching *(judgement)*.
- **Code-switching** to English in youth speech and at work (`english-in-danish`) can switch the
  recogniser's language in multilingual mode [I]; prefer the monolingual `da` model for captions
  of Danish clips *(judgement)*.
- **Licence constraint, not a pitfall:** CoRal (OpenRAIL-D) forbids speech synthesis and biometric
  identification, so it may be used for ASR evaluation only [V-doc: `docs/languages/da.md` §2,
  source S10].

---

## Sources

- Grønnum, N. (1998). Illustrations of the IPA: Danish. *Journal of the International Phonetic
  Association* 28(1-2): 99-105. https://doi.org/10.1017/S0025100300006290 [V, PDF read
  2026-12-09].
- Wikipedia, "Danish phonology". https://en.wikipedia.org/wiki/Danish_phonology [V, secondary,
  read 2026-12-09]; it cites Basbøll (2005), Grønnum (2003, 2005), Haberland (1994), Jensen and
  Mees (2012), Grønnum and Tøndering (2007), Torp (2001) and others, not read today.
- Wikipedia, "Stød". https://en.wikipedia.org/wiki/St%C3%B8d [V, secondary, read 2026-12-09];
  cites Riad (2003) and dialekt.ku.dk.
- lex.dk, "Retskrivningsreformen i 1948". https://lex.dk/retskrivningsreformen_i_1948 [V, read 2026-12-09].
- Basbøll, H. (2005). *The Phonology of Danish*. Oxford University Press. [I]
- Grønnum, N. (2005). *Fonetik og fonologi: Almen og dansk*, 3rd ed. Akademisk Forlag. [I]
- Grønnum, N. (1992). *The Groundworks of Danish Intonation*. Museum Tusculanum Press. [I]
- Basbøll, H. (1985). Stød in Modern Danish. *Folia Linguistica* 19: 1-50. [I, cited in JIPA]
- Internal: `docs/curriculum/da.md` (§1, §4, implementation list) [V-doc];
  `docs/languages/da.md` (§1, §2, §4, sources S1-S10) [V-doc]; `docs/languages/STANDARD.md` §2.3.
