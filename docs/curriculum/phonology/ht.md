```gate
language: ht
variety: Port-au-Prince (central) Kreyòl, written in the official 1979 IPN orthography; northern (Cap-Haïtien), southern and diaspora speech recognised and accepted
inventory_source: Wikipedia "Haitian Creole", Orthography section (32-symbol table with IPA, citing Spears & Joseph 2010, p. 100), https://en.wikipedia.org/wiki/Haitian_Creole, re-read 2026-12-09 [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; Valdman 2015 (V15) for the phonemic analysis [I, not re-read]
pronunciation_concepts: 16
written_by: Claude (AI), session 8 (languages B); assembled 2026-12-09 from the interim notes §3 and the pronunciation blocks of docs/curriculum/notes/ht.md
```

# Haitian Creole (ht, Kreyòl ayisyen): pronunciation and phoneme notes

**Status:** reviewed draft, session 8 (languages B), 9 December 2026. Written by Claude (AI); no
native speaker or Haitian linguist checked it. Standard followed: `docs/languages/STANDARD.md`
§2.3. This file was assembled at the migration from the interim `docs/curriculum/notes/ht.md` §3
("Pronunciation, tone and phoneme notes") and the sixteen pronunciation blocks of its §2, which the
two AI reviewers saw (`docs/curriculum/reviews/ht.md`). What is new here (the IPA tables re-read
today, the per-concept **Common errors**, **Minimal pairs** and **Speech technology** fields where
the interim blocks had none) is listed in that file under "Post-review changes (migration)".

**Tags.** [V] read today at the named source (with "secondary" for an encyclopaedia summary, not
the primary grammar); [V-doc] from another Okiri document (named); [V computed] counted today from
a named file; [I] the author's knowledge, unchecked; *(judgement)* a policy choice. Phonetic
symbols not in the cited table are the author's rendering [I]. No Kreyòl sentence appears here;
single words are citation forms from the cited table or from the map.

---

## Inventory

**Source for both tables:** Wikipedia, "Haitian Creole", section "Orthography" (its table of the
32 official symbols with IPA values and one example word each; the 32-symbol count is cited there
to Faraclas et al. in Spears & Joseph 2010, p. 100), https://en.wikipedia.org/wiki/Haitian_Creole,
raw wikitext read 2026-12-09 [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]. The phonemic analysis behind it (which variants are
phonemes) is V15 [I, not re-read].

**Oral vowels** (seven; the open and closed mid vowels are separate phonemes and separate letters,
`oral-vowels-ht`):

| | Front | Back |
|---|---|---|
| Close | *i* /i/ | *ou* /u/ |
| Close-mid | *e* /e/ | *o* /o/ |
| Open-mid | *è* /ɛ/ | *ò* /ɔ/ |
| Open | *a* /a/ | |

**Nasal vowels** (`nasal-vowels-ht`, `nasal-assimilation`):

| Letters | IPA | Note |
|---|---|---|
| *an* | /ã/ | nasal only when not followed by a vowel [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09] |
| *en* | /ɛ̃/ | as above; the French *in* vowel, not French *en* [I for the comparison] |
| *on* | /ɔ̃/ | as above (the interim notes wrote [õ]; the table read today gives [ɔ̃]) |
| *oun* | /ũ/ | "rarely" (example *oungan*) [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; "mostly words of African origin" [I; not on the page: Q2 2026-12-09] |

Other marginal high nasal vowels and the nasal colouring of oral vowels next to a nasal consonant
are (verify) [I]; the source read today notes "some ambiguity in the pronunciation of the high
vowels … *i* and *ou* when followed in spelling by *n*" [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]. APiCS codes nasal vowels in
Haitian as "present in a limited way" [V APiCS Online 49, apics-online.info/contributions/49 and its CLDF row 49-122-2 / code 122-2, read 2026-12-09] (feature 122 "Nasal vowels", value 122-2 "Present in a limited way").

**Consonants and glides** (no front rounded vowels, `no-front-rounded-vowels`; *r* as a glide,
`r-w-y-glides`):

| | Labial | Alveolar | Post-alveolar | Palatal | Velar | Glottal |
|---|---|---|---|---|---|---|
| Stops | *p* /p/, *b* /b/ | *t* /t/, *d* /d/ | | | *k* /k/, *g* /ɡ/ | |
| Fricatives | *f* /f/, *v* /v/ | *s* /s/, *z* /z/ | *ch* /ʃ/, *j* /ʒ/ | | *r* /ɣ/ | *h* /h/ (a few words [I]) |
| Nasals | *m* /m/ | *n* /n/ | | | *ng* /ŋ/ (loans; the source's example is the loan for "building") | |
| Lateral | | *l* /l/ | | | | |
| Glides | *w* /w/ (labial-velar) | | | *y* /j/; *ui* /ɥi/ (labial-palatal) | | |

The place labels, "(a few words)" and "(loans)" are this file's [I]; the source lists each symbol
with its IPA value and one example word only. The same source writes the indefinite *on*/*yon*
as /õ/, /jõ/ in its "Articles" section, against [ɔ̃] in its table [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09], so the exact
quality of *on* is (verify) against V15.

The cited table also lists *dj* /dʒ/ in loans and *ui* /ɥi/, "extremely rare, and maybe only" in
the word for "eight", elsewhere replaced by /wi/ [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]. The AKA Second Resolution
(2023) treats /ɥ/ as a special vowel / semi-vowel written *u* (its letter name is "ui") and lists
*uit*, *kuit*, *pwodui* and *sue* as examples, with variants in /w/ noted for some
[V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) §1.7–1.8, akademikreyol.net, read 2026-12-09]: the sound is therefore not confined to the word for "eight", and the AKA
spells it *u*, not the digraph *ui* of the 1979 list (32 graphemes in both lists). The source gives *r* as [ɣ] (the
interim notes: a light velar or uvular approximant, [ɣ~ʁ] [I]); before rounded vowels it is written
and said *w* [I, V15]. Allophones beyond these are not described here (verify against V15).

**Tone, length, stress.** No lexical tone and no contrastive vowel length; stress on the final
syllable of the word or phrase (`final-stress-and-rhythm`) [I, V15].

## Sound and spelling

The 1979 IPN orthography is a phonemic orthography with highly regular spelling (`official-1979-spelling`) [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; "no silent letters" is [I; ORT79]. The official alphabet has 32 symbols [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; *c* and *u* occur
only inside *ch*, *ou*, *oun*, *ui*; there is no *q* or *x* (in loans and names *x* stands for
/ks/, /kz/ or /gz/) [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]. Rules a learner needs:

- **Grave accent before *n*.** A vowel with a grave accent before *n* is oral, so *àn*, *èn* and
  *òn* are oral vowel + /n/, against nasal *an*, *en* and *on* [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09: the source lists all
  three pairs].
- **Nasal digraph before a vowel.** When a vowel follows inside the word, *an*, *en*, *on* (and
  sometimes *oun*) are read as an oral vowel + /n/ [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09].
- **Accents are spelling, not aids.** *è*, *ò* (and *à* before *n*) are part of the word and never
  fade; the grader corrects a missing accent at A1 and requires it from A2 (map judgement call 6)
  *(judgement)*.
- **Short forms** (*m*, *w*, *l*, *n*, *y*, *t*, *k*, *p*) are written as separate words without an
  apostrophe in the official norm [I]; the reading aid expands them inline at A1, on tap at A2–B1,
  off from B2 (`short-forms-in-speech`) *(judgement)*.

**Script–sound mapping and the French-style spellings learners meet** (interim notes §3) [I; map,
ORT79; IPA values as in the Inventory table]:

| Letter(s) | Sound | French-style spelling learners meet |
|---|---|---|
| *ch* / *j* | [ʃ] / [ʒ] | *ch* / *j*, *g* |
| *k* | [k] | *c*, *qu* |
| *s* / *z* | [s] / [z] | *c*, *ç*, *ss* / *s* between vowels |
| *ou* | [u] | *ou* |
| *è* / *ò* | [ɛ] / [ɔ] | *ai*, *è* / *o* |
| *an*, *en*, *on* | [ã], [ɛ̃], [ɔ̃] | *en*, *in*, *on* |
| *àn*, *èn*, *òn* | oral vowel + [n] | *anne*, *aine*, *onne*/*one* |
| *w*, *y* | glides | *ou*, *oi*, *i*, *ill* |
| *ui* | [ɥi] (rare; *wi* elsewhere) | *ui*: fr natives must not extend French *u* from it |
| *oun* | nasal [ũ] (rare, mostly African-origin words) | *oun* |
| *ng* | [ŋ] | *ng* |
| *h* | [h] (a few words, regional) | silent French *h* (never written in Kreyòl for it) |

Reading aloud is reliable from A1 and spelling is taught by sound. Unaccented input (*eske*, FW2
rank 562, against *èske*, 293) is common online [V computed, interim notes §4 count]. Older
printed spellings (Sylvain 1901, Durand 1883) appear below C1 only as labelled images beside the
1979 form (`literary-and-older-forms-recognition-ht`) *(judgement)*. The Akademi Kreyòl Ayisyen (AKA)
published a First Resolution on orthography in June 2017, which re-endorsed the 1979–1980 system,
and a Second Resolution (adopted January 2023, dated September 2023) that refines it and takes
priority where the two differ [V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) Introduction and "Nouvo Desizyon", akademikreyol.net, read 2026-12-09]. Okiri tracks the
AKA texts and keeps the 1979 norm for production (map judgement call 7) *(judgement)*; whether
schools and the press have adopted the 2023 refinements is (verify) [I].

## Prosody

- **No tone**; no contrastive vowel length; stress on the final syllable of the word or phrase
  (`final-stress-and-rhythm`) [I, V15].
- **Questions:** yes/no questions by a final rise when *èske* is absent (`question-intonation`)
  [I, V15]. Question-word questions put the word first, with no inversion [I].
- **Focus and emotion:** pitch prominence on the focused word alongside clefts and predicate
  doubling (`focus-and-emphasis-prosody`) [I]; irony, surprise and emotion carried by pitch
  (`expressive-intonation`); full control for fine shades (`prosody-for-precision`) [I].
- No question/statement pair is invented: pairs are cut from recorded clips or licence-clear
  recordings (CMU speech, VOA Kreyòl audio) *(judgement)*.

## Connected speech

(`short-forms-in-speech`, `connected-speech-reductions`, `nasal-assimilation`) Pronoun short forms
attach to the preceding or following word; *te* + *ap* fuse to *t ap*; *pa* + *ap* to *p ap*; the
determiner fuses with the noun in fast speech; verb short forms (`verb-short-and-long-forms`)
appear before complements [I]. Nasality spreads from nasal consonants and vowels, including the
progressive nasalisation of a final vowel after *m* or *n* (the *mi*, *mou*, *ni*, *nou* endings),
which is why the determiner takes the shapes *an*, *nan*, *lan* [I; the determiner conditions [V Wikipedia "Haitian Creole" (Articles), en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]]. Items use recorded clip slices
only.

## Varieties

The taught variety is Port-au-Prince (central) Kreyòl. The northern (Cap-Haïtien, "Capois")
variety differs mostly in pronouns, possessives and lexicon; in the north *a* or *an* is placed
before the possessive pronoun [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; some vowel and *r*
differences (verify) [I]. Northern and southern features are recognised in listening from A1, named
at B1 (`regional-variety-recognition`) and accepted by the grader, never scored as errors; rural
and diaspora accents at speed are C2 (`regional-accents`). Frenchified pronunciation with front
rounded vowels is a socially marked variant that signals education and class, heard and
understood at C2 but not taught for production (`social-meaning-of-variation`) [I]. Diaspora
speech with English or French insertions is recognised at B1 (`code-switching-awareness`).

## Concept notes

Pronunciation concepts stay outside level-up (owner decision D8). "Transcript matching" means the
grader compares what the speech recogniser wrote with the expected words; it cannot hear vowel
quality or stress. Mastery and feed rules: notes header (`docs/curriculum/notes/ht.md`).

### `oral-vowels-ht`
- **Target:** seven oral vowels *i e è a ò o ou* = /i e ɛ a ɔ o u/; *e/è* and *o/ò* are phonemic, and each letter has one value [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09, for the values; I, V15 for the analysis].
- **Common errors:** es: no open/closed distinction; en: diphthongised *e* and *o*; zh-Hans: the *è/e* contrast; pt-BR and fr: positive transfer; hi: largely positive transfer, since standard Hindi ए/ऐ and ओ/औ are close and open mid vowels (the interim notes listed hi as a difficulty; corrected by reviewer C) [I].
- **Minimal pairs:** closed vs open mid vowel, front (*e*/*è*) and back (*o*/*ò*), as labels; actual pairs drawn from recorded clips and checked in VD07, never invented [I].
- **Scoring:** transcript-only today (did the word come out right); later phoneme scoring of the mid-vowel pairs with forced alignment (MMS `hat`). Answerable today: listen to a recorded word (CMU or VOA audio, or a clip slice) and pick the vowel letter; spell the heard word.
- **Sources:** Inventory table above [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; V15; APiCS 49 [I]; interim notes block (resolver, 9 Dec 2026) [V-doc `docs/curriculum/notes/ht.md`].

### `nasal-vowels-ht`
- **Target:** three nasal vowels *an* /ã/, *en* /ɛ̃/, *on* /ɔ̃/; the rare *oun* /ũ/; nasal colouring next to nasal consonants; *àn*, *èn* (oral vowel + /n/) against *an*, *en* [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09].
- **Common errors:** en, es, zh-Hans: pronouncing a following [n] after the vowel; pt-BR: nasal diphthongs instead of monophthongs; fr: reading *en* as French *en* [ɑ̃]; hi, pt-BR, fr: otherwise positive transfer [I].
- **Minimal pairs:** oral vowel + *n* against nasal vowel (*èn*/*en*, *àn*/*an*), as labels; words from recordings and VD07 only [I].
- **Scoring:** transcript-only today; later oral vs nasal identity with forced alignment. Answerable today: listen and pick oral vowel + *n* or nasal vowel; spell the heard word. This concept gates `determiner-allomorphs`, `official-1979-spelling` and `nasal-assimilation`, so it must always have answerable items.
- **Sources:** Inventory table above [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; APiCS 49 feature 122 "present in a limited way" [V APiCS Online 49, apics-online.info/contributions/49 and its CLDF row 49-122-2 / code 122-2, read 2026-12-09]; marginal vowels (verify) [I].

### `no-front-rounded-vowels`
- **Target:** French [y ø œ] correspond to Kreyòl *i*, *e*, *è*; the 1979 spelling has no front rounded vowel [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09, for the symbol set; I, V15 for the correspondence].
- **Common errors:** fr: keeping [y], [ø], [œ], which sounds Frenchified and socially marked; others: no issue [I].
- **Minimal pairs:** none inside Kreyòl (there is no contrast); items pair a Kreyòl word with its French-shaped spelling (*i* vs *u*, *e* vs *eu*) for recognition [I].
- **Scoring:** transcript-only today; later flag rounded realisations as "Frenchified", not wrong (the social reading is C2, `social-meaning-of-variation`). Answerable today: hear a word and pick its 1979 spelling against a French-shaped one; spell the heard word.
- **Sources:** V15 [I]; the 32-symbol table above [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; interim notes block [V-doc `docs/curriculum/notes/ht.md`].

### `r-w-y-glides`
- **Target:** *r* /ɣ/, a light velar (or uvular) glide or approximant, never trilled or tapped; written and said *w* before rounded vowels; *w* /w/ and *y* /j/ glides; no final *r* after vowels in Port-au-Prince speech (verify) [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09, for /ɣ/; I, V15 for the rest].
- **Common errors:** es: tap or trill; fr: heavy uvular *r*; en: retroflex *r*; pt-BR: a strong guttural *r* [I].
- **Minimal pairs:** *r* against *w* spelling before a rounded vowel, as labels; words from recordings only [I].
- **Scoring:** transcript-only; a trilled or heavy uvular *r* is not an error for ASR and is not marked. Answerable today: pick the *w* or *r* spelling of a heard word; spell it.
- **Sources:** Inventory table above [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; V15; VD07 [I].

### `official-1979-spelling`
- **Target:** the 32 official symbols, one letter or digraph per sound: *ch*, *j*, *ou*, *ng*, *è*, *ò*, *an/en/on*, *àn/èn*, the rare *ui* and *oun*, *h* in a few words; no French spellings [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09].
- **Common errors:** fr: silent letters, *u* for /i/, *qu*, *c*, *é*, French word division; en: double letters and final *e*; heritage learners: writing by English or French intuition [I; map contrast notes].
- **Minimal pairs:** *en*/*èn*, *an*/*àn*, *on*/*òn* (accent changes the sound), as labels [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09, for the rule].
- **Scoring:** spelling items graded against the 1979 norm from A2; at A1 a missing grave accent is corrected and does not count against the spelling score, a wrong letter does (map call 6). Sound-to-letter dictation from recorded words.
- **Sources:** ORT79 [I]; the 32-symbol table [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; map judgement call 6 [V-doc `docs/curriculum/ht.md`].

### `alphabet-and-spelling-aloud`
- **Target:** letter names, accents and digraphs needed to spell a name or an address aloud, including foreign names [I].
- **Common errors:** fr natives: French letter names; en natives: English letter names for vowels; all: naming the accent on *è*, *ò* [I].
- **Minimal pairs:** not applicable (a letter-name inventory, not a contrast); items use real names and street names from recordings [I].
- **Scoring:** transcript match of the spelled sequence; this is one of the few pronunciation tasks transcript matching can check fully.
- **Sources:** CEFR (map row) [V-doc `docs/curriculum/ht.md`]; letter names: the AKA Second Resolution §1.1 lists the 24 letter names (for example *s* is named "ès" and *u* "ui") [V AKA Dezyèm Rezolisyon sou Òtograf (Sept 2023) §1.1, akademikreyol.net, read 2026-12-09]; how they are said aloud in running speech [I].

### `question-intonation`
- **Target:** a final rise turns a statement into a yes/no question when *èske* is dropped [I, V15].
- **Common errors:** en: inversion or *do*-support habits instead of relying on the rise; fr, es: largely positive transfer (spoken French and Spanish also mark yes/no questions by a final rise), the risk being inversion carried over from formal French or from Spanish verb-subject order; zh-Hans: adding a question particle by analogy [I].
- **Minimal pairs:** statement vs question with the same words, as a label; pairs cut from recorded clips or CMU/VOA audio, never invented.
- **Scoring:** coarse rise detection only; transcript matching cannot hear the rise. Listen-and-classify items (statement or question) are answerable today.
- **Sources:** V15 [I]; fallback recordings [V-doc `docs/content-sources/by-language/african-creole.md` §3.2; CMU licence read 9 Dec 2026, `frequency/ht.md`].

### `typing-kreyol-accents`
- **Target:** typing *è*, *ò*, *à* (long-press on phones; French or international layouts) and the short forms without apostrophes [I; *(judgement)*].
- **Common errors:** all: dropping the accent; fr: typing *é* or French spellings; en: apostrophes in short forms [I].
- **Minimal pairs:** *e*/*è*, *o*/*ò*, *an*/*àn* in typed answers, as labels [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09, for the rule].
- **Scoring:** typed answers, not speech: the grader corrects missing accents at A1 and requires them from A2 (map call 6); French-style spellings are flagged, not silently accepted. The concept counts whether the learner typed the accents in A1 answers that need them.
- **Sources:** ORT79 [I]; map judgement call 6 [V-doc `docs/curriculum/ht.md`] *(judgement)*.

### `final-stress-and-rhythm`
- **Target:** stress on the final syllable of the word or phrase; no lexical tone, no vowel reduction [I, V15].
- **Common errors:** en, es, pt-BR: stress placed by native word habits (often penultimate) instead of finally; en, pt-BR: reduced unstressed vowels (Spanish does not reduce them); fr: positive transfer (final prominence); zh-Hans: adding tones [I].
- **Minimal pairs:** none (stress is not contrastive in Kreyòl) [I].
- **Scoring:** transcript-only; later coarse stress placement. Answerable today: tap the stressed syllable of a heard word or phrase.
- **Sources:** V15 [I]; map contrast notes (zh-Hans) [V-doc `docs/curriculum/ht.md`].

### `short-forms-in-speech`
- **Target:** pronoun, marker and negator short forms fusing at normal speed (*m*, *w*, *l*, *n*, *y*, *t*, *p*), and how the official spelling writes them [I].
- **Common errors:** all: under-segmenting fused chunks; heritage learners: strong [I].
- **Minimal pairs:** full against short form of the same pronoun or marker, as labels; slices from recordings only [I].
- **Scoring:** listening comprehension items (segment the fused chunk); transcript matching cannot tell whether a learner said the short or the full form, and both are accepted.
- **Sources:** V15 [I]; fallback recordings [V-doc `african-creole.md` §3.2].

### `connected-speech-reductions`
- **Target:** fast-speech reductions of markers, pronouns and frequent words; determiner fusion [I].
- **Common errors:** all: missing the marker in fused *t ap*, *p ap*; fr natives: expecting French liaison patterns [I].
- **Minimal pairs:** reduced against careful forms of the same chunk, as labels, from clips [I].
- **Scoring:** listening comprehension only (dictation of reduced chunks from clips).
- **Sources:** V15 [I].

### `nasal-assimilation`
- **Target:** nasality spreading from nasal consonants and vowels, including progressive nasalisation of a final vowel after *m* or *n* (*mi*, *mou*, *ni*, *nou* endings take *an*); why the determiner becomes *an*/*nan*/*lan* [I; determiner conditions V, secondary].
- **Common errors:** en, es: not hearing the nasal trigger; all: *a* on the "family" type (final *mi*, *mou*, *ni*, *nou*) [I; interim notes].
- **Minimal pairs:** nouns ending in an oral vowel against nouns ending in *mi/mou/ni/nou* (determiner *a* against *an*), as labels; nouns from VD07 and recordings [I].
- **Scoring:** transcript; later nasal identity. Answerable today: predict the determiner from the heard noun.
- **Sources:** Wikipedia "Haitian Creole", Articles section, re-read 2026-12-09 [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09]; V15 [I].

### `focus-and-emphasis-prosody`
- **Target:** pitch and stress on focused words, alongside clefts and predicate doubling [I].
- **Common errors:** en: stressing the focused word without the cleft; fr: relying on *c'est … que* calques [I].
- **Minimal pairs:** the same words with focus on different words, as a label; from recorded clips only.
- **Scoring:** recognition items only (find the focus); no automatic scoring planned.
- **Sources:** V15 [I].

### `expressive-intonation`
- **Target:** irony, surprise and emotion carried by pitch [I].
- **Common errors:** all: missing irony carried by pitch alone; fr natives: assuming French contours [I].
- **Minimal pairs:** not applicable; attitude-identification items from clips [I].
- **Scoring:** none automatic; listening items only (identify the attitude).
- **Sources:** CEFR (map row) [V-doc `docs/curriculum/ht.md`]; [I].

### `prosody-for-precision`
- **Target:** full prosodic control for fine shades of meaning [I].
- **Common errors:** all: flat final contour where a rise or fall carries meaning [I].
- **Minimal pairs:** recorded contours with different meanings, as labels; never invented.
- **Scoring:** none automatic today. Recognition now (pick the meaning a recorded contour signals); once forced alignment exists, shadowing against recordings with three SceneJudge criteria (focus on the intended word, final rise or fall matches the model, pace within the model's range).
- **Sources:** CEFR (map row) [V-doc `docs/curriculum/ht.md`]; interim notes block [V-doc `docs/curriculum/notes/ht.md`].

### `regional-accents`
- **Target:** understanding northern, southern, rural and diaspora accents at speed; recognition only [I].
- **Common errors:** all: treating northern possessive and pronoun forms as mistakes [I].
- **Minimal pairs:** central against northern realisations of the same word, as labels, from recordings [I].
- **Scoring:** listening only (accent identification and comprehension); never scored as an error in production.
- **Sources:** CEFR (map row) [V-doc `docs/curriculum/ht.md`]; northern possessive [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09].

## Speech technology notes

- **Vendors today** [V-doc `docs/launch-languages.md` §2.3, §4.2]: no commercial caption or voice
  vendor in Okiri's usual set covers Kreyòl; AWS Transcribe `ht-HT` (batch and streaming) and Azure
  LLM Speech (batch) are fallbacks; MMS `hat` ASR and MMS-TTS `hat` are pre-commercial only
  (CC BY-NC); Whisper large-v3 scored 48.4% WER / 12.5% CER on 40 CMU utterances. Kreyòl is **not
  in FLEURS** and has **0 hours in Common Voice**. ht is not on the ElevenLabs Eleven v4 language
  page read for the acceptance suite on 2026-12-09 [V-doc `ios/tools/languages/acceptance.py`,
  `TTS_SOURCE`].
- **The lasting route** [V-doc `launch-languages.md` §4.2]: an own ASR fine-tune on CMU's ~18
  hours plus Okiri's corrected captions, and an own TTS voice from CMU's 148-minute single-speaker
  set.
- **What goes wrong, and how content avoids it.** Not measured for Kreyòl numbers, abbreviations
  or loanwords. Expected risks [I]: a French-trained recogniser writes French spellings
  (silent letters, *qu*, *é*) and French words for French-derived Kreyòl words, so transcripts must
  be normalised to the 1979 spelling before matching; short forms (*m*, *l*, *n*) are dropped or
  merged; numbers may come back as digits or French words. Content therefore keeps numbers and
  short forms out of scored speech items until measured, and never uses a French TTS voice for a
  Kreyòl word *(judgement)*.
- **Consequences for scoring:** pronunciation feedback is transcript-only until forced alignment
  exists; then it can score the seven oral vowels, oral vs nasal vowels, *en* vs *èn*, front rounded
  vowels produced by fr natives, and a coarse final rise. There is no tone to score.
- **What the pronunciation card must show:** the 1979 spelling; vowel quality for *è/e*, *ò/o*;
  nasal vowel marking and the *en*/*èn* distinction; the short form where one exists; the
  determiner shape the word takes; a native recording (never a French TTS voice); for fr learners,
  the French habit to drop; and the northern realisation where it differs (recognition).

## Sources

- Wikipedia, "Haitian Creole" (English), sections "Orthography" and "Articles":
  https://en.wikipedia.org/wiki/Haitian_Creole, raw wikitext read 2026-12-09 [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian_Creole, read 2026-12-09].
- Valdman, Albert. *Haitian Creole: Structure, Variation, Status, Translation, Instruction.* 2015
  (V15); Valdman et al. 2007 dictionary (VD07); the 1979 IPN orthography (ORT79) [I, not re-read].
- Fattier, Dominique, APiCS Online language 49 (nasal-vowel value) [V-doc `docs/curriculum/ht.md`].
- `docs/launch-languages.md` §2.3, §4.2; `docs/content-sources/by-language/african-creole.md` §3.2
  [V-doc].
- The interim `docs/curriculum/notes/ht.md` §3 and pronunciation blocks, as reviewed on
  9 December 2026 (`docs/curriculum/reviews/ht.md`) [V-doc].
