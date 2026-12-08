# Lingala word frequency: what the core track starts with

**Status:** built December 2026 from real transcripts. Numbers are measured, not estimated, unless marked
*(judgement)*. Nothing here has been reviewed by a native speaker.

**What this is.** A frequency list of spoken Lingala (word forms, approximate stems, French loans and
two- and three-word chunks), the coverage curve it gives, and what it means for the core-words track.
It implements "Real usage defines the target; frequency first" in `redesign-pass3-notes.md`. The French
equivalent is `vocabulary-frequency-plan.md`.

**Where the files are.** Scripts and small outputs are in `ios/tools/frequency/ln/`:
`build_ln_frequency.py` (the build), `lntext.py` (tokeniser), `ln_resources.py` (hand lists),
`test_ln_frequency.py`, and `data/` (the outputs below). The list is server-side data. It is never shown
to learners and the app does not receive ranks (`redesign-pass3-notes.md`, "The word-rank list stays off
the app").

---

## Summary

- **Corpus:** 542,771 running words of transcribed speech: WAXAL Lingala
  (499,081 words, 18,109 utterances) plus FLEURS Lingala
  (43,690 words, 1,920 sentences). Web text (FineWeb-2) is a separate comparison.
- **Coverage, in-genre:** the top 100 forms cover 66.4% of the running words, the top 500
  cover 84.2%, the top 1,000 cover 88.9%. As approximate stems:
  73.8%, 89.1% and 92.6%.
- **French loans** are 3.3% of the running words and appear in 44% of WAXAL
  utterances. They are small in running-word terms, so removing them barely moves the curve.
- **The big caveat:** WAXAL is people describing pictures, not conversation. On FLEURS (read, translated
  sentences) the same top 500 forms cover only 58%, and the WAXAL-heavy
  head of the list is full of colour and clothing words. Treat the numbers as an upper bound for
  conversation and the head of the list as a **draft that real conversation must correct**
  (see §7 and §6).
- **Radio update (§8):** 7.5 h of Lingala radio, transcribed with MMS (CC BY 4.0 source audio), is now a fourth
  source. A WAXAL-ranked top 500 covers 43% of radio against 86% of WAXAL; 121 of the 131 prompt-skew
  words leave the top 500 of the new balanced ranking. The radio is news, not conversation.

---

## 1. Method and licences

### 1.1 Sources

| Source | What was read | Words used | Licence | Notes |
|---|---|---|---|---|
| **WAXAL `lin_asr`** (`google/WaxalNLP`) | All labelled rows: train 14,400, validation 1,844, test 1,866, from the Hugging Face datasets-server. 18,109 used (one row held a file name instead of a transcript and was dropped; duplicate ids removed). The 70,843 unlabelled clips have no text. | 499,081 | **CC-BY-SA 4.0**. The card's per-provider table gives Digital Umuganda (AfriVoice) as the Lingala provider under CC-BY-SA-4.0 (read 7 Dec 2026). | Image-prompted spontaneous speech, 97 speakers in the rows read. Commercial use allowed with attribution and share-alike. |
| **FLEURS `ln_cd`** (`google/fleurs`) | The three `.tsv` transcript files (train, dev, test: 4,037 rows). Each sentence is read by several speakers, so sentences were de-duplicated by id: 1,920 sentences. | 43,690 | **CC-BY 4.0** (card). | Read speech of translated Wikipedia-style sentences. Not spontaneous. |
| **FineWeb-2 `lin_Latn`** (`HuggingFaceFW/fineweb-2`) | All 21,681 documents (train and test). | 4,363,960 after filtering | **ODC-By 1.0**, plus Common Crawl terms of use (card). | Comparison only. See §5. |
| **Lexique 4.15** | French word forms and their film-subtitle frequencies. | n/a | **CC BY-SA 4.0** (`vocabulary-frequency-plan.md`). | Used only to recognise French loans. |

Raw downloads were kept in a scratch folder, treated as untrusted data, and read only as JSON or text by
a script run with `python3 -I`.

**Licence consequence.** WAXAL is share-alike. A frequency list derived from it is safest treated as
share-alike data. The list is server-side only, so nothing is distributed; if the file is ever bundled
in the app, that file must carry CC BY-SA 4.0 and attribute WAXAL (Digital Umuganda/AfriVoice, Google),
FLEURS and Lexique. This is the same conclusion as `lingala-pilot.md` §3.2. It is not legal advice.

### 1.2 Tokenising and normalising

- **Case and tones.** Lowercased. Tone marks (acute, grave, circumflex, caron, macron) are stripped for
  counting. The open vowels ɛ and ɔ are folded to *e* and *o*, because transcribers use them
  inconsistently. This merges a few real pairs; the variant table lists every spelling that was folded.
- **Apostrophes and hyphens split a token.** *bana-basi* is two words. A one-letter fragment left by an
  apostrophe (French *l'*, *d'*, *j'*) is dropped: 374 cases. Hyphen splits: 810.
- **Digits** are counted separately (896 tokens) and kept out of the word counts. In the
  transcripts, French numbers, prices and times are usually written as digits, so this list cannot rank
  them (§7).
- **Variant table.** `data/variants_top3000.tsv` lists, for the top 3,000 forms, every surface spelling
  seen in speech and, separately, on the web. WAXAL is almost entirely unmarked for tone (a handful of tone marks in
  499,081 words), so the tone variants come from the web column.

### 1.3 Surface forms and approximate stems

Two counts are kept. A **form** is the normalised word as written. A **stem** is an approximate
citation form that groups inflected variants. The stemmer is deliberately conservative, because no
public Lingala lemmatiser exists and none was available to check against.

- **Verbs.** A word is analysed as *subject prefix (na-, o-, a-, e-, to-, bo-, ba-) + optional tense marker
  (ko-, zo-, zoko-, ka-) + root + ending (-a, -i, -e, -aki, -aka, -ake)* only if the resulting verb is
  known. A verb is known if it is in a 68-verb seed list or if its infinitive (*ko* + verb, written joined
  or apart) occurs 3 or more times. This yields 303 verbs (236 found in the corpus). Extended
  verbs (*-is-*, *-el-*, *-am-*) keep their extension, as `lingala-pilot.md` §3.2 recommends: *lakisa* is
  not folded into *laka*. The contraction *eza/aza/baza/tozali/nali* is mapped to *zala* ("to be").
- **Nouns.** Plural is grouped with singular only when both are attested (plural 3+, singular 5+) and the
  pair is a regular class pair (*mo-/ba-*, *mo-/mi-*, *li-/ma-*, *lo-/ma-*, *e-/bi-*, plus *mwana/bana*,
  *moto/bato*, *mwasi/basi*). The supplementary *ba-* plural (*banzete* to *nzete*) is grouped when the
  bare noun occurs 10+ times. 814 plural forms were grouped.
- **Spelling variants** seen in the top of the list are merged at the stem level (*pe* to *mpe*, o/u
  alternations such as *ndaku* to *ndako*, *mutuka* to *motuka*).
- **A small block list** keeps frequent words that look like verbs or class-prefixed nouns from being
  stemmed wrongly (*kati*, *suki*, *elongi*, *mibale* and others).
- **Result.** 22,481 forms become 18,914 stems. By running words, 19.6% were stemmed as
  verbs, 7.6% as nouns, and 72.8% were left as they are (mostly closed-class words,
  uninflected nouns, French loans and rare forms).
- **How good is it?** I read 150 random form-to-stem pairs from the top 500 stems and judged six wrong
  or doubtful (*kontina* to *ntina*, *esuki* to *suka*, *eboti* to *bota*, *biki* to *bika*, *bakota*,
  *ekole*), about 96% plausible. I am not a Lingala speaker, so that is a check of obvious errors,
  not a measure of accuracy. Expect roughly 5 to 10% of stem groups to be wrong in the tail, where the
  verb list is built from few examples. The surface-form counts do not depend on the stemmer at all.

### 1.4 Tagging French loans and code-switches

A form is tagged **fr-loan** if it is a form in Lexique 4.15 (accents stripped) with a frequency of at
least 0.3 per million, at least 3 letters long, and one of:
- its spelling is not Lingala-like (a word-final consonant or a consonant cluster that does not occur in
  Lingala: *couleur*, *camion*, *place*, *mais*); or
- it has Lingala-like open syllables (*photo*, *soda*, *robe*) **and** a Lexique frequency of at least 5
  per million. Open-syllable forms collide with real Lingala words (*pondu*, *sima*, *nini*, *tata*), so
  rare ones are left as Lingala.

Words that are verbs under the stemmer are never tagged, and a short list of known collisions is
excluded by hand (*mai* "water", *solo*, *mama*, *papa*, *moto*, *ete* and others, `ln_resources.py`).
Loans stay in the list, marked, as the owner decision says. Of the top 500 forms, 31 are tagged.
The tagging was reviewed by eye on the top 150 loans only; beyond that it is unreviewed.

### 1.5 CEFR hints

`cefr` and `cefr_concept` are filled only where a word is the headword of a closed class or the standard
example of a concept at a known level in `docs/curriculum/ln.md` (pronouns, the copula, *na*/*ya*, *te*,
demonstratives, numbers, colours, the common verbs, *soki* at B1 and so on). 118 of the top 500
forms are labelled (107 A1, 7 A2, 4 B1); the rest are blank on purpose. This is
judgement, not a measurement.

---

## 2. Corpus size

| | Utterances | Words | Distinct forms | Notes |
|---|---|---|---|---|
| WAXAL | 18,109 | 499,081 | 19,078 | about 27.6 words per utterance; 18,105 distinct texts |
| FLEURS | 1,920 | 43,690 | 5,282 | one copy of each sentence |
| **Spoken, pooled** | 20,029 | **542,771** | **22,481** | 18,914 approximate stems |
| FineWeb-2, after filtering | 11,791 documents | 4,363,960 | 121,869 | comparison only |

- **How many forms are well attested:** 13,271 of 22,481 forms (59%) occur once. 3,987 occur 5 or more
  times, 2,341 occur 10 or more times, and 2,839 stems occur 5 or more times.
- **The 499,081 words** differ slightly from the 495,205 in `lingala-pilot.md`, which counted by
  whitespace; this tokeniser also splits hyphens and apostrophes.

---

## 3. Coverage

Share of the running words in the pooled spoken corpus (542,771 words) that the top N units cover.

### 3.1 With and without French loans

| | 50 | 100 | 250 | 500 | 1000 | 2000 | 3000 |
|---|---|---|---|---|---|---|---|
| **Top N forms** (loans included) | 56.4% | 66.4% | 78.0% | 84.2% | 88.9% | 92.4% | 94.1% |
| **Top N approximate stems** (loans included) | 63.9% | 73.8% | 84.0% | 89.1% | 92.6% | 95.0% | 96.0% |
| Top N Lingala forms only, as % of all words | 56.4% | 66.4% | 77.9% | 83.7% | 87.8% | 90.7% | 92.0% |
| Top N Lingala forms only, as % of non-French words | 58.3% | 68.6% | 80.5% | 86.6% | 90.8% | 93.8% | 95.2% |
| Top N Lingala stems only, as % of all words | 63.9% | 73.8% | 83.8% | 88.3% | 91.2% | 92.9% | 93.6% |
| Top N Lingala stems only, as % of non-French words | 66.1% | 76.3% | 86.7% | 91.4% | 94.3% | 96.1% | 96.9% |

- **"With French loans"** is the first two rows: the list is ranked over everything, loans included.
- **"Without French loans"** drops the loans from the list. The "% of all words" rows show what a learner who
  knew only the Lingala top N would understand of real speech. The "% of non-French words" rows show
  coverage of the Lingala part alone.
- **The loans on their own:** the top 10, 50, 100, 250 and 500 French forms cover 0.5%, 1.2%, 1.6%,
  2.2% and 2.6% of all running words; all loans together are 3.3%. The most frequent, with counts:
  *photo* 706, *etage* 345, *carton* 342, *couleur* 319, *place* 318, *camion* 218, *sport* 200, *soda* 171, *robe* 170, *stade* 154, *mais* 145, *salon* 144, *classe* 133, *rouge* 132, *rose* 131, *machine* 130, *porte* 129, *mine* 126, *bus* 125, *bleu* 125, *modele* 124, *pantalon* 111, *jardin* 100, *taxi* 100, *chocolat* 98, *vert* 96, *chemise* 93, *terrain* 92, *sac* 91, *pancarte* 86.
- Loans matter more for *what is taught* than for coverage. They are 3.3% of words but sit in
  44% of utterances, and they are the nouns a learner needs for objects, places and
  colours.

### 3.2 How far the numbers can be trusted

| | 50 | 100 | 250 | 500 | 1000 | 2000 | 3000 |
|---|---|---|---|---|---|---|---|
| WAXAL, forms (list from pooled corpus) | 57.8% | 68.0% | 79.9% | 85.9% | 90.3% | 93.4% | 94.8% |
| Speakers not used to build the list (21 of 97 WAXAL speakers), forms | 54.6% | 64.8% | 77.5% | 84.1% | 88.6% | 91.7% | 93.0% |
| **FLEURS**, forms, list built from WAXAL only | 38.3% | 43.5% | 53.0% | 58.3% | 66.6% | 72.1% | 74.6% |
| FLEURS, forms, list from the pooled corpus | 39.9% | 47.1% | 57.1% | 64.9% | 73.3% | 81.4% | 85.2% |
| FLEURS, stems, list from the pooled corpus | 46.6% | 54.0% | 67.7% | 76.4% | 84.5% | 89.4% | 91.3% |
| WAXAL, forms, list built from FLEURS only | 42.7% | 49.0% | 54.9% | 58.7% | 67.0% | 70.8% | 71.9% |
| Web (filtered), forms, web list | 30.0% | 36.6% | 47.0% | 56.4% | 65.7% | 74.7% | 79.5% |
| Spoken corpus, forms, web list | 42.0% | 46.4% | 55.4% | 59.5% | 65.2% | 69.8% | 76.5% |
| Web (filtered), forms, spoken list | 20.3% | 25.6% | 31.8% | 37.8% | 43.5% | 49.0% | 53.5% |

- **New speakers in the same task:** the list holds up (top 500: 84.1% against 84.2%). The
  coverage is not an artefact of the same speakers repeating themselves.
- **A different kind of speech:** coverage drops hard. A list from WAXAL covers only 58% of
  FLEURS at 500 forms and 75% at 3,000. A FLEURS list covers 59% of WAXAL at 500.
  The two are different registers (picture description against formal written sentences read aloud),
  and **neither is conversation**. Real conversational coverage is probably between these *(judgement)*.
- **The earlier 1,600-utterance sample** (`curriculum/ln.md` §9) gave the top 1,000 forms 91.3% and the
  top 2,000 95.2%. On all of WAXAL plus FLEURS they are 88.9% and 92.4%. The sample flattered the
  curve, as that document warned.
- **A balanced list** (ranked by 60% WAXAL, 10% FLEURS, 30% web, per million words, following the
  pilot's spoken/web weighting; `data/balanced_top1000_forms.tsv`) is the better starting order until real
  conversation exists. At 500 forms it covers WAXAL 83.7%, FLEURS 66.5% and the web 49.0%. The pooled spoken
  list covers 85.9%, 64.9% and 37.8% of the same three. So it loses 2.2 points on WAXAL and gains 1.6 on FLEURS
  and 11.2 on the web.

### 3.3 Compared with French

French (Lexique 4.15 subtitles, lemmas): top 500 lemmas 83%, 1,000 88.5%, 2,000 93%, 3,000 95%
(`vocabulary-frequency-plan.md`).

| Top N | French lemmas | Lingala forms | Lingala stems | Lingala stems on FLEURS |
|---|---|---|---|---|
| 100 | n/a | 66.4% | 73.8% | 54.0% |
| 500 | 83% | 84.2% | 89.1% | 76.4% |
| 1,000 | 88.5% | 88.9% | 92.6% | 84.5% |
| 2,000 | 93% | 92.4% | 95.0% | 89.4% |
| 3,000 | 95% | 94.1% | 96.0% | 91.3% |

- **On its face Lingala looks as concentrated as French:** 500 surface forms cover about the same as 500
  French lemmas. That is not a like-for-like result. The French list is lemma-based over 316 million
  subtitle words of mixed conversation; this one is 0.54 million words, mostly one task.
- **A fairer reading:** counted as approximate stems on different-register text (FLEURS), the top 500 cover
  76% and the top 1,000 cover 84%, below French at the same sizes. Lingala is probably not
  more concentrated than French *(judgement)*; the core of function words and everyday nouns and verbs is just short.
- **What does carry over:** a few hundred items give most of the cover. The core track of about 500
  words and phrases is justified. The exact percentage for conversation is unknown until Okiri's own
  captions are counted.

---

## 4. The top 100 forms

This is what the core track starts with if it simply follows the pooled spoken counts. Columns: *Form* is
the normalised written form; *Stem* is the approximate stem when it differs; *Per million* is occurrences
per million words; *FR* marks a French loan; *CEFR* is the hint of §1.5; *Flag* `prompt-skew` marks words
that are at least 15 times more frequent in WAXAL than in FLEURS or on the web (words that are probably
about the picture task: colours, clothes, "I see").

| # | Form | Stem | Count | Per million | FR | CEFR | Flag |
|---|---|---|---|---|---|---|---|
| 1 | ya |  | 53086 | 97806 |  | A1 |  |
| 2 | na |  | 52954 | 97562 |  | A1 |  |
| 3 | eza | zala | 22479 | 41415 |  | A1 |  |
| 4 | oyo |  | 12818 | 23616 |  | A1 |  |
| 5 | ba |  | 12468 | 22971 |  |  |  |
| 6 | yango |  | 10849 | 19988 |  | A1 |  |
| 7 | langi |  | 9623 | 17729 |  | A1 | prompt-skew |
| 8 | pe | mpe | 8571 | 15791 |  | A2 |  |
| 9 | ezali | zala | 8102 | 14927 |  | A1 |  |
| 10 | awa |  | 7908 | 14570 |  | A1 | prompt-skew |
| 11 | moko |  | 6837 | 12596 |  | A1 |  |
| 12 | namoni | mona | 5745 | 10585 |  | A1 | prompt-skew |
| 13 | pembe |  | 4514 | 8317 |  | A1 | prompt-skew |
| 14 | kati |  | 4443 | 8186 |  |  |  |
| 15 | kasi |  | 4343 | 8002 |  | A2 |  |
| 16 | liboso |  | 4104 | 7561 |  |  |  |
| 17 | kitoko |  | 3532 | 6507 |  | A1 |  |
| 18 | ndako |  | 3370 | 6209 |  | A1 |  |
| 19 | nazomona | mona | 3135 | 5776 |  | A1 | prompt-skew |
| 20 | likolo |  | 3034 | 5590 |  |  |  |
| 21 | biloko | eloko | 2820 | 5196 |  |  |  |
| 22 | ye |  | 2709 | 4991 |  | A1 |  |
| 23 | wana |  | 2658 | 4897 |  | A1 |  |
| 24 | biso |  | 2650 | 4882 |  | A1 |  |
| 25 | bango |  | 2609 | 4807 |  | A1 |  |
| 26 | komona | mona | 2596 | 4783 |  | A1 |  |
| 27 | bato | moto | 2456 | 4525 |  |  |  |
| 28 | esika |  | 2431 | 4479 |  | A1 |  |
| 29 | moni | mona | 2431 | 4479 |  | A1 | prompt-skew |
| 30 | alati | lata | 2416 | 4451 |  |  | prompt-skew |
| 31 | bana | mwana | 2410 | 4440 |  | A1 |  |
| 32 | mibale |  | 2403 | 4427 |  | A1 |  |
| 33 | ebele |  | 2380 | 4385 |  |  |  |
| 34 | boye |  | 2223 | 4096 |  | A2 |  |
| 35 | te |  | 2165 | 3989 |  | A1 |  |
| 36 | mwasi |  | 2082 | 3836 |  | A1 |  |
| 37 | mosusu |  | 2058 | 3792 |  | A1 |  |
| 38 | pembeni |  | 1996 | 3677 |  |  | prompt-skew |
| 39 | mwa |  | 1994 | 3674 |  | A2 |  |
| 40 | neti |  | 1916 | 3530 |  | B1 |  |
| 41 | baza | zala | 1854 | 3416 |  | A1 |  |
| 42 | nde |  | 1813 | 3340 |  | B1 |  |
| 43 | balabala |  | 1739 | 3204 |  | A1 | prompt-skew |
| 44 | mingi |  | 1689 | 3112 |  | A1 |  |
| 45 | tomoni | mona | 1669 | 3075 |  | A1 | prompt-skew |
| 46 | pondu |  | 1652 | 3044 |  |  | prompt-skew |
| 47 | mwana |  | 1588 | 2926 |  | A1 |  |
| 48 | aza | zala | 1575 | 2902 |  | A1 |  |
| 49 | bongo |  | 1553 | 2861 |  | A2 |  |
| 50 | mobali |  | 1549 | 2854 |  | A1 |  |
| 51 | monene |  | 1522 | 2804 |  | A1 |  |
| 52 | motuka |  | 1480 | 2727 |  | A1 |  |
| 53 | basi | mwasi | 1456 | 2683 |  | A1 |  |
| 54 | mosaka |  | 1449 | 2670 |  |  | prompt-skew |
| 55 | motane |  | 1432 | 2638 |  | A1 | prompt-skew |
| 56 | ndenge |  | 1392 | 2565 |  |  |  |
| 57 | se |  | 1379 | 2541 |  | B1 |  |
| 58 | nzete |  | 1351 | 2489 |  |  |  |
| 59 | bozinga |  | 1349 | 2485 |  |  | prompt-skew |
| 60 | kisi |  | 1290 | 2377 |  |  | prompt-skew |
| 61 | soki |  | 1278 | 2355 |  | B1 |  |
| 62 | ko |  | 1277 | 2353 |  | A1 |  |
| 63 | balati | lata | 1255 | 2312 |  |  | prompt-skew |
| 64 | buku |  | 1238 | 2281 |  |  | prompt-skew |
| 65 | mona |  | 1227 | 2261 |  | A1 |  |
| 66 | mpe |  | 1215 | 2239 |  | A2 |  |
| 67 | mesa |  | 1213 | 2235 |  |  | prompt-skew |
| 68 | bilamba | elamba | 1186 | 2185 |  |  |  |
| 69 | ngai |  | 1172 | 2159 |  | A1 |  |
| 70 | tozali | zala | 1148 | 2115 |  | A1 |  |
| 71 | bazo |  | 1139 | 2098 |  |  |  |
| 72 | mpona |  | 1091 | 2010 |  |  |  |
| 73 | eloko |  | 1081 | 1992 |  |  |  |
| 74 | foto |  | 1072 | 1975 |  |  |  |
| 75 | suki |  | 1043 | 1922 |  |  | prompt-skew |
| 76 | nga |  | 1033 | 1903 |  | A1 |  |
| 77 | to |  | 1023 | 1885 |  |  |  |
| 78 | moto |  | 1015 | 1870 |  |  |  |
| 79 | mibali | mobali | 1006 | 1853 |  | A1 |  |
| 80 | mwindu |  | 1006 | 1853 |  | A1 | prompt-skew |
| 81 | sapato |  | 979 | 1804 |  |  | prompt-skew |
| 82 | balakisi | lakisa | 977 | 1800 |  |  | prompt-skew |
| 83 | elili |  | 942 | 1736 |  |  | prompt-skew |
| 84 | elamba |  | 929 | 1712 |  |  | prompt-skew |
| 85 | bazali | zala | 912 | 1680 |  | A1 |  |
| 86 | kelasi |  | 910 | 1677 |  |  |  |
| 87 | mpenza |  | 881 | 1623 |  |  |  |
| 88 | lopango |  | 879 | 1619 |  |  |  |
| 89 | nsima |  | 876 | 1614 |  |  |  |
| 90 | makasi |  | 873 | 1608 |  |  |  |
| 91 | bilili | elili | 857 | 1579 |  |  |  |
| 92 | maboko | loboko | 855 | 1575 |  |  |  |
| 93 | lange |  | 842 | 1551 |  |  | prompt-skew |
| 94 | batie | tia | 827 | 1524 |  |  | prompt-skew |
| 95 | moke |  | 816 | 1503 |  |  |  |
| 96 | matiti | lititi | 806 | 1485 |  |  |  |
| 97 | mboka |  | 806 | 1485 |  |  |  |
| 98 | moyindo |  | 801 | 1476 |  |  | prompt-skew |
| 99 | a |  | 799 | 1472 |  |  |  |
| 100 | batelemi | telema | 787 | 1450 |  |  | prompt-skew |

What the head shows:
- **Function words dominate.** *ya*, *na*, *ba*, *oyo*, *yango*, *mpe*, *kasi*, *te*, the pronouns and
  *zala* ("to be", written *eza*, *ezali*, *baza*, *tozali* and others) make up most of the top 30. The
  contracted *eza* is more than twice as frequent as *ezali*; the short forms really are the spoken
  forms (`spoken-contractions`, A2 in `curriculum/ln.md`).
- ***ba* (12,468) is mostly a detached plural prefix** (*ba nyama*, *ba lakisi*): transcribers write the
  prefix apart from the noun. It is counted as its own word here. A learner-facing list should treat it as
  a prefix, not a word.
- **The picture task is visible**: *langi*, *pembe* (white), *namoni* ("I see"), *pondu*, *mosaka*,
  *motane*, *mwindu*, *sapato*, *elamba*. 131 of the top 500 forms carry the `prompt-skew` flag. Some are real
  everyday words (*langi*, *ndako*, *mesa*) that conversation probably also ranks highly; some will
  disappear.
- **French in the top 500:** 31 forms, all concrete nouns and colours of the picture task (*photo*, *etage*,
  *carton*, *couleur*, *place*, *camion*, *sport*). The conversational French of the owner's decision
  (numbers, *mais*, *donc*, *bon*, *oui*, greetings) is thin in this corpus: *mais* 145, *donc* 35,
  *bon* 12, *oui* 3, *merci* none, *mbote* 40, and numbers are written as digits.

The full 500 is `data/top500_forms.tsv` (form, stem, count, per million, stem count, French flag,
WAXAL, FLEURS and web counts, balanced rank, flag, CEFR hint, stem rule). `data/top500_stems.tsv` is the
same ranked by approximate stem, with the forms that make up each stem.

---

## 5. Phrases, and the web comparison

### 5.1 Chunks

`data/phrases_2gram_top400.tsv` and `data/phrases_3gram_top300.tsv` list the most frequent two- and
three-word sequences within an utterance (spoken corpus), with the count, per million, a cohesion score
(count divided by the count of the rarest word in it: close to 1 means the words almost always go
together), the web count, and a French-loan flag.

- **Top two-word chunks:** *eza na* (9165), *langi ya* (8286), *na langi* (6411), *na kati* (3918), *ya pembe* (3613), *kati ya* (2704), *ezali na* (2606), *yango eza* (2376), *pe na* (2360), *na moni* (2166), *na ba* (2120), *moko ya* (2009), *liboso na* (2004), *ya kitoko* (1909), *oyo eza* (1908), *na ye* (1688), *na bango* (1552), *likolo ya* (1506), *awa namoni* (1492), *ya pondu* (1430), *ya langi* (1328), *ya motane* (1239), *na se* (1234), *ya mosaka* (1228).
- **Top three-word chunks:** *na langi ya* (5578), *eza na langi* (3448), *na kati ya* (2489), *langi ya pembe* (1569), *yango eza na* (1369), *ya langi ya* (1280), *ezali na langi* (803), *langi ya mosaka* (796), *langi ya bozinga* (770), *ya pembe na* (768), *oyo eza na* (760), *liboso na ngai* (759), *langi ya pondu* (750), *langi ya motane* (740), *eza na kati* (730), *eza pe na* (723), *pe na langi* (716), *na bilili oyo* (628).
- **Real set phrases at the top, with a picture-task bias.** *na kati ya* ("inside, in the middle of"),
  *kati ya*, *ezali na* ("there is / has"), *liboso na ngai* ("in front of me"), *na ye*, *na bango*,
  *tozali komona* ("we are seeing") are general Lingala. *langi ya pembe*, *na langi ya*, *ya pondu* are
  the picture task and should not lead the core chunk list. Use the cohesion score and the web count to
  choose: general chunks appear both in speech and on the web (*na kati ya* 2,489 spoken, 2,181 web).
- **French inside chunks** is rare in this corpus: *ya etage*, *couleur ya*, *photo oyo*, *na couleur ya*,
  *ndako ya etage* are all noun phrases with a French noun in a Lingala frame, the pattern
  `french-nouns-in-lingala` teaches.

### 5.2 Web text (FineWeb-2), kept separate

The web list is in `data/web_top300_forms.tsv`, `data/web_phrases_*.tsv` and the skew list
`data/web_skewed_forms.tsv`. It is **not** part of the core list.

- **What was removed:** 3,860 documents from religious sites (18% of all documents; they hold
  2,617,647 words, because *jw.org* pages are long) and 6,030 documents that are mostly
  French (more than 8% of words are French function words). 11,791 documents with 4,363,960 words remain.
- **What the rest is:** by document, *voalingala.com* (2,756) and *congotopnews.com*
  (1,907) are most of it, then Lingala Wikipedia, *mbokamosika.com*, Radio Okapi, a French
  lyrics site and music blogs. It is **news, encyclopaedia and song-lyric text** with the skew that
  implies. The words most over-represented against speech are page furniture and names (*premium*,
  *lyrics*, *vous*, *your*, *koffi*, *kabila*, *werrason*), which is why the web list is a comparison
  and not a source of the core track.
- **Overlap:** 160 of the top 500 web forms are also in the top 500 spoken forms. The web top 500 covers 60%
  of the spoken corpus.
- **French on the web side** is 22% of words by the same loan test, higher than in speech, because news and
  lyrics quote French and add names.

---

## 6. How this feeds the core-words track and packs

*(Recommendations; the code and the packs are not changed by this document.)*

1. **Load the list server-side** in the same `word_frequency` pattern as French
   (`ios/tools/build_frequency_resource.py`, `backend/tools/lexicon/`), with `language = ln`. Keep:
   form, approximate stem, count, per million, French-loan flag, balanced rank, CEFR hint, prompt-skew
   flag. Clients receive bands and "teach next" lists, never ranks.
2. **Order the core track by stem, not form.** A learner meets *zala* ("to be") once, with its short and
   long forms, not *eza*, *ezali*, *baza*, *tozali* as four items. The stem lists are in
   `top500_stems.tsv`. Teach the form that is most frequent first (*eza* before *ezali*), since that is
   what the learner will hear.
3. **Start from the balanced rank, not the pooled count,** and drop or delay `prompt-skew` words that
   have no general use (*namoni*, *nazomona*, *pondu*, *mosaka*) until Okiri's own captions confirm
   them. Keep the everyday words under the flag (*langi*, *ndako*, *mesa*, *mwana*).
4. **Treat French loans as ordinary entries,** marked `fr-loan`, taught as correct and accepted by the
   grader. In the top 500 they are mostly nouns; add French numbers, prices and times as a fixed small
   set from the numbers concept (the digits here are not in the list), and *mais*, *donc*, *bon* from the
   `spoken-fillers` concept.
5. **Bands** (suggestion): 1 to 100, 101 to 250, 251 to 500, then 501 to 1,000 by stems. The curve
   gives the benefit of each: the first 100 forms cover 66% of the words, the next 150 cover another 12 points, the next
   250 another 6.
6. **Phrases as items.** Take chunks with high cohesion that are not picture-task (§5.1) as
   phrase-level items next to the words: *na kati ya*, *ezali na*, *liboso na ngai* and their likes. They carry the grammar (*na*, *ya* as connectives) that single words cannot.
7. **Packs.** A pack that teaches a domain (market, family, transport) should pull its words from this list
   by stem and band, so a pack never teaches a rare word before a common one in the same domain. The
   list covers domains such as market and money thinly (*mbongo* 106 occurrences, *ntalo* none); those
   domains need Okiri's captions first.
8. **Rebuild** the list as captions and transcribed Radio Okapi bulletins arrive
   (`lingala-pilot.md` §3.2): run `build_ln_frequency.py` again with more rows in `--raw`.

To reproduce (the raw folder holds `waxal_*.json`, `fleurs_*.tsv`, `fw_*.json`):

    python3 -I ios/tools/frequency/ln/build_ln_frequency.py --raw RAW --lexique Lexique4.15.txt --out OUT
    python3 -I ios/tools/frequency/ln/test_ln_frequency.py

---

## 7. Limits

- **The spoken data is one task.** WAXAL is people describing pictures. There is no shopping, family
  talk, greeting, argument or phone call in it, so words for those are under-ranked or absent, and
  picture words are over-ranked. 131 of the top 500 forms are flagged. The head of the list is a draft.
- **FLEURS is read, translated text** and is only 8% of the words. The web is news and lyrics. None of the
  three is conversation. The real fix is Okiri's captions and transcribed Radio Okapi
  (`redesign-pass3-notes.md`), counted with this same script.
- **Few speakers and one setting:** 97 speakers in the rows read, and one speaker has 1,944 of the 18,109 utterances.
  Dialect, age and education are not balanced or known.
- **Spelling is not standardised.** *eza/ezali*, *pe/mpe*, *ndaku/ndako*, *mutuka/motuka* and detached
  prefixes (*ba lakisi*) all occur. Only the variants noticed in the top of the list are merged.
  Elsewhere, the same word is split across forms and ranks too low.
- **Stemming is approximate.** About 27% of words were stemmed at all. Verb analysis needs an attested
  infinitive, so rare verbs and every verb that never occurs after *ko* stay unstemmed. Nouns are grouped
  only for regular pairs. No native speaker or dictionary checked the stems. Stem counts are for ordering,
  not for counting how many words a learner knows.
- **French tagging is by spelling.** It misses French words respelled the Lingala way (*chevolet*,
  *fetiere*, *tole*), proper nouns, and loans that are also native words. It over-tags a few Lingala words
  that match rare French forms. Reviewed by eye only for the top 150 loans.
- **Digits are not ranked.** French numbers, prices and times written as digits (896 tokens) were left out.
- **CEFR hints are partial and judgement** (§1.5).
- **Beyond about the top 1,000 stems, ranks come from few examples.** 13,271 forms occur once. The tail is
  noise, as `curriculum/ln.md` §9 already said.
- **Licences:** WAXAL and Lexique are share-alike. Keep the list server-side, or ship it with
  CC BY-SA 4.0 and attribution. Not legal advice.

---

## 8. Radio transcripts (added 8 December 2026)

**Why.** §7 said WAXAL is picture description, not conversation, and that real speech must correct the
head of the list. This section adds 7.5 hours of Lingala radio, transcribed by MMS, as a fourth source
(WAXAL, FLEURS, web, **radio**). It is a correction for the *prompt* skew. It is **not** conversation:
it is news bulletins (§8.1).

### 8.1 Sources: what was used and what was skipped

| Source | Terms read | Decision |
|---|---|---|
| **Congolese Speech Radio Corpus (CSRC)**, Lingala part, 274 h (187.6 h from a broadcaster's archive, 86.4 h of Creative-Commons YouTube clips, paper Table 5) | **CC BY 4.0** on the Mendeley record (DOI 10.17632/28x8tc9n9k.1; Kimanuka, wa Maina, Büyük 2023, Data in Brief). The record notes that third-party content may need further permission. The paper says the authors hold written agreements with the broadcasters | **Used.** Read through the Hugging Face repackaging `BantuLanguagesInitiative/CSRC` (CC BY 4.0, already VAD-chunked, quality-scored). The Mendeley file link sat behind a Cloudflare bot challenge and was not used. The repackaging is third-party: its card says it is not the original repository |
| **Radio Okapi site** (radiookapi.net, "Journal lingala", MP3 per bulletin) | `robots.txt` allows the episode pages (crawl delay 10 s). The About page, the charter and the episode pages state **no reuse licence** | **Skipped: terms unclear.** (The CSRC audio is largely these bulletins by file name, but it comes under the dataset's own licence.) |
| **VOA Lingala** | `lingala.voanews.com` could not be reached from the build environment and no terms page was read. Third-party pages say VOA output "may" be public domain as a US government work | **Skipped: terms unconfirmed.** Worth rechecking from another network |
| **YouTube audio** | Downloading breaks YouTube's terms | **Not downloaded by this work.** The CSRC's YouTube-origin clips reach us only through its CC BY dataset |
| Mozilla Data Collective Lingala TTS, WAXAL, FLEURS, LRSC | NOODL-1.0 / CC BY-SA / CC BY / CC BY: all read or studio speech, not radio | Not added here (WAXAL and FLEURS already in) |

**What the audio is.** 329 separate recordings dated 2015-06 to 2022-09, mostly evening (829 chunks) and
morning (219) "journal lingala" bulletins. Newsreader speech plus short interview clips. Formal news
register. Chunks are 6-30 s (the corpus's own VAD and chunking; `quality_score` 3 only).

### 8.2 How it was transcribed

- **Model:** `facebook/mms-1b-all` with the `lin` adapter, greedy CTC, CPU, one chunk at a time
  (`ios/tools/frequency/ln/radio/transcribe_csrc.py`). About 0.27 s of compute per second of audio.
  The weights are CC-BY-NC 4.0: the transcripts and counts are for pre-commercial research use, as in
  `lingala-pilot.md`.
- **Sample:** every 6th Lingala chunk of eight spread-out shards (37, 41, 45, 49, 53, 57, 61, 65) so that
  dates and bulletins mix. 8.21 h in 1,184 chunks. This is about 3% of the 274 h available.
- **Confidence per chunk:** `conf_mean` is the mean maximum softmax probability over non-blank frames.
  `conf_min10` (mean of the lowest 10% of frames) and `blank_frac` are stored too.
- **Calibration** (`radio/calibrate_conf.py`, `data/radio/calibration.json`): the same pipeline on 100 WAXAL
  test clips with reference text gives **28.6% WER** (the literature figure is 28.9%). By confidence:

  | `conf_mean` band | Clips | WER |
  |---|---|---|
  | 0.19-0.90 (lowest 10%) | 10 | **65%** |
  | 0.91-0.94 | 15 + 25 | 31-32% |
  | 0.95-0.96 | 25 | 28% |
  | 0.96-0.98 | 25 | 12% |
  | Kept, `conf_mean` >= 0.90 | 91 | **25.1%** |

  The gate is **`conf_mean` >= 0.90 and at least 3 words**. It dropped 99 of 1,184 chunks (8.4%),
  leaving **1,085 chunks, 7.50 h, 62,502 words**. This is a small calibration set on picture speech; broadcast
  speech is cleaner than WAXAL in the signal but harder in vocabulary (names, French terms), so the
  true radio WER is not known. Expect roughly the 12-30% range.
- **Stored:** `data/radio/radio_transcripts.jsonl.gz` (182 KB): text, confidence, recording id, file name,
  date, slot, start offset. `PROVENANCE.md` and `radio_stats.json` sit beside it. No audio is committed.
  Downloads were kept in a scratch folder outside the repo and read only by `python3 -I` scripts.

### 8.3 What the radio corpus looks like

| | WAXAL | Radio |
|---|---|---|
| Running words | 499,081 | 62,502 |
| Word types | 19,078 | 11,831 |
| Types seen once | | 7,930 (67%) |
| Radio words whose form also occurs in WAXAL, FLEURS or the web | | 88.4% |
| French-loan share of words | | 2.8% |
| Words per minute | | about 140 |

The long tail is much noisier than WAXAL's: two thirds of radio types occur once, a mix of names, news
vocabulary and ASR errors. 11.6% of radio words are forms found in no other source. The head is far more
trustworthy than the tail.

### 8.4 Coverage curves (share of running words covered by the top N forms)

Own list = ranked on that corpus and measured on it. Forms, not stems.

| List → corpus | Top 50 | 100 | 250 | 500 | 1000 |
|---|---|---|---|---|---|
| WAXAL own | 57.9% | 68.1% | 80.1% | 86.1% | 90.6% |
| **Radio own** | **37.2%** | **45.0%** | **57.0%** | **65.8%** | **73.5%** |
| WAXAL + radio pooled counts, own | 54.7% | 64.2% | 75.6% | 81.9% | 86.8% |
| Web own (news text) | 30.0% | 36.6% | 47.1% | 56.4% | 65.7% |
| WAXAL list → radio | 28.6% | 31.5% | 38.1% | 43.2% | 49.0% |
| Radio list → WAXAL | 39.0% | 43.1% | 49.8% | 58.8% | 62.3% |
| Old balanced list (§5) → radio | 30.3% | 35.5% | 41.7% | 49.5% | 56.4% |
| **New balanced v2 list → radio** | 34.1% | 41.7% | 52.7% | 60.4% | 67.5% |
| New balanced v2 list → WAXAL | 50.1% | 56.3% | 63.4% | 71.6% | 79.3% |
| New balanced v2 list → FLEURS | 46.3% | 55.3% | 65.2% | 72.0% | 78.0% |
| New balanced v2 list → web | 26.7% | 31.8% | 38.8% | 44.4% | 51.3% |

Reading it:
- **The WAXAL head was a prompt artefact, as feared.** A WAXAL-ranked top 500 covers 86% of WAXAL but only
  **43% of radio**. A radio-ranked top 500 covers 66% of radio and 59% of WAXAL.
- **Radio speech is lexically wider than picture description.** Its own top 100 covers 45% against WAXAL's
  68%, and its top 1,000 covers 73.5% against 90.6%. Part of that gap is ASR noise spreading counts over
  misspellings; part is real (news talks about more different things).
- **No list covers all genres.** The balanced v2 list gives up about 15 points on WAXAL (86% → 72% at
  500) to gain about 11 on radio (49% → 60% against the old balanced list). This is the price of not
  being tied to one genre. The v2 list is not meant to maximise any one corpus.
- **Pooling raw counts does not fix the skew.** WAXAL has eight times the words, so 125 of its 131
  prompt-skew words stay in the pooled top 500. Per-million weighting with a cap does (§8.5).

### 8.5 Prompt-skew words and the proposed balanced ranking

The 131 forms flagged `prompt-skew` in `top500_forms.tsv` (§4) are those whose per-million rate in WAXAL
is at least 15 times the best of FLEURS and the web.

| Where | How many of the 131 are still in its top 500 |
|---|---|
| WAXAL own | 131 |
| WAXAL + radio, pooled counts | 125 |
| Radio own | **4** |
| **Balanced v2** | **10** (*awa, balakisi, balabala, tomoni, pembeni, buku, motane, langi, elenge, kisi*) |

**121 of 131 prompt-skew words leave the top 500** under balanced v2. 268 of the old top 500 forms stay.
The new top 500 shares 346 forms with the radio top 500 and 239 with the WAXAL top 500.

**Balanced v2** (`balanced_v2_top1000_forms.tsv`, built by `radio_freq.py`):

    score(w) = 0.30·WAXAL + 0.35·radio + 0.20·web + 0.15·FLEURS        (each in occurrences per million words)

with each source's contribution capped at 4× the best of the other three sources (floor 20 per million),
so a word one source loves and the others lack cannot rank high. A form needs to occur in two or more
sources, or 20+ times in one. Radio and web are both news, so together they hold 0.55: the list tilts
towards news. That is a deliberate hedge, not a finding that learners need news words first.

**Proposed use for the core-words track** (a draft, to review with the CEFR hints):
1. **Take ranks 1-150 of balanced v2 as the first tier.** They are mostly function words and core verbs that
   occur in several sources (*ya, na, eza/ezali, oyo, yango, te, mpe, moko, bato, kati, kasi, biso...*).
2. **Keep French function words as their own "French in Lingala" group, taught for recognition first**
   (owner, 8 December 2026, night). *le, du, des, les, de, pour, tu* and their likes are in the list
   because Kinshasa speech, radio and the web code-switch, and learners will hear them. They are not
   dropped: they form the `fr-in-ln` group (the `group` column of `balanced_v2_top1000_forms.tsv`, and
   `fr_in_ln_recognition.tsv`, written by `fr_in_ln.py`), which is taught for listening and reading and
   never required in the learner's own production. They do not take core-tier production slots.
   - **Membership:** French articles, prepositions, conjunctions and pronouns, as the scripts normalise
     them. 17 of the top 1,000 today: *de, la, du, le, moi, et, des, pour, tu, les, en, une, un, ce, sans,
     dans, contre*.
   - **Left out on purpose:** forms that are also everyday Lingala words (*a, se, ma, na, te, to, ya*), whose
     counts cannot be told apart; and the fillers *mais, donc, bon*, which the `spoken-fillers` concept
     already teaches as correct, productive speech (§6, item 4).
   - **Check by ear** before teaching, as for every radio form (§8.6): *la* and *et* in particular.
   - French content loans (*société, démocratique*, names of institutions) stay a separate loan tier, as in
     §6.
3. **Split by the `skew` column.** About 43 of the top 500 are `news-skew` (*bokengi, misolo, bokutani,
   mambi, boyangeli, kivu...*): teach them for recognition (reading, listening to the news register), not
   production, and at B1. Five are `picture-skew`: teach only when a picture-led pack needs them.
4. **Re-rank by stem**, as in §6, to count *ezali, bazali, eza* once.
5. **Leave domains of daily life to Okiri's captions.** Neither WAXAL, news nor the web has shopping,
   greetings or family talk. This ranking fixes the picture skew; it does not add conversation.
6. **Rebuild as Okiri's captions arrive,** with a fifth source column and the radio weight lowered.

### 8.6 Caveats

- **ASR noise.** MMS errors at about 12-30% WER on broadcast speech (measured 25-29% on WAXAL here). Wrong
  words are spread over many spellings, so each is rare and the **tail is noise** (67% of types are
  singletons). The **head is robust**: frequency counts tolerate substitution errors better than reading
  the transcript does, because a common word is mostly recognised and its errors are scattered, but
  common words can also be *over*-produced by the model's language prior. Do not use the transcripts as
  reference text, and do not count words in the tail.
- **Register.** News bulletins: names of places, ministries and politicians, and numbers. Not conversation.
- **Sample size.** 7.5 h is 3% of the CSRC's Lingala audio. The ranking is stable in the head and moves
  in the tail with more audio. The script is resumable; the cost is CPU time only.
- **Spelling.** MMS writes Lingala in the style of its training text, not a standard orthography.
  Radio forms that appear in neither WAXAL nor the web (*etuka* is in the radio top 25 and is one
  example) were not checked against audio or a speaker; check them by ear before teaching any.
- **Licences.** CSRC: CC BY 4.0, attribute Kimanuka et al. 2023 and the Hugging Face repackaging. MMS
  weights: CC BY-NC 4.0, so the transcripts are pre-commercial research data. The lists stay server-side.
  Not legal advice.

### 8.7 To reproduce

    # scratch folders outside the repo; all downloads are untrusted data
    python3 -I ios/tools/frequency/ln/fetch_raw.py RAW LEXDIR
    bash ios/tools/frequency/ln/radio/run_batch.sh WORK MMS_DIR "37 41 45 49 53 57 61 65" 6   # needs mms-1b-all in MMS_DIR
    python3 -I ios/tools/frequency/ln/radio/make_corpus.py --in WORK/out --out ios/tools/frequency/ln/data/radio --min-conf 0.90
    python3 -I ios/tools/frequency/ln/build_ln_frequency.py --raw RAW --lexique LEXDIR/Lexique4.15.txt --out OUT \
        --radio ios/tools/frequency/ln/data/radio --radio-min-conf 0.90

New files in `ios/tools/frequency/ln/data/`: `radio_top500_forms.tsv`, `balanced_v2_top1000_forms.tsv`,
`radio_phrases_2gram_top200.tsv`, `radio_vs_waxal_skew.tsv`, and the extended `summary.json` (blocks
`radio` and `radio_curves`).

The "French in Lingala" group (§8.5, item 2) is recomputed from the balanced list without the raw data:

    python3 -I ios/tools/frequency/ln/fr_in_ln.py            # adds the `group` column, writes fr_in_ln_recognition.tsv
    python3 -I ios/tools/frequency/ln/fr_in_ln.py --check    # also run by test_ln_frequency.py
