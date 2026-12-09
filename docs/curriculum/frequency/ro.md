# Romanian (ro): the frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (French) to Romanian, as `docs/languages/STANDARD.md`
§2.4 requires: the most-used words surface first, in lessons and in the feed (owner decision D4).
The concept map is `docs/curriculum/ro.md`; the readiness brief is `docs/languages/ro.md` (its §2 is
the first frequency plan; this file replaces it as the build reference and keeps its principle,
"real speech first").

**Evidence tags.** [V] read today, 9 December 2026, at the URL given; [V-doc] from the named Okiri
document; [V computed] computed today from a downloaded file, with the method stated; [I] my
knowledge, unverified. Romanian words below are single forms only (labels, morphemes, function
words, one-word lookups in the list), never example sentences.

```gate
language: ro
primary_source: FrequencyWords 2018 (hermitdave; OpenSubtitles 2018), content/2018/ro/ro_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ro/ro_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file read: MIT, for the code; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en, §1 "Share" and §4 Sui Generis Database Rights)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Stanza 1.10 (Stanford NLP), code Apache-2.0 [V: https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE read 2026-12-09], Romanian "rrt" models trained on UD_Romanian-RRT, treebank CC BY-SA 4.0 [V: https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/master/LICENSE.txt read 2026-12-09]; the model-weight licence is assumed to follow the treebank [I]; run server-side only. Fallback: spaCy ro_core_news_sm 3.8.0, CC BY-SA 4.0, trained on UD Romanian RRT v2.8 and RONEC (MIT) [V: spacy-models meta/ro_core_news_sm-3.8.0.json read 2026-12-09]
version_pin: master branch file fetched 2026-12-09; 1,228,691 lines; 15,199,764 bytes; sha256 a0d0993701e251e91b9047753b6032be751217a5aaba36ed879163e020e33ded; 332,647,782 running tokens [V computed]
```

---

## Sources

The readiness brief (§2.1) ranks Okiri's own pool captions first, then OpenSubtitles, then the
CoRoLa oral component [V-doc `docs/languages/ro.md` §2.1]. None of the first three can be the gated
primary today: the pool counts do not exist yet, the raw OpenSubtitles text has no formal licence
(OPUS asks only for a link and a citation [V, below]), and CoRoLa is queried through its platform
under provider protocols, with counting rights still to confirm [V-doc, itself V secondary]. The
primary must be a list whose licence was read today and allows commercial use and derivatives.
FrequencyWords is that list, and it is derived from the same OpenSubtitles text the brief wanted as
its volume source.

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `ro_full.txt`** (hermitdave, GitHub) | Word **forms** with counts, lower-cased, no lemmas; hyphenated clitic clusters kept as single forms | OPUS OpenSubtitles 2018, Romanian subtitles | 1,228,691 lines, 332,647,782 tokens [V computed: sum of the count column]; `ro_50k.txt` (50,000 lines) also exists; a 2016 `ro_full.txt` has 804,914 lines [V: both downloaded] | **CC BY-SA 4.0** for content, MIT for code | [V] README and LICENSE read, file downloaded and hashed | **Primary**, after lemmatisation (§Build) |
| **OPUS OpenSubtitles v2018, Romanian monolingual text** (`mono/ro.txt.gz`) | Running text to lemmatise in context | 205,322 subtitle documents | 1,306,354,245 tokens [V: OPUS API, `corpus=OpenSubtitles&source=ro&version=v2018`] | No licence stated; the OPUS page asks users to link to opensubtitles.org and cite Lison and Tiedemann (2016) [V: https://opus.nlpl.eu/legacy/OpenSubtitles-v2018.php] | [V] statistics and attribution request read; not downloaded | **Cross-check internal**: a sample is lemmatised in context to build the form-to-lemma split ratios (§Build step 6); counts only, never shipped |
| **Okiri pool captions** (Romania and Moldova: TVR, Pro TV, Digi24, Teleradio Moldova, Pro TV Chișinău, creators) | What learners actually hear, with country per clip | Okiri's own counts | Target ≥ 2M running words [V-doc `docs/languages/ro.md` §2.1] | Okiri's own counts (`okiri-own`); storing transcripts needs a terms review [V-doc `vocabulary-frequency-plan.md` §1.1] | [I] not built | **Long-term re-ranking source**; may become the primary in a later revision of this file |
| **CoRoLa** (RACAI and IIT, Romanian Academy), oral and written components | Lemmatised, tagged reference corpus; oral part is broadcast and spoken Romanian | Written and about 152 hours oral [V-doc `docs/languages/ro.md` §2.1, itself V secondary] | Large [I] | IPR-cleared under provider protocols; query through the platform [V-doc]; reuse terms for derived counts not read [I] | Site reachable today, terms not found [V: https://corola.racai.ro/ returned 200] | **Cross-check internal** only (spot checks of lemma ranks), never shipped |
| **Leipzig Corpora Collection**, Romanian | Form lists from 10k up to 1M sentences | Web, news, Wikipedia [I] | Not measured | CC BY 4.0 according to Wiktionary [V: https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/Romanian]; the Leipzig download and terms pages are behind an anti-bot (Anubis) challenge, which I did not get around | Not verified at source | **Cross-check internal**; could be promoted to a written companion once its licence is read at the source |
| **FineWeb-2 `ron_Latn`** (Hugging Face) | Web text to count, written register | Common Crawl | Large [I] | ODC-By [V: Hugging Face API `datasets/HuggingFaceFW/fineweb-2`, `license:odc-by`]; underlying web pages keep their own rights [I] | [V] licence tag; not downloaded | **Companion** for the written profile and for ranks beyond about 12,000 (reading difficulty only) |
| **Romanian Wikipedia** | Encyclopedic text | 551,181 articles [V-doc `docs/languages/ro.md` §2.1] | — | CC BY-SA 4.0 [I] | [V-doc] | **Cross-check internal** for written and academic words (B2–C1) |
| **Common Voice `ro`** | Read sentences with audio | Volunteer read speech | 25 validated hours [V-doc `docs/languages/ro.md` §2.1] | CC0 [V-doc] | [V-doc] | **Rejected** for ranking (read prompts); used for ASR tests |
| **wordfreq** (Robyn Speer) | Zipf form frequencies | Romanian from 3 sources: Wikipedia, subtitles, web (OSCAR) [V: README language table] | "small" list only (not "Large") [V] | Data CC BY-SA 4.0, code Apache-2.0 [V: README] | [V] README; not updated ("the data is unlikely to be updated again") [V] | **Rejected** (sunset, forms only, its subtitle part overlaps the primary) |
| **dexonline** (inflected forms, definitions) | Full-form lexicon that would help lemmatisation | Romanian dictionaries | — | Definitions GPL v2 or later, code AGPL-3.0, and an explicit ban on automatic extraction or use of its data sets without prior written consent [V: https://dexonline.ro/licenta] | [V] | **Rejected** for the build unless dexonline gives written consent; manual look-ups by reviewers only |
| **SUBTLEX-style Romanian list** | — | — | — | — | None known to me [I] | n/a |

**Why FrequencyWords is the primary.** (1) Its licence was read today and is on the allowed list.
(2) It is subtitle text, the register closest to the feed, and the brief already chose
OpenSubtitles as the volume source. (3) It is large: 332.6M counted tokens, comparable to the
316M words behind French Lexique 4.15 [V-doc `vocabulary-frequency-plan.md` §1.1], so ranks stay
reliable far past C1 (§Targets). (4) It is Romanian: the spoken particles *hai*, *gata*, *păi*,
*deci* rank 176, 246, 346 and 114, and the spoken demonstrative *ăsta* (145) outranks *acesta*
(270) [V computed: rank lookup after cedilla merging]. Its weaknesses are forms only, a cedilla and
missing-diacritic problem, and subtitle artefacts (§Checks); the build handles all three.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], which analysed the same CC BY-SA 4.0 text.
The legal code was read again today [V: §1 "Share" and §4 Sui Generis Database Rights, at the
legal-code URL in the gate block].

- **Server-side ranking (case A).** The lemma rank lives in Supabase `word_frequency`, hidden from
  clients by RLS. Clients receive "teach these words next" and per-clip band shares. Nothing is
  shared, so share-alike is not triggered [V CC BY-SA 4.0 legal code, creativecommons.org, read 2026-12-09: §3(b) applies "if You Share Adapted Material You produce", and §1(k) defines Share as providing material to the public; that Okiri's server-side use is not Sharing is my inference, [I], as in the French
  plan]. Attribution is still given.
- **Bundled rank file (case B).** If a lemma-rank table (lemma, rank, band, part of speech, form to
  lemma map) ships in the app, that file, and only that file, is released under CC BY-SA 4.0: credit
  Hermit Dave's FrequencyWords and OPUS OpenSubtitles 2018 (Lison and Tiedemann 2016, with a link
  to opensubtitles.org as OPUS asks [V]), state the version pin above, link the licence, say it was
  modified (cedilla-normalised, diacritic-restored, clitic-split, lemmatised, filtered, re-ranked),
  and publish the same TSV at a public URL, DRM-free [I, application of the verified clauses]. The
  form-to-lemma map comes from a CC BY-SA model, so a CC BY-SA release of the file also satisfies
  any claim the UD treebank licence could have on it [I].
- **Glosses stay separate.** Okiri's glosses, example sentences and lesson JSON live in a separate
  file keyed by lemma, never as extra columns in the CC BY-SA table, so the share-alike boundary
  stays around the rank file [V-doc `vocabulary-frequency-plan.md` §1.2, case D].
- **Credits entry.** About → Credits: "Romanian word frequencies: FrequencyWords by Hermit Dave
  (CC BY-SA 4.0), from OpenSubtitles 2018 via OPUS (opensubtitles.org); lemmatised with Stanza
  (Stanford NLP) and the UD Romanian RRT treebank (CC BY-SA 4.0)". Add "FineWeb-2 (ODC-By)" only if
  its counts are blended into a shipped file.
- **The lemmatiser.** Stanza runs on the build machine only and is not shipped; Apache-2.0 places no
  share-alike duty on its output [I].
- **Upstream chain risk.** OpenSubtitles carries no formal licence [V: OPUS page states only an
  attribution request]. Counts are facts, but the lawyer's question in
  `vocabulary-frequency-plan.md` §1.5 applies to Romanian too.
- **Never shipped:** CoRoLa ranks, the raw OPUS text and its in-context split ratios as text,
  dexonline data, and the Leipzig list until its licence is read at the source.

## Build

Script: the shared builder (`ios/tools/build_frequency_resource.py` pattern) with a Romanian
plug-in. Input pinned by the sha256 in the gate block; the build fails if the hash differs.

1. **Read** `ro_full.txt` as `form count`. Forms are lower-cased; 0.14% of tokens are in forms that
   are not purely alphabetic (digits, dots as in *dl.*) [V computed: regex over the form column],
   and those are dropped except listed abbreviations.
2. **Normalise the letters** (Unicode NFC first):
   - **Cedilla to comma below.** *ş ţ* (U+015F, U+0163) become *ș ț* (U+0219, U+021B). The list is
     mostly cedilla: 24,729,956 tokens in forms with a cedilla letter against 1,965,242 with a
     comma-below letter [V computed]. Without this merge, *şi* and *și* are two entries.
   - **Tilde artefact.** *ã* is a legacy encoding of *ă* (*sã* ranks about 920); map *ã* to *ă*.
     It touches 0.06% of tokens [V computed].
   - **Older î spelling.** *î* inside a word (*cînd*, *pînă*, *sînt*) maps to the current *â* form
     for counting (the DOOM3 norm, map `older-spellings`) [V-doc map header, itself I]. The older
     forms are rare here: *sînt* 18,202 against *sunt* 2,135,542; *cînd* 9,856 against *când*
     900,979 [V computed].
3. **Restore missing diacritics.** Many subtitles were typed without diacritics (map
   `texting-without-diacritics`). The unmarked forms *sa*, *si*, *in*, *asa* carry 14.6%, 18.8%,
   10.5% and 19.4% of their pair's tokens [V computed: unmarked count over unmarked plus marked,
   e.g. *sa* 1,344,576 against *să* 7,859,247]. Rules [I]:
   - an unmarked form that is **not** itself a Romanian word (*asa*, *dupa*) goes to its marked
     form; *si* is also a DOOM word (the musical note), but that sense is ignored by rule and *si*
     goes to *și* directly;
   - an unmarked form that **is** also a word (*sa* the possessive, *ca* "as", *in* "flax",
     *fata* and *fată*) is split by the ratio measured in context on the OPUS sample (step 6),
     and flagged for review in the top 5,000;
   - the check uses the lemmatiser's own lexicon, never a guess.
4. **Split clitic clusters at the hyphen.** Hyphenated forms are 247,529 entries and 13,440,108
   tokens (4.0%); after the cedilla merge the ten most frequent are *s-a*, *nu-i*, *să-l*, *să-ți*,
   *m-am*, *să-i*, *n-am*, *să-mi*, *mi-a*, *s-o*, with *l-am* 11th, *într-o* 13th and *du-te*
   15th [V computed, re-run 9 December 2026 by the review resolver]. Each part counts toward its own lemma: the clitic
   (*s-* to *se*, *m-* to *mă*, *l-* to *el* or the object clitic lemma chosen in the build, *n-* to
   *nu*), the auxiliary or verb, and *într-* to *în* plus *un*. Imperative plus clitic (*du-te*)
   counts toward the verb and the pronoun. The spoken contractions the A1 concept
   `high-frequency-spoken-forms` teaches (*e*, *nu-i*, *n-am*) keep a display row for the
   spoken-form table, linked to their lemmas; the regional *îs* (form rank 12,025 [V computed
   9 December 2026]) keeps one for the C1 concept `regional-morphology-recognition` only.
5. **Article and case endings** are removed by the lemmatiser, never by a suffix cut: *-ul*, *-lui*,
   *-le*, *-a*, *-i*, *-lor* also end many stems [V-doc map §3, itself I]. The genitive-dative
   and vocative forms (*doctore*, *căpitane* in the top 1,000 [V computed]) count toward the noun.
6. **Lemmatise in context, then apply to the form list.** A bare form list cannot decide
   ambiguous forms (*a* is article, preposition, auxiliary and the infinitive marker; *o* is
   article, clitic and the future marker in *o să*; *mai* is the adverb and the month; *e* is the
   verb and a letter) [I]. So: run Stanza on a fixed random sample of the OPUS v2018 Romanian
   monolingual text (target 20M tokens, seed recorded), measure for each frequent form the share
   of each lemma, and split the FrequencyWords count by those shares. Forms not seen in the sample
   take Stanza's analysis of the bare form and are flagged if it is ambiguous. Sum counts by lemma.
7. **Filters.**
   - **Proper nouns.** Names from dubbed films and series rank high: *john* 613, *sam* 695,
     *michael* 846, *george* 906, *harry* 1,273 [V computed]. Drop proper nouns tagged PROPN in
     context and a reviewed name list; keep Romanian place names needed by topics.
   - **Subtitle credits.** *traducerea* (40,545), *adaptarea* (33,379), *sincronizarea*,
     *subtitrare* and *subtitrarea* come from credit lines [V computed counts; I for the cause]:
     their counts are reduced to the in-context share outside credit lines measured in step 6.
   - **Low counts.** Keep forms with count ≥ 3: 462,258 of 1,209,048 merged forms; 586,005 are
     hapaxes [V computed after step 2].
   - **Not Romanian.** Italian, Spanish and French look-alikes and English words left in subtitles
     are dropped unless the lemmatiser's lexicon or a reviewer confirms them (the Romance
     contamination check of the brief §2.3) [V-doc]; English loans used in Romanian stay
     (`anglicisms-in-work-speech`, `technology-internet-vocab`).
8. **Hand-pinned lists** (forced into band 1 or 2 whatever their count) [V-doc
   `docs/languages/ro.md` §2.2]:
   - numbers with both genders (*doi* 207 and *două* 197; *unu*, *una*) and *de* after 20, the
     hundreds and *mie*; the spoken teens (*unșpe*, *doișpe*, *paișpe*) are pinned for listening
     although subtitles almost never write them (*unșpe* 49 occurrences, *paișpe* 22 [V computed]);
   - weekdays and months: *luni* ranks 445 but *marți* 4,526, *miercuri* 4,763 and *ianuarie*
     6,550 [V computed], so the pin matters (`days-months-seasons`);
   - personal pronouns and the clitic series, the polite *dumneavoastră*;
   - particles *hai*, *gata*, *păi*, *lasă*, *deci* (`hai-gata-and-other-particles`);
   - greetings and thanks, including *mersi* (604) next to *mulțumesc* (106) [V computed].
9. **Variety.** Moldovan everyday words (`romania-moldova-lexical-variation`) are not separated by
   this list (subtitle country is not recorded) [I]; they get ranks from the pool captions, tagged
   by country, once those exist, and until then a reviewed pin list for recognition.
10. **Blend** (later). Ranks beyond about 12,000 for reading come from FineWeb-2 lemma counts,
    scaled to the subtitle curve; when pool captions reach 2M words, re-rank with them (spoken
    first) and record the change here.

**Version pin.** The gate block's file hash, plus the Stanza version, the model package
(`ro`, `rrt`), the OPUS sample seed and the build date, written in the build output header.

## Targets and bands

**Cumulative lemma targets** (default, curriculum-map D5, and the map's §3 [V-doc]): A1 1,000;
A2 2,000; B1 3,000; B2 5,000; C1 8,000; C2 12,000. Romanian keeps the default: no open CEFR-levelled
Romanian word list is known (Nivel prag's inventory was not read) [V-doc map §3, itself I], and
the default keeps cross-language comparison simple.

**What the primary can rank.** The form at rank 8,000 has 2,594 occurrences, at 12,000 1,504, at
20,000 735 [V computed after cedilla merging]. After lemmatisation every rank up to C2 rests on
hundreds of occurrences at least, so no companion is needed for ranking up to 12,000 [I, inferred
from those counts]. FineWeb-2 serves only the written profile.

**Band edges** (default, the same as French):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ro.bandEdges`. Band 1 is ranks 1–500,
band 2 501–1,000, band 3 1,001–2,000, band 4 2,001–3,000, band 5 3,001–5,000, band 6 5,001–8,000,
band 7 8,001–12,000, band 8 beyond. No language-specific change [I].

## Lessons and feed

**Lessons.** Each vocabulary concept of the map draws its words from these bands, topic-filtered by
the generator and ordered by rank inside the band (map ids unchanged). This table is the single
authority for bands: the notes' Form lines point here.

| Concept (level) | Bands |
|---|---|
| `everyday-vocab`, `common-verbs`, `common-adjectives` (A1) | 1–2 (the top 1,000 lemmas), pinned lists first; nouns with gender and plural, verbs with group and participle (map) |
| `numbers-time`, `numbers-gender-and-de`, `days-months-seasons` (A1) | hand-pinned lists, whatever the rank |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` (A1) | 1–3; a topic word above 2,000 is allowed only when the topic needs it |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` (A2) | 2–3, up to 4 for topic words |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` (B1) | 3–4 |
| `false-friends`, `confusable-verbs` (B1) | picked by contrast (per native language for false friends), then ordered by rank; mostly bands 1–4 |
| `romania-moldova-lexical-variation` (B1) | reviewed pin list until pool captions give country-tagged ranks; the other country's member of each pair is recognised |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `anglicisms-in-work-speech` (B2) | 4–5, with the FineWeb-2 written rank for news and institutional words |
| `academic-lexicon`, `synonym-precision` (C1) | 5–6, written rank first for `academic-lexicon` |
| `proverbs-and-references`, `word-origins` (C1) | not banded: proverbs and references chosen by how often they are met in media (attested in pool captions or OpenSubtitles, [V-att]); origins chosen for sort tasks |
| `connotation-and-nuance`, `rare-and-literary-lexicon` (C2) | 7–8 |

**Lexical concepts outside the vocabulary category** (phrasing, register and two grammar
concepts that are mostly word lists):

| Concept (level) | Rule |
|---|---|
| `hai-gata-and-other-particles` (A2), `spoken-fillers` (B1) | pinned list (*hai*, *gata*, *păi*, *lasă*, *ba*, *deci*, *adică* …), forced into bands 1–2, introduced at the concept's level |
| `vreun-and-ori-indefinites`, `adjectival-article-cel` (A2) | the forms themselves, bands 1–3 by rank (*orice* 203, *cel* 122 [V computed 9 December 2026]) |
| `idioms` (B1), `verb-noun-collocations` (B2), `idiomatic-fluency` (C1), `slang-and-youth-language` (C1) | only items attested in pool captions or OpenSubtitles ([V-att], corpus named), whose content lemmas fall within the bands of the level (B1: up to band 4; B2: up to 5; C1: up to 6), checked by hand in dexonline; never items written from memory |
| `diminutives-in-speech` (B1) | counted toward the base lemma's band; a diminutive is taught only if its base is already in the learner's bands |
| `informal-messages` (A2) | chat abbreviations from a reviewed pin list, attested in pool captions or comments ([V-att]) |

The spoken-form table (top 200 lemmas with their reduced forms) feeds `high-frequency-spoken-forms`
and is reviewed per the brief §2.2 [V-doc].

**Feed.** Clip transcripts are lemmatised with the same pipeline (cedilla merge, diacritic
restoration, hyphen split, Stanza); each clip gets band shares (Okiri's own measurement, not a copy
of the list). Pre-teaching picks the clip's lemmas above the learner's band ceiling, up to the usual
limit; clip ranking prefers clips whose rare-band share fits the learner (`lexicalProfile` and
`rareShareOf` in the server code) [V-doc `backend/supabase/functions/_shared/difficulty.ts`,
`backend/supabase/functions/tests/lemmatise_test.ts`].

## Checks

**Coverage of the primary (forms, not lemmas)** [V computed: cumulative share of the count column of
`ro_full.txt`, after lower-casing and merging cedilla forms, taken by the top N forms; total
332,647,782 tokens]:

| Top N forms | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 | 20,000 |
|---|---|---|---|---|---|---|---|---|
| Token coverage | 66.2% | 73.2% | 79.2% | 82.4% | 86.0% | 89.1% | 91.5% | 94.0% |

Lemma coverage will be clearly higher at each N, since Romanian spreads one lemma over many forms
(article, case, verb endings, clitic clusters) [I]. Compare French Lexique lemmas: 88.5% at 1,000
[V-doc `vocabulary-frequency-plan.md`]; the Romanian lemma figures are computed after the build.

**Known data problems.**
- **Cedilla letters** dominate (step 2) [V computed]; without the merge, every *ș/ț* word splits.
- **Missing diacritics** in a sizeable minority of subtitles (step 3) [V computed]; *sa*, *ca*,
  *in* collide with real words.
- **FrequencyWords counts fewer tokens than OPUS lists** (332.6M against 1,306.4M for v2018
  Romanian) [V computed and V]; the cause (deduplication, a subset of files, or the token count
  definition) is unknown [I]. Ranks, not absolute counts, are used.
- **Dubbed and translated material.** Most subtitles translate English films; names and
  translated idioms are inflated, spoken Romanian particles and Moldovan words may be
  under-counted [I]. Pins and pool re-ranking correct this.
- **Credit lines** inflate *traducerea*, *adaptarea* and similar (step 7) [V computed counts].
- **Ambiguous short forms** *a*, *o*, *e*, *mai*, *sa* need the in-context split (step 6).

**Cross-checks (internal, never shipped).**
- The 2016 FrequencyWords Romanian list (804,914 forms) [V: downloaded] for rank stability: expect
  high agreement in the top 1,000.
- CoRoLa spot checks of 200 random lemmas from bands 3–6 (written and oral), once the build exists.
- FineWeb-2 lemma ranks against the subtitle ranks: expect lower agreement for written words, as
  French (92% subtitle-to-subtitle against 72% subtitle-to-books) [V-doc
  `vocabulary-frequency-plan.md` §1.1].
- Leipzig Romanian list, once its licence is read at the source.

**Verified today (9 December 2026).** FrequencyWords README licence statement and LICENSE file; the
Romanian 2018 `ro_full.txt` (downloaded, counted, hashed), `ro_50k.txt` and the 2016 `ro_full.txt`
(downloaded, lines counted); CC BY-SA 4.0 legal code; OPUS OpenSubtitles v2018 Romanian statistics
(API) and the attribution request (legacy page); Stanza LICENSE (Apache-2.0) and its Romanian
model list (`resources_1.10.0.json`: `rrt`, `nonstandard`, `simonero` lemma models); UD_Romanian-RRT
LICENSE (CC BY-SA 4.0); spaCy `ro_core_news_sm` 3.8.0 meta (CC BY-SA 4.0, sources); wordfreq README
(Romanian small list, CC BY-SA 4.0 data, sunset); FineWeb-2 licence tag (ODC-By); dexonline licence
page (GPL definitions, AGPL code, scraping and data-set ban); Wiktionary's Romanian frequency-list
page (Leipzig as CC BY 4.0). **Not verified:** Leipzig terms at the source (anti-bot page), CoRoLa
reuse terms, Stanza model-weight licence, Romanian Wikipedia licence (taken as CC BY-SA 4.0 [I]).
