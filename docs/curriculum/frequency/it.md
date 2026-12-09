# Italian (it): the frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (French) to Italian, as `docs/languages/STANDARD.md`
§2.4 requires: the most-used words surface first, in lessons and in the feed (owner decision D4).
The concept map is `docs/curriculum/it.md` (its §3 "Vocabulary targets per level" is the starting
point; this file replaces its candidate-resource table as the build reference). Italian has no
readiness brief (`docs/languages/it.md` does not exist today), so there is no earlier §2 frequency
plan to follow.

**Evidence tags.** [V] read today, 9 December 2026, at the URL given; [V-doc] from the named Okiri
document; [V computed] computed today from a downloaded file, with the method stated; [I] my
knowledge, unverified. Italian words below are single forms only (labels, morphemes, function
words), never example sentences.

```gate
language: it
primary_source: FrequencyWords 2018 (hermitdave; OpenSubtitles 2018), content/2018/it/it_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/it/it_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file read: MIT, code; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Morph-it! 0.4.8 (Baroni and Zanchetta, SSLMIT Bologna), a form-lemma-feature lexicon, dual-licensed CC BY-SA 2.0 and LGPL [V: https://docs.sslmit.unibo.it/doku.php?id=resources:morph-it and the README in the archive, read 2026-12-09], used as a server-side lookup with Okiri's clitic and accent rules (§Build); no NC-trained tagger model in the shipped path
version_pin: master branch file fetched 2026-12-09; 798,017 lines; 9,677,728 bytes; sha256 b23b0c6a3f59c1da1c7caa667b9df5699e95323fee20a05f343c7d7dae73c4be; 247,073,874 running tokens [V computed]; Morph-it morph-it.tgz sha256 b137343dc095e038ebfaef7c743185e85ec35f5322a1b8629b600e6e898c7024 (morph-it_048.txt, 505,074 lines)
```

---

## Sources

The map named the De Mauro *Nuovo vocabolario di base* (NVdB) as the "frequency spine" and listed
SUBTLEX-IT, itWaC and Leipzig as candidates, all with licences unchecked [V-doc `docs/curriculum/it.md`
§3 and §6 open question 7]. The gated primary must be a list whose licence was read today and allows
commercial use and derivatives. Of the Italian candidates, only FrequencyWords meets that today. It
is subtitle text, the register closest to the feed, and it is large for Italian (247M tokens).

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `it_full.txt`** (hermitdave, GitHub) | Word **forms** with counts, lower-cased, no lemmas | OPUS OpenSubtitles 2018, Italian subtitles | 798,017 forms, 247,073,874 tokens [V computed: line count and sum of the count column]; `it_50k.txt` (50,000 lines) also exists; the 2016 `it_full.txt` has 602,297 lines and 186,145,420 tokens [V: both downloaded] | **CC BY-SA 4.0** for content, MIT for code | [V] README and LICENSE read, files downloaded and hashed | **Primary**, after lemmatisation (§Build) |
| **Morph-it! 0.4.8** (Baroni and Zanchetta) | Form → lemma → features lexicon (no frequencies) | Built from the la Repubblica newspaper corpus with rules and manual checks; its README warns of "many gaps in basic, every-day vocabulary" [V: README] | 505,074 lines; the README states 504,906 entries and 34,968 lemmas for 0.4.7 [V] | **CC BY-SA 2.0 and LGPL**, dual [V: site page and README "Licensing information"] | [V] archive downloaded and read | **Lemmatiser lexicon** (not a frequency source) |
| **De Mauro, *Nuovo vocabolario di base*** (2016, Internazionale) | About 7,500 words in three layers (*fondamentale*, *alto uso*, *alta disponibilità*) | De Mauro's corpora | ~7,500 (FO ~2,000, AU ~3,000, AD ~2,500) [V-doc map §3, corrected 2026-12-09 from De Mauro's *Internazionale* presentation] | Reuse licence not read [V-doc map §6.7]; I found no open licence statement today [I] | Not verified | **Cross-check internal** for level tagging (layer per lemma), never shipped |
| **SUBTLEX-IT** (Crepaldi, Amenta, Mandera, Keuleers, Brysbaert, 2015) | Form and lemma frequencies from subtitles | Film and TV subtitles | Not measured | Academic download, terms not read; the Ghent CRR pages I tried returned 404 today | [I] | **Cross-check internal** only, until terms are read |
| **itWaC** (Baroni et al. 2009) | Lemmatised, tagged web text | Web crawl | ~2 billion tokens [V-doc map §3, itself I] | Research licence [V-doc map, itself I] | [I] | **Cross-check internal** for written ranks beyond 8,000 |
| **Leipzig Corpora Collection**, Italian | Form lists from 10k up to 1M sentences, news and web | News, web, Wikipedia | Not measured | CC BY 4.0 according to Wiktionary for other languages [V-doc `vocabulary-frequency-plan.md` §1.1]; the Leipzig pages (`wortschatz.uni-leipzig.de`, `corpora.uni-leipzig.de`) served an anti-bot challenge today, the download host a 403, and the Italian Wiktionary list page a 429 | Not verified at source | **Cross-check internal**; could become a news-register companion once its licence is read at the source |
| **Profilo della lingua italiana** (Spinelli and Parizzi 2010), CD-ROM frequency list | Words by CEFR level, A1–B2 | Textbook-oriented | — | Commercial book [V-doc map §7] | [V-doc] | **Cross-check internal** (level sanity), never shipped |
| **wordfreq** | Zipf form frequencies; Italian supported with 7 sources [V: README language table, read today] | Mixed | — | CC BY-SA 4.0 data [V-doc `vocabulary-frequency-plan.md` §1.1] | README says the data is "unlikely to be updated again" [V] | **Rejected** (sunset, forms only, overlaps the same OpenSubtitles source) |
| **Okiri pool captions** (Rai, Geopop, Casa Surace, learner channels) | What learners actually hear | Okiri's own counts | Target ≥ 1M running words [I] | Okiri's own counts (`okiri-own`); storing transcripts needs a terms review [V-doc `vocabulary-frequency-plan.md` §1.1] | [I] not built | **Long-term re-ranking source**; may become the primary in a later revision |

**Why FrequencyWords is the primary.** (1) Its licence was read today and is on the allowed list.
(2) It is subtitle text, the register of the feed: discourse words rank high (*allora* 86, *beh* 82,
*guarda* 249, *senti* 229, *tipo* 225, *magari* 410, *comunque* 352) [V computed: rank lookup in
`it_full.txt`]. (3) It is large: 247M tokens, close to the 316M of French Lexique 4.15 [V-doc
`vocabulary-frequency-plan.md` §1.1], so ranks stay usable deep into the list (the form at rank
8,000 has 1,805 occurrences, at rank 20,000 it has 483 [V computed]). (4) It is stable: 97.6% of the
2018 top 1,000 forms and 98.0% of the top 5,000 are also in the 2016 list's top 1,000 and 5,000
[V computed: set intersection]. Its weaknesses are that it is not lemmatised, carries accent
artefacts and series names (§Checks); the build handles them.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], which analysed the same CC BY-SA 4.0 text.
The legal code was read again today [V: Section 4, Sui Generis Database Rights, at the legal code
URL in the gate block: Section 2(a)(1) grants the right to "extract, reuse, reproduce, and Share all
or a substantial portion of the contents of the database"].

- **Server-side ranking (case A).** The lemma rank lives in Supabase `word_frequency`, hidden from
  clients by RLS. Clients receive "teach these words next" and per-clip band shares. Nothing is
  shared, so share-alike is not triggered [I, inferred from §1(a), §1(k), §3(b) as in the French
  plan]. Attribution is still given.
- **Bundled rank file (case B).** If a lemma-rank table (lemma, rank, band, part of speech, form to
  lemma map) ships in the app, that file, and only that file, is released under CC BY-SA 4.0: credit
  Hermit Dave's FrequencyWords and OPUS OpenSubtitles 2018 (Lison and Tiedemann), state the version
  pin above, link the licence, say it was modified (lemmatised, clitic-split, accent-repaired,
  filtered, re-ranked), and publish the same TSV at a public URL, DRM-free [I, application of the
  verified clauses].
- **Morph-it inside the rank file.** A shipped form-to-lemma map built from Morph-it is an
  adaptation of Morph-it too, so the file also credits Baroni and Zanchetta, Morph-it! 0.4.8, and its
  licence. Morph-it is CC BY-SA 2.0 or LGPL [V]. The CC BY-SA 2.0 legal code, §4(b), says a
  Derivative Work may be distributed "only under the terms of this License, a later version of this
  License with the same License Elements as this License, or a Creative Commons iCommons license
  that contains the same License Elements" [V: https://creativecommons.org/licenses/by-sa/2.0/legalcode,
  read 2026-12-09 by the resolver]. Morph-it's own page summarises its terms differently: "you may
  distribute the resulting work only under a license identical to this one" [V:
  https://docs.sslmit.unibo.it/doku.php?id=resources:morph-it, read 2026-12-09]. The legal code, not
  the summary, governs, so one CC BY-SA 4.0 file can probably carry both [I: the lawyer question
  below stays open]. **Default until it is answered:** ship only lemma, rank and band (no form map);
  which lemma a frequent form belongs to is a fact, not Morph-it's structure [I].
- **Glosses stay separate.** Okiri's glosses, example sentences and lesson JSON live in a separate
  file keyed by lemma, never as extra columns in the CC BY-SA table, so the share-alike boundary
  stays around the rank file [V-doc `vocabulary-frequency-plan.md` §1.2, case D].
- **Credits entry.** About → Credits: "Italian word frequencies: FrequencyWords by Hermit Dave
  (CC BY-SA 4.0), from OpenSubtitles 2018 via OPUS; lemmas from Morph-it! by Marco Baroni and Eros
  Zanchetta (CC BY-SA 2.0 / LGPL)".
- **Upstream chain risk.** OpenSubtitles carries no formal licence and OPUS asks for a citation
  [V-doc `vocabulary-frequency-plan.md` §1.1, itself inferred]. Counts are facts, but the question
  for the lawyer in `vocabulary-frequency-plan.md` §1.5 applies to Italian too, plus: does a
  CC BY-SA 2.0 lexicon combine with a CC BY-SA 4.0 list in one released file?
- **NC and unread sources** (NVdB, SUBTLEX-IT, itWaC, Profilo, Leipzig until read) are never shipped
  and never enter a released rank file. Taggers whose Italian models are trained on NonCommercial
  treebanks stay out of the shipped path (§Build step 6).

## Build

Script: the shared builder (`ios/tools/build_frequency_resource.py` pattern) with an Italian plug-in.
Input pinned by the sha256 values in the gate block; the build fails if a hash differs.

1. **Read** `it_full.txt` as `form count`. Forms are lower-cased. They do contain apostrophes (21,144
   forms, from elided forms such as *l'*, *c'*, *un'*, *dell'*), hyphens (71,662 forms, mostly
   loanwords and artefacts) and digits (7,262 forms start with a digit) [V computed: grep counts];
   drop digit forms, keep hyphenated loanwords only if a dictionary lists them.
2. **Normalise** to Unicode NFC. Never strip diacritics: the accent separates lemmas (*è* verb
   against *e* conjunction, *dà* against *da*, *sì* against *si*, *là* against *la*, *né* against
   *ne*, *sé* against *se*) [I].
3. **Repair accent artefacts before anything else.** Subtitles often write a final accent as an
   apostrophe or drop it. Two patterns, with counts [V computed]:
   - **apostrophe for accent** (*e'*, *perche'*, *piu'*): 4,685 forms whose accented twin is also in
     the list, 354,369 tokens (0.14%); *e'* alone ranks 374 with 77,610 occurrences against *è* at
     rank 10 with 2,559,257;
   - **dropped accent** (*puo*, *cio*, *verita*, *giu*, *finche*): 5,456 forms that Morph-it does not
     list but whose accented twin it does, 1,628,444 tokens (0.66%).

   Merge each into its accented form. The pairs where both spellings are real words (*e/è, da/dà,
   si/sì, la/là, li/lì, ne/né, se/sé, te/tè*) are **not** merged on a form list: the bare form keeps
   its count, and the accented one is taken as written [I].
4. **Elision.** An elided form with an apostrophe (*l'*, *dell'*, *quest'*, *c'*, *com'*, *anch'*,
   *dov'*, *cos'*) is counted toward the full word's lemma (*lo* or *la*, *di* plus article, *questo*,
   *ci*, *come*, *anche*, *dove*, *cosa*); *un'* goes to *uno*. Truncated forms without an apostrophe
   (*bel*, *buon*, *gran*, *san*) go to their full lemma too. The map teaches both at A2
   (`elision-and-truncation`) [V-doc map].
5. **Articulated prepositions.** The 37 forms of *di, a, da, in, su* (and *col*, *coi*) with the
   article (*del, della, nel, al, dal, sul, dell'* and the rest) make up 2.72% of all tokens
   [V computed: sum of their counts], so each is split: one count to the preposition, one to the
   article lemma. For display they stay units (they are taught as units at A1).
6. **Lemmatise** each form with the Morph-it lexicon (lower-cased lookup, Latin-1 decoded to UTF-8).
   On a form list there is no context, so a form with several lemmas (10,702 forms, 16.6% of tokens
   [V computed], for example *fallo* as noun and as verb plus clitic) takes the analysis that the
   hand-review table gives, else the most frequent lemma by its other forms, and is flagged. Sum
   counts by lemma. Morph-it covers 94.9% of the list's tokens [V computed: share of tokens whose
   form is in the lexicon]; of the top 1,000 forms only 18 are missing (accent artefacts and
   interjections such as *ehi*, *oddio*, *wow*) [V computed].
   For **running text** (pool captions, later companions) a tagger is needed. Stanza's code is
   Apache-2.0 [V: https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE], but the
   standard Italian treebanks are NonCommercial: ISDT and VIT CC BY-NC-SA 3.0, ParTUT and PoSTWITA
   CC BY-NC-SA 4.0 [V: each UD repository README, read today], and spaCy's `it_core_news_sm` 3.8.0
   declares CC BY-NC-SA 3.0 [V: `explosion/spacy-models` meta JSON]. Models trained on them are kept
   out of the shipped path [I: whether model output is bound by the training data's NC term is
   unsettled; this is the cautious reading]. A model trained only on the openly licensed UD Italian
   treebanks (MarkIT CC BY 4.0, TWITTIRO and Old CC BY-SA 4.0 [V: READMEs]) is the candidate, if its
   accuracy on speech is good enough (not measured).
7. **Enclitic pronouns.** Infinitives, gerunds, imperatives and *ecco* take enclitics written as one
   word (*-mi, -ti, -lo, -la, -ci, -vi, -gli, -ne*, and clusters such as *-melo, -glielo*) [I].
   Morph-it already maps many to the verb (*farlo*, *vederti*, *dirtelo*, *andiamoci* → their
   infinitives) but lists *dimmi* as its own lemma and lacks *dammelo* [V computed: lookups]. The
   plug-in therefore strips enclitics by rule (longest cluster first, restoring the infinitive's
   final *-e* and the doubled consonant of monosyllabic imperatives) when the lookup fails or gives
   a lexicalised lemma; the verb counts toward its infinitive and each pronoun toward its own lemma.
   Clitic-joined forms are frequent: *andiamo* 145, *farlo* 214, *dimmi* 552, *dammi* 604 [V computed].
8. **Filters.** Drop proper nouns (series names such as *danny*, *jake*, *steve*, *tommy*, *ryan*,
   *amy* are in the top 5,000 [V computed: forms absent from Morph-it]); drop English tokens and
   subtitle artefacts (*you*, *and*, *of*, *to*, *project*, *srt*, *ll* appear in the top 5,000 for
   the same reason [V computed]); drop forms with count < 3 (464,646 of 798,017 forms; 333,371 have
   count ≥ 3 [V computed]); keep interjections and discourse words (*beh*, *boh*, *vabbè*, *ehi*) in a
   separate listening list, since the feed needs them.
9. **Hand-pinned lists** (forced into band 1 or 2 whatever their count) [I for the lists; ranks
   V computed]: numbers (*cento* ranks 1,919 and *dodici* 3,069, so the pin matters); weekdays
   (*lunedì* ranks 4,818, *mercoledì* 7,377) and months (*gennaio* 6,396, *febbraio* 7,276); personal
   and clitic pronouns including *Lei* of politeness, *voi*, *loro*, *gli* for "to them"; the
   articles and articulated prepositions as display units; greetings (*buongiorno* 601, *buonasera*
   1,807, *arrivederci* 1,298, *ciao* 153, *grazie* 74, *prego* 226, *scusi* 426, *pronto*).
   The discourse markers the map teaches (*allora*, *dai*, *cioè*, *insomma*, *magari*, *mica*,
   *ecco*, *boh*) are **not** pinned to bands 1–2: they go in the step 8 listening list ("known once
   taught") and are taught with `spoken-fillers` (B1) and, for *mica*, `irony-and-understatement`
   (C1), whatever their rank (*allora* 86, *magari* 410, *insomma* 753, *cioè* 977, *mica* 1,213,
   *boh* 14,904 [V computed: rank lookup in the pinned `it_full.txt`, sha256 checked, by the
   resolver 2026-12-09]) (review B10).
   **Setting pins** (pinned to their level's ceiling band whatever their rank; the setting words of
   the map's level headers and vocabulary notes): A1 *bar*, *scontrino*, *etto*, *tabaccheria*,
   *biglietto*; A2 *binario*, *convalidare*, *bancomat*, *raccomandata*; B1 *bollette*,
   *condominio*, *codice fiscale*, *anagrafe*, *caparra* [I for the lists]. Their form ranks show why
   the pin is needed: *scontrino* 14,753, *etto* 27,504, *tabaccheria* 69,976, *binario* 10,447,
   *convalidare* 57,591, *bancomat* 9,297, *raccomandata* 21,845, *bollette* 8,673, *condominio*
   12,549, *fiscale* 11,693, *anagrafe* 36,217, *caparra* 18,054 [V computed: the same lookup]. The
   subtitle register under-ranks Italian institutional and everyday-service words (§Checks)
   (review B8).
10. **Blend** (later). When pool captions reach 1M words, re-rank with them and record the change
    here; a written companion (Leipzig, once its licence is read) may supply ranks past 12,000.

**Version pin.** The gate block's file hashes, plus the plug-in's hand-review table version and the
date, recorded in the build output header.

## Targets and bands

**Cumulative lemma targets** (default, curriculum-map D5, and the map's §3 [V-doc]): A1 1,000; A2
2,000; B1 3,000; B2 5,000; C1 8,000; C2 12,000. Italian keeps the default: the map already uses
these numbers, and no open CEFR word list exists to justify another (the Profilo list is commercial,
the NVdB layers are not CEFR levels) [V-doc map §3].

**What the primary can rank.** The list has 75,189 forms with a count ≥ 50 [V computed]. A rough
lemma pass (Morph-it lookup, counts of ambiguous forms split equally, no accent repair or filter)
gives 21,892 lemmas with ≥ 50 occurrences, and the top 1,000, 3,000, 5,000 and 12,000 lemmas cover
81.6%, 89.1%, 91.6% and 94.2% of all tokens [V computed: method as stated, so approximate]. All six
targets, C2 included, can therefore come from the primary; no companion is needed for depth.

**Band edges** (default, the same as French):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.it.bandEdges`. Band 1 is ranks 1–500,
band 2 501–1,000, band 3 1,001–2,000, band 4 2,001–3,000, band 5 3,001–5,000, band 6 5,001–8,000,
band 7 8,001–12,000, band 8 beyond. No language-specific change: the form coverage curve (§Checks)
is close to the Galician subtitle list's [V-doc `docs/curriculum/frequency/gl.md` §Checks].

**Level to band ceiling** (the band a learner at that level is expected to own; added 2026-12-09,
review B9) *(judgement, from the cumulative targets above)*:

| Level | Band ceiling | Ranks owned | Note |
|---|---|---|---|
| A1 | 2 | ≤ 1,000 | band 1 (ranks 1–500) is the first half of A1, the first-weeks target |
| A2 | 3 | ≤ 2,000 | |
| B1 | 4 | ≤ 3,000 | |
| B2 | 5 | ≤ 5,000 | |
| C1 | 6 | ≤ 8,000 | |
| C2 | 7 | ≤ 12,000 | band 8 is always rare |

Hand-pinned lists and setting pins (§Build step 9) count as owned at their level whatever their
rank. Listening-list words (step 8) count as owned once taught. Feed pre-teaching and clip ranking
use this ceiling.

## Lessons and feed

**Lessons.** Each vocabulary concept of the map draws its words from these bands, topic-filtered by
the generator and ordered by rank inside the band (map ids unchanged; all 47 vocabulary concepts of
`docs/curriculum/it.md` are listed). **At every level**, a topic word above the listed bands is
allowed when the topic needs it, capped at 10% of a lesson's new words *(judgement)*; setting pins
(§Build step 9) are exempt from the cap.

| Concept (level) | Bands |
|---|---|
| `everyday-vocab`, `common-verbs`, `common-adjectives` (A1) | 1–2 (the top 1,000 lemmas), pinned lists first |
| `numbers-time`, `days-months-seasons` (A1) | hand-pinned lists, whatever the rank |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` (A1) | 1–3; a topic word above 2,000 is allowed only when the topic needs it |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` (A2) | 2–3, up to 4 for topic words |
| `sapere-vs-conoscere` (A2) | the two verbs are band 1; the contrast is taught by meaning, not rank |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` (B1) | 3–4 |
| `false-friends`, `confusable-verbs` (B1) | picked by contrast with the learner's native language (en, es, pt-BR and fr share many cognates; zh-Hans and hi learners meet the English-Italian pairs), then ordered by rank, bands 2–5 |
| `verbi-sintagmatici` (B1) | the verbs from bands 1–2, the place adverbs from bands 1–3; combinations chosen by the generator, ordered by the verb's rank |
| `altered-nouns` (B1) | bases from bands 1–3; the altered forms (diminutive, augmentative, pejorative suffixes) taught for recognition whatever their own rank |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` (B2) | 4–5; subtitle ranks under-count news words, so a later written companion may lift them |
| `word-building`, `nominalisation` (B2) | morphology, not a domain: bases from bands 1–4, derived words from 4–6 |
| `academic-lexicon`, `burocratese`, `synonym-precision`, `regional-italian-lexicon`, `anglicisms-and-neologisms`, `proverbs-and-references` (C1) | 5–6; anglicisms are kept even when the English-token filter would drop the form, after review |
| `connotation-and-nuance`, `rare-and-literary-lexicon` (C2) | 7–8 |

**Feed.** Clip transcripts are lemmatised with the same Morph-it lookup, accent repair, elision and
clitic rules (and the open-treebank tagger when it exists); each clip gets band shares (Okiri's own
measurement, not a copy of the list). Pre-teaching picks the clip's lemmas above the learner's band
ceiling, up to the usual limit; clip ranking prefers clips whose rare-band share fits the learner
(`lexicalProfile` and `rareShareOf` in the server code) [V-doc
`backend/supabase/functions/tests/lemmatise_test.ts`]. Discourse words of the listening list count
as known once taught, so they do not push a clip into a rare band.

## Checks

**Coverage of the primary (forms, not lemmas)** [V computed: cumulative share of the count column of
`it_full.txt` taken by the top N forms, total 247,073,874 tokens]:

| Top N forms | 100 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 | 20,000 | 50,000 |
|---|---|---|---|---|---|---|---|---|---|---|
| Token coverage | 47.0% | 67.7% | 74.7% | 80.8% | 84.0% | 87.7% | 90.6% | 92.8% | 95.1% | 97.8% |

Lemma coverage is higher at each N (see the rough lemma pass in §Targets and bands). Hapax forms:
361,398 of 798,017 [V computed].

**Known data problems.**
- **Register gaps.** Subtitles under-rank Italian institutional and everyday-service words
  (*scontrino*, *anagrafe*, *tabaccheria*: §Build step 9), hence the setting pins.
- **Accent artefacts.** 0.14% of tokens use an apostrophe for a final accent and 0.66% drop it
  (§Build step 3) [V computed]; *e'* at rank 374 is the clearest case. Unrepaired, they split
  lemmas and push accented words down.
- **Ambiguous short forms.** *e/è*-type pairs whose accentless spelling is also a word cannot be
  repaired on a form list; *è* is still rank 10, so the loss is small, but it is not measured.
- **Series skew.** English first names and words rank in the top 5,000 (§Build step 8) [V computed];
  the proper-noun and English filters are mandatory, and topic words of crime and drama series may
  be inflated [I].
- **Translated subtitles.** Most Italian subtitles are translations of English films and series [I];
  everyday particles of spoken Italian may be under-counted and calques over-counted. Pins and pool
  re-ranking correct this.
- **Lexicon gaps.** Morph-it was built from newspaper text and its README warns of gaps in everyday
  vocabulary [V]; interjections and some clitic clusters are missing (§Build steps 6–7). Missing
  forms above count 50 go to the hand-review table.
- **Clitic and lexicalised forms.** Morph-it lists some imperative-plus-clitic forms as lemmas of
  their own [V computed: *dimmi*]; the rule-based stripper overrides them.

**Cross-checks (internal, never shipped).**
- NVdB layers: every *fondamentale* word should fall within the top 3,000 lemmas; report the ones
  that do not, as the map's §3 expects A1–A2 to come from that layer [V-doc map §3]. *Alta
  disponibilità* words are excluded from the rank cross-check: they are rare in text by definition.
- SUBTLEX-IT and itWaC lemma ranks, once their terms are read and access is granted: expect high
  agreement for the top 1,000 against SUBTLEX-IT (same register) and lower against itWaC (written
  web), as French (92% against 72%) [V-doc `vocabulary-frequency-plan.md` §1.1].
- The 2016 FrequencyWords Italian list for rank stability (97.6% top-1,000 overlap, 98.0% top-5,000
  [V computed]).
- Profilo A1–B2 list spot checks of 200 random lemmas from bands 1–4, if a copy is available
  internally.

**Verified by the resolver (9 December 2026):** the CC BY-SA 2.0 legal code §4(b), the Morph-it
page's licence summary, De Mauro's NVdB presentation in *Internazionale* (layer sizes), and form
ranks in the pinned `it_full.txt` (sha256 matches the gate block).

**Verified today (9 December 2026).** FrequencyWords README licence statement and LICENSE file; the
Italian 2018 and 2016 files and the 2018 50k file (downloaded, counted, hashed); the CC BY-SA 4.0
legal code (Section 4); the Morph-it page and archive README (CC BY-SA 2.0 and LGPL, entry and lemma
counts); Stanza LICENSE (Apache-2.0); UD Italian treebank licences (ISDT and VIT CC BY-NC-SA 3.0,
ParTUT and PoSTWITA CC BY-NC-SA 4.0, TWITTIRO and Old CC BY-SA 4.0, MarkIT CC BY 4.0); spaCy
`it_core_news_sm` 3.8.0 meta (CC BY-NC-SA 3.0); wordfreq README (Italian supported, data not to be
updated). **Not verified:** Leipzig terms (anti-bot page and 403), SUBTLEX-IT terms (404), NVdB,
itWaC and Profilo terms, the Wiktionary Italian frequency-list page (429), the FrequencyWords commit
hash (GitHub API not available in this session; the sha256 pins the file instead).
