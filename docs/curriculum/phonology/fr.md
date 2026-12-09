# French (fr): pronunciation and phoneme notes

```gate
language: fr
variety: standard European French (owner decision D12; taught and graded), other varieties for recognition only (regional-accents, C2)
inventory_source: Fougeron, C. & Smith, C. L. (1993). "French." Illustrations of the IPA. Journal of the International Phonetic Association 23(2), 73-76. doi:10.1017/S0025100300004874 [V, full four-page PDF read 9 December 2026]
pronunciation_concepts: 19
written_by: AI author (session 7, p24-langs-a), 9 December 2026
```

**Status.** File 3 of the French curriculum (`docs/languages/STANDARD.md` §2.3), 9 December
2026. Documents only; nothing here changes code. The concept ids, names and levels are those of
`ios/Okiri/Models/ConceptTaxonomy.swift`, copied into `docs/curriculum/fr.md` [V-doc]. The short
summary in `fr.md` ("Pronunciation inventory notes") is the starting point; this file is the
full version.

**Evidence tags** (STANDARD ground rules): **[V]** read today, source and URL named; **[V-doc]**
from an Okiri document or source file (named); **[V-att]** attested in a named corpus; **[I]**
the author's knowledge, unverified. No target-language sentences are invented: forms are single
words, morphemes or labels. The few multi-word French strings below are short quotations from a
named source and carry its tag.

**Sources read today (9 December 2026).**
- **[JIPA]** Fougeron & Smith (1993), "French", *JIPA* 23(2): 73–76, the PDF at
  https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E2BC8B1DD975FE4B272B088B8345B933/S0025100300004874a.pdf/div-class-title-french-div.pdf
  (landing page via https://doi.org/10.1017/S0025100300004874). The description is of "a young
  Parisian female speaker". The PDF's text layer garbles some IPA symbols; the key words, the
  table layout and the prose were read, and the symbols below are the standard IPA values for
  those key words (the symbol rendering itself is [I] where the text layer was unreadable).
- **[WP-phon]** Wikipedia, "French phonology", raw wikitext at
  https://en.wikipedia.org/w/index.php?title=French_phonology&action=raw (secondary; used for
  variety facts, schwa, intonation patterns, with the works it cites named where relevant).
- **[WP-liaison]** Wikipedia, "Liaison (French)", raw wikitext at
  https://en.wikipedia.org/w/index.php?title=Liaison_(French)&action=raw (secondary; the
  mandatory / impossible / optional classification).

---

## Inventory

Standard French contrasts "up to 13 oral vowels and up to 4 nasal vowels" [V WP-phon]; the
JIPA speaker has 11 oral vowels (schwa included), 3 nasal vowels, 17 consonants plus /ŋ/ in
loanwords, and 3 approximants [V JIPA, counted from its tables]. Varieties
"have almost identical inventories; the main differences are to be found in the maintenance or
loss of certain contrasts" (quotation from the JIPA abstract) [V JIPA].

### Oral vowels

Source: [JIPA] p. 73, key words in the *s_* frame [V JIPA]; IPA symbols [I] where the PDF text
layer is garbled. All French vowels are monophthongs; all back vowels are rounded; front vowels
come in unrounded and rounded sets [V JIPA].

| Phoneme | Key word (JIPA) | Gloss | Notes |
|---|---|---|---|
| /i/ | *si* | if | [V JIPA] |
| /e/ | *ses* | his, hers (pl.) | contrasts with /ɛ/ mainly in final open syllables [V JIPA] |
| /ɛ/ | *sait*, *serre* | knows, tightens | /e/ in open, /ɛ/ in closed syllables elsewhere [V JIPA] |
| /a/ | *sa* | his, hers (f.) | the JIPA speaker has one central low vowel [V JIPA] |
| /y/ | *su* | known | front rounded [V JIPA] |
| /ø/ | *ceux* | these | front rounded mid-high [V JIPA] |
| /œ/ | *sœur* | sister | front rounded mid-low [V JIPA] |
| /ə/ | *ce* | this | schwa, "central … with some rounding" [V JIPA] |
| /u/ | *sous* | under | [V JIPA] |
| /o/ | *sot* | silly | [V JIPA] |
| /ɔ/ | *sort* | fate | the JIPA speaker often centralises it before /ʁ/ [V JIPA] |
| (/ɑ/) | *pâte* (against *patte*) | dough | kept by some speakers; lost in much Parisian speech [V WP-phon; JIPA notes "some speakers"] |

- **Mid vowels.** The /e/–/ɛ/ contrast is found in final open syllables (*ses*/*sait*,
  *poignet*/*poignée*); elsewhere /e/ occurs in open and /ɛ/ in closed syllables (*sévir*
  against *servir*). For /ø/–/œ/ and /o/–/ɔ/ the contrast is limited mostly to closed
  monosyllables; mid-high /ø, o/ occur before /z/ [V JIPA p. 73].
- **Length.** "Most speakers no longer maintain any length contrast" [V JIPA p. 74]. Vowels are
  "often lengthened" before /ʁ/ [V JIPA p. 75], and /o, ø, ɑ/ and nasal vowels before any final
  consonant [V WP-phon, citing standard descriptions].

### Nasal vowels

Source: [JIPA] p. 74 [V JIPA].

| Phoneme | Key word | Gloss | Notes |
|---|---|---|---|
| /ɑ̃/ | *sans* | without | differs from /ɔ̃/ mainly by less lip rounding [V JIPA] |
| /ɔ̃/ | *son* | his, hers (m.) | [V JIPA] |
| /ɛ̃/ | *saint* | saint | tongue and lips close to oral /ɛ/ [V JIPA]; often more open, near [æ̃] [V WP-phon, citing J. C. Wells] |
| (/œ̃/) | *brun* (against *brin*) | brown | traditional fourth nasal; the JIPA speaker "like many others" replaces it with /ɛ̃/ [V JIPA]; "some dialects also feature a rounded /œ̃/, which has merged with /ɛ̃/ in Paris", the merger mainly in the northern half of France [V WP-phon]; that Belgium and parts of the south keep it [I] |

Okiri teaches three nasal vowels for production and accepts /œ̃/ (D12 standard accepts both;
*un* is taught with /œ̃/ on the Accent page, `ResourcesData.swift` [V-doc]) [I for the teaching
choice]. The two models (lessons modelling /ɛ̃/ under D12 while the Accent page shows /œ̃/ for *un*) are an owner decision: `reviews/fr.md` log, map judgement call 12. Until then both values are accepted and the Accent page's /œ̃/ is described in `nasal-vowels` as the conservative value.

### Consonants

Source: [JIPA] p. 74, consonant chart and key words [V JIPA].

| | Bilabial | Labiodental | Dental | Palato-alveolar | Palatal | Velar | Uvular |
|---|---|---|---|---|---|---|---|
| Plosive | p b | | t d | | | k g | |
| Nasal | m | | n | | ɲ | (ŋ) | |
| Fricative | | f v | s z | ʃ ʒ | | | ʁ |
| Lateral approximant | | | l | | | | |

Approximants: /j/ (palatal), /ɥ/ (labial-palatal), /w/ (labial-velar) [V JIPA].

Key words [V JIPA]: *pou* /p/, *boue* /b/, *tout* /t/, *doux* /d/, *cou* /k/, *goût* /g/,
*mou* /m/, *nous* /n/, *agneau* /ɲ/, *parking* /ŋ/, *fou* /f/, *vous* /v/, *sous* /s/, *zoo*
/z/, *chou* /ʃ/, *joue* /ʒ/, *roue* /ʁ/, *loup* /l/, *soin* /w/, *sien* /j/, *suint* /ɥ/.

Main allophones and facts [V JIPA p. 75]:
- Voiced stops are fully voiced throughout; voiceless stops are unaspirated, with a short burst
  of aspiration or frication before high vowels.
- /ŋ/ occurs only word-finally in borrowed (usually English) words.
- **The rhotic** "varies considerably among speakers and phonetic contexts": a uvular fricative
  [ʁ], often an approximant word-finally, sometimes devoiced, sometimes zero word-finally; a
  uvular trill [ʀ] for some speakers; an apical trill [r] in some dialects.
- /w ɥ j/ correspond to /u y i/; a few minimal pairs, much free variation; /j/–/i/ contrast
  chiefly finally (*abeille* against *abbaye*).
- Word-final consonants are always released.

Tones and pitch accent: none. French has no lexical tone and no contrastive word stress
(§Prosody) [V JIPA p. 75; V WP-phon].

---

## Sound and spelling

French spelling is more predictable for reading than for writing: most letter groups have a
predictable sound, but one sound has many spellings [I; a standard teaching observation]. `pronunciation-cadence-mms.md` §2.4
lists the cases that make French need a G2P step: silent letters, many spellings for one sound,
one spelling for several sounds (*-ent*), liaison [V-doc].

**Vowel letters and groups** [I unless tagged]:
- *ou* /u/ (*sous*), *u* /y/ (*su*) [V JIPA for the key words]; *eu*, *œu* /ø/ or /œ/ (*ceux*,
  *sœur*) [V JIPA].
- *au*, *eau*, *o* /o/ in open syllables; *o* /ɔ/ in most closed syllables.
- *ai*, *ei* /ɛ/ (or /e/ in some final positions); *é* /e/; *è*, *ê* /ɛ/.
- *oi* /wa/; *oin* /wɛ̃/ (*soin*) [V JIPA for *soin*].
- Nasal spellings: vowel + *n*/*m* not followed by a vowel or a second *n*/*m*: *an, am, en,
  em* /ɑ̃/; *on, om* /ɔ̃/; *in, im, ain, ein, yn* /ɛ̃/; *un, um* /œ̃/ or /ɛ̃/. Before a vowel or a
  doubled consonant the vowel is oral and the consonant pronounced (the feminine *bonne* against
  masculine *bon*) [I].
- *e* without an accent: /ə/ (often silent, `e-muet`) in open syllables; /ɛ/ before two
  consonants or a final pronounced consonant; silent word-finally in most words [I].
- *y* between vowels counts as *i* + *i* (/j/ glide) [I].

**Consonant letters and groups** [I unless tagged]:
- *ch* /ʃ/ (*chou*), *j* /ʒ/ (*joue*), *gn* /ɲ/ (*agneau*) [V JIPA for key words].
- *c* and *g* are soft (/s/, /ʒ/) before *e, i, y* and hard elsewhere; *ç* keeps *c* soft before
  *a, o, u*; *ge* keeps *g* soft before *a, o*.
- *s* between vowels is /z/; *ss* is /s/.
- *qu* is /k/; *th* is /t/; *ph* is /f/.
- *h* is never pronounced. It is "mute" (*h muet*, allowing elision and liaison, as in *homme*)
  or "aspirated" (*h aspiré*, blocking both, as in *haricot*, *héros*) [V WP-liaison for the
  examples and the blocking; that *h* is silent in both is also V-doc `ResourcesData.swift`
  *homme*].
- *ill* after a vowel is /j/ (*abeille*, *travail*) [V JIPA for *abeille*; rule I]; *ill* after a
  consonant is /ij/ (*fille*, *famille*) [I], except *ville*, *mille*, *tranquille* and their
  derivatives, which have /il/ [I].
- **h aspiré words** (labels for the `elision` and `liaison` h aspiré items, A1): *haricot*,
  *héros*, *hibou*, *hache*, *haut*, *honte*, *hasard*, *hors*, plus the numbers *huit* and
  *onze* and the word *oui*, which also block elision and liaison [I; *haricot*, *héros* and
  *onze* V WP-liaison].

**Silent letters** [I unless tagged]: most final consonants are silent (*petit*, *beaucoup*,
*temps*, *français*, *trois*, *doigt* [V-doc `ResourcesData.swift`, Accent page]). Final *c, r,
f, l* are often pronounced (the "CaReFuL" teaching mnemonic), with many exceptions (the *-er*
infinitive ending, *clef*) [I]. The third-person plural verb ending *-ent* is silent [V-doc
ConceptTaxonomy.swift description of `sound-spelling-patterns`]; the same letters are /ɑ̃/ in
nouns and adverbs [I].

**Diacritics** [I unless tagged]:
- **acute** (*é*): /e/;
- **grave** (*è*): /ɛ/; on *à*, *où* it only distinguishes homographs (*a*/*à*, *ou*/*où*), with
  no sound change;
- **circumflex** (*ê, â, ô, î, û*): *ê* /ɛ/; *ô* /o/; *â* /ɑ/ for speakers who keep it [V WP-phon
  for *pâte*]; often marks a lost *s* (historical, no sound value today);
- **diaeresis** (*ë, ï, ü*): the vowel is said separately (*naïf*, *Noël*);
- **cedilla** (*ç*): /s/ before *a, o, u*.
`ConceptTaxonomy.swift` summarises the A1 scope as "what é, è, ê and ç do to the sound of a word"
[V-doc].

**Homophones written differently** (`written-homophones`, a grammar concept): *ses*, *sait*,
*c'est* and *ces*: the /e/–/ɛ/ contrast is kept by many speakers in final open syllables (*ses*
/se/ against *sait* /sɛ/) [V JIPA]; merged by others, and lost in the southern half of France [V
WP-phon]. The grader stays lenient on e/ɛ (§Varieties).

---

## Prosody

- **Stress.** French has no contrastive lexical stress. "Although French is often described as
  having stress on word-final syllables, in connected speech this is pre-empted by the accent on
  the final syllable of a group of words (sense group or accentual group)" [V JIPA p. 75, citing
  Vaissière 1992]. Wikipedia summarises the literature as ranging from "final full syllable of a
  word" to "no lexical stress at all", with the prominent view that stress falls on the last full
  syllable (not schwa) of the rhythmic group [V WP-phon].
- **Rhythm.** Syllables within a group are of roughly even length, with lengthening of the
  group-final syllable (final lengthening) [I; Vaissière 1992 is the source JIPA cites for
  "final lengthening", title read V JIPA references, content not read].
- **Syllable structure.** A "general favoring of open syllables": final consonants are
  resyllabified as onsets before a vowel-initial word [V JIPA p. 75].
- **Intonation** [V WP-phon, citing Lian 1980]:
  - continuation: a rise on the last syllable of a non-final rhythmic group;
  - finality: a sharp fall on the last syllable of a declarative;
  - yes/no question: a sharp rise on the last syllable;
  - information (wh-) question: high on the first word, falling, often with a small final rise.
- **Questions without inversion.** In everyday speech a yes/no question is often a statement
  with a final rise, with no change of word order and no *est-ce que* [I; the taxonomy's
  `question-intonation` description: "the rising melody that turns a statement into a yes/no
  question" V-doc].
- **Focus and emphasis.** French marks focus largely by syntax (cleft *c'est … qui*) and by an
  emphatic accent on the first consonant-initial syllable of the word (vowel-initial words: the
  second syllable, or the first with a liaison consonant or glottal stop inserted), rather than
  by moving word stress [V WP-phon §Emphatic stress, citing Tranel 1987].

---

## Connected speech

- **Enchaînement.** A pronounced final consonant is resyllabified onto a following vowel-initial
  word [V JIPA p. 75]. Liaison consonants are realised with enchaînement, and so are pronounced final
  consonants before a vowel-initial word in connected speech (*cher ami*) [V WP Liaison (French), en.wikipedia.org/wiki/Liaison_(French), read 2026-12-09]; how many boundaries it covers is [I].
- **Liaison.** "Underlying word-final consonants that are not pronounced before a consonant are
  pronounced only when preceding a vowel in the same rhythmic group" [V JIPA p. 75]. The usual
  liaison consonants are [z] (written *s, x, z*), [t] (written *t, d*) and [n]; [ʁ] (from *-er*) and [p]
  (only after *trop* and *beaucoup*) occur [V WP Liaison (French), en.wikipedia.org/wiki/Liaison_(French), read 2026-12-09]; both are rare [I]. Grammars class contexts as **mandatory**, **impossible** and **optional**, and
  "relatively few contexts" are systematic in spontaneous speech [V WP-liaison]:
  - mandatory (typical): determiner + noun, pronoun + verb, verb + clitic pronoun (imperative +
    *en*/*y* "always" [V WP-liaison]), many fixed expressions;
  - impossible: after *et*, after a singular noun (fixed expressions excepted, e.g. "accent
    aigu", quoted [V WP-liaison]), between a full noun subject and its verb, before *h aspiré*
    and words such as *onze*, *oui*, *yaourt* [V WP-liaison];
  - optional: everything else; realised more in careful and formal speech, a register marker
    [V WP-liaison].
  - A wrong liaison (hypercorrect or unetymological) is called a *pataquès* [V WP-liaison].
- **Elision.** Function words with final *e* or *a* lose the vowel before a vowel or mute *h*,
  marked by an apostrophe: *je* → *j'*, *le*/*la* → *l'*, *de* → *d'*, *ne* → *n'*, *me, te, se,
  que, ce* likewise; *si* → *s'* only before *il(s)* [I]. Elision is compulsory and written
  [I]. The taxonomy gives "je + ai becomes j'ai" [V-doc].
- **Schwa deletion (*e muet*).** Schwa is "unstable": it often has no phonetic realisation,
  depending on the consonants around it (the "law of three consonants") [V WP-phon for the
  instability, I for the rule's name]. Taxonomy examples *p'tit*, *j'te* [V-doc].
- **Reductions in fast, informal speech** (heard in the feed from B2) [V-doc
  ConceptTaxonomy.swift `spoken-reductions`: *chuis*, *t'as*, *y a*, *i'faut*]:
  - *ne* dropped in negation (`dropped-ne-in-speech`, a grammar concept) [V-doc];
  - *il*/*ils* reduced to [i] before a consonant [I];
  - *tu* elided to *t'* before a vowel [V-doc, *t'as*];
  - *je* devoiced and assimilated before voiceless consonants (*je sais* heard as [ʃe]) [I];
  - *il y a* reduced to [ja] [I; *y a* V-doc].
- **Assimilation.** Voicing assimilation across a deleted schwa (*médecin* with [ts]) and
  gemination where schwa deletion brings identical consonants together (*là-dedans* [ladːɑ̃])
  [V WP-phon for *là-dedans*; I for *médecin*].

---

## Varieties

- **Taught (produced and graded):** standard European French, Parisian-based (D12) [V-doc
  curriculum-map.md §4]. The grader accepts both values of the contrasts that are unstable in
  that standard: one or two low vowels (/a/, /ɑ/), /œ̃/ or /ɛ̃/, /e/ or /ɛ/ in non-final
  positions, a kept or dropped schwa [I for the acceptance policy; the variation is V JIPA and
  V WP-phon].
- **Accepted for recognition only** (`regional-accents`, C2; D12 keeps their audio out of the
  feed) [V-doc fr.md header]:
  - **Southern France:** /e/–/ɛ/ in complementary distribution only [V WP-phon]; schwa often
    pronounced; /œ̃/ often kept [I for schwa; V WP-phon that "some dialects" keep /œ̃/].
  - **Belgium and Arpitan-substrate areas:** final-open /o/–/ɔ/ and /ø/–/œ/ contrasts kept
    (*pot* /pɔ/ against *peau* /po/), "lost in almost all of France" [V WP-phon, citing
    Kalmbach 2011]; /œ̃/ kept [I; WP-phon says only that "some dialects" keep it]; *septante*, *nonante* for 70 and 90 [I].
  - **Switzerland:** *septante*, *huitante* (some cantons), *nonante* [I]; slower tempo is a
    stereotype, not a description [I].
  - **Quebec:** /a/–/ɑ/ kept [I; not in WP-phon, whose /a/–/ɑ/ discussion is about France]; lax allophones [ɪ ʏ ʊ] of /i y u/ in closed syllables
    (*petite* against *petit*); /ɛ̃/ → [ẽ], /ɑ̃/ → [ã]
    [V WP-phon, citing Walker 1984 and Carignan 2011]; /t/ affricated in the page's transcription of
    *petit* [pə.t͡si], while the rule "/t d/ → [ts dz] before /i y/" is not stated there [I]; close vowels devoiced between voiceless
    consonants [V WP-phon]; diphthongised long vowels [I].
  - **West and Central African French:** often an alveolar tap or trill for /ʁ/ [I; JIPA notes
    "an apical trill [r] occurs in some dialects" without naming them, V JIPA]; syllable-timed
    prosody with less final lengthening [I].
- **The rhotic across varieties:** [ʁ], [ʀ] and [r] all occur [V JIPA]. Okiri produces and models
  [ʁ]; a learner's trilled [r] is understood by French listeners and is not scored as wrong
  (it is a known dialect value, D8 scoring is word-level anyway) [I for the policy].

---

## Concept notes

One entry per pronunciation concept of the map (19), in map order. Native languages: en, es,
zh-Hans, hi, pt-BR. Scoring refers to today's Say-it path: ElevenLabs Scribe transcript, then
`ShadowingScorer.swift` (accent-, case- and punctuation-folded word parts aligned by longest
common subsequence) [V-doc ShadowingScorer.swift header, read today]; and to the MMS / phone
path of `pronunciation-cadence-mms.md` at Practice level only, never counted toward level-up
(D8, owner note of 8 December 2026 in `pronunciation-scoring-design.md`) [V-doc].

### `guttural-r`
- **Target:** /ʁ/, a uvular fricative, often an approximant word-finally; it "may also be
  devoiced" and a uvular trill [ʀ] is "fairly common" for some speakers [V JIPA p. 75]; devoiced
  [χ] "before or after a voiceless obstruent or at the end of a sentence" [V WP French phonology, en.wikipedia.org/wiki/French_phonology, read 2026-12-09]; the
  examples *très*, *quatre* are the author's choice [I]; [ʀ] accepted by the grader [I, Okiri policy].
- **Common errors:** en: alveolar or retroflex approximant [ɹ], or a vocalised r after vowels
  (non-rhotic English) [I]. es: alveolar tap [ɾ] or trill [r] [I]. pt-BR: the Brazilian
  "strong r" is often already a velar or glottal fricative [x, h], close but too far back or
  too weak; the tap [ɾ] appears between vowels [I]. hi: alveolar tap [ɾ] [I; V-doc fr.md
  contrast notes]. zh-Hans: Mandarin retroflex approximant (Pinyin *r*) or an [l] substitute in
  clusters (*tr*, *gr*) [I]. All: overcorrection to a harsh [χ] or [x] [I].
- **Minimal pairs:** *roue* / *loup* (/ʁ/–/l/) [V JIPA key words]; *roue* / *goût* (/ʁ/–/g/)
  [V JIPA key words]; *rare* / *gare* [I]. There is no French pair for /ʁ/ against [ɾ] or [r]
  (they are variants, not phonemes) [V JIPA, rhotic described as one phoneme].
- **Scoring:** transcript matching cannot hear the r's quality: [ɹ] or [r] still yields the
  right word [V-doc pronunciation-scoring-design.md §1]. It catches only a dropped r that
  changes the word. The phone path diagnoses /ʁ/ (AUC 0.93 on simulated errors) [V-doc
  pronunciation-cadence-mms.md §0]. Practice feedback only (D8).
- **Sources:** [V JIPA] p. 74–75; [V-doc] `ResourcesData.swift` R words (*rue, rouge, Paris,
  merci, très, grand, restaurant, partir*); [V-doc] pronunciation-cadence-mms.md §0; error
  lists [I].

### `nasal-vowels`
- **Target:** /ɑ̃/ (*sans*), /ɔ̃/ (*son*), /ɛ̃/ (*saint*); /œ̃/ accepted, usually merged with /ɛ̃/
  in the taught standard. No nasal consonant follows the vowel [I]. The Accent page models *un* as
  /œ̃/ (`ResourcesData.swift`), the conservative value, while lessons model /ɛ̃/; both are
  accepted until the owner picks one model (map judgement call 12) [V-doc for the Accent page].
- **Common errors:** en: oral vowel + [n] or [ŋ] (*bon* as [bɔn]); /ɑ̃/ and /ɔ̃/ confused [V-doc
  pronunciation-scoring-design.md §4.1]. es: oral vowel + [n]/[ŋ], since Spanish has no nasal
  vowel phonemes [I]. pt-BR: Portuguese nasal vowels and diphthongs substituted ([ɐ̃w̃], [õ],
  [ẽ]), with a nasal off-glide [I; V-doc fr.md contrast notes]. hi: Hindi nasal vowels help,
  but qualities differ and a homorganic nasal may be added before stops [I; V-doc fr.md]. zh-Hans:
  vowel + [n] or [ŋ] coda (Pinyin *-an, -ang, -ong*) [I].
- **Minimal pairs:** *sans* / *son* / *saint* (/ɑ̃ ɔ̃ ɛ̃/) [V JIPA key words]; *brin* / *brun*
  (/ɛ̃/–/œ̃/, for speakers who keep it) [V WP-phon]; *sans* / *sa* (nasal against oral) [V JIPA
  key words]; *bon* / *bonne* (nasal vowel against oral vowel + /n/) [I].
- **Scoring:** transcript matching catches a nasal swap only when it produces a different word
  the recogniser prefers (*sans* heard as *son*); an [ɔn]-for-[ɔ̃] error is usually still
  transcribed as the target [I]. The phone path is weak on nasal vowels (AUC 0.54–0.64) [V-doc
  pronunciation-cadence-mms.md §0]. Practice only (D8).
- **Sources:** [V JIPA] p. 74; [V WP-phon] (Quebec and /œ̃/ notes); [V-doc] `ResourcesData.swift`
  nasal words; [V-doc] pronunciation-scoring-design.md §4.1; error lists [I].

### `silent-final-consonants`
- **Target:** most written final consonants are not pronounced (*petit, vous, beaucoup*); final
  *-s* and *-x* of plurals are silent; final *c, r, f, l* often pronounced [V-doc
  ConceptTaxonomy.swift for the examples; I for the rules].
- **Common errors:** en, es, pt-BR: spelling pronunciation (*petit* with [t], *vous* with [s])
  [V-doc pronunciation-scoring-design.md §4.1 for en; I for es, pt-BR]. zh-Hans: may drop or
  add a vowel after the consonants that are pronounced, since Mandarin allows only nasal codas
  [I]. hi: spelling pronunciation, and an epenthetic vowel after final clusters [I]. All:
  overgeneralising silence to *-c, -r, -f, -l* finals and to feminine forms [I].
- **Minimal pairs:** *petit* / *petite* (silent /t/ against pronounced /t/: the masculine–feminine
  pattern) [I]; *vert* / *verte* [I]; *gros* / *grosse* [I].
- **Scoring:** transcript matching usually cannot catch an added final consonant: the recogniser
  still writes *petit* [V-doc pronunciation-scoring-design.md §4.1 notes it is "not reliably
  detectable"]. It can catch *petit* said as *petite* only when the context makes the recogniser
  choose the feminine [I]. On-device two-hypothesis scoring is planned [V-doc].
- **Sources:** [V-doc] ConceptTaxonomy.swift, `ResourcesData.swift` (silent-letter words);
  [V-doc] pronunciation-scoring-design.md §4.1; rules [I].

### `accent-marks`
- **Target:** *é* /e/, *è* and *ê* /ɛ/, *ç* /s/; *à*, *où* mark homographs with no sound change;
  diaeresis separates vowels [V-doc ConceptTaxonomy.swift scope "é, è, ê and ç"; values I].
- **Common errors:** en: ignoring accents, reading *é* as English "ay" with a glide [eɪ] [V-doc
  pronunciation-scoring-design.md §4.1]. es, pt-BR: reading the acute as a stress mark (its
  meaning in Spanish and Portuguese) and stressing that syllable [I]; pt-BR: reading *ê* as
  closed [e] (its Portuguese value) instead of /ɛ/ [I]. zh-Hans: reading accents as Pinyin
  tone marks [I]. hi: no Latin-script diacritic habits; risk of ignoring them [I].
- **Minimal pairs:** *sale* / *salé* [I]; *ses* / *sait* (spelled *e* against *ai*, /e/–/ɛ/) [V
  JIPA key words]; *ou* / *où* (homophones: the accent is spelling only) [I].
- **Scoring:** the scorer folds accents before matching [V-doc ShadowingScorer.swift header], so a
  Say-it line can never fail on an accent; *sale* said for *salé* fails only if the recogniser
  writes a different word [I]. The e/ɛ distinction is scored leniently by design [V-doc
  pronunciation-scoring-design.md §4.1]. Mainly a reading rule; text lessons prove it.
- **Sources:** [V-doc] ConceptTaxonomy.swift; [V JIPA] p. 73 for /e/–/ɛ/; [V-doc]
  ShadowingScorer.swift, pronunciation-scoring-design.md; values and errors [I].

### `elision`
- **Target:** *je, le, la, de, ne, me, te, se, que, ce* lose their vowel before a vowel or mute
  *h*: *j'*, *l'*, *d'* [V-doc ConceptTaxonomy.swift, "je + ai becomes j'ai"; list I]. Blocked by
  *h aspiré* [V WP-liaison].
- **Common errors:** en, zh-Hans, hi: full form kept ([ʒə] + vowel) [V-doc
  pronunciation-scoring-design.md §4.1 for "je ai"; I for zh-Hans, hi]. es, pt-BR: may treat it
  as optional vowel merging (as in their synalepha) and elide where French does not (*si* before
  *elle*) [I]. All: eliding before *h aspiré* [I].
- **Minimal pairs:** *le* / *l'* (the form choice before a vowel) [V-doc]; mute *homme* against
  *h aspiré* *héros* (elision allowed against blocked) [V WP-liaison for *héros*; V-doc
  `ResourcesData.swift` for *homme*].
- **Scoring:** the scorer splits at apostrophes, so *l'eau* and *l eau* compare equal [V-doc
  ShadowingScorer.swift]; a recogniser writing *je ai* would leave an extra part and lower the
  score, but recognisers rarely print a non-word sequence [I]. Elision is also proved in text
  (typed answers).
- **Sources:** [V-doc] ConceptTaxonomy.swift, ShadowingScorer.swift; [V WP-liaison] for *h
  aspiré*; list and errors [I].

### `liaison`
- **Target:** (A1 slice) the compulsory liaisons met in the first phrases: determiner + noun,
  subject pronoun + verb, with [z], [t] or [n] [V-doc curriculum-map.md M7: "article + noun,
  pronoun + verb"; consonants I].
- **Common errors:** en, zh-Hans, hi: no liaison (a glottal break before the vowel) [V-doc
  pronunciation-scoring-design.md §4.1 for "missing [z]"; I for zh-Hans, hi]. es: the written *s*
  said as [s] rather than [z] [I]; pt-BR already voices a word-final *s* before a vowel, a
  helpful transfer, but may palatalise a liaison [t] or [d] before /i/ to [tʃ dʒ] [I]. All: liaison with the spelled consonant value
  (*d* said [d] rather than [t]) [I].
- **Minimal pairs:** labels only: *les* with [z] before a vowel-initial noun against *les*
  without before a consonant-initial noun [I]; pronoun *ils* with [z] before a vowel-initial verb
  against *ils* + *s*-initial verb [I]. No single-word pair exists (liaison is a two-word process).
- **Scoring:** a missing liaison does not change the transcript; transcript matching cannot see
  it [V-doc pronunciation-scoring-design.md §4.1]. Practice only (D8); text items test the rule.
- **Sources:** [V JIPA] p. 75 (definition); [V-doc] curriculum-map.md M7; [V-doc]
  pronunciation-scoring-design.md §4.1; errors [I].

### `alphabet-and-spelling-aloud`
- **Target:** letter names, accents named (*accent aigu*, *accent grave*, *accent circonflexe*,
  *cédille*), *double* for doubled letters, symbols for emails (*arobase*, *point*, *tiret*)
  [V-doc ConceptTaxonomy.swift scope; names I].
- **Common errors:** en: swapping G /ʒe/ and J /ʒi/, E /ə/ and I /i/ (English letter names
  interfere) [I]. es: reading E and I with Spanish values, J as *jota* [I]. pt-BR: Portuguese
  letter names with similar shapes (G *gê*, J *jota*) [I]. zh-Hans: Pinyin letter values, or
  English letter names [V-doc fr.md contrast note on Pinyin; I for detail]. hi: English letter
  names (the Latin alphabet is usually learnt through English) [I].
- **Minimal pairs:** letter names G / J, E / I / U [I]; *accent aigu* / *accent grave* (labels)
  [I].
- **Scoring:** a recogniser may print a letter as a capital, as a word or not at all; transcript
  matching is unreliable for single letters [I; not measured]. Prove it with listening items
  (write the letters you hear) and typed answers.
- **Sources:** [V-doc] ConceptTaxonomy.swift; letter names and errors [I].

### `sound-spelling-patterns`
- **Target:** reading the common letter groups aloud: *ou, u, eu, au, eau, ai, oi, ch, gn,
  qu*, the nasal groups, soft and hard *c*/*g*, intervocalic *s* /z/, and the silent verb ending
  *-ent* [V-doc ConceptTaxonomy.swift for *-ent*; group values I, key words V JIPA].
- **Common errors:** en: *ou* read as [aʊ], *u* as [ʌ] or [ju], *ch* as [tʃ], *-ent* pronounced
  [I]. es: *ch* as [tʃ], *j* as [x], *z* and *s* as [s], *u* as [u] [I]. pt-BR: *-em*/*-ent*
  read as a Portuguese nasal diphthong, *lh*-like reading of *ill* [I]. zh-Hans: Pinyin values
  (*x, q, zh, c* expectations; *u* read [u]) [I]. hi: English-mediated values [I].
  **Consonant contrasts** (no concept yet; proposed `consonant-contrasts`, map judgement call 4)
  [I]: es: no /v/ (*vous* and *boue* merged as [b]), no /z/ (*zoo* said with [s]) and no /ʒ/
  (*je*, *jour* said with [ʝ] or [tʃ]); zh-Hans: voicing replaced by aspiration (French
  unaspirated /p t k/ heard as /b d g/, voiced /b d g/ produced voiceless), /v/ as [w]; hi: /v/
  and /w/ merged; en: aspirated /p t k/; pt-BR: /t d/ palatalised to [tʃ dʒ] before /i/
  (*petit*, *dire*) and final /l/ vocalised (*il*, *sel*).
- **Minimal pairs:** *vous* / *boue* (/v/–/b/), *zoo* / *sous* (/z/–/s/), *pou* / *boue*
  (/p/–/b/) [V JIPA key words]; *chou* / *joue* (/ʃ/–/ʒ/) [V JIPA key words]; *sous* / *su* (*ou* against
  *u*) [V JIPA]; *parle* / *parlent* (homophones: the *-ent* is silent) [I]; *poison* / *poisson*
  (single *s* /z/ against *ss* /s/) [I].
- **Scoring:** *parle*/*parlent* are homophones, so the transcript cannot show which was meant;
  the recogniser chooses by context [I]. Reading-aloud errors that create another word (*su*
  for *sous*) are caught when the recogniser writes that word [I].
- **Sources:** [V JIPA] key words; [V-doc] ConceptTaxonomy.swift; [V-doc]
  pronunciation-cadence-mms.md §2.4 (French needs G2P); rules [I].

### `question-intonation`
- **Target:** the yes/no question melody: a sharp rise on the last syllable, on statement word
  order [V WP-phon, citing Lian 1980; V-doc ConceptTaxonomy.swift description].
- **Common errors:** en: a rise that starts too early, or a fall on an intonation question
  because English inverted questions often fall [I]. es, pt-BR: similar rising pattern exists;
  the risk is a smaller final rise [I]. zh-Hans: intonation fighting lexical tone habits; a
  sentence-final particle (*ma*) used instead of a rise in Mandarin, so the rise is new [I;
  V-doc fr.md contrast note]. hi: yes/no questions with *kyā* in Hindi; the pure rise is less
  practised [I].
- **Minimal pairs:** label pair: the same words as a statement (final fall) and as a yes/no
  question (final rise) [V WP-phon for the two patterns].
- **Scoring:** transcript matching cannot hear intonation; Scribe may or may not print a question
  mark, and the scorer ignores punctuation anyway [V-doc ShadowingScorer.swift]. The MMS pitch
  path detects a flattened melody against a native reference (AUC 0.92 for French) [V-doc
  pronunciation-cadence-mms.md §0]; only "flatter than the native" is a defensible verdict
  [V-doc]. Practice only.
- **Sources:** [V WP-phon]; [V-doc] ConceptTaxonomy.swift, pronunciation-cadence-mms.md; errors
  [I].

### `e-muet`
- **Target:** /ə/ (*ce*) dropped in ordinary speech where the consonants around it allow (*p'tit*,
  *j'te*), kept where dropping would make three consonants hard to say; not deleted when it carries
  group-final stress, as with imperative + *le*, realised close to [ø] (*dis-le* [di.ˈlø]) [V
  WP-phon §Schwa] [V JIPA for *ce* /ə/; V-doc ConceptTaxonomy.swift examples; V WP-phon for the
  "instability"; rule detail I].
- **Common errors:** en: reducing every unstressed vowel to schwa (*été* with a reduced vowel),
  not only *e* [I]. es, pt-BR: pronouncing every *e* as a full [e] (or [i] in pt-BR final
  position) [I; V-doc fr.md contrast note for es]. zh-Hans: adding a schwa-like vowel after final
  consonants (an epenthetic vowel) [I]. hi: inherent-vowel deletion habits are similar, which
  helps; risk of adding [ə] after final clusters [I].
- **Minimal pairs:** *ce* / *ceux* / *sœur* (/ə ø œ/) [V JIPA key words]; *le* / *les* (/ə/–/e/)
  [I].
- **Scoring:** keeping or dropping schwa are both correct in most positions, so it is never
  penalised [V-doc pronunciation-scoring-design.md §4.1]. A recogniser normalises *p'tit* to
  *petit* [I], which is fine for matching.
- **Sources:** [V JIPA] p. 73; [V WP-phon] schwa section; [V-doc] ConceptTaxonomy.swift,
  pronunciation-scoring-design.md; errors [I].

### `vowel-contrasts`
- **Target:** /y/–/u/ (*su*/*sous*; *tu*/*tout*) is the core; /e/–/ɛ/ in final open syllables
  (*ses*/*sait*); /ø/–/œ/–/o/ [V JIPA; V-doc ConceptTaxonomy.swift for *tu*/*tout*, *les*/*lait*].
- **Common errors:** en: /y/ as [u] or [ju] (*tu* as [tu]); diphthongised /e/ [eɪ] and /o/ [oʊ]
  [V-doc pronunciation-scoring-design.md §4.1]. es: /y/ as [u] or [i]; five-vowel system merges
  /e ɛ/ and /o ɔ/, and /ø œ/ are new [I; V-doc fr.md contrast note]. pt-BR: Portuguese has /e ɛ/
  and /o ɔ/ (helpful), but /y ø œ/ are new [I]. zh-Hans: Mandarin has [y] (Pinyin *ü*), a strong
  help for /y/; mid-vowel contrasts are new [I]. hi: no front rounded vowels; /y/ as [u] or [i]
  [I].
- **Minimal pairs:** *su* / *sous* (/y/–/u/) [V JIPA]; *tu* / *tout*, *rue* / *roue*, *vu* /
  *vous* [V-doc `ResourcesData.swift`]; *ses* / *sait*, *poignet* / *poignée* (/e/–/ɛ/) [V JIPA];
  *ceux* / *sœur* vowels (/ø/–/œ/, not a minimal pair, key words) [V JIPA]; *si* / *su* (/i/–/y/)
  [V JIPA key words].
- **Scoring:** /y/–/u/ errors produce a different word (*tout* for *tu*), which a recogniser may
  print, so transcript matching catches some of them; it misses them when context pulls the
  recogniser back to the target [V-doc pronunciation-scoring-design.md §1]. The phone path
  diagnoses y/u (AUC 0.98–1.00) but is weak on e/ɛ (0.65–0.88) [V-doc
  pronunciation-cadence-mms.md §0]; e/ɛ is scored leniently. Practice only.
- **Sources:** [V JIPA] p. 73; [V-doc] ConceptTaxonomy.swift, `ResourcesData.swift`,
  pronunciation-scoring-design.md, pronunciation-cadence-mms.md; errors [I].

### `rhythm-and-stress`
- **Target:** even syllables, prominence and lengthening on the last full syllable of the
  rhythmic group, no lexical word stress [V JIPA p. 75; V WP-phon].
- **Common errors:** en: lexical stress inside words (*Paris* stressed on the first syllable)
  and reduced unstressed vowels [V-doc fr.md contrast note; I for the example]. es, pt-BR:
  penultimate lexical stress carried over (Spanish *Paris* habits; Portuguese reduces post-tonic
  vowels) [I]. zh-Hans: every syllable given a full tone-like pitch; no group-final lengthening
  [I]. hi: Hindi stress is weak and syllable-timed, close to French; risk is small [I].
- **Minimal pairs:** none in French (no contrastive word stress) [V JIPA, V WP-phon]. Label
  pair: word stressed inside the word against stress on the group-final syllable.
- **Scoring:** not scorable by transcript or phone scoring [V-doc pronunciation-scoring-design.md
  §4.1]. Rhythm correlation against a native reference is weak (AUC 0.81 for French simulated
  timing errors; native-to-native ≈0.6) [V-doc pronunciation-cadence-mms.md §0]. Listening and
  shadowing practice only.
- **Sources:** [V JIPA] p. 75; [V WP-phon] stress section; [V-doc]
  pronunciation-scoring-design.md, pronunciation-cadence-mms.md; errors [I].

### `liaison-rules`
- **Target:** (B1) the three classes: mandatory, impossible (after *et*, after singular nouns,
  between noun subject and verb, before *h aspiré*, *onze*, *oui*), optional (register marker)
  [V WP-liaison].
- **Common errors:** all: liaison after *et* and before *h aspiré* (hypercorrection), and
  over-producing optional liaisons in casual speech [V WP-liaison, *pataquès* and
  hypercorrection]. en, zh-Hans, hi: missing mandatory ones [I]. es: [s] for [z] [I]. pt-BR: palatalised [tʃ dʒ]
  for a liaison [t]/[d] before /i/ [I].
- **Minimal pairs:** *héros* (no liaison, *h aspiré*) against *homme* (liaison) as the word that
  follows a plural determiner [V WP-liaison for *héros*; I for the pairing]; *onze* (no liaison)
  [V WP-liaison].
- **Scoring:** a forbidden liaison may change the transcript when it creates another word
  boundary [I]; usually it does not. Two-hypothesis phone scoring is planned for the production
  slice [V-doc pronunciation-scoring-design.md §4.1]. Text items (choose where to link) carry the
  proof now.
- **Sources:** [V WP-liaison]; [V JIPA] p. 75; [V-doc] pronunciation-scoring-design.md; errors
  [I].

### `intonation`
- **Target:** the four basic melodies: continuation rise, finality fall, yes/no rise, wh-question
  fall from a high start; an order or request differs by a falling, flatter contour [V WP-phon
  for the four patterns; V-doc ConceptTaxonomy.swift for request against order; contour of
  orders I].
- **Common errors:** en: English nuclear accent placed on a content word inside the group, and
  falls inside the group where French continues to rise [I]. es, pt-BR: patterns are broadly
  similar; risk is a narrower pitch range [I]. zh-Hans: lexical tone imposed on each syllable [I;
  V-doc fr.md]. hi: [I] not documented here.
- **Minimal pairs:** label pairs: continuation rise against finality fall on a non-final group;
  yes/no rise against wh-question fall [V WP-phon].
- **Scoring:** not phone-scorable [V-doc pronunciation-scoring-design.md §4.1]; pitch range and
  flatness against a native clip are measurable (range halved: AUC 0.87 for French) [V-doc
  pronunciation-cadence-mms.md §0]. Practice only.
- **Sources:** [V WP-phon]; [V-doc] ConceptTaxonomy.swift, pronunciation-scoring-design.md,
  pronunciation-cadence-mms.md; errors [I].

### `spoken-reductions`
- **Target:** (B2, mostly listening) recognising *chuis*, *t'as*, *y a*, *i'faut*, dropped *ne*,
  schwa deletion chains [V-doc ConceptTaxonomy.swift].
- **Common errors:** all: not recognising reduced forms in the feed; producing reductions in
  formal contexts once learnt [I]. en, zh-Hans: segmenting reduced clusters as unknown words [I].
  es, pt-BR: expecting full vowels [I].
- **Minimal pairs:** label pairs: full form against reduced form (*je suis* / *chuis*; *tu as* /
  *t'as*; *il y a* / *y a*) [V-doc ConceptTaxonomy.swift for the reduced forms].
- **Scoring:** both forms are acceptable variants; a recogniser normalises reduced speech to
  standard spelling or prints the reduced form inconsistently [I; not measured]. Listening items
  carry the proof.
- **Sources:** [V-doc] ConceptTaxonomy.swift; [V-doc] pronunciation-scoring-design.md §4.1 ("not
  scorable"); errors [I].

### `linking-and-enchainement`
- **Target:** final pronounced consonants resyllabified onto a following vowel (enchaînement);
  vowel-to-vowel transitions without a glottal stop; the phrase heard as one unit [V JIPA p. 75;
  V WP-liaison].
- **Common errors:** en, hi: a glottal stop or pause before vowel-initial words [I]. zh-Hans:
  syllable-by-syllable delivery with breaks [I]. es, pt-BR: linking exists in both (a help)
  [I].
- **Minimal pairs:** label pair: a word-final consonant linked to the next vowel against the same
  consonant released before a pause [V JIPA, "word-final consonants are always released"].
- **Scoring:** not scorable now [V-doc pronunciation-scoring-design.md §4.1]. Listening
  (segment the phrase) and shadowing practice.
- **Sources:** [V JIPA] p. 75; [V WP-liaison]; [V-doc] pronunciation-scoring-design.md; errors
  [I].

### `expressive-intonation`
- **Target:** (C1) hearing irony, doubt, irritation and delight in the melody, including the
  initial emphatic accent and widened or compressed pitch range [V-doc ConceptTaxonomy.swift for
  the attitudes; I for the cues].
- **Common errors:** all: reading attitude from words only; en: transferring English sarcastic
  contours [I]. zh-Hans, hi: [I] not documented here.
- **Minimal pairs:** label pairs: neutral against ironic delivery of the same words; neutral
  against emphatic (initial accent) [I].
- **Scoring:** not scorable [V-doc pronunciation-scoring-design.md §4.1]. Listening items
  (which attitude?) only.
- **Sources:** [V-doc] ConceptTaxonomy.swift, pronunciation-scoring-design.md; cues [I].

### `regional-accents`
- **Target:** (C2, recognition only in practice) following Southern, Belgian, Swiss, Quebec and
  African French as heard [V-doc ConceptTaxonomy.swift; V-doc curriculum-map.md M19]; the
  features listed under §Varieties [V WP-phon, V JIPA, I as tagged there].
- **Common errors:** all: mishearing Quebec affricates [ts dz] and lax vowels; missing Southern
  pronounced schwas; counting with *septante*/*nonante* [I].
- **Minimal pairs:** *pot* / *peau* (kept in Belgium, merged in most of France) [V WP-phon];
  *patte* / *pâte* (in France "most often preserved in word-final stressed syllables" where kept at all [V WP-phon]; kept in Quebec [I]).
- **Scoring:** nothing to produce; not scorable. D12 keeps regional audio out of the feed, so
  practice is lesson audio only [V-doc curriculum-map.md M19, D12].
- **Sources:** [V WP-phon]; [V JIPA] abstract and p. 75; [V-doc] curriculum-map.md; errors [I].

### `prosody-for-precision`
- **Target:** (C2) using group boundaries, emphasis and intonation to disambiguate (where a
  rhythmic group ends, which element is focused, whether a liaison is made, as in the adjective /
  noun reading of *précieux* before a vowel [V WP-liaison]) [V-doc ConceptTaxonomy.swift for
  the concept].
- **Common errors:** all: flat delivery that leaves grouping ambiguous; English-style contrastive
  stress on a word instead of a cleft or a phrase break [I].
- **Minimal pairs:** label pair: the same word string grouped two ways (boundary before against
  after a word) [I]; *précieux* with and without liaison [V WP-liaison].
- **Scoring:** not scorable [I; consistent with pronunciation-scoring-design.md §4.1 for
  prosody]. Proved by speaking tasks judged on transcript content and by listening items.
- **Sources:** [V-doc] ConceptTaxonomy.swift; [V WP-liaison]; [I].

---

## Speech technology notes

What is in the app today [V-doc]: device TTS (AVSpeechSynthesizer, `fr-FR`, quality tiers basic
/ enhanced / premium), shared cloud lines and ElevenLabs for premium voices (`VoiceRouting.swift`,
`TargetLanguageConfig.swift` `ttsLocale: "fr-FR"`); speech recognition through the `stt-proxy`
function to ElevenLabs Scribe (`SpeechToText.swift`, `asrLocale: "fr-FR"`); the MMS / eSpeak
phone path is a research prototype (`pronunciation-cadence-mms.md`). No French-specific TTS or
ASR error rates for Okiri content have been measured, except the MMS figures quoted below.

**Measured (Okiri documents).**
- MMS free-decode character error rate on native French speech: 0.03 [V-doc
  pronunciation-cadence-mms.md §4]. MMS-TTS French sentences round-trip with 0% and 14% WER on
  two sentences [V-doc speech-worker.md].
- MMS characters score spelling, not sound: silent spelling changes are flagged as errors; the
  eSpeak phone path has a 21% native false-alarm rate (G2P against real pronunciation) [V-doc
  pronunciation-cadence-mms.md §0].
- Native reference audio beats TTS as a prosody reference (native-to-TTS pitch correlation
  0.27–0.54 against 0.53–0.69 native-to-native) [V-doc pronunciation-cadence-mms.md §0].

**Known risks, not measured for Okiri** (all [I] unless tagged):
- **Numbers.** *soixante-dix*, *quatre-vingts*, *quatre-vingt-dix* are long and recognisers
  print digits; `ShadowingScorer.swift` has no number normalisation (it compares folded word
  parts only) [V-doc, read today], so a Say-it line with a number word fails when Scribe prints
  "70". Content rule: Say-it and pronunciation lines either avoid numbers or are authored with
  both forms accepted. Final consonants of *six*, *dix*, *huit*, *cinq*, *neuf* vary with the
  next word (silent before a consonant in careful speech, linked before a vowel, said alone);
  TTS often gets these wrong, so number drills use the stand-alone forms. TTS reads *70* the
  France way; Belgian/Swiss *septante* is never produced by an `fr-FR` voice.
- **Abbreviations and symbols.** *M.*, *Mme*, *Mlle*, *n°*, *etc.*, *1er*, *2e*, *14h30*,
  *km/h*, *€* after the amount, *%*: device voices expand them inconsistently. Content rule:
  write them out in any line that is voiced.
- **Liaison and *h aspiré* in TTS.** Synthetic voices sometimes miss mandatory liaisons or make
  forbidden ones (after *et*, before *h aspiré* words) [I; consistent with V WP-liaison on
  hypercorrection]. Every authored liaison line is listened to (or its IPA checked) before it is
  used as a model for `liaison` or `liaison-rules`.
- **Heteronyms.** *-ent* verb endings against *-ent* nouns and adjectives (*couvent*,
  *président*), *fils* (son / threads), *est* (is / east), *plus* ([ply], [plys], [plyz]),
  *tous* ([tu]/[tus]), *os* singular against plural: TTS may pick the wrong reading. Avoid them in
  voiced lines or check the audio.
- **Loanwords and names.** English loans (*parking* with [ŋ] [V JIPA], *week-end*, *email*) and
  foreign names get either a French or an English reading; recognisers spell them variably.
  Avoid them in scored lines.
- **Homophones in recognition.** *ses / ces / c'est / sait*, *parle / parles / parlent*, *a / à*,
  *ou / où*, *vert / verre / ver / vers*: the transcript is the recogniser's guess, chosen by
  context, so spelling and grammar cannot be checked from speech [I; V-doc
  pronunciation-scoring-design.md §1 for the general argument]. The scorer's accent folding
  already merges *a/à* and *ou/où* [V-doc ShadowingScorer.swift].
- **Variety.** `fr-FR` voices and recognisers are tuned to European French; Quebec or African
  learners' speech is untested [I; not measured]. A trilled [r] is usually still recognised
  (not measured).
- **Reduced speech.** Recognisers normalise *chuis*, *t'as*, *y a* to standard spelling or not,
  inconsistently [I; not measured]; reduced forms stay out of scored Say-it lines.
- **Single words.** Very short words (*tu*, *vu*, letter names) are poorly recognised and poorly
  synthesised in isolation; MMS-TTS single words are poorly intelligible (near-miss AUC
  0.50–0.73) [V-doc pronunciation-cadence-mms.md §0]. Minimal-pair drills use recorded or premium
  TTS audio, checked once, not device TTS.
