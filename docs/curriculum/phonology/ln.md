# Lingala (ln): pronunciation and phoneme notes

```gate
language: ln
variety: everyday Kinshasa (south-western) Lingala, five vowels, tone taught by ear and never typed; north-western, Brazzaville and formal (news, church, print) pronunciations recognised
inventory_source: Meeuwis 2013, APiCS Lingala structure dataset 60 (Atlas of Pidgin and Creole Language Structures Online, CC BY 4.0), segment and tone features read for the map through the CLDF export on 7 Dec 2026 [V-doc docs/curriculum/ln.md §10, §14]; datapoints 60-118, 60-120, 60-121, 60-122, 60-123 and 60-103 re-read at https://apics-online.info/valuesets/60-NNN on 9 Dec 2026 [V]
pronunciation_concepts: 16
```

**Status.** Written at the migration to `docs/languages/STANDARD.md` §2.3 (9 December 2026), from
the interim notes' §3 ("Pronunciation, tone and phoneme notes"), the 16 pronunciation concept
blocks of those notes, and the map's §10 (pronunciation inventory). Content is carried over; the
re-reads at APiCS Online listed in the gate block were made today. AI-written; no native
speaker or phonetician has checked it. Evidence tags as in `docs/languages/STANDARD.md`;
*(judgement)* is equivalent to [I]. Single forms only; no Lingala sentences.

**Re-read today at APiCS Online (Lingala, Michael Meeuwis) [V, 9 Dec 2026]:**
- 60-120 Tone: "Simple tone system, for lexical and grammatical distinctions"; comment: "A
  falling tone is a combination of a high and a low toneme; a rising tone is a combination of a
  low and a high toneme. Compound tones are always analyzable … and never contrast with single
  tones".
- 60-121 Vowel height distinctions: "Three vowel heights".
- 60-122 Nasal vowels: "No nasal vowels exist".
- 60-123 The schwa vowel: "[ə] does not exist".
- 60-118 Syllable onsets: "Only simple onsets".
- 60-103 Polar questions: "Only interrogative intonation".

Evidence pass 2026-12-09: the six data points above were fetched again at
https://apics-online.info/valuesets/60-103, /60-118, /60-120, /60-121, /60-122 and /60-123 and
agree with the quotations; the comment quoted under 60-120 is the feature description shown on that
page ("Compound tones also occur: …"), the value itself is "Simple tone system, for lexical and
grammatical distinctions"; the contribution page https://apics-online.info/contributions/60
lists the consonant chart and the five vowels /i e a o u/ of the taught variety.

## Inventory

### Vowels

Source: APiCS F121 (three heights), F122 (no nasal vowels), F123 (no schwa) re-read today [V];
F252–259, F274–291, F327 [V-doc map §10.1].

| | Front | Central | Back |
|---|---|---|---|
| Close | i | | u |
| Close-mid | e | | o |
| Open-mid (north-western and formal only) | ɛ | | ɔ |
| Open | | a | |

- **Kinshasa (taught):** five pure vowels /i e a o u/; no nasal vowels, no schwa, no length, no
  diphthongs. Close /o/ tends upward towards [u] in Kinshasa (APiCS F327 [V-doc map]).
- **North-western and formal (recognised):** seven vowels, adding /ɛ ɔ/ (APiCS F327 [V-doc
  map]); written ɛ, ɔ in dictionaries, many courses and some formal print *(judgement)*.
- Vowel sequences across morpheme boundaries are separate vowels *(judgement)*.

### Consonants

Source: APiCS F118 (only simple onsets, re-read today [V]); F124–130, F137–176, F181–183,
F189–196, F205, F229–243 [V-doc map §10.3]. The *l*/*d* and *l*/*r* status of loans is [I].

| | Bilabial | Labiodental | Alveolar | Palatal | Velar |
|---|---|---|---|---|---|
| Plosive | p b | | t d | | k g |
| Prenasalised plosive | ᵐb | | ⁿd | | ᵑg |
| Fricative | | f v | s z | | |
| Prenasalised fricative | | | ⁿz (minor) | | |
| Nasal | m | | n | | (ŋ only before g) |
| Lateral | | | l | | |
| Glide | w | | | j (spelt y) | |

- **Prenasalised stops** *mb, nd, ng* [ŋg] are major, *nz* minor; each is one onset (APiCS F118,
  F129, F231, F232, F235, F243 [V-doc map]).
- **Voiceless nasal clusters** *mp, nt, nk, ns* occur in spelling, some words written with or
  without the nasal (APiCS ex. 60-26 against the map's WAXAL count [V-doc map]); their
  inventory status is *(judgement)*.
- **Absent:** /h/ (F130, F205); affricates, aspirated stops, ejectives and implosives
  (F137–176) [V-doc map]. *ny* is /n/ + /j/, not a palatal nasal phoneme (F128, F181) [V-doc map].
- **Loans only:** *sh, zh* (some speakers say s, z) and *r* (an alveolar trill for many, uvular
  in more French-like speech) (F125, F183, F195, F196, F333) [V-doc map].
- **Clicks (paralinguistic):** dental for disapproval or "no", bilabial to get attention
  (F108; ex. 60-156–158) [V-doc map]; taught in `vocatives-clicks-and-interjections`.

### Syllables

CV only: no codas, no clusters; prenasalised stops count as one consonant (APiCS F118 [V,
re-read today], F119 [V-doc map]). French loans are fitted to open syllables by most speakers,
more French-like with more education (F333 [V-doc map]; the fitting rules *(judgement)*).

### Tone

Source: APiCS F120, re-read today [V]; F43, F8; examples 60-140, 60-143, 60-171–175 [V-doc map
§10.2]; 60-173 and 60-135 re-read 9 Dec 2026 [V].

| Tone | Mark in dictionaries and courses | Status |
|---|---|---|
| High (H) | acute (á) | Lexical and grammatical |
| Low (L) | unmarked | Lexical and grammatical |
| Falling (H+L on one syllable) | circumflex (â, as in APiCS *-zô-*, *mwâ*) | Always analysable; never contrasts with level tones |
| Rising (L+H on one syllable) | caron in some sources | Always analysable; never contrasts with level tones |

Everyday writing shows no tone. Downdrift is *(judgement)* only.

## Sound and spelling

- **Alphabet:** Latin. One letter, one sound, except the prenasalised digraphs *mb, nd, ng, nz*
  and *ny* (= n + y) [V-doc map §10; `lingala-frequency.md` §1.2].
- **Tone marks:** absent in everyday writing; dictionaries and courses use the acute for high,
  sometimes the circumflex and caron for contours [V-doc `lingala-frequency.md` §1.2, §7].
- **ɛ and ɔ:** written in dictionaries, courses and some formal print; folded to e and o by the
  grader and the frequency build (`lingala-pilot.md` §8.1 [V-doc]).
- **Not standardised:** *pe/mpe*, *eza/ezali*, *ndaku/ndako*, joined or separated *ko*,
  detached prefixes [V-doc `lingala-frequency.md` §1.2, §7].
- **Detached 1sg *na-*** looks like the preposition *na* (rank 2); position before a verb root
  tells them apart [I] (`alphabet-and-spelling-aloud`, `preposition-na`).
- **Short complementiser *te* and negator *té*** are written alike in everyday spelling and
  differ by tone (ex. 60-135 [V]); the full complementiser *ete* is spelt differently [V-doc map
  §10.2].
- **Letter names said aloud** are commonly French in Kinshasa [I].
- **Reading aid:** tone-marked forms (acute = high) shown with audio at A1–A2, faded from the
  start of B1 (map row `alphabet-and-spelling-aloud`) *(judgement)*.

## Prosody

- **Tone:** two levels, high and low, lexical and grammatical; contours are H+L and L+H on one
  syllable (APiCS F120 [V]). Grammatical tone: the subjunctive's high tone on the subject prefix;
  against the unmarked form (same spelling) only the prefix tone differs; against the -í form of
  a vowel-final root (which surfaces as high final -á) both prefix and final tone differ
  (ná-li-a vs na-li-á, ex. 60-173 [V]); the past -ákí and -í are both high [V-doc map §10.2].
- **Word stress:** no stress accent is claimed; prominence is tonal *(judgement)*.
- **Rhythm:** syllable-timed, no vowel reduction *(judgement)*.
- **Intonation:** yes/no questions by intonation alone (APiCS F103 [V, re-read today]; ex.
  60-148 [V-doc map]). Emphasis rides on top of tone (ex. 60-151 comment [V-doc map];
  `emphatic-prosody`). Downdrift and phrase pitch: *(judgement)*, not in any source read.
  Expressive intonation and its interaction with tone are undocumented in the sources read.

## Connected speech

- Contractions of the copula, the progressive (*-zo-*), pronouns, "and/also" and "because"
  dominate spontaneous speech: in the map's 1,600-utterance WAXAL sample, short against full
  copula 1,865 vs 651, contracted progressive 802, short against full "and/also" 735 vs 46,
  short against full "because" 52 vs 7 [V-doc map §2.2].
- Vowels merge across word boundaries in fast speech (`spoken-reductions`) [I].
- Tone in connected speech (`tone-in-connected-speech`) is *(judgement)* until Meeuwis 2020
  ch. 2 is read [V-doc map §10.2].

## Varieties

| Variety | What the learner hears | Treatment |
|---|---|---|
| Kinshasa (taught) | Five vowels, close o raised towards u, contracted forms, French loans adapted or French-like by speaker | Taught and produced |
| North-western and formal (news, church, print) | Seven vowels (ɛ, ɔ), less o-raising, fuller forms; broadcast news "mostly" uses it (APiCS F315, F327 [V-doc map]) | Recognised (`open-and-close-e-o`, `variety-pronunciation`); the grader accepts both |
| Brazzaville | Lexical and some phonetic differences [I] | Recognised (`variety-pronunciation`, `lingala-varieties-lexicon`) |
| French-accented (educated speakers) | French r, vowel quality and stress; the higher the social class, the more French-like (APiCS F333 [V-doc map]) | Recognised (`french-accented-lingala`) |

**Hard contrasts by native language** [I unless marked] (old notes §3):

| Native | Main difficulties | Concepts |
|---|---|---|
| en | tone at all; vowel glides on *e, o*; reduction to schwa; aspiration on *p t k* (harmless but marked); word-initial *mb, nd, ng* | `two-level-tones`, `vowels-and-open-syllables`, `prenasalised-consonants` |
| fr | nasalising vowels before *mb, nd*; final-syllable prominence overriding tone; *e/ɛ* expected to contrast; uvular *r* in loans (accepted) | `prenasalised-consonants`, `two-level-tones`, `open-and-close-e-o` |
| es | tone; stress-accent habits; otherwise close vowel system (five vowels match well) | `two-level-tones`, `lexical-tone-pairs` |
| pt-BR | nasal vowels; vowel reduction in unstressed syllables; tone | `vowels-and-open-syllables`, `two-level-tones` |
| zh-Hans | tone transfer: Mandarin contours imposed on two-level tone; voiced vs voiceless stops (Mandarin contrasts aspiration) | `two-level-tones`, `prenasalised-consonants` |
| hi | voiced/voiceless fine; retroflex vs dental *t, d* irrelevant; tone new; schwa deletion habits | `two-level-tones`, `vowels-and-open-syllables` |

**What the pronunciation card must show.** The word in everyday spelling; the tone pattern as an
H/L label line (and a tone-marked spelling as an aid at A1–A2, `alphabet-and-spelling-aloud`);
native audio cut from caption timestamps; the pitch contour of the learner against the native; a
note for the learner's native language from the table above; for loans, both the adapted and the
French-like pronunciation, labelled "both accepted".

## Concept notes

One entry per pronunciation concept of the map (16), in map order. Pronunciation concepts are
outside the level-up rule (owner decision D8). **Scoring** says what transcript matching can and
cannot catch today: tone is never scorable from a transcript, because ASR output and everyday
spelling carry no tone.

### `two-level-tones`
- **Target:** high vs low on every syllable; falls and rises are H+L and L+H on one syllable, never a third level (APiCS F120 [V-doc map]). Tone distinguishes words and grammatical forms on every syllable; everyday writing does not show it, so it is learnt by ear (map §1) [V-doc map].
- **Common errors:** en, es, pt-BR: hearing pitch as stress or intonation and ignoring it; fr: final-syllable prominence overriding tone; zh-Hans: imposing Mandarin contours on a two-level system; hi: tone is new [I].
- **Minimal pairs:** two-syllable patterns HH, HL, LH, LL first. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** transcript-only today: tone cannot be scored, because ASR output and everyday spelling carry no tone. Pitch-contour view against native audio, no score (map §10.2). Teaching and mastery: hear-and-choose (two recordings), contour imitation. Mastery: 80% on two-way tone discrimination items, on two days (profile P). **Release gate:** it is a prerequisite of `subjunctive-hortative` and `question-intonation`, so 40 concepts wait on it (A1 2, A2 5, B1 5, B2 9, C1 10, C2 9; Reviewer B4, re-computed at the resolver pass from the implementation list [V computed]). No ln A2 content ships until this concept has native-audio items on the lesson path; relaxing the edge is an owner decision (§5).
- **Sources:** Map §6 row: APiCS F120; M20 ch. 2 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. Common errors are [I].

### `lexical-tone-pairs`
- **Target:** words that differ only in tone, from the attested pairs (APiCS ex. 60-171–175 [V-doc map]). Telling apart words spelt alike that differ only in tone (APiCS ex. 60-171–175) [V-doc map].
- **Common errors:** All non-tonal natives (en, fr, es, pt-BR, hi): treating the pair as one word and relying on context; zh-Hans: mapping the pair onto Mandarin contours [I].
- **Minimal pairs:** noun pairs, then verb roots. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** audio choice only; never typed (map §12). Teaching and mastery: pick-the-picture from audio. Mastery: correct on the attested pairs.
- **Sources:** Map §6 row: APiCS F120; ex. 60-171–175 (the pairs to use); M20 ch. 2 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. Common errors are [I].

### `vowels-and-open-syllables`
- **Target:** five pure vowels, no nasal vowels, no schwa, no length; CV syllables, no codas (APiCS [V-doc map]). Every syllable is consonant + vowel with a full, pure vowel; loans are fitted to this shape [V-doc map §10].
- **Common errors:** en: gliding e and o, reducing unstressed vowels to schwa; fr, pt-BR: nasalising vowels before nasal consonants; pt-BR: reducing unstressed vowels; hi: schwa-deletion habits; all: keeping final consonants in loans [I].
- **Minimal pairs:** vowel-only word differences (by label), loan words fitted to CV. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** transcript match for words; vowel quality by phoneme scoring later. Teaching and mastery: listen-and-repeat; English natives against gliding; French natives against nasalising. Mastery: no glides or reductions in read-aloud.
- **Sources:** Map §6 row: APiCS F118, F119, F121–123, F252–259, F274–291 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. Common errors are [I].

### `prenasalised-consonants`
- **Target:** mb, nd, ng [ŋg], nz as single onsets (APiCS F118 [V-doc map]). mb, nd, ng, nz start very frequent words and are single onsets [V-doc map §10.3].
- **Common errors:** en: inserting a vowel or a syllabic nasal before word-initial mb/nd; fr: nasalising the preceding vowel; zh-Hans: confusing voicing with aspiration [I].
- **Minimal pairs:** word-initial prenasalised vs plain stop. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** transcript match; later phoneme scoring on word-initial clusters. Teaching and mastery: word-initial drills; no epenthetic vowel before the nasal. Mastery: word-initial mb/nd said as one sound.
- **Sources:** Map §6 row: APiCS F118, F129, F231, F232, F235, F243 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. Common errors are [I].

### `question-intonation`
- **Target:** statement vs yes/no question by melody alone (APiCS F103 [V-doc map]). Yes/no questions are marked by intonation alone, so the melody is the only cue (APiCS F103, re-read 9 Dec 2026 [V]).
- **Common errors:** en: expecting inversion or do-support and missing a melody-only question (fr, es and pt-BR also mark yes/no questions by intonation in speech, so for them the risk is only the next point); all: rising pitch that overrides lexical tone [I].
- **Minimal pairs:** same clause as statement and question (from captions, attested only). Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** recognition items; production judged by ASR punctuation is unreliable, so no score *(judgement)*. Teaching and mastery: "statement or question?" listening. Mastery: 80% on recognition, two days (profile P); lesson path only today.
- **Sources:** Map §6 row: APiCS F103; ex. 60-148 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. Common errors are [I].

### `alphabet-and-spelling-aloud`
- **Target:** letter-to-sound mapping (one letter, one sound except mb/nd/ng/nz and ny), tone marks absent in everyday writing, ɛ/ɔ and accents in dictionaries and courses, spelling variants (pe/mpe, o/u, ndaku/ndako) [V-doc `lingala-frequency.md` §1.3, §7]; the detached 1sg prefix na- against the preposition na in unmarked informal text, resolved by position before a verb root [I]. Added today. Reading unmarked everyday text aloud, typing answers, and spelling names and addresses aloud [V-doc map §6]. Reading aid: tone-marked forms (acute = high) shown with audio at A1–A2, faded from the start of B1 (a level trigger, named in the map row) *(judgement)*. Letter names said aloud are commonly French in Kinshasa [I].
- **Common errors:** fr: giving letters their French values (é/è, silent finals); en: English letter values; all: expecting tone marks in everyday text; reading a detached 1sg na- as the preposition na [I].
- **Minimal pairs:** none as minimal pairs; letter-to-sound items on known words (spelling variants from `lingala-frequency.md` §7 [V-doc]) Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** typed answers normalised (accents stripped, ɛ→e, ɔ→o) as `lingala-pilot.md` §8.1 [V-doc]; spelling-aloud items scored on the letter sequence. Teaching and mastery: read-aloud of known words, dictation of names and addresses. Mastery: spells a name and an address aloud; reads unmarked text aloud at word level.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2), widened to the orthography (checklist S1–S3). Spelling variation: `lingala-frequency.md` §1.2, §7 [V-doc]; letter names said aloud (judgement) [V-doc `docs/curriculum/ln.md` §6, §10]; parts marked (judgement) are [I]. Common errors are [I].

### `grammatical-tone`
- **Target:** (1) subjunctive vs the unmarked verb form: same spelling, subject-prefix tone only (the unmarked form is B2, `unmarked-verb-form`; recognition here) [V-doc map]; (2) subjunctive vs the -í form of vowel-final roots: the prefix tone and the final tone both differ (ná-li-a vs na-li-á, ex. 60-173 [V, re-read today]); with consonant-final roots the two are spelt differently, so they are not a tone pair; (3) complementiser te vs negator té (te, ex. 60-135 [V]) [V-doc map §10.2]. Tone alone separates the subjunctive from the unmarked form, and the complementiser te from the negator té (APiCS ex. 60-173, 60-135) [V-doc map §10.2].
- **Common errors:** All: relying on spelling to tell the subjunctive from the unmarked form; en, fr: hearing the prefix tone as emphasis; all: reading te as the negator [I].
- **Minimal pairs:** prefix-tone-only (subjunctive / unmarked); prefix-and-final-tone (subjunctive / -í on vowel-final roots); te / té. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** audio choice only; the scene judge never scores tone (`lingala-pilot.md` §8.2 [V-doc]). Teaching and mastery: "which meaning?" listening on attested pairs. Mastery: 75% over the three attested families, on two days (profile P); this carries the subjunctive's audio evidence.
- **Sources:** Map §6 row: APiCS F120; ex. 60-173; M20 ch. 2 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. APiCS ex. 60-173, 60-135 re-read 9 Dec 2026 [V]. Common errors are [I].

### `french-sounds-in-loanwords`
- **Target:** r (trilled or uvular), sh, zh in loans and names; adapted vs French-like pronunciation (APiCS F333 [V-doc map]). French loans and names keep r, sh and zh for many speakers, adapted or French-like by speaker and setting (APiCS F333) [V-doc map].
- **Common errors:** fr: over-Frenchifying loans, which sounds educated or distant; en: English r; all: treating adapted forms as mistakes [I].
- **Minimal pairs:** none; social contrast. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** both pronunciations accepted. Teaching and mastery: recognition of both; note on social meaning. Mastery: understands loans in either pronunciation.
- **Sources:** Map §6 row: APiCS F125, F183, F195, F196, F333 [V-doc `docs/curriculum/ln.md` §6, §10]. Common errors are [I].

### `open-and-close-e-o`
- **Target:** five vowels in Kinshasa vs seven (ɛ, ɔ) in north-western and formal Lingala; close o raised towards u in Kinshasa (APiCS F327 [V-doc map]). Recognising the seven-vowel system of north-western and formal Lingala against Kinshasa's five (APiCS F327) [V-doc map].
- **Common errors:** fr: expecting é/è and o/ɔ to carry meaning in Kinshasa speech; all: believing ɛ and ɔ must be typed (the grader folds them) [I].
- **Minimal pairs:** none taught as meaningful in Kinshasa *(judgement)*. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** recognition only (map §12); grader folds ɛ→e, ɔ→o. Teaching and mastery: "which variety?" listening. Mastery: recognises both systems.
- **Sources:** Map §6 row: APiCS F121, F253, F254, F258, F259, F327 [V-doc `docs/curriculum/ln.md` §6, §10]. APiCS datapoints re-read today where listed in the gate block [V]. Common errors are [I].

### `tone-in-connected-speech`
- **Target:** tone spreading and stability across words (Meeuwis 2020 ch. 2 topic only [V-doc map]). Tones change or hold across word boundaries in phrases (Meeuwis 2020 ch. 2, topic only) [V-doc map].
- **Common errors:** All: carrying citation tones rigidly into phrases; zh-Hans: applying Mandarin sandhi habits [I].
- **Minimal pairs:** phrase pairs from captions. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** audio choice on attested phrase pairs (pick the phrase you heard, or "same or different tone?"); shadowing with contour view is practice, not scored. Teaching and mastery: shadowing of attested phrases, then audio discrimination. Mastery: 75% on phrase-pair discrimination, on two days (profile P); carries cando.b1.phonology's scored evidence.
- **Sources:** Map §6 row: M20 ch. 2 (tone spreading and stability) [V-doc `docs/curriculum/ln.md` §6, §10]. Common errors are [I].

### `spoken-reductions`
- **Target:** contractions, dropped syllables and vowel merging across words in fast speech. Fast speech contracts and merges forms; talk shows and vlogs are full of them [V-doc map §2.2].
- **Common errors:** All: expecting full forms and failing to segment merged vowels; fr: mis-segmenting at word boundaries [I].
- **Minimal pairs:** reduced vs full phrases (attested). Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** dictation from fast audio, transcript scored. Teaching and mastery: talk-show dictation. Mastery: 80% dictation accuracy on reduced phrases.
- **Sources:** Map §6 row: WAXAL sample [M] (contractions); the rest (judgement) [V-doc `docs/curriculum/ln.md` §6, §10]; parts marked (judgement) are [I]. Common errors are [I].

### `emphatic-prosody`
- **Target:** stress and pitch for emphasis while keeping lexical tones (APiCS ex. 60-151 comment [V-doc map]). Emphasis is carried by stress and pitch on top of the lexical tones (APiCS ex. 60-151 comment) [V-doc map].
- **Common errors:** en, fr: raising pitch for emphasis in a way that flattens the lexical tones [I].
- **Minimal pairs:** neutral vs emphatic versions. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** none automated; imitation with contour view. Teaching and mastery: shadowing. Mastery: 75% on attested emphatic-against-neutral audio pairs, on two days (profile P); shadowing is practice, self-assessed.
- **Sources:** Map §6 row: APiCS ex. 60-151 (comment: stress marks contrast); the interaction with tone (judgement) [V-doc `docs/curriculum/ln.md` §6, §10]; parts marked (judgement) are [I]. Common errors are [I].

### `variety-pronunciation`
- **Target:** Brazzaville, north-western and formal pronunciations: seven vowels, less o-raising, French-like phonology. Recognising Brazzaville, north-western and formal pronunciations in media [I].
- **Common errors:** All: hearing seven vowels or less o-raising as errors; fr: preferring the French-like variety as 'correct' [I].
- **Minimal pairs:** variety pairs of the same word. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** recognition only. Teaching and mastery: "which variety?" listening. Mastery: recognition.
- **Sources:** Map §6 row: APiCS F327, F330, F333 [V-doc `docs/curriculum/ln.md` §6, §10]. Common errors are [I].

### `expressive-intonation`
- **Target:** irony, surprise, anger, teasing, storyteller voice, over tone. Hearing irony, surprise, anger, teasing and the storyteller's voice over tone [I].
- **Common errors:** All: reading attitude with the native language's intonation patterns, which tone may contradict [I].
- **Minimal pairs:** attitude pairs. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** none automated. Teaching and mastery: "which attitude?" listening. Mastery: recognition 80%.
- **Sources:** Map §6 row: (judgement); no source read covers it [I]. Common errors are [I].

### `french-accented-lingala`
- **Target:** educated speakers' French r, vowel quality, French stress (APiCS F333 [V-doc map]). Recognition only. Recognising the French-like phonology of educated speakers and its social meaning (APiCS F333) [V-doc map].
- **Common errors:** fr: taking French-like phonology as the model to imitate; all: missing its social meaning [I].
- **Minimal pairs:** none. Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** recognition. Teaching and mastery: speaker-profile listening. Mastery: recognition.
- **Sources:** Map §6 row: APiCS F183, F333 [V-doc `docs/curriculum/ln.md` §6, §10]. Common errors are [I].

### `prosody-for-precision`
- **Target:** tone, pitch and rhythm together for fine meaning. Using tone, pitch and rhythm together to make fine distinctions of focus and attitude [I].
- **Common errors:** All: shifting a lexical tone to mark focus instead of adding emphatic prosody over it [I].
- **Minimal pairs:** attested prosodic pairs from captions (focus placement, emphatic vs neutral). Pairs are attested items only (APiCS examples or caption audio); none is invented [V-doc map §12].
- **Scoring:** audio choice on attested pairs of the same words said with different prosody (which meaning was meant?); shadowing is practice only. Teaching and mastery: shadowing of expert speakers, then audio discrimination. Mastery: 75% on attested prosodic pairs, on two days (profile P); carries cando.c2.phonology's scored evidence.
- **Sources:** Map §6 row: (judgement); no source read covers it [I]. Common errors are [I].

## Speech technology notes

- **Speech recognition.** MMS (`facebook/mms-1b-all`, CC BY-NC 4.0 [V, model card read 9 Dec
  2026 by the author pass]) gave 28.6% WER on 100 WAXAL clips in Okiri's calibration [V-doc
  `lingala-frequency.md` §8.2]. It writes no tone marks, so **tone is never scorable from a
  transcript**. Omnilingual ASR (`facebook/omniASR-CTC-1B`, Apache-2.0 [V, model card]) is the
  commercially usable candidate; its Lingala accuracy has not been measured *(judgement: measure
  on the same 100 clips before use)*.
- **Scoring today:** transcript-only (word match with spelling normalisation: accents stripped,
  ɛ→e, ɔ→o, `lingala-pilot.md` §8.1 [V-doc]). Tone, vowel quality and prenasalisation are shown,
  not scored. Phoneme scoring waits for a calibrated model (map §10) [V-doc map].
- **Speech synthesis.** The ElevenLabs Lingala voice is named as a reference-audio source in map
  §10 [V-doc map], and `ln` is on the Eleven v4 language list used by the acceptance suite (R4)
  [V-doc `ios/tools/languages/acceptance.py`]. Whether it realises grammatical tone (the
  subjunctive's high prefix, *te* against *té*) is **not measured**. **Tone items use native
  caption audio only** until a TTS tone check passes *(judgement)*.
- **Numbers and abbreviations.** Prices, times, dates and phone numbers are mostly said in French
  in Kinshasa (`numbers-time` [V-doc map]); how TTS reads digits in a Lingala frame (Lingala or
  French numerals) is **not measured**. Content should write numbers the way the target audio
  says them, and avoid digits in TTS prompts until checked [I].
- **Loanwords and variety.** French loans may be read with French phonology or adapted; both are
  accepted (`french-sounds-in-loanwords`). Whether TTS uses the five- or seven-vowel system is
  **not measured**; ɛ/ɔ spellings in prompts may change the output [I].
- **Spelling variation.** Unstandardised spelling (*pe/mpe*, joined or separated *ko*, detached
  prefixes) affects both ASR word matching and TTS input; the grader's normalisation handles the
  known variants [V-doc `lingala-frequency.md` §7].
