# Hindi (hi): pronunciation and phoneme notes

```gate
language: hi
variety: Standard Hindi as spoken in Delhi and the north Indian cities (Khari Boli-based standard), Devanagari in the Central Hindi Directorate spelling standard
inventory_source: Ohala, M. (1999) "Hindi", Handbook of the International Phonetic Association, pp. 100–103, and Masica (1991), as summarised in Wikipedia "Hindustani phonology" read 9 Dec 2026 [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09]; the primary texts not opened [I]
pronunciation_concepts: 34
written_by: workflow author:hi 2026-12-09 (old notes §3 and the pronunciation blocks), migrated to STANDARD.md §2.3 on 2026-12-09
```

**Status:** 9 December 2026 (session 8, languages B). Built in the migration to
`docs/languages/STANDARD.md` §2.3 from the old `notes/hi.md` §3 (pronunciation, tone and phoneme
notes) and the pronunciation blocks, both seen by the two AI reviewers (`reviews/hi.md`: A2, A3,
A5, A6, A11 changed them). New in the migration and not reviewed: the inventory tables were
re-checked against a secondary source read today, and the **Common errors** fields of the concept
entries were written from the old §3 contrast table and the map's contrast notes [I]. AI only:
no native speaker or phonetician has checked this file.

**Evidence.** [V Wikipedia Hindustani phonology, ...] (evidence pass) and the older [V, secondary] mean read in Wikipedia's "Hindustani phonology"
(https://en.wikipedia.org/wiki/Hindustani_phonology, raw text fetched 9 Dec 2026), which cites
Ohala 1999 and Masica 1991; the primary works were not opened. [V] CHD means the Central Hindi
Directorate standard, §3.6.2, read 9 Dec 2026. Untagged claims are [I].

## Inventory

**Vowels** (source: Ohala 1999 p. 102 and Masica 1991 pp. 110–114, via Wikipedia "Hindustani
phonology" [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09]; letters and length pairing [I]):

| Letter | Matra | IPA | Short or long | Note |
|---|---|---|---|---|
| अ | (inherent) | ə | short | often more open [ɐ]; subject to schwa deletion |
| आ | ा | aː | long | |
| इ | ि | ɪ | short | quality differs from ई, not only length |
| ई | ी | iː | long | |
| उ | ु | ʊ | short | quality differs from ऊ |
| ऊ | ू | uː | long | |
| ए | े | eː | long | |
| ऐ | ै | ɛː | long | transcribed [æː] by Masica; a monophthong in the standard, diphthongal regionally |
| ओ | ो | oː | long | |
| औ | ौ | ɔː | long | monophthong in the standard |
| ऑ | ॉ | ɒ / ɔ | — | English loans only (`script-rare-signs`) [I] |

- Long vowels have contrastive nasal partners in frequent words (`nasal-vowels`); nasal short
  vowels are marginal [I]. Short ə next to h is coloured towards [ɛ] or [ɔ] in standard Delhi
  speech; Wikipedia notes [ɛ] and [ɔ] as conditional allophones of /ə/ [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09]
  (`h-coloured-vowels`).
- Word-finally only long close vowels occur, so short final i and u in Sanskrit loans are said
  long [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09].

**Consonants** (source: the "Hindustani consonant phonemes" table, Wikipedia "Hindustani
phonology", citing Ohala 1999 and Masica 1991 [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09]; brackets = marginal or loan):

| | Labial | Dental | Retroflex | Palatal (affricate) | Velar | Uvular | Glottal |
|---|---|---|---|---|---|---|---|
| Nasal | m | n | (ɳ) | (ɲ) | (ŋ) | | |
| Stop, voiceless | p | t̪ | ʈ | tʃ | k | (q) | |
| Stop, aspirated | pʰ | t̪ʰ | ʈʰ | tʃʰ | kʰ | | |
| Stop, voiced | b | d̪ | ɖ | dʒ | ɡ | | |
| Stop, breathy voiced | bʱ | d̪ʱ | ɖʱ | dʒʱ | ɡʱ | | |
| Fricative | (f) | s, (z) | (ʂ) | ʃ, (ʒ) | (x), (ɣ) | | ɦ |
| Approximant | ʋ | l | | j | | | |
| Tap, flap | | ɾ (r) | ɽ, ɽʱ | | | | |

- The **four-way laryngeal contrast** at five places (`aspiration-and-voicing`); dental against
  retroflex (`dental-and-retroflex`) [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09].
- ɖ, ɖʱ and the flaps ɽ, ɽʱ are largely in complementary distribution (stops initially, after
  nasals and geminate; flaps between vowels and finally), but the script and the learner treat
  them as separate letters (`retroflex-flaps`) [I].
- ɳ and ʂ occur mainly in Sanskrit loans and are usually said n and ʃ in casual speech; ɲ and ŋ
  occur mostly before a homorganic stop [I] (`script-varga-grid`).
- **Breathy sonorants** [mʱ nʱ lʱ rʱ], written as a conjunct with ह (म्ह, न्ह, ल्ह), occur in A1
  forms (तुम्हें, उन्हें, तुम्हारा); Wikipedia lists them as native murmured sonorants, noting
  that Ohala 1999 analyses them as clusters with /ɦ/ [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09]. Okiri reads them as one
  sound (`script-common-conjuncts`).
- Loan sounds f, z, ʒ, x, ɣ, q are written with nukta and merged with ph, j, j, kh, g, k by many
  speakers (`loanword-sounds`) [V, secondary for the inventory; I for the merger frequency].
- **Length:** most native consonants can be geminate, always medially after a short vowel
  (`geminate-consonants`) [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09].

**Tone and stress:** Hindi has **no lexical tone**; word stress is weak and predictable from
syllable weight [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09]; prominence is mainly phrasal (`phrase-stress-hi`) [I].

## Sound and spelling

Devanagari is near-phonemic, with four systematic gaps the reading card must show [I unless
tagged]:
1. **Schwa deletion:** the inherent a is usually not said word-finally (kept after some final
   clusters of the -त्र, -क्य type, as in मित्र, वाक्य, and in monosyllables) and is dropped in
   the VC_CV environment (Ohala's rule, with exceptions in compounds and at some morphological
   boundaries) (`script-schwa-deletion`, `schwa-deletion-in-speech`).
2. **Anusvara** stands for any homorganic nasal consonant before a stop, and, in the standard
   itself, for a nasal vowel whose vowel sign rises above the headline (में, हैं, नहीं): CHD
   §3.6.2.5 (ख), "to save space" [V, CHD]; chandrabindu marks other nasal vowels (हाँ, आँख), and
   CHD §3.6.2.3 gives the pair हंस/हँस [V, CHD] (`script-nasal-marks`).
3. **Nukta** letters (ज़ फ़ क़ ख़ ग़) that many speakers do not distinguish; the dot is required
   only in ड़ and ढ़, where it marks a different sound (`script-nuqta-letters`).
4. **Letters whose Hindi value differs from the varga grid:** ष said like श, ज्ञ said gy, क्ष said
   kʃ, ऋ and ृ said ri, ण often n in speech, ङ and ञ only before a stop of their row
   (`script-varga-grid`, `script-common-conjuncts`, `script-vowel-letters`).

Also: gemination is spelled as a conjunct of the same consonant; ि is written before the
consonant it follows in speech (`script-matras`); reph and rakar are the two r-forms
(`script-r-forms`); Devanagari digits are read for recognition (`script-devanagari-numerals`).
TTS checks and the learner romanisation layer use the same list. The learner romanisation shows
the word as said (schwa deletion applied) and fades per akshara (map § Reading aids).

## Prosody

- **Word stress:** weak, weight-based and not contrastive; learners are not drilled on it [I].
- **Phrase prominence:** phrase-final and on the pre-verbal focus position
  (`phrase-stress-hi`, `word-order-and-focus-hi`) [I].
- **Statements** fall at the end; **yes/no questions** rise at the end and need not have क्या
  (`question-intonation`); **wh-questions** fall [I].
- **Focus and attitude:** pitch prominence on the focused item before the verb, with the
  particles ही, भी, तो; sarcasm and surprise at C1 (`expressive-intonation`); prosody to separate
  meanings at C2 (`prosody-for-precision`) [I].
- **Tone:** none. zh-Hans learners must be told that pitch carries intonation, not word identity.

## Connected speech

- Schwa deletion in compounds and inflected verbs (`schwa-deletion-in-speech`) [I].
- Reduced है, fused postpositions, fast negatives, reduced क्या (`connected-speech-hi`) [I].
- Vowel shortening and dropped syllables in songs and fast speech
  (`vowel-reduction-fast-speech`) [I].
- Nasal assimilation: anusvara read as the homorganic nasal before a stop [I].
- Short a next to h coloured to [ɛ] or [ɔ] (`h-coloured-vowels`) [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09].

Learners are taught to recognise these in clips; production is never required.

## Varieties

- **Taught:** the Delhi-based standard above, with the spoken forms natives use.
- **Accepted in learner speech:** merged nukta sounds (z as j, f as ph), plain a for the
  h-coloured vowel, diphthongal ऐ and औ, English loans with Indian phonology [I].
- **Recognised, never produced on request:** regional features such as s for ʃ, j for z and
  vowel shifts in eastern and western Hindi speech (`standard-and-regional-sounds`, B2), fast
  regional accents in films (`regional-accents`, C2), the Urdu-leaning pronunciation of
  Perso-Arabic words in songs and poetry (`urdu-poetic-register`) [I]. Regional speech is never
  marked wrong.

**Hard contrasts per native language** (summary; detail in the map's contrast notes):

| Native | Hardest | Positive transfer |
|---|---|---|
| en | four-way stops (aspiration by position in English; breathy voice new), dental vs retroflex (English alveolar heard as retroflex), schwa deletion when reading romanisation, nasal vowels, short/long quality | many English loans; stress-light rhythm is not a problem |
| es | aspiration, breathy voice, retroflexes, nasal vowels, ɛ/ɔ | dental t d, voicing contrast, tapped r |
| zh-Hans | voicing and breathy voice (Mandarin contrasts aspiration only), final consonants, gemination, pitch on every syllable | aspiration contrast; retroflex sibilants as a start on retroflex place |
| pt-BR | aspiration, retroflexes, palatalised t/d before i must not transfer | nasal vowels, ɛ/ɔ |
| fr | aspiration, breathy voice, retroflexes, stress expectations | nasal vowels, dental t d, ɛ/ɔ |

All rows [I].

## Concept notes

One entry per pronunciation concept of the map (34), in map order. **Scoring** follows owner
decision D8: pronunciation is outside level-up, and until phoneme scoring exists only word
identity is judged from the transcript; finer criteria are feedback only.

### `script-devanagari-basics`
- **Target:** the abugida idea: consonant letters carry an inherent a; matras replace it; the headline joins letters in a word; the danda (।) ends a sentence. Level A1; teaching: one-screen explainer then akshara builder; mastery = two correct recognition items per idea; part of the reading gate.
- **Common errors:** en, es, fr, pt-BR learners read each consonant as a bare consonant and miss the inherent a; zh-Hans learners expect one character per syllable but not the vowel-sign logic; romanisation habits delay reading.
- **Minimal pairs:** consonant with and without a matra (क / का / कि as labels). Labels or single words from the map and notes [I].
- **Scoring:** recognition only (tap the akshara, read the syllable); no audio scoring needed.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; Snell & Weightman [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-vowel-letters`
- **Target:** short/long pairs अ/आ, इ/ई, उ/ऊ; ए, ऐ, ओ, औ (all long); ऋ recognised only, said ri. Level A1; teaching: letter-sound matching; mastery = two correct recognition items per letter.
- **Common errors:** short and long pairs read alike by en, es, pt-BR learners; ए and ऐ confused; ऋ read r instead of ri.
- **Minimal pairs:** short vs long initial vowel words. Labels or single words from the map and notes [I].
- **Scoring:** recognition and read-aloud; long/short scored weakly by transcript where it changes the word.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-matras`
- **Target:** the nine common matras ा ि ी ु ू े ै ो ौ, the count `non-latin-foundation.md` uses [V-doc], plus ृ as a tenth, less frequent sign taught for recognition and read [rɪ] (कृपया, A2 `polite-requests`); ि written before the consonant but read after it; ु ू under the letter, with the special shapes of रु and रू. Level A1; teaching: matra builder card (`build` type in `non-latin-foundation.md` [V-doc]); mastery = two correct items per matra.
- **Common errors:** ि read before the consonant because it is written before it (all learners); ि and ी, ु and ू confused; the special रु and रू shapes not recognised.
- **Minimal pairs:** ि vs ी, ु vs ू on the same consonant. Labels or single words from the map and notes [I].
- **Scoring:** recognition and building items.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; Snell & Weightman [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-consonants-core`
- **Target:** the frequency sets: क र न म ह स त ल, then ज प ब य व द ग, then the rest. Level A1; teaching: sound first, then shape; mastery = two correct recognition items per letter.
- **Common errors:** shapes learnt without sounds; look-alike letters mixed up (see `script-confusable-letters`).
- **Minimal pairs:** none at this step; sound contrasts are in the varga grid.
- **Scoring:** recognition; each letter learnt in a real frequent word.
- **Sources:** Letter frequency (judgement); CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-varga-grid`
- **Target:** the five rows (velar, palatal, retroflex, dental, labial) and the columns (voiceless, aspirated, voiced, breathy voiced, nasal). Hindi values that differ from the grid: ष said like श; ण often said n; ङ and ञ occur only before a stop of their row ("Sound and spelling", gap 4). Level A1; teaching: grid card with audio per cell; mastery = place 20 letters on the grid.
- **Common errors:** learners give ष a sound of its own where everyday Hindi says श (a retroflex ʂ is heard only in formal Sanskritised speech), expect ण always as a retroflex nasal where casual speech often has n (both accepted), and read ङ and ञ as free-standing letters; the aspirated and breathy columns are read as a consonant + h.
- **Minimal pairs:** column contrasts within a row. Labels or single words from the map and notes [I].
- **Scoring:** recognition of row and column; the sound contrasts are scored in `aspiration-and-voicing` and `dental-and-retroflex`.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-confusable-letters`
- **Target:** घ/ध, ब/व, म/भ, प/ष/य, ख against र+व, ड/ड़; and the sound-alike families. Level A1; teaching: `confusable` card [V-doc: `non-latin-foundation.md`]; mastery = 90% on mixed look-alike items.
- **Common errors:** घ and ध, ब and व, म and भ, प, ष and य, ख and र+व, ड and ड़ confused by all beginners; errors persist under speed.
- **Minimal pairs:** the look-alike pairs above, shown in real words. Labels or single words from the map and notes [I].
- **Scoring:** recognition in minimal pairs.
- **Sources:** Confusability sets (judgement); text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-schwa-deletion`
- **Target:** written inherent a that is not said: word-final usually, but kept after some final clusters (the -त्र, -क्य type: मित्र, पत्र, वाक्य) and in monosyllables (न); medial in the VC_CV environment (Ohala's rule) [I]. Level A1; teaching: `reveal` card showing spelling vs said syllables, with the final-cluster exception class as its own card; those words also go into the romanisation exception lexicon `non-latin-foundation.md` plans [V-doc]; mastery = correct reading of 20 words with medial deletion and 5 with a kept final a.
- **Common errors:** learners say every written a (all learners reading letter by letter, and en learners reading romanisation); over-deleting in words where the final a is kept after a cluster.
- **Minimal pairs:** two- and three-syllable words read with and without the medial a (labels in the card only). Labels or single words from the map and notes [I].
- **Scoring:** read-aloud items scored by the recogniser on word identity; the schwa itself needs phoneme scoring later.
- **Sources:** Ohala 1983 [I]; McGregor [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-nasal-marks`
- **Target:** anusvara (ं) for a nasal consonant before a consonant (हिंदी), and, in the standard itself, for a nasal vowel whose vowel sign rises above the headline (में, मैं, हैं, नहीं: "to save space", CHD §3.6.2.5 (ख) [V, read 9 Dec 2026]); chandrabindu (ँ) for other nasal vowels (हाँ, आँख, यहाँ, and the feminine plural -याँ); the plural -एँ takes the dot by the same CHD rule, because े rises above the headline; much print also uses the dot where chandrabindu is standard. Level A1; teaching: spot-the-nasal items; mastery = reading हाँ, मैं, में, हैं, हिंदी correctly.
- **Common errors:** learners treat the dot in में and हैं as sloppy spelling or read the dot as a full n everywhere; chandrabindu and anusvara are not distinguished in typing.
- **Minimal pairs:** oral vs nasal vowel words (`nasal-vowels`). Labels or single words from the map and notes [I].
- **Scoring:** recognition; answers with the dot for chandrabindu accepted (normaliser, `non-latin-foundation.md` §7.2 [V-doc]); chandrabindu with an above-headline sign is flagged as non-standard but not failed. Learners are told that में and हैं are the standard spellings, not sloppy ones.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-common-conjuncts`
- **Target:** half forms, stacked forms and the virama; the 20 most frequent clusters only (क्य, स्त, प्र, त्र, क्ष, ज्ञ and the like); doubled letters for geminates. Readings that differ from the parts: क्ष read kʃ, ज्ञ read gy (not j + ñ). म्ह, न्ह, ल्ह are read as one breathy sonorant (तुम्हें, उन्हें, कुल्हाड़ी), not as n + a separate h. Level A1; teaching: conjunct builder card; mastery = two correct items per conjunct in the set.
- **Common errors:** half forms not recognised; क्ष and ज्ञ read letter by letter; म्ह and न्ह read as two sounds; doubled letters read single.
- **Minimal pairs:** cluster vs schwa-separated spellings. Labels or single words from the map and notes [I].
- **Scoring:** recognition and read-aloud.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-r-forms`
- **Target:** reph (र् on top of the next consonant), rakar (stroke under the consonant), the special रु and रू shapes. Level A1; teaching: build-and-read items; mastery = correct reading of 10 frequent r-cluster words.
- **Common errors:** reph read after the consonant it sits on instead of before; rakar missed under the letter.
- **Minimal pairs:** reph vs rakar placement in frequent words. Labels or single words from the map and notes [I].
- **Scoring:** recognition.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-nuqta-letters`
- **Target:** ड़ ढ़ (native flaps, dot required) against ज़ फ़ क़ ख़ ग़ (loan sounds, dot optional for learners). Level A1; teaching: flaps traced, loan letters recognised; mastery = ड़ and ढ़ never dropped in typing items.
- **Common errors:** dropping the dot in ड़ and ढ़ (a spelling error that changes the word); over-worrying about the optional loan-letter dots.
- **Minimal pairs:** ड/ड़ and ढ/ढ़ in real words. Labels or single words from the map and notes [I].
- **Scoring:** spelling tolerance as the normaliser: strip nukta except after ड and ढ (`non-latin-foundation.md` §7.2 [V-doc]).
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-handwriting-strokes`
- **Target:** stroke order and direction; headline last. Level A1; teaching: finger tracing for the vowels, 31 consonants, ड़ ढ़ and 20 conjuncts; mastery = each traced twice with direction correct.
- **Common errors:** drawing the headline first and letter by letter, so the letters are misshapen; matras traced in the wrong direction.
- **Minimal pairs:** none.
- **Scoring:** tracing checker (`headlineLast` rule [V-doc: `non-latin-foundation.md`]); exact order only for the matras.
- **Sources:** School primers [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-keyboard-input`
- **Target:** Devanagari keyboard, transliteration keyboard and romanised typing. Level A1; teaching: guided typing of 20 words; mastery = typing a short message in Devanagari with either keyboard.
- **Common errors:** learners type in romanised Hindi only and never learn the Devanagari keyboard; matras typed before the consonant on phonetic keyboards.
- **Minimal pairs:** none.
- **Scoring:** typed answers through the normaliser; romanised answers accepted in chat tasks.
- **Sources:** iOS Hindi keyboards [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-reading-fluency`
- **Target:** decoding at speed without romanisation; the reading gate. Level A1; teaching: gate test of real signs, menus and caption lines (single words and labels); mastery = passing the gate; A1 cannot complete without it.
- **Common errors:** learners stay dependent on romanisation; heritage learners who speak well read slowly.
- **Minimal pairs:** none.
- **Scoring:** timed recognition of words, signs and captions; aids switch off when passed.
- **Sources:** Okiri script gate (judgement); text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `alphabet-and-spelling-aloud`
- **Target:** the traditional order (vowels, then the varga rows), letter names, spelling a name by akshara, writing foreign names in Devanagari. Level A1; teaching: spell-your-name item; mastery = writing own name and city in Devanagari.
- **Common errors:** spelling by English letter names; foreign names written with every schwa or with the wrong nasal mark.
- **Minimal pairs:** none.
- **Scoring:** recognition and dictation.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `aspiration-and-voicing`
- **Target:** four-way stops (voiceless, voiceless aspirated, voiced, breathy voiced) at five places; breathy voice also occurs on sonorants (म्ह, न्ह, ल्ह; "Inventory"), recognised here. Level A1; teaching: listening discrimination first, then repetition; mastery = 85% discrimination; production scored once the card exists.
- **Common errors:** en speakers aspirate by position, not by phoneme, and cannot hear breathy voice; es, fr, pt-BR speakers lack aspiration; zh-Hans speakers contrast aspiration but not voicing or breathy voice.
- **Minimal pairs:** the काल/खाल/गाल family and its parallels at other places. Labels or single words from the map and notes [I].
- **Scoring:** transcript-only today where the wrong stop yields another word; phoneme scoring later (MMS or Omnilingual, brief §4 [V-doc]).
- **Sources:** McGregor [I]; Ohala 1983 [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `dental-and-retroflex`
- **Target:** dental त थ द ध against retroflex ट ठ ड ढ. Level A1; teaching: tongue-position video; discrimination items; mastery = 80% discrimination; en speakers' alveolar t heard as retroflex is accepted at A1 with a note *(judgement)*.
- **Common errors:** en speakers' alveolar t and d are heard as retroflex and do not match either Hindi series; es, fr, pt-BR speakers have dentals but no retroflexes; pt-BR speakers palatalise t and d before i.
- **Minimal pairs:** dental vs retroflex initial in frequent words. Labels or single words from the map and notes [I].
- **Scoring:** transcript-only where it changes the word; phoneme scoring later.
- **Sources:** McGregor [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `vowel-length-and-quality`
- **Target:** short vs long pairs differing in quality (ɪ/iː, ʊ/uː, ə/aː); ऐ and औ as monophthongs. Level A1; teaching: discrimination then repetition; mastery = 80% discrimination.
- **Common errors:** es, pt-BR and fr speakers have no length contrast and merge the pairs (इ/ई, उ/ऊ) or, once told, add length without the quality difference; en speakers reduce unstressed vowels; ऐ and औ said as diphthongs.
- **Minimal pairs:** the दिन/दीन type. Labels or single words from the map and notes [I].
- **Scoring:** transcript where the word changes; otherwise feedback only.
- **Sources:** Ohala 1983 [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `nasal-vowels`
- **Target:** oral vs nasal vowels in frequent words (हाँ, मैं, में, हैं, नहीं). Level A1; teaching: listening first; mastery = recognition of the nasal plural auxiliary हैं in audio.
- **Common errors:** en, es, zh-Hans speakers drop the nasality or add a full n; fr and pt-BR speakers transfer their nasal vowels, which is close enough.
- **Minimal pairs:** है/हैं, सास/साँस, पूछ/पूँछ, and हंस/हँस (the pair CHD §3.6.2.3 itself gives [V]); the contrast is robust for long vowels, marginal for short ones. Labels or single words from the map and notes [I].
- **Scoring:** feedback only (recognisers rarely change the word).
- **Sources:** McGregor [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]; CHD §3.6.2.3 [V]

### `question-intonation`
- **Target:** final rise on yes/no questions with or without क्या; wh-questions fall. Level A1; teaching: statement or question? listening items; mastery = 90% identification.
- **Common errors:** zh-Hans learners do not use a final rise; en learners rise on wh-questions too; learners add क्या everywhere.
- **Minimal pairs:** the same words as statement and question (audio only). Labels or single words from the map and notes [I].
- **Scoring:** feedback only.
- **Sources:** McGregor [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `geminate-consonants`
- **Target:** short vs long consonant (written as a doubled conjunct): the पता/पत्ता and बचा/बच्चा families. Level A1; teaching: reveal the doubled letter, then hold-the-consonant repetition; mastery = 80% discrimination in audio.
- **Common errors:** en, es, fr, pt-BR, zh-Hans speakers do not hold the consonant and merge pairs such as पता and पत्ता.
- **Minimal pairs:** single vs double medial consonant. Labels or single words from the map and notes [I].
- **Scoring:** transcript where the word changes; duration scoring later.
- **Sources:** Ohala 1983 [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-rare-signs`
- **Target:** visarga, ऋ, ऑ, rarer conjuncts and stacked forms; recognition only. Level A2; teaching: reading items with the signs; mastery = correct reading of 10 words.
- **Common errors:** ऑ read as आ; visarga read as a full h or ignored.
- **Minimal pairs:** ऑ vs आ in loans. Labels or single words from the map and notes [I].
- **Scoring:** recognition.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `script-devanagari-numerals`
- **Target:** Devanagari digits १–९ and ०; recognition only. Level A2; teaching: matching items; mastery = reading prices in Devanagari digits.
- **Common errors:** look-alike digits confused with Latin digits or with each other.
- **Minimal pairs:** look-alike digits (the shapes for 1 and 9) [I]. Labels or single words from the map and notes [I].
- **Scoring:** recognition; digits are equal in answers.
- **Sources:** CHD standard, §3.6.2 read 9 Dec 2026 [V]; the rest not read [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `retroflex-flaps`
- **Target:** ड़ ढ़ (flaps between vowels and finally) vs ड ढ (stops, word-initial and after nasals). Level A2; teaching: listening first; mastery = 80% discrimination.
- **Common errors:** learners say a stop where Hindi has a flap, or an r; spelling them without the dot.
- **Minimal pairs:** flap vs stop in frequent words. Labels or single words from the map and notes [I].
- **Scoring:** feedback only; spelling is checked strictly.
- **Sources:** McGregor [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `schwa-deletion-in-speech`
- **Target:** deletion in verb forms, compounds and longer words; formal reading keeps some schwas. Level A2; teaching: reveal cards; mastery = natural reading of 20 inflected verbs.
- **Common errors:** learners keep every schwa in inflected verb forms and sound like they are spelling; over-deletion in formal reading.
- **Minimal pairs:** verb stems before endings. Labels or single words from the map and notes [I].
- **Scoring:** read-aloud recognised by word identity; phoneme scoring later.
- **Sources:** Ohala 1983 [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `connected-speech-hi`
- **Target:** reduced है, merged postpositions, fast negatives, क्या reduced. Level A2; teaching: dictation of slow vs fast clip lines (single phrases from real captions); mastery = 80% dictation accuracy.
- **Common errors:** learners do not recognise reduced forms in clips and miss negatives; they should not be required to produce them.
- **Minimal pairs:** none.
- **Scoring:** listening only.
- **Sources:** Spoken observation [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `phrase-stress-hi`
- **Target:** weight-based word stress, phrase-final prominence; no tone. Level A2; teaching: shadowing; mastery (B10) = listening discrimination of phrase-final prominence, 80% on two days; "no tone-like pitch on every syllable" (zh-Hans learners) is a production-quality criterion that waits for phoneme scoring.
- **Common errors:** zh-Hans speakers put a tone-like pitch on every syllable; en speakers stress-time and reduce vowels; fr speakers stress the final syllable by habit.
- **Minimal pairs:** none.
- **Scoring:** feedback only.
- **Sources:** Ohala 1983 [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `h-coloured-vowels`
- **Target:** short a next to h said as an open e or o in standard speech (कहना, रहना, पहला, बहुत). Level A2; teaching: listening to the verbs; mastery = recognition in fast audio.
- **Common errors:** learners say a plain a, which is accepted; the error is not recognising the coloured vowel in fast audio.
- **Minimal pairs:** none; the point is recognising the frequent verbs.
- **Scoring:** feedback only; both pronunciations accepted.
- **Sources:** Ohala 1983 [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `loanword-sounds`
- **Target:** ज़ फ़ ऑ and English clusters; variants accepted. Level B1; teaching: listening to speakers who do and do not use them; recognition only (now in the map's recognition-only list); mastery = 8/10 sound-identification items on two days.
- **Common errors:** learners mark a speaker wrong for merging ज़ with ज or फ़ with फ; English clusters given English rather than Indian pronunciation.
- **Minimal pairs:** none required.
- **Scoring:** feedback only.
- **Sources:** McGregor [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `vowel-reduction-fast-speech`
- **Target:** shortened and centralised vowels and dropped syllables in fast speech and songs. Level B1; teaching: dictation of fast clips; mastery = 75% accuracy.
- **Common errors:** learners expect citation forms and miss words in fast clips.
- **Minimal pairs:** none.
- **Scoring:** listening only.
- **Sources:** Spoken observation [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `standard-and-regional-sounds`
- **Target:** regional features (s/sh, z/j, vowel shifts). Level B2; teaching: accent clips; recognition only (in the map's list); mastery = comprehension questions on two clips, 8/10 on two different days.
- **Common errors:** learners judge regional features as errors; they are never marked wrong.
- **Minimal pairs:** none.
- **Scoring:** recognition only; never marked wrong.
- **Sources:** Spoken observation [I]; text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `expressive-intonation`
- **Target:** sarcasm, surprise, emphasis. Level C1; teaching: attitude identification; mastery = 8/10.
- **Common errors:** learners miss sarcasm signalled only by pitch; zh-Hans and en speakers transfer their own attitude contours.
- **Minimal pairs:** same words, different attitude (audio only). Labels or single words from the map and notes [I].
- **Scoring:** feedback only.
- **Sources:** CEFR (shared id); text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `prosody-for-precision`
- **Target:** emphasis and phrasing to separate meanings. Level C2; teaching: shadowing; mastery = intended meaning conveyed.
- **Common errors:** learners rely on word order alone and do not use prosodic focus; emphasis placed on the wrong word changes the meaning.
- **Minimal pairs:** same words, different focus. Labels or single words from the map and notes [I].
- **Scoring:** feedback only.
- **Sources:** CEFR (shared id); text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

### `regional-accents`
- **Target:** fast regional speech; recognition only. Level C2; teaching: clip comprehension; recognition only; mastery = comprehension questions on two clips, 8/10 on two different days.
- **Common errors:** learners lose the thread when a regional accent appears; they are not asked to imitate one.
- **Minimal pairs:** none.
- **Scoring:** listening only.
- **Sources:** CEFR (shared id); text from the old notes §2 block (seen by both reviewers) [I]; Common errors written in the migration [I]

## Speech technology notes

- **Recognition (ASR):** Hindi is high-resource; the brief routes caption ASR to ElevenLabs
  Scribe, Deepgram and Azure, with Omnilingual `hin_Deva` (Apache-2.0) for open alignment
  [V-doc: `docs/languages/hi.md` §4]. Transcript-only scoring can judge word identity
  (aspiration, retroflexion, vowel length or gemination where the error makes another word), and
  nothing finer [I]. Code-mixed Hinglish needs a recogniser that keeps English words in Latin or
  as loans; romanised output must be normalised before scoring [I]. Error rates for learner
  Hindi: not measured.
- **Not scorable from a transcript:** aspiration and retroflexion when the word is still
  recognised, breathy voice, nasalisation, schwa deletion, the h-coloured vowels, prosody. These
  wait for the pronunciation card's phoneme scoring (MMS at the Practice level, Omnilingual as
  the commercial replacement, Azure `hi-IN` assessment as a benchmark) [V-doc: brief §4].
- **Synthesis (TTS):** good Hindi voices exist (ElevenLabs, Azure) [V-doc: brief §4]. Known risks
  [I, not measured]: schwa deletion in rare words and names; English loans read with Hindi or
  English phonology inconsistently; nukta letters; Indian-system numbers (lakh, crore, comma
  grouping 1,00,000) and digits read in English or Hindi unpredictably; abbreviations read
  letter by letter or as words. **Content rules** *(judgement)*: feed TTS Devanagari, not
  romanisation; write numbers that matter in words; keep a pronunciation lexicon for names,
  loans and abbreviations; listen-check every Say-it line before it ships.
- **What the pronunciation card must show:** the word in Devanagari with the learner romanisation
  as said (schwa deletion applied), the four-way grid cell of the target stop, a
  dental/retroflex tongue diagram, the nasal mark highlighted, the doubled letter highlighted for
  geminates, the minimal-pair family by label, normal and slowed audio, and a "listen only"
  badge for recognition-only concepts (`standard-and-regional-sounds`, `regional-accents`,
  `loanword-sounds`, `script-rare-signs`, `script-devanagari-numerals`).

## Sources

- Wikipedia, "Hindustani phonology", raw text fetched 9 Dec 2026 [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hindustani_phonology, read 2026-12-09], citing Ohala, M.
  (1999) "Hindi", *Handbook of the International Phonetic Association* (CUP), pp. 100–103;
  Masica, C. (1991) *The Indo-Aryan Languages* (CUP); Shapiro (2003); Kachru (2006). The primary
  works were not opened [I].
- Central Hindi Directorate, *Devanagari lipi evam Hindi vartani ka manakikaran*, revised edition
  2024, §3.6.2, read 9 Dec 2026 [V]:
  https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf
- Ohala, M. (1983) *Aspects of Hindi Phonology*; McGregor, *Outline of Hindi Grammar* [I].
- Okiri documents [V-doc]: `docs/curriculum/hi.md` (pronunciation inventory notes, contrast
  notes, script track); `docs/languages/hi.md` §4; `docs/non-latin-foundation.md` §7.2;
  `docs/curriculum-map.md` D8.
