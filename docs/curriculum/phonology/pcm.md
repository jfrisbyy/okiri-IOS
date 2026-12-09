# Nigerian Pidgin (pcm, Naijá): pronunciation and phoneme notes

```gate
language: pcm
variety: everyday urban Naija of BBC News Pidgin, Wazobia FM, skits and Afrobeats interviews (map decision 1); every regional, deep and English-leaning realisation accepted
inventory_source: Faraclas 2013, APiCS Online language 17, features 119–130 and segment features 131–291 (CLDF values.csv, parameters.csv and codes.csv read 9 December 2026; segment features re-read by reviewer C the same day) [V]; Ofulue and Esizimetor, Guide to Standard Naijá Orthography (letters and digraphs) [V SNO guide, ifra-nigeria.org, read 2026-12-09]
pronunciation_concepts: 17
written_by: session 8 migration agent, 9 December 2026, from the interim notes (`notes/pcm.md` old §3 and the 17 pronunciation blocks, reviewed by two AI reviewers) and the map's pronunciation section
```

**Status.** `docs/languages/STANDARD.md` §2.3. Built on 9 December 2026 from the reviewed interim
notes (old §3 "Pronunciation, tone and phoneme notes" and the pronunciation concept blocks) and the
map's "Pronunciation inventory notes". AI-written; **no native speaker or Nigerian linguist has
checked it**, and none is assumed. The inventory features were re-read today from the APiCS CLDF
export (https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/, `values.csv`,
`parameters.csv`, `codes.csv`, language 17, HTTP 200) and are tagged [V]; one fact the interim notes
did not carry was found in that re-read (F125: only [ʃ] among the palato-alveolar sibilants) and is
listed in `reviews/pcm.md`, "Post-review changes (migration)". No Naija sentences are written here;
single words appear as labels.

Evidence tags as in the standard: [V] verified today against the named source; [V-doc] from another
Okiri document (named); [V computed UD] counted in UD_Naija-NSC; [I] unverified; *(judgement)* a
design decision.

## Inventory

### Vowels

Source: APiCS 17 F121 "four vowel heights", F122 "nasal vowels present only as minor allophones",
F123 "[ə] does not exist" [V, read today]; the seven oral vowels i, e, ɛ, a, u, o, ɔ are each "exists
(as a major allophone)" in the APiCS segment features F252–F259, with [ɪ] and [ʊ] only minor
allophones (F263, F273) [V, reviewer C re-read]; also Wikipedia, "Nigerian Pidgin" [V Wikipedia Nigerian Pidgin, en.wikipedia.org, read 2026-12-09]; spelling from the SNO guide [V SNO guide, ifra-nigeria.org, read 2026-12-09].

| | Front | Central | Back |
|---|---|---|---|
| Close | i | | u |
| Close-mid | e | | o |
| Open-mid | ɛ | | ɔ |
| Open | | a | |

- Everyday spelling and SNO both write *e* for /e, ɛ/ and *o* for /o, ɔ/ [V SNO guide, ifra-nigeria.org, read 2026-12-09].
- No schwa: unstressed syllables keep full vowels (F123 [V]).
- Nasal vowels are minor allophones only (F122 [V]; [ɛ̃] only in loanwords, F287 [V]), unlike Patwa
  (APiCS 8 F122: present in a prominent way [V]).
- Vowel length is not contrastive: long vowels exist only as minor allophones (F274–F281 [V]).

### Consonants

Source: APiCS 17 F124 (both [f] and [v]), F125 (of the palato-alveolar sibilants only [ʃ]), F126
([z] a major allophone), F127 (neither [θ] nor [ð]), F128 ([ɲ] a major allophone), F129
(prenasalised segments exist), F130 ([h] a major allophone) [V, read today]; every other cell from
the APiCS segment features (F131–F221: "exists (as a major allophone)"), re-read by reviewer C on
9 December 2026 [V]; [k͡p], [g͡b] also from the SNO digraphs *kp*, *gb* [V SNO guide, ifra-nigeria.org, read 2026-12-09]. The
rhotic is a flap [ɾ] (F184 exists; the trill [r], F183, does not) [V].

| | Labial | Labio-dental | Alveolar | Palato-alveolar | Palatal | Velar | Labial-velar | Glottal |
|---|---|---|---|---|---|---|---|---|
| Plosive | p b [V F131, F132] | | t d [V F133, F134] | | | k g [V F147, F149] | k͡p g͡b [V F151, F152; SNO] | |
| Nasal | m [V F178] | | n [V F179] | | ɲ [V F128, F181] | ŋ [V F182] | | |
| Fricative | | f v [V F124] | s [V F193] z [V F126] | ʃ [V F125] | | | | h [V F130] |
| Affricate | | | | tʃ dʒ [V F139, F140] | | | | |
| Flap, lateral | | | ɾ [V F184] l [V F209] | | | | | |
| Approximant | w [V F221] | | | | j [V F218] | | | |

- APiCS also records [kʷ] as a major allophone (F148) and [ʔ], [ɣ], [tʃʰ], [kʰ] and prenasalised
  [ᵐb] as minor allophones (F155, F201, F161, F163, F231) [V]; none is taught as a separate sound.
- No interdental fricatives (F127 [V]): English *th* corresponds to *t* and *d* (`th-stopping-pcm`).
- Prenasalised segments exist (F129 [V]); the only one APiCS lists is [ᵐb], as a minor allophone
  (F231 [V]); that they occur mainly in African-origin words is [I].
- [ʒ]: APiCS records only [ʃ] (F125 [V]) and [ʒ] as "does not exist" (F196 [V]); SNO nevertheless has
  a *zh* digraph [V-doc map]. Treat [ʒ] as marginal, in loans and English-leaning speech [I].

### Tone

Source: APiCS 17 F120, value "simple tone system, for lexical and grammatical distinctions", and its
comment [V, read today]; a pitch-accent analysis [V Wikipedia Nigerian Pidgin, en.wikipedia.org, read 2026-12-09].

| Tone | Notation in AP17 | What it does | Source |
|---|---|---|---|
| High | acute (*á*) | lexical and grammatical contrasts | F120 [V] |
| Low | grave (*à*) | lexical and grammatical contrasts | F120 [V] |
| Downstepped high | rare, mostly post-lexical | not taught | F120 comment [V] |
| Falling (HL) and rising (LH) contours | derived | a stressed H becomes HL, a stressed L becomes LH in the single-tone (mostly English-origin) items | F120 comment [V] |

Most lexical items have a single underlying tone that interacts with phrasal stress; African-origin
items are tone-specified on every syllable and do not shift (F120 comment [V]). Minimal pairs used in
teaching: *sista* "sister" vs *sìsta* "nurse"; *de* "be" (locative) vs *dè* (incompletive marker) (AP17 ex 17-213,
17-214 [V, reviewer C re-read]). Other linguists argue for a pitch-accent analysis [V-doc map, secondary]. Most
writing marks no tone; SNO marks only contrastive high tones [V SNO guide, ifra-nigeria.org, read 2026-12-09].

## Sound and spelling

- **Display spelling** (`everyday-spelling-pcm`): the English-based spelling of BBC News Pidgin,
  captions and chat (*dey, wey, wetin, pipo, afta, govment*) [V-doc map, BBC headlines read
  8 December 2026]. It loses the *e/ɛ* and *o/ɔ* contrasts and all tone. Variants are equivalent for
  the grader: *sey/say/se* for the complementiser, *make/mek/meh*, *wan/wanna*, *pipo/people/pipul*,
  *dem/de* for subject "they" [V-doc map decision 2]. *de* in a subject slot is the pronoun "they"
  (UD *de* 1,104 in train + dev, 1,076 nsubj [V computed UD]), so it is never read as *dey* there.
- **Sound layer** (`sno-spelling-layer`): the NLA's Standard Naijá Orthography, 23 single letters plus
  the digraphs *ch, gb, kp, sh, zh*; *e* and *o* each cover two vowel qualities; low tone unmarked; an
  acute accent on high tone only where meaning needs it (*bába* "barber" vs *baba* "father")
  [V SNO guide, ifra-nigeria.org, read 2026-12-09]. SNO is near-phonemic except for those two vowel pairs and unmarked low tone.
- **Grapheme to phoneme a learner needs** *(judgement, from the two layers above)*: *kp* = [k͡p],
  *gb* = [g͡b], *ny* = [ɲ], *sh* = [ʃ], *ch* = [tʃ]; *e* and *o* each two qualities (the SNO line and
  audio decide); English *th* spellings in English-leaning text are read *t*/*d* in Naija; a written
  final consonant may be silent before a consonant (`final-consonants-pcm`).
- **Diacritics:** none in everyday spelling; SNO's optional acute by long-press; APiCS examples use
  acute and grave tone marks and underdots that the app shows only as quotations [V-doc map].
- **Spelling aloud** (`alphabet-and-spelling-aloud`): English letter names in a Nigerian accent [I].
- **Typing:** the everyday spelling needs no special characters [V-doc interim notes S2].

## Prosody

- **Word level:** two lexical tones plus stress-derived contours (see Inventory, F120 [V]); tone is
  taught for listening and imitation and scored only on taught minimal pairs (`tone-and-pitch-pcm`).
- **Rhythm:** full vowels in unstressed syllables give an even rhythm, unlike English stress-timing
  (F123 [V]; `stress-and-rhythm-pcm`).
- **Statements and questions:** a final rise alone marks about 70% of yes/no questions (AP17 F103
  [V-doc map]); *abi* and *shebi* before the statement or *abi* as a tag (`questions-pcm`,
  `question-intonation`). Particles *o*, *abi*, *sha* carry their own pitch shapes [I].
- **Emphasis and attitude:** expressive contours layer on lexical pitch (`expressive-intonation`,
  `prosody-for-precision`) [I]; pronoun emphasis is carried by tone (AP17 F13, F17 [V-doc map]).
- **Song:** melody overrides word pitch and length (`sung-and-chanted-naija`) [I].

## Connected speech

- **Coda deletion and resurfacing:** "codas are partially or completely deleted in most environments,
  but word final codas often resurface before vowels and almost always resurface before certain items,
  such as the 3S.OBJ suffix -am or the particle o" (APiCS 17 F119 comment, quoted [V, read today]).
- **Pronoun reduction:** *a* for *I* (dependent 1sg subject *à*, AP17 F17 comment [V]); *e* for *im* [I, as in notes `pronouns-pcm`]; *na im* → *naim*
  (UD *naim* 139 in train + dev [V computed UD]).
- **Marker fusion** in fast chains; markers themselves are not dropped [I]
  (`connected-speech-pcm`, `fast-speech-reductions-pcm`).
- **Feed:** skits, call-ins and vox pops are fast and overlapping; dictation and shadowing items use
  attested clip lines only *(judgement)*.

## Varieties

- **Taught:** everyday urban Naija (BBC News Pidgin, Wazobia FM, skits) *(judgement, map decision 1)*.
  APiCS's default lect is first-language Port Harcourt Naija, sometimes deeper [V-doc map].
- **Accepted in production:** Warri and Sapele (deepest), Port Harcourt, Lagos (Yoruba-coloured),
  Onitsha and the East (Igbo-coloured), Northern Naija [V Wikipedia Nigerian Pidgin, en.wikipedia.org, read 2026-12-09];
  English-leaning realisations (*th*, codas kept, English vowels) are shown, never scored as errors
  (`continuum-pronunciation-pcm`).
- **Recognition only:** regional accents at full speed and Cameroonian and Ghanaian Pidgin
  (`regional-accents`; APiCS languages 16 and 18 exist [V-doc map]); regional markers per region [I].
- **Hard contrasts by native language** *(judgement, from the map's contrast notes and interim §3)*:
  en: full vowels (no schwa), *th* → *t/d*, coda deletion heard as "dropped letters", tone pairs,
  *kp/gb*; heritage learners usually have all of these receptively. es: open/closed *e* and *o*, *h*,
  *kp/gb*; other vowels transfer. zh-Hans: must not over-tone every syllable; voicing *p/b, t/d, k/g*;
  codas easier because Naija deletes them. hi: dental *t/d* make *th*-stopping easy; *kp/gb* new;
  *v/w* merger risk [I]. pt-BR: open/closed *e*/*o* transfer; avoid final vowel reduction. fr: *h*
  present; open/closed vowels transfer; English-cognate words need the Naija vowel mapping.

## Concept notes

Scoring follows owner decision D8: pronunciation is practice, outside level-up, and never a proof
route. Today the app has transcript matching only, and **no pcm recogniser is built**
(`docs/languages/pcm.md` §4 [V-doc]); "alignment" below means the planned Omnilingual or MMS forced
alignment, which does not exist yet.

### `vowel-system-pcm`
- **Target:** seven oral vowels written with five letters; open vs closed *e* and *o*; full vowels in every syllable, no schwa (F121, F123 [V]).
- **Common errors:** en reduce unstressed vowels to schwa; es lack the open/closed *e*, *o* contrast; pt-BR and fr transfer it; pt-BR reduce final vowels *(judgement)*.
- **Minimal pairs:** families only: open vs closed *e*; open vs closed *o*; English schwa words said with full vowels. No attested Naija minimal pair is cited yet [I].
- **Scoring:** transcript matching cannot see vowel quality; later alignment: gross vowel identity. Not scored today.
- **Sources:** APiCS 17 F121–F123 [V]; SNO guide [V SNO guide, ifra-nigeria.org, read 2026-12-09]; Wikipedia (seven vowels) [V Wikipedia Nigerian Pidgin, en.wikipedia.org, read 2026-12-09]; interim notes block [V-doc].

### `th-stopping-pcm`
- **Target:** English *th* corresponds to *t* and *d* (*ting, dis, dat*); no [θ ð] (F127 [V]); *dat* 902, *dis* 844 in train + dev [V computed UD].
- **Common errors:** en produce [θ ð] (English-leaning, accepted); hi find it easy (dental stops) *(judgement)*.
- **Minimal pairs:** *t/th*, *d/th* in cognates (labels only).
- **Scoring:** English *th* is shown, never scored wrong (map decision); transcript matching cannot tell them apart where spelling is normalised.
- **Sources:** APiCS 17 F127 [V]; UD_Naija-NSC [V computed UD]; map decision 2 [V-doc].

### `final-consonants-pcm`
- **Target:** codas partly or fully deleted; they resurface before vowels, *am* and *o* (F119 [V]).
- **Common errors:** learners do not recognise a verb whose coda resurfaces before *am*; en hear deletion as error *(judgement)*.
- **Minimal pairs:** verb + *am* vs verb alone (coda present vs absent).
- **Scoring:** both realisations accepted; transcript matching ignores codas after normalisation.
- **Sources:** APiCS 17 F119 comment [V]; interim notes block [V-doc].

### `labial-velars-kp-gb`
- **Target:** [k͡p] and [g͡b] vs plain *k, p, g, b*; also [ɲ] (F128 [V]) and prenasalised segments (F129 [V]); *h* present (F130 [V]).
- **Common errors:** en, hi and zh-Hans have no labial-velars and say *k*/*p* or *g*/*b*; *ny* said as *n* + *y* *(judgement)*.
- **Minimal pairs:** *kp* vs *k*; *gb* vs *b*, in loans and ideophones (families; no attested pair cited [I]). Frequent words: *kpai* [V-doc map, BBC], *gbege* (UD 5 [V-doc map]).
- **Scoring:** none today; later alignment check of *kp/gb* vs *k/b*.
- **Sources:** SNO guide digraphs [V SNO guide, ifra-nigeria.org, read 2026-12-09]; APiCS 17 F128–F130, F151, F152 [V]; AP17 ex 17-260 *kpákpá*, 17-220 *kpàtàkpátá* [V, reviewer C re-read].

### `everyday-spelling-pcm`
- **Target:** reading and writing the BBC-style everyday spelling; every common variant accepted; *de* (subject "they") kept apart from *dey*.
- **Common errors:** treating variants as errors; reading subject *de* as *dey* *(judgement)*.
- **Minimal pairs:** spelling families: English-spelled vs Naija-spelled cognates (*people/pipo*); *de* (pronoun) vs *dey* (marker) by slot.
- **Scoring:** the grader's normalisation table (map decision 2); never a spelling penalty for a common variant.
- **Sources:** BBC News Pidgin headlines [V-doc map]; UD README (English-based spelling of lexical words) [V-doc map]; UD *de* counts [V computed UD].

### `sno-spelling-layer`
- **Target:** SNO letters and digraphs (*ch, gb, kp, sh, zh*), acute on contrastive high tone only.
- **Common errors:** reading SNO letters with English values; taking unmarked syllables as toneless *(judgement)*.
- **Minimal pairs:** *bába* "barber" vs *baba* "father" [V SNO guide, ifra-nigeria.org, read 2026-12-09].
- **Scoring:** accepted, never required; no scoring.
- **Sources:** Ofulue and Esizimetor, SNO guide, IFRA-Nigeria page [V-doc map].

### `alphabet-and-spelling-aloud`
- **Target:** English letter names in Nigerian pronunciation to spell names, streets and numbers.
- **Common errors:** letter vowels that differ from British or American names (to verify [I]).
- **Minimal pairs:** none; letter-name sets [I].
- **Scoring:** transcript matching of recognised letters, once a recogniser exists.
- **Sources:** CEFR (`can-do.md` §1 [V-doc]); [I].

### `question-intonation`
- **Target:** the final rise that alone, or after *abi*, turns a statement into a yes/no question (about 70% of yes/no questions by rise alone, AP17 F103 [V-doc map]).
- **Common errors:** en add *do*; zh-Hans and hi add a particle instead of the rise *(judgement)*.
- **Minimal pairs:** statement vs question pairs from attested clip lines (no invented lines).
- **Scoring:** a coarse F0 final-rise check only, after alignment exists; transcript matching cannot see it.
- **Sources:** APiCS 17 F103 [V-doc map]; interim notes block [V-doc].

### `tone-and-pitch-pcm`
- **Target:** high vs low on contrastive pairs (F120 [V]); independent (emphatic) vs dependent pronouns by tone (F17 comment [V]).
- **Common errors:** zh-Hans over-tone every syllable; en ignore pitch *(judgement)*.
- **Minimal pairs:** *sista* "sister" vs *sìsta* "nurse"; locative *de* vs progressive *dè* (AP17 ex 17-213, 17-214 [V-doc map]); plain vs emphatic pronoun (family).
- **Scoring:** coarse F0 check on taught minimal pairs only, after alignment exists; never blocks level-up.
- **Sources:** APiCS 17 F120 and comment [V]; examples 17-213, 17-214 [V-doc map]; Wikipedia (pitch-accent view) [V-doc map, secondary].

### `stress-and-rhythm-pcm`
- **Target:** even, full-vowel rhythm; stress turns a single underlying tone into HL or LH contours; African-origin items do not shift (F120 comment [V]).
- **Common errors:** en stress-timing and vowel reduction; pt-BR final-vowel reduction *(judgement)*.
- **Minimal pairs:** English-stress cognates vs Naija rhythm (families).
- **Scoring:** none automatic; shadowing feedback is qualitative.
- **Sources:** APiCS 17 F120 comment, F123 [V].

### `connected-speech-pcm`
- **Target:** reduction and fusion of pronouns, markers and particles (*a* for *I*, *e* for *im*, *naim*).
- **Common errors:** not recognising reduced pronouns; reading *naim* as "name" *(judgement)*.
- **Minimal pairs:** full vs reduced pronoun; *na im* vs *naim*.
- **Scoring:** transcript-only; the normaliser maps fused spellings.
- **Sources:** AP17 F17 comment (*à* for *I*), F119 [V]; *e* for *im* [I]; UD *naim* [V computed UD].

### `continuum-pronunciation-pcm`
- **Target:** Naija vs English-leaning realisations of vowels, *th* and codas; hearing both.
- **Common errors:** thinking the English-leaning form is more correct *(judgement)*.
- **Minimal pairs:** cognate pairs said both ways (families).
- **Scoring:** both accepted; the card shows which was produced (once alignment exists).
- **Sources:** AP17 language description [V-doc map]; [I].

### `fast-speech-reductions-pcm`
- **Target:** what drops out in fast overlapping talk and what never does (markers stay [I]).
- **Common errors:** losing markers in fast chains when listening *(judgement)*.
- **Minimal pairs:** reduced vs full marker chains (families).
- **Scoring:** transcript-only.
- **Sources:** APiCS 17 F119 [V]; [I].

### `expressive-intonation`
- **Target:** pitch and stress for emphasis, irony and emotion over lexical pitch [I].
- **Common errors:** literal reading of ironic contours *(judgement)*.
- **Minimal pairs:** same words, different attitudes, from attested clips.
- **Scoring:** qualitative; no automatic score.
- **Sources:** APiCS 17 F120 [V]; CEFR (`can-do.md` [V-doc]).

### `sung-and-chanted-naija`
- **Target:** following Naija in song, where melody overrides word pitch and length. Recognition only.
- **Common errors:** applying spoken tone cues to sung lines *(judgement)*.
- **Minimal pairs:** spoken vs sung versions of a line (lyrics count-only, copyright).
- **Scoring:** none; listening only.
- **Sources:** [I]; interim notes block [V-doc].

### `prosody-for-precision`
- **Target:** fine control of pitch and rhythm for focus and meaning.
- **Common errors:** marking focus with *na* where prosody would do [I].
- **Minimal pairs:** focus shifts by prosody (families from clips).
- **Scoring:** none automatic.
- **Sources:** CEFR (`can-do.md` [V-doc]); [I].

### `regional-accents`
- **Target:** every regional and diaspora accent at full speed; Cameroonian and Ghanaian Pidgin for recognition. Recognition only.
- **Common errors:** stereotyping accents; treating related Pidgins as Naija *(judgement)*.
- **Minimal pairs:** region-identification sets, not pairs.
- **Scoring:** recognition only; no pronunciation score.
- **Sources:** APiCS languages 16, 18 exist [V-doc map]; Wikipedia dialects [V-doc map, secondary].

## Speech technology notes

- **Recognition:** no live pcm recogniser is built; `speak.routing.recognisers` has no `pcm` entry and
  ElevenLabs Agents do not accept pcm [V-doc `docs/languages/pcm.md` §4]. Omnilingual `pcm_Latn` and MMS
  `pcm` exist [V-doc same]; real-speech accuracy is **not measured**. Output spelling varies (MMS and
  Omnilingual were trained largely on Bible-domain text, no tone marks) and must pass the normaliser
  to BBC spelling [V-doc map decision 2]. Speaking is therefore not a proof route at launch (notes
  preamble).
- **Speech synthesis:** ElevenLabs lists no Naija language [V-doc `docs/languages/pcm.md` §4;
  `ios/tools/languages/acceptance.py` TTS table, read 9 December 2026]. The proposed route is a
  Nigerian-accent voice on the English model with a pronunciation dictionary for *dey, wey, wetin,
  una, pikin, sabi, abeg, kpai, wahala* [V-doc same]. No tone control can be assumed [I].
- **Known failure points** [I, not measured]: English text normalisation misreading Naija spelling
  (*dey* as "day", *wey* as "way"); numbers and prices read in English style; Yoruba, Igbo and Hausa
  insertions and ideophones (tone-specified, F120 [V]) read with English stress; *kp/gb* flattened to
  *k/b*. **Content rule** *(judgement)*: Say-it items use attested clip lines with their own audio where
  possible; synthesised audio is used only after the dictionary is applied and a listening check
  passes; minimal-pair items use recorded audio, never TTS.
- **Pronunciation feedback** (planned, not built): forced alignment on the SNO form; vowel identity,
  *kp/gb*, *th* shown never scored, coda deletion never an error, F0 only on taught tone pairs and the
  question rise, scored against a set of accepted realisations [V-doc `docs/languages/pcm.md` §4].

## Sources (evidence pass, read 2026-12-09)

- Faraclas, N. 2013, APiCS Online language 17, CLDF export: https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/ ; page https://apics-online.info/contributions/17
- Ofulue, C. I., and D. O. Esizimetor, *Guide to Standard Naijá Orthography*, IFRA-Nigeria: https://ifra-nigeria.org/research/former-projects/89-guide-to-standard-naija-orthography-an-nla-harmonized-writing-system-for-common-naija-publications
- Wikipedia, "Nigerian Pidgin": https://en.wikipedia.org/wiki/Nigerian_Pidgin
