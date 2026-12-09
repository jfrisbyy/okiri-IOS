# Amharic (am): pronunciation and phoneme notes

```gate
language: am
variety: Standard Amharic as spoken in Addis Ababa (the urban Shewa speech of the capital's media: EBC, Fana, BBC, VOA and DW Amharic)
inventory_source: Hayward, K. and Hayward, R. J. (1999), "Amharic", Handbook of the International Phonetic Association, Cambridge University Press, pp. 44–51, as tabulated in Wikipedia "Amharic", section "Phonology", read 2026-12-09 [V, secondary]
pronunciation_concepts: 34
written_by: Claude, session 8 (languages B), 2026-12-09, migrated from the interim notes §3 and the pronunciation blocks of notes/am.md
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.3 on 9 December 2026 from the interim
notes' §3 ("Pronunciation, tone and phoneme notes") and the 34 pronunciation blocks, which both AI
reviewers saw (`docs/curriculum/reviews/am.md`). New in the migration (not seen by the reviewers):
the IPA tables below, transcribed today from Wikipedia's *Amharic* article, which cites Hayward
and Hayward (1999) [V, secondary]; the **Common errors** and **Minimal pairs** lines of the concept
entries; and the "Speech technology notes" gathering. **AI only:** no native speaker or Amharic
phonetician has checked any of this. Amharic forms are letters, affixes and single words used as
labels; there are no example sentences.

**Transcription.** IPA in the tables. The map's learner romanisation writes the first-order vowel
*ä* and the sixth-order vowel *ɨ* (map judgement call 3); the Ethiopianist tradition writes them
*ä* and *ə*, and IPA writes them /ə/ and /ɨ/ [V, secondary: Wikipedia, vowel table note].

---

## Inventory

**Consonants** (phonemes; source: Hayward and Hayward 1999, pp. 44–51, as tabulated in Wikipedia
*Amharic*, "Phonology", read 9 Dec 2026 [V, secondary]):

| | Labial | Alveolar | Palatal | Velar | Labio-velar | Glottal |
|---|---|---|---|---|---|---|
| Nasal | m | n | ɲ | | | |
| Plosive/affricate, voiceless | p | t | tʃ | k | kʷ | ʔ |
| Plosive/affricate, voiced | b | d | dʒ | ɡ | ɡʷ | |
| Plosive/affricate, ejective | pʼ | tʼ | tʃʼ | kʼ | kʷʼ | |
| Fricative, voiceless | f | s | ʃ | | | h |
| Fricative, voiced | | z | ʒ | | | |
| Fricative, ejective | | sʼ | | | | |
| Approximant | (β̞) | l | j | | w | |
| Rhotic | | ɾ (r) | | | | |

**Vowels** (same source [V, secondary]; one per fidel order, map "Pronunciation inventory notes"):

| | Front | Central | Back |
|---|---|---|---|
| High | i | ɨ (sixth order; Ethiopianist ə) | u |
| Mid | e | ə (first order; Ethiopianist ä) | o |
| Low | | a | |

**Main allophones** (same source [V, secondary]):
- /b/ is [β̞] between sonorants when not geminated.
- /sʼ/ is a fricative ejective but is mostly heard as the affricate [tsʼ].
- The rhotic is a trill when geminated and a tap otherwise.
- /ɨ/ and /ə/ are generally fronted to [ɪ] and [ɛ] after palatal consonants, and retracted and
  rounded to [ʊ] and [ɔ] after labialised velar consonants. The article's example table (ይህ [jɪh]
  "this", ውስጥ [wʊstʼ] "in") is marked unreferenced there, so it is quoted as [V, secondary,
  unreferenced].

**Not in the source table:**
- A labialised h (hʷ, the ኈ row) is in the map's `labialised-consonants-am`; the row exists in Unicode as ETHIOPIC SYLLABLE XWA, U+1288 [V Unicode Ethiopic chart, unicode.org/Public/18.0.0/charts/PDF/U1200.pdf, read 2026-12-09], and PHOIBLE's SPA inventory lists hʷ [V PHOIBLE SPA 131, phoible.org/inventories/view/131, read 2026-12-09]; the Wikipedia table has no hʷ, so whether it is a separate phoneme in Addis speech is to verify [I].
- **Length:** gemination is contrastive and the script does not write it (አለ alä "he said" /
  allä "there is") [V, secondary: Wikipedia "Gemination", a section marked unreferenced there; V:
  gemination dataset cards, via the map]; that almost every consonant can be geminated is [I].
- **Tone:** none [V WALS 13A no tones, wals.info/valuesets/13A-amh, read 2026-12-09] (WALS cites Hayward and Hayward 1999).

**Hard contrasts by native language** [I, keyed to the map's contrast notes]:
- **en:** ejectives (said as plain), gemination, ä/ɨ merged into schwa, the feminine palatal
  endings; heritage learners usually have the sounds by ear but not the letters.
- **es, pt-BR, fr:** ejectives and the central vowels are new; gemination has only a partial
  bridge (es r/rr); pt-BR palatalised t/d help `palatalisation-alternations`.
- **zh-Hans:** aspiration is the native contrast, so ejectives may be heard as aspirated or plain;
  clusters with the epenthetic vowel are hard; no length contrast.
- **hi:** geminates transfer well; ejectives are new; the abugida idea transfers, but the
  sixth-order rule differs from Devanagari's inherent-vowel deletion.

## Sound and spelling

Fidel is an abugida: each character is a consonant plus a vowel, a row holds one consonant in
seven orders (ä, u, i, a, e, ɨ or no vowel, o), plus "wa" forms; 34 basic characters with seven
forms each and 49 "wa" letters [V, secondary: Wikipedia]. What a learner needs (script track in
the map, § Script track; counts [V computed, via map: FineWeb-2 test split, 8 Dec 2026]):
- **Regular row × order** for most characters; the order marks are learnt by frequency (sixth and
  first, then fourth, third, seventh, second, fifth) (`script-vowel-orders`).
- **The sixth order** (37.8% of letters) writes a bare consonant or the consonant + ɨ, and the
  script does not say which; ɨ is also the epenthetic vowel that breaks clusters
  (`script-sixth-order`, `seven-vowels-am`).
- **Gemination is not written** [V, secondary]; it is learnt by word and shown by the reading aid
  (`script-gemination-unwritten`).
- **Homophone rows:** ሀ ሐ ኀ ኸ are all /h/, ሰ ሠ /s/, አ ዐ /ʔ/, ጸ ፀ /sʼ/ [V, secondary; ጸ/ፀ as one tsʼ written in two series: Wikipedia Amharic, en.wikipedia.org/wiki/Amharic, read 2026-12-09].
  Real text is split between spellings (ሥራ 1,700 against ስራ 1,169; ዓመት 1,877 against አመት 626
  [V computed, via map]); Okiri accepts both silently and never accepts a different row or order
  (map grading note 2).
- **Irregular order shapes** (second-order ሩ, ፉ and others) are learnt one by one from a school
  chart [I] (verify) (`script-irregular-forms`).
- **Labialised forms** (ቋ ኳ ጓ and the -ዋ forms) write one syllable kʷa, not two
  (`script-labialised-forms`).
- **Punctuation:** ። full stop, ፣ comma, ፤ semicolon, the older word divider ፡, the Latin ? for
  questions (Ethiopic ፧ almost never) [V computed, via map].
- **Numerals:** Western digits day to day; Ethiopic numerals (no zero, multiplicative-additive
  with ፻ and ፼) in dates and church texts, recognition only (`script-ethiopic-numerals`).
- **Folding for counting only:** the frequency build folds homophone rows (`frequency/am.md`,
  Build); the fold is never used to grade reading aloud, and ኧ in interjections is a glottal ä
  (review A14).

## Prosody

- **Word stress:** "There is no consensus on stress in Amharic, but initial and heavy or closed
  syllables tend to attract stress" [V, secondary: Wikipedia, "Stress", read 9 Dec 2026]. Okiri
  teaches weak stress and the rhythm geminates give (`word-stress-and-rhythm-am`), not stress
  rules [I].
- **Tone:** no lexical tone [V WALS 13A no tones, wals.info/valuesets/13A-amh, read 2026-12-09].
- **Statements and questions:** yes/no questions may keep statement order and differ only by
  final melody, with or without the particle ወይ or the tag አይደል (`question-intonation`,
  `yes-no-questions-and-tags-am`) [I]. The contour is unverified and needs a published phonetic
  source or measured audio (notes, open question 5).
- **Focus and lists:** by clefts, the clitics -ም, -ስ, -ማ and sentence stress
  (`focus-and-sentence-stress-am`) [I]; emotion and irony (`expressive-intonation`) [I].

## Connected speech

Central vowels drop, suffixes merge and frequent verbs reduce at normal speed
(`connected-speech-am`, `fast-speech-am`); ejectives and geminates must survive at speed
(`ejectives-in-connected-speech`) [I]. The reduced forms are taken from clips when content is
written, never invented; none is listed here.

## Varieties

- **Taught:** Standard Amharic as spoken in Addis Ababa, the urban Shewa speech of the capital's
  media [V-doc: map, "Dialect, orthography and the variety decision"].
- **Dialect areas:** Wikipedia lists Gondar, Gojjam, Wollo, Shewa and Addis Ababa and says they are
  mutually intelligible; it names no standard variety [V, secondary, via map].
- **Recognised, not taught for production:** Gojjam, Gondar, Wollo and rural northern Shewa (e.g.
  Menz) speech and Amharic spoken as a second language (`regional-accents`,
  `regional-varieties-recognition-am`, C2); Addis street slang (`addis-street-slang`, C1); Ge'ez
  liturgical recitation (`geez-and-archaic-forms-recognition`, C2).
- **Reference audio** is Addis Ababa Amharic; heritage learners' family accents are accepted [I].
- What a learner hears that differs by region is not described in any source read today [I].

## Concept notes

One entry per pronunciation concept of the map (34), in map order. **Target** is the
interim block's contrast; **Scoring** is the interim block's scoring line (owner decision D8: what
transcript matching can and cannot catch today).

### `script-fidel-basics`
*A1 · pronunciation*
- **Target:** the abugida idea: each character is consonant + vowel; rows by consonant, seven orders by vowel; left to right, spaces, no capitals [V-doc: map]. Map: Each fidel character is a consonant plus a vowel; a row holds one consonant in seven vowel orders; written left to right with spaces, no capital letters [V-doc: map row].
- **Common errors:** en, es, fr, pt-BR, zh-Hans: learning each character as a whole picture without seeing the row × order grid, so new orders cannot be predicted; hi: the abugida idea transfers, but learners expect Devanagari's inherent vowel and its deletion rule, which fidel does not have [V-doc: map contrast notes (hi); I].
- **Minimal pairs:** first against sixth order of one row, as labels: ለ/ል, በ/ብ [I].
- **Scoring:** recognition only (tap the sound); no speech scoring.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Unicode Ethiopic block [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ለ ሉ ሊ ላ ሌ ል ሎ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-core-rows-set1`
*A1 · pronunciation*
- **Target:** the ten most frequent rows (ነ መ የ ተ ለ በ ረ ወ ሰ አ), 69.5% of letters in web text [V-doc: map, M], first and sixth orders first. Map: Rows ነ መ የ ተ ለ በ ረ ወ ሰ አ, 69.5% of letters in web text, first in their first and sixth orders, each with a real word [V-doc: map row].
- **Common errors:** all: confusing the first order (ä) and the sixth order (ɨ or no vowel) of the same row; en, es, fr, pt-BR: reading letters by Latin look-alikes [I].
- **Minimal pairs:** first/sixth-order letter pairs: ነ/ን, መ/ም, ተ/ት [I].
- **Scoring:** read-aloud transcript match on real words; recognition items.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count, FineWeb-2 sample [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ነ መ የ ተ ለ በ ረ ወ ሰ አ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-vowel-orders`
*A1 · pronunciation*
- **Target:** the order marks taught by frequency: sixth and first, then fourth, third, seventh, second, fifth [V-doc: map, M]. Map: The vowel marks that turn a first-order letter into the other six orders (u, i, a, e, sixth, o), taught by frequency: sixth and first, then fourth, third, seventh, second, fifth [V-doc: map row].
- **Common errors:** all: confusing the second (u) and fourth (a) marks and the fifth (e) and seventh (o); en: reading the first-order ä as English 'a' [I].
- **Minimal pairs:** order pairs on one row: ቡ/ባ, ቢ/ቤ, ቤ/ቦ [I].
- **Scoring:** recognition (tap the syllable heard); read-aloud on words.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; order frequency [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: በ ቡ ቢ ባ ቤ ብ ቦ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-sixth-order`
*A1 · pronunciation*
- **Target:** the sixth order writes a bare consonant or consonant + ɨ, and the script does not say which; 37.8% of letters [V-doc: map, M]. Map: The most frequent order (37.8% of letters) writes a bare consonant or the consonant plus a short central vowel, and the script does not say which; reading rules plus the romanisation aid [V-doc: map row].
- **Common errors:** all: adding a vowel to every sixth-order letter (two syllables where speakers say one); hi: applying Devanagari's schwa-deletion habits, which differ [V-doc: map contrast notes (hi); I].
- **Minimal pairs:** sixth-order letters read with and without ɨ, by word from the reviewed lexicon; ብር bərr 'birr' [V, secondary: an unreferenced example in Wikipedia's Amharic phonology section, read 9 Dec 2026].
- **Scoring:** read-aloud on words with and without the vowel; the romanisation aid shows ɨ only where it is said.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Order frequency [V computed: FineWeb-2 sample or Unicode, via map]; Leslau 1995 [I]; map example forms: ን ት ብ ል ም [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-core-rows-set2`
*A1 · pronunciation*
- **Target:** rows ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ, bringing coverage to about 94% [V-doc: map, M]. Map: Rows ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ, which bring coverage of web text to about 94% of letters [V-doc: map row].
- **Common errors:** all: mixing the plain and ejective rows taught in the same set (ከ/ቀ, ተ/ጠ) and the plain and palatal rows (ተ/ቸ) [I].
- **Minimal pairs:** ከ/ቀ, ተ/ጠ, ገ/ከ (letter labels) [I].
- **Scoring:** as set 1.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-derived-rows`
*A1 · pronunciation*
- **Target:** rows formed from another by an added stroke (ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, በ/ቨ, ከ/ኸ, ጠ/ጨ) [V-doc: map, I, verify against a primer]. Map: Rows whose letter is another row's letter with an added stroke, learnt as pairs: ሰ and ሸ, ተ and ቸ, ነ and ኘ, ዘ and ዠ, ደ and ጀ, በ and ቨ, ከ and ኸ, ጠ and ጨ (pairs to check against a primer) [V-doc: map row].
- **Common errors:** all: overlooking the added stroke and reading ሸ as ሰ, ቸ as ተ, ጀ as ደ, ጨ as ጠ; en, es, fr: no letter habits for ny (ኘ) and zh (ዠ) [I].
- **Minimal pairs:** ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, ጠ/ጨ [V-doc: map row] (verify against a primer).
- **Scoring:** recognition of pairs; dictation as recall.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Unicode letter names [V computed: FineWeb-2 sample or Unicode, via map]; shapes [I]; map example forms: ሰ/ሸ, ተ/ቸ, ነ/ኘ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-remaining-rows`
*A1 · pronunciation*
- **Target:** the rows under 1% each (ኘ ጀ ሸ ጨ ቨ ፐ ጰ ዠ and the homophone rows), each with one frequent word or loan [V-doc: map]. Map: The rows under 1% of letters each (ኘ ጀ ሸ ጨ ቨ ፐ ጰ ዠ and the homophone rows), each with one frequent word or a loan [V-doc: map row].
- **Common errors:** all: guessing a rare row from its base row; reading plain ፐ and ejective ጰ alike [I].
- **Minimal pairs:** ፐ/ጰ (plain against ejective) [I].
- **Scoring:** recognition.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ጨ ፐ ጰ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-irregular-forms`
*A1 · pronunciation*
- **Target:** orders whose shape breaks the regular mark: the second-order ሩ and ፉ (as in the map), plus irregular fourth- and sixth-order shapes to be listed from a school fidel chart [V-doc: map, I, verify]. Map: Orders whose shape does not follow the regular mark for that row, learnt one by one from the most frequent; the list comes from a school fidel chart and needs a reviewer [V-doc: map row].
- **Common errors:** all: regularising irregular order shapes (expecting the row's usual second-order mark on ሩ, ፉ) [I] (verify the list against a school chart).
- **Minimal pairs:** shape pairs such as ሩ/ሮ and ፉ/ፎ [I] (verify).
- **Scoring:** recognition; dictation as recall.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Fidel chart [I]; map example forms: ሩ, ፉ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-homophone-letters`
*A1 · pronunciation*
- **Target:** ሀ ሐ ኀ ኸ (h), ሰ ሠ (s), አ ዐ (glottal stop), ጸ ፀ (s'): same sound, both spellings in real text (ሥራ/ስራ, ዓመት/አመት) [V-doc: map, M]. Map: ሀ ሐ ኀ ኸ are all h, ሰ ሠ are s, አ ዐ are the glottal stop, ጸ ፀ are the same ejective; words are spelt both ways in real text and both are accepted [V-doc: map row].
- **Common errors:** all: believing one of two attested spellings (ሥራ/ስራ, ዓመት/አመት) is wrong; trying to pronounce ሐ, ኀ, ኸ or ዐ differently from ሀ and አ, though Amharic does not distinguish them [V, secondary: WP; V-doc: map counts].
- **Minimal pairs:** no sound contrast by definition; spelling pairs ሥራ/ስራ, ዓመት/አመት, ሕዝብ/ህዝብ [V-doc: map, FineWeb-2 counts].
- **Scoring:** never penalised in reading or writing; folded silently by `am-fidel-v1`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; variant counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ሥራ/ስራ, ዓመት/አመት, ሕዝብ/ህዝብ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-labialised-forms`
*A1 · pronunciation*
- **Target:** the eighth "wa" form and the labialised k, g, q, h rows; ቋ ኳ ጓ ቷ are frequent [V-doc: map, M]. Map: The eighth form of many rows (consonant plus wa) and the labialised k, g, q and h rows; the -ዋ forms of ቋ ኳ ጓ ኋ ቷ are the frequent ones [V-doc: map row].
- **Common errors:** all: reading ቋ as two syllables (ቁ + አ) or as plain ቃ [I].
- **Minimal pairs:** ቋ/ቃ, ኳ/ካ, ጓ/ጋ (letter labels) [I].
- **Scoring:** recognition; the sound itself is `labialised-consonants-am` (A2).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP (49 wa letters) [V, secondary]; letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ቋ ኳ ጓ ቷ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-ejective-letters`
*A1 · pronunciation*
- **Target:** ቀ ጠ ጨ ጰ ጸ/ፀ against ከ ተ ቸ ፐ ሰ [V-doc: map]. Map: The rows ቀ ጠ ጨ ጰ ጸ/ፀ against their plain partners ከ ተ ቸ ፐ ሰ, linked to the ejective sounds of `ejective-consonants` [V-doc: map row].
- **Common errors:** en, es, fr, pt-BR: reading ጠ as ተ and ቀ as ከ (no ejectives in these languages); zh-Hans: mapping the pair onto aspirated against unaspirated [V-doc: map contrast notes].
- **Minimal pairs:** ቀ/ከ, ጠ/ተ, ጨ/ቸ, ጰ/ፐ, ጸ/ሰ [V-doc: map row].
- **Scoring:** recognition of the letter for a heard sound; production is `ejective-consonants`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP (ejectives) [V, secondary]; map example forms: ቀ/ከ, ጠ/ተ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-gemination-unwritten`
*A1 · pronunciation*
- **Target:** length is not written (ገና gäna/gänna; አለ alä/allä) [V-doc: map, V card]. Map: Consonant length changes meaning but the script does not show it; the learner reads it from the word, helped by the romanisation aid and audio [V-doc: map row].
- **Common errors:** all: reading every consonant single because the script shows no length; en and zh-Hans most (no length contrast within words); hi: positive transfer from its own geminates [V-doc: map contrast notes].
- **Minimal pairs:** ገና gäna 'still' / gänna 'Christmas'; አለ alä 'he said' / allä 'there is' [V: gemination dataset card and WP, via map].
- **Scoring:** recognition with audio; the gemination hint stays available on tap.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; gemination dataset [V]; map example forms: ገና gäna 'still' / gänna 'Christmas' [V: gemination dataset card]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-confusable-letters`
*A1 · pronunciation*
- **Target:** look-alike sets (a row and its derived row, similar order marks) and sound-alike sets (ejective/plain) [V-doc: map]. Map: Look-alike pairs (a row and its derived row, similar order marks) and sound-alike sets (ejective against plain, the homophone rows) practised in minimal pairs [V-doc: map row].
- **Common errors:** all: look-alike rows (ተ/ቸ, ሰ/ሸ, ነ/ኘ, ጠ/ጨ) and sound-alike sets (ejective against plain) confused under time pressure [V-doc: map; I].
- **Minimal pairs:** ተ/ቸ/ጠ/ጨ; ሰ/ሸ; ነ/ኘ [V-doc: map row].
- **Scoring:** recognition, timed.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Confusability sets (judgement); map example forms: ተ/ቸ/ጠ/ጨ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-punctuation`
*A1 · pronunciation*
- **Target:** ። ፣ ፤, the old word divider ፡, Latin ? for questions, :: typed for ። in chat [V-doc: map, M]. WAXAL transcripts use ። 88,686 times and ? 8,247 times, ፧ twice [V computed]. Map: The full stop ።, comma ፣, semicolon ፤, the older word divider ፡, the Latin question mark used for questions, and two colons typed for a full stop in chat [V-doc: map row].
- **Common errors:** en, es, fr, pt-BR, zh-Hans: reading the word divider ፡ as a colon or a full stop; missing that ። ends a sentence [I].
- **Minimal pairs:** not a sound contrast; mark pairs ።/፡ and ?/፧ (labels) [V-doc: map counts].
- **Scoring:** all full-stop variants accepted.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Punctuation counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ። ፣ ፤ ፡ ? [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-handwriting-strokes`
*A1 · pronunciation*
- **Target:** stroke direction for base letters and regular marks; order checked loosely [V-doc: map]. Map: Stroke direction for the base letters and the regular vowel marks, practised by finger tracing; order is checked loosely because it is not standardised [V-doc: map row].
- **Common errors:** all: drawing the vowel mark detached from the base letter, or before it [I].
- **Minimal pairs:** not applicable (a writing skill); the look-alike shapes of `script-confusable-letters` are traced side by side [I].
- **Scoring:** tracing tolerance on Okiri's authored medians (no licensed dataset exists [V-doc: brief §E.6]).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: School fidel charts [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-keyboard-input`
*A1 · pronunciation*
- **Target:** phonetic input: consonant key then vowel key; romanised typing accepted in chat [V-doc: map, brief §E.4]. Map: Typing fidel with a phonetic keyboard (consonant key then vowel key) on the iOS Amharic keyboard or a third-party one; romanised typing accepted in chat tasks [V-doc: map row].
- **Common errors:** all: confusing the key sequence for the sixth order (consonant alone) with the first order; heritage learners fall back on romanised typing [I].
- **Minimal pairs:** not applicable (an input skill); key-sequence pairs for first against sixth order [I].
- **Scoring:** typed answers compared after normalisation.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Apple iOS feature list [V]; Keyman [V]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-reading-fluency`
*A1 · pronunciation*
- **Target:** decoding words, signs, menus and captions at speed without romanisation; the gate [V-doc: map]. Map: Decoding words, signs, menus and captions at speed without the romanisation layer; the checkpoint where reading aids switch off by default; proved by two passes of the gate card on different days, each 10 known words with aids off, 9 of 10 right, within the Ethiopic time budget (non-latin-foundation.md §2.4) [V-doc: map row].
- **Common errors:** all: relying on the romanisation aid; slow decoding of sixth-order clusters and labialised forms when the aid is off [I].
- **Minimal pairs:** not applicable as such; the gate draws on the pairs of the concepts it gates [V-doc: map row].
- **Scoring:** the `gate` card of `non-latin-foundation.md` §2.4 [V-doc]: 10 **known** words read with the aids off, 9 of 10 right, within a time budget per script; two passes on different days. Only the Ethiopic time budget is a judgement here: proposed 3 seconds per word, tuned on learners *(judgement)*.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Okiri script gate (judgement); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `alphabet-and-spelling-aloud`
*A1 · pronunciation*
- **Target:** the traditional order (ሀ ሁ ሂ …), chanting a row, spelling a name, naming the homophone letters by their customary names, writing foreign names in fidel [V-doc: map]. Map: The traditional fidel order and chanting a row, spelling a name letter by letter, telling the homophone letters apart by their customary names, and writing foreign names in fidel [V-doc: map row].
- **Common errors:** all: naming letters by Latin names; not knowing the customary names that tell homophone letters apart, so a name cannot be spelt aloud unambiguously [I].
- **Minimal pairs:** the homophone letters ሀ/ሐ/ኀ and ሰ/ሠ by their customary names [I] (names to verify).
- **Scoring:** transcript match on spelled names.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Fidel chart [I]; map example forms: ሀ ሁ ሂ ሃ ሄ ህ ሆ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `seven-vowels-am`
*A1 · pronunciation*
- **Target:** i, ɨ, u, e, ä, o, a; ä and ɨ are the hard ones (central vowels) [V-doc: map]. Map: The seven vowel sounds of the orders, including the central vowels of the first and sixth orders that English speakers merge [V-doc: map row].
- **Common errors:** en: ä and ɨ merged into schwa [V-doc: map contrast notes]; es, pt-BR, fr: ä heard as a or e and ɨ dropped or heard as i [I]; zh-Hans: not yet described [I].
- **Minimal pairs:** first against fourth order (ለ/ላ), sixth against third (ል/ሊ), as letter labels [V-doc: interim notes]; word pairs from a cited dictionary (Kane 1990) to be added [I].
- **Scoring:** transcript-only today (weak); vowel scoring needs Okiri's phoneme model.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; map example forms: ä, ɨ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ejective-consonants`
*A1 · pronunciation*
- **Target:** t', ch', k', p', s' against t, ch, k, p, s [V-doc: map]. Map: The ejectives t', ch', k', p', s' made with a closed throat, against plain t, ch, k, p, s; they change meaning and are scored at the pronunciation card [V-doc: map row].
- **Common errors:** en, es, pt-BR, fr: ejective said as plain (ጠ as ተ); zh-Hans: substitutes its aspiration contrast; hi: ejectives are new [V-doc: map contrast notes].
- **Minimal pairs:** row-label families ተ/ጠ, ከ/ቀ, ቸ/ጨ [V-doc: interim notes]; word pairs from Kane 1990 to be added before content [I].
- **Scoring:** transcript catches only pairs that yield another word (ጠ/ተ pairs); full scoring later.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Leslau 1995 [I]; map example forms: ጠ/ተ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `gemination-contrast`
*A1 · pronunciation*
- **Target:** single against double consonant changes the word (አለ alä/allä) [V-doc: map]. Map: Holding a consonant longer changes the word (said against there is); taught with frequent pairs and scored where it yields another word [V-doc: map row].
- **Common errors:** en, zh-Hans: no contrastive length within words; es: r/rr is the only length-like contrast; hi: positive transfer [V-doc: map contrast notes].
- **Minimal pairs:** አለ alä 'he said' / allä 'there is'; ገና gäna/gänna [V: WP and the gemination dataset card, via map]; further pairs from the CC BY gemination lexicons [V-doc: map Sources].
- **Scoring:** no recogniser outputs gemination (see "Speech technology notes"), so a spoken repeat cannot be scored today.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; gemination dataset [V]; map example forms: አለ alä 'he said' / allä 'there is' [V: WP and gemination card]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `question-intonation`
*A1 · pronunciation*
- **Target:** statement against yes/no question by final melody [V-doc: map, contour (verify)]. Map: A yes/no question can keep statement order and change only the melody at the end; the exact contour needs checking with a reviewer [V-doc: map row].
- **Common errors:** en, es, pt-BR, fr: imposing their own question contour; adding ወይ to every question [I] (contour unverified).
- **Minimal pairs:** statement against question on the same words, by final melody (no sentence authored here) [I].
- **Scoring:** not scored by transcript; recognition items only until prosody scoring exists.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-ethiopic-numerals`
*A2 · pronunciation*
- **Target:** Ethiopic number signs (፩ ፪ ፲ ፻ ፼), multiplicative-additive: ፻ (100) and ፼ (10,000) are multiplied by the sign before them, so a year reads as 20 × 100 + 19; no zero [V-doc: map; system I]. Map: The Ethiopic number signs for 1 to 9, the tens, 100 and 10,000, with no zero; read in dates, church texts and chapter numbers; Western digits are used day to day; recognition only [V-doc: map row].
- **Common errors:** all: expecting a zero and place value; reading ፻ and ፼ as plain additions though they multiply the sign before them [V-doc: map, review A8; I].
- **Minimal pairs:** sign pairs ፲/፻ and ፻/፼ [V-doc: map row].
- **Scoring:** recognition only.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Unicode [V computed: FineWeb-2 sample or Unicode, via map]; numeral counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ፩ ፪ ፲ ፻ ፼ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-rare-letters`
*A2 · pronunciation*
- **Target:** rows below 0.1% and letters for other Ethiopian languages [V-doc: map]. Map: Rows and forms below 0.1% of letters and the extended letters used for other Ethiopian languages, recognised when met; recognition only [V-doc: map row].
- **Common errors:** all: treating the extended letters used for other Ethiopian languages as typos [I].
- **Minimal pairs:** ቐ/ቀ, ዸ/ደ (extended against base letter) [V-doc: map row; I].
- **Scoring:** recognition only.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ቐ ዸ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `palatalisation-alternations`
*A2 · pronunciation*
- **Target:** dental to palatal in feminine and other forms (ሂድ/ሂጂ) [V-doc: map]. Map: Dental and alveolar consonants turning palatal in feminine and other forms (sit down to a man and to a woman), heard and spelt [V-doc: map row].
- **Common errors:** en, es, fr: missing the feminine palatal (ሂድ → ሂጂ); pt-BR: a positive bridge from its own t/d before i [V-doc: map contrast notes].
- **Minimal pairs:** ሂድ/ሂጂ (to a man / to a woman) [V-doc: map row, attested].
- **Scoring:** the transcript catches the wrong form as a grammar error.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ሂድ/ሂጂ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `word-stress-and-rhythm-am`
*A2 · pronunciation*
- **Target:** weak stress, gemination-driven rhythm, phrase-final melody [V-doc: map, verify]. Map: Weak word stress, the rhythm that gemination gives, and the phrase-final melody [V-doc: map row].
- **Common errors:** en: strong English stress with vowel reduction; es, fr: an even syllable rhythm that hides geminates [I].
- **Minimal pairs:** single/geminate pairs of `gemination-contrast` heard in rhythm [V-doc].
- **Scoring:** not scored today.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `connected-speech-am`
*A2 · pronunciation*
- **Target:** dropped central vowels, merged suffixes, reduced frequent words [V-doc: map]. Map: Dropped central vowels, merged suffixes and the reduced forms of frequent words in normal-speed speech [V-doc: map row].
- **Common errors:** all: not recognising the reduced forms of frequent verbs; saying full central vowels where speakers drop them [I].
- **Minimal pairs:** careful against reduced forms of the same frequent words (labels, from clips) [I].
- **Scoring:** listening recognition.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `labialised-consonants-am`
*A2 · pronunciation*
- **Target:** kʷ, gʷ, k'ʷ, hʷ and consonant + wa against consonant + o/u (ቋንቋ, ጓደኛ, ኳስ, ኋላ) [V computed: FW2 276, 93, 729, 174]. Map: Saying and hearing the rounded consonants kʷ, gʷ, k'ʷ and hʷ and the consonant-plus-wa forms in frequent words (language, friend, ball, after), against the plain consonant followed by o or u [V-doc: map row].
- **Common errors:** all: saying kʷa as two syllables (ku-a) or as plain ka [I].
- **Minimal pairs:** ቋ in ቋንቋ against ቃ; ኳ in ኳስ against ካ [V-doc: map row, words attested in FineWeb-2].
- **Scoring:** transcript only where a different word results; otherwise later.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; [I]; map example forms: ቋንቋ, ጓደኛ, ኳስ, ኋላ [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `focus-and-sentence-stress-am`
*B1 · pronunciation*
- **Target:** emphasis, list intonation, unfinished sentences [V-doc: map, verify]. Map: How emphasis, lists and unfinished sentences are said [V-doc: map row].
- **Common errors:** en, es, fr, pt-BR: transferring contrastive word stress where Amharic uses clefts and the clitics -ም, -ስ [I].
- **Minimal pairs:** the same words with and without a focus clitic (-ም, -ስ) or a cleft (labels) [I].
- **Scoring:** not scored today.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ejectives-in-connected-speech`
*B1 · pronunciation*
- **Target:** keeping ejectives and geminates distinct at speed [V-doc: map]. Map: Keeping ejectives and geminates distinct in normal-speed speech, and hearing them in songs and talk shows [V-doc: map row].
- **Common errors:** all: ejectives turn plain and geminates shorten at normal speed [I].
- **Minimal pairs:** the pairs of `ejective-consonants` and `gemination-contrast` at normal speed in clips [V-doc].
- **Scoring:** recognition and dictation; spoken output is practice until phoneme scoring exists.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `fast-speech-am`
*B2 · pronunciation*
- **Target:** full-speed elisions and contractions, young Addis speech [V-doc: map]. Map: Following talk shows and dramas at full speed: elisions, contractions and the speech of young Addis speakers [V-doc: map row].
- **Common errors:** all: losing word boundaries where suffixes merge; young Addis speech features unknown from lessons [I].
- **Minimal pairs:** careful against fast renderings of frequent words (labels, from clips) [I].
- **Scoring:** listening only.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `expressive-intonation`
*C1 · pronunciation*
- **Target:** melody for irony, surprise, anger, warmth. Map: Melody for irony, surprise, anger and warmth [V-doc: map row].
- **Common errors:** all: reading irony and warmth by the learner's own melody cues; flat delivery [I].
- **Minimal pairs:** none lexical; melody contrasts on the same clip line (labels) [I].
- **Scoring:** recognition only today.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `prosody-for-precision`
*C2 · pronunciation*
- **Target:** stress, melody and timing for fine distinctions. Map: Using stress, melody and timing to make fine distinctions [V-doc: map row].
- **Common errors:** all: English-style emphatic stress instead of word order, clefts and clitics [I].
- **Minimal pairs:** none lexical; focus contrasts as in `focus-and-sentence-stress-am` [I].
- **Scoring:** not scored today.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `regional-accents`
*C2 · pronunciation*
- **Target:** Gojjam, Gondar, Wollo, rural northern Shewa (e.g. Menz; not the urban Shewa model), and L2 Amharic [V-doc: map]. Map: Recognising Gojjam, Gondar, Wollo and rural northern Shewa (e.g. Menz) speech and Amharic spoken as a second language; recognition only [V-doc: map row].
- **Common errors:** all: treating regional forms as errors; assuming one pronunciation for all Amharic [I].
- **Minimal pairs:** regional against Addis forms, only from cited or attested sources [I].
- **Scoring:** recognition only.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); WP dialect list [V, secondary]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

## Speech technology notes

[V-doc: `docs/languages/am.md` §4 and §7.1, unless tagged otherwise]
- **Speech recognition:** Omnilingual 1B measured at 22.9% WER on 40 FLEURS read utterances
  after re-joining split clitics and folding homophones; vendors (Google Chirp, Azure, AWS,
  Deepgram, ElevenLabs) list `am-ET`/`am` but were not measured. No recogniser is known to output
  gemination, so a transcript cannot score length, or ejectives where the word survives.
- **Pronunciation assessment:** none from vendors (Azure's pronunciation-assessment locales have
  no `am-ET` [V, via map, 8 Dec 2026]); Okiri's own phoneme model is needed for ejectives,
  gemination and the central vowels.
- **Speech synthesis:** Azure (Mekdes, Ameha) and Gemini TTS; ElevenLabs lists Amharic
  (`ios/tools/languages/acceptance.py`, R4 table, read 9 Dec 2026 [V-doc]). Quality not measured.
  Reading-aid and TTS input must carry gemination from the lexicons because fidel does not.
- **Numbers:** Ethiopic numerals and the Ethiopian clock (7 a.m. is 1 o'clock) are a known risk
  for TTS reading times and dates; not measured. Content writes Western digits and states which
  clock is meant [I].
- **Abbreviations:** ዓ.ም (the Ethiopian-era year marker) and similar slash and dot abbreviations;
  TTS handling not measured. Content spells them out in audio scripts [I].
- **Loanwords and English mixing:** English words in fidel (ቪዲዮ, ኢንተርኔት) and Latin-script
  spans; TTS handling not measured [I].
- **Homophone spellings:** both spellings are accepted in grading; whether TTS reads them alike is
  not measured (expected, since Amharic does not distinguish them) [I].
- **What the pronunciation card shows:** fidel; learner romanisation with doubled geminates and
  apostrophe ejectives; a gemination flag when the word is not in the reviewed lexicon ("length
  not checked"); the accepted homophone spellings; audio at slow and normal speed; for minimal
  pairs, the pair label (ተ/ጠ, single/double).

## Sources

- Wikipedia, *Amharic*, sections "Phonology", "Allophones", "Stress" and "Writing system",
  https://en.wikipedia.org/wiki/Amharic (raw wikitext read 9 December 2026) [V, secondary]; its
  tables cite Hayward, K. and Hayward, R. J. (1999), "Amharic", *Handbook of the International
  Phonetic Association*, Cambridge University Press, pp. 44–51 (not opened; the citation itself, with these pages, is in the Wikipedia reference list [V Wikipedia Amharic, en.wikipedia.org/wiki/Amharic, read 2026-12-09]).
- Evidence pass, read 2026-12-09 [V]: WALS feature 13A, Amharic, https://wals.info/valuesets/13A-amh
  ("No tones"; cites Hayward and Hayward 1999); WALS 81A, https://wals.info/valuesets/81A-amh (SOV);
  PHOIBLE Amharic inventories SPA 131, https://phoible.org/inventories/view/131 (136 segments, includes hʷ), and
  UZ 2156, https://phoible.org/inventories/view/2156 (Hayward and Hayward 1992); Unicode Ethiopic chart,
  https://www.unicode.org/Public/18.0.0/charts/PDF/U1200.pdf (U+1200–U+137F; XWA U+1288; punctuation U+1361–1368).
- Gemination dataset cards (wendirad/amharic-gemination, Chapimenge/amharic-gemination-lexicon,
  CC BY 4.0), read 8 Dec 2026 [V-doc: map Sources].
- Okiri documents [V-doc]: `docs/curriculum/am.md` (map: inventory notes, contrast notes, script
  track, grading notes), the interim `docs/curriculum/notes/am.md` §3 (reviewed in
  `docs/curriculum/reviews/am.md`), `docs/languages/am.md` §4 and §7.1,
  `docs/non-latin-foundation.md` §2.4.
- From knowledge, not checked [I]: Leslau 1995, *Reference Grammar of Amharic*; Leslau 2000,
  *Introductory Grammar of Amharic*; Kane 1990, *Amharic-English Dictionary*.
