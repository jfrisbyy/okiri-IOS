# Vocabulary frequency plan: the most-used words first

**Status:** draft for owner review, 7 December 2026. It answers decisions D4 and D5 in
`curriculum-map.md` §4:
- **D4.** The most-used words must surface first, in both full lessons and the For you feed.
- **D5.** The accepted vocabulary targets are about 1k, 2k, 3k, 5k and 8k+ lemmas, plus a C2
  figure.

**What this is.** This document covers four things:
- which French frequency list to use, and what its licence obliges Okiri to do;
- what the list says about how much French the most common words cover;
- an audit of the words Okiri's content teaches today;
- a file-by-file plan for how the engine should use word frequency.

Section 4 explains in plain language what "vocabulary targets" means.

**What this is not.** It contains no new French. The word lists in §2 are lemmas taken from a
published frequency list, sorted and checked against the app. That is classification, not
authoring (`workplan.md`). Any meaning, example or item written for these words goes through
the authoring pipeline.

**Verification labels.** **Verified** means I read the primary page or file in this session.
**Inferred** means my own reasoning or a secondary source. Licence reasoning is not legal
advice. §1.5 lists what a lawyer should confirm before launch.

---

## Summary

- **Recommended resource: Lexique** (New & Pallier, lexique.org), **CC BY-SA 4.0**. It is the
  only credible French list that has both a commercial-compatible licence and lemmas.
  - **Primary source:** Lexique 4.15. Its frequencies come from a 316-million-word subtitle
    corpus.
  - **Written-French profile:** the Lexique 3.83 book frequencies, used for reading.
  - **Fallback:** Lexique 3.83's 50-million-word film-subtitle frequencies. These are the
    SUBTLEX-FR-style counts from New et al. (2007).
  - **FLELex** is the best fit for CEFR levels, but it is **NonCommercial**. Ask its authors
    for a commercial licence. Do not depend on it.
- **What share-alike means for Okiri.**
  - **Ordering teaching by rank releases nothing.** Using a rank on the server, to order what
    Okiri teaches, is use and not sharing, so share-alike is not triggered.
  - **Shipping the rank file triggers it, but only for that file.** If the derived rank file
    is bundled in the app, that one file must carry CC BY-SA 4.0 and an attribution. The app
    code, the lessons, Okiri's own glosses and the backend do not have to be released.
  - **Recommendation:** bundle the file and comply. Publish it openly as well. §1.2 gives the
    details.
- **How much French the top words cover** (Lexique 4.15 subtitles, lemmas, proper nouns
  excluded):

  | Top lemmas | Share of spoken French covered |
  |---|---|
  | 500 | 83% |
  | 1,000 | 88.5% |
  | 2,000 | 93% |
  | 3,000 | 95% |
  | 5,000 | 97% |
  | 8,000 | 98.4% |

  95% of spoken French takes about 3,000 lemmas and 98% about 6,900. Written French (books)
  needs about twice as many: 95% takes about 5,800 lemmas.
- **What the app has today.**
  - **Taught as an item headword:** 420 of the top 1,000 lemmas, and 305 of the top 500.
  - **Appearing anywhere in `FoundationContent.json`:** 583 of the top 1,000.
  - **Missing from the lesson content:** 412 of the top 1,000, after removing 5 data
    artefacts. 105 of these are in the top 500.
  - **Missing from all bundled content:** 356 of the top 1,000 (77 in the top 500), after
    also counting the reading, listening and idiom data in `Models/*.swift`.
- **Rare words taught early.** 9 A1 lemmas and 18 A2 lemmas that are taught as headwords fall
  outside the top 5,000. Most are deliberate survival vocabulary (*boulangerie*, *guichet*,
  *aller-retour*) and should stay. §2.5 lists them.
- **Engine plan.**
  - **New pieces:** a bundled rank table, a pure `WordFrequency` service and a
    `VocabularyModel` that estimates how many words the learner knows.
  - **Seven changes:**
    - order new items by rank;
    - weight vocabulary concepts by frequency;
    - draw quick checks from frequent words the learner has not yet proven;
    - add a "top 500 word" badge to tap-to-learn;
    - pre-teach the most frequent unknown words in a clip;
    - rank clips by known-word coverage;
    - keep Talk and Text scenes inside a lexical ceiling.
  - **Constants:** 22 new `Tuning` entries (§3.9). The per-level targets entry holds six
    values.
- **Data problem found in Lexique 4.15.** For 163 common word forms, the per-row frequencies
  add up to less than half of the form's total. The worst cases are *la* (67 per million
  instead of 14,962) and *ma* (0.7 instead of 2,218). The build script must repair this
  (§2.6), and the maintainers should be told.

---

## 1. Resource choice and licence

### 1.1 Candidates

| Resource | What it gives | Corpus | Licence | Status | Fit for Okiri |
|---|---|---|---|---|---|
| **Lexique 4.15** (lexique.org, Nov 2026) | 190,000 word forms, each with lemma, part of speech, gender, number, verb features, IPA, syllables, prevalence, **FreqMot** (form and part of speech per million), **FreqLemme**, **FreqOrtho** and contextual diversity | 316M words of film, TV and documentary subtitles from 65,317 documents. Taken from OPUS OpenSubtitles 2018, tagged with Cordial, cleaned against Lexique 3, Dicollecte and Lefff | **CC BY-SA 4.0** | **Verified**: the homepage, the README in the zip, the licence text in the zip, and the Lexique 4 paper bundled in the zip (corpus and column definitions) | **Best fit.** Lemmatised, spoken-like (matching the feed), with syllable counts for speech rate. Has a data defect (§2.6) |
| **Lexique 3.83** | About 140,000 forms, with lemma, part of speech, phonology, syllables, and **film** and **book** frequencies | Films: about 50M words of subtitles (New, Brysbaert, Véronis & Pallier 2007), effectively SUBTLEX-FR. Books: about 15M words | **CC BY-SA 4.0** | **Verified**: the README and licence file in the zip | **Fallback**, and the only lemma list here with a written-French frequency, needed for reading |
| **SUBTLEX-FR** | Subtitle word frequencies for French | About 50M words, 9,474 films and series (2007) | Distributed through Lexique; no separate licence found | *Inferred*: it is the source of Lexique 3's film frequencies. Lexique 3's README cites the 2007 subtitle paper; no stand-alone download page was found | Covered by Lexique 3.83 |
| **FLELex** (CENTAL, UCLouvain; LPL Aix-Marseille; EarlyTracks) | Lemma frequency **per CEFR level** (A1–C2), from FFL textbooks and graded readers. 14,236 lemmas (TreeTagger version, with a Beacco-derived level column) or 17,871 with multiword expressions (CRF version) | FFL textbooks and simplified readers | **CC BY-NC-SA 4.0**. The page says "Feel free to download and use FLELex for your own research or teaching" | **Verified**: the download page, read through a fetch tool, because direct curl was reset by the proxy | **Ideal for level tagging, but NonCommercial.** A paid app needs written permission. EarlyTracks is a company, so a commercial licence may be obtainable (*inferred*) |
| **FrequencyWords** (hermitdave, GitHub) | Word **forms** with counts, French included (`content/2018/fr/fr_full.txt`, 834,768 lines) | OPUS OpenSubtitles 2016 and 2018, raw tokens, no lemmas, no cleaning | **CC BY-SA 4.0** for content, MIT for code | **Verified**: the README, the LICENSE file and the French file, downloaded | Not lemmatised: *suis*, *est* and *sont* are separate entries. Useful only as a cross-check (§2.2) |
| **wordfreq** (Robyn Speer) | Form frequencies (Zipf scale) for about 40 languages, French included | Subtitles (OpenSubtitles 2018, SUBTLEX), news, Google Books, web (OSCAR), Twitter and others, up to about 2021 | Code under Apache 2.0, data under **CC BY-SA 4.0** | **Verified**: the README | **Not recommended.** It is no longer updated (the README says the data is "unlikely to be updated again"), not lemmatised, and the author asks that it not be converted to CSV, because attribution gets stripped |
| **Wiktionary frequency lists** (en.wiktionary, `Frequency_lists/French`) | Links to a top-20k subtitle list, a Leipzig 10k list, the Kelly project lists and others | Various | Wiktionary text is CC BY-SA. The linked lists vary: Leipzig is listed as CC BY 4.0, Kelly as CC BY-NC-SA 2.0 | **Verified**: the page. The linked lists were not opened | A directory, not a source. The French Wiktionary page returned 429 |
| **Leipzig Corpora Collection** (French) | Word-form frequency lists from 10k up to 1M sentences, web and news | Web and news text | CC BY 4.0, per Wiktionary | **Not verified**: the download page is behind an anti-bot challenge, which I did not get around | Forms only, written news register. A possible licence-light cross-check |
| **OPUS OpenSubtitles** (the raw corpus) | Parallel subtitles | opensubtitles.org | No formal licence. OPUS asks users to cite Lison & Tiedemann (2016) and to link to opensubtitles.org | *Inferred* from a web search summary. The OPUS page returned 404 | Okiri would use counts derived from it (through Lexique), not the text |
| **Lonsdale & Le Bras, *A Frequency Dictionary of French*** (Routledge 2009) | Top 5,000 lemmas, with examples | 23M words, spoken and written | All rights reserved | From `curriculum-map.md` §7 | Internal checking only. Never ship it |
| **Okiri's own clip pool** | Counts from the transcripts the pool already processes | YouTube captions | Okiri's own counts. Storing transcripts needs a terms review (`backend-clip-pool.md`, open question 4) | *Inferred* | **Long-term fallback**, and the best match to what learners actually hear in the feed |

**Rank agreement between sources (computed).**
- About 92% of Lexique 4.15's top 1,000 lemmas are also in the top 1,000 of Lexique 3.83's
  2007 subtitle corpus, so the subtitle rankings are stable.
- Only about 72% are also in the top 1,000 of the book corpus. Spoken and written French
  differ, and the feed is spoken.

### 1.2 What share-alike means if a derived list ships inside a commercial app

The CC BY-SA 4.0 clauses below were read in the licence text bundled with Lexique, together with
Creative Commons' own FAQ (**verified**).

**What the licence allows.** Commercial use is allowed. Unlike FLELex, CC BY-SA has no
NonCommercial term.

**What triggers share-alike.** Share-alike (§3(b)) applies only when Okiri **shares**
**Adapted Material**.
- **"Share"** means providing material to the public (§1(k)). Shipping a file in an app on the
  App Store is sharing. Running a query on Okiri's own server is not.
- **"Adapted Material"** is material derived from the licensed work in a way that needs
  permission under copyright or similar rights (§1(a)). That includes the database right.
- **The FAQ confirms this.** "the condition only applies if a work is modified and if the work
  is shared publicly", and CC licences "never require a reuser … to make the original work or
  resulting works … publicly available".

**The database right (§4).** Lexique is made in France, so the EU *sui generis* database right
may apply. Under §4, extracting and sharing "all or a substantial portion" of the database
requires attribution. If Okiri puts a substantial portion inside a database of its own, then
"the database … (but not its individual contents) is Adapted Material", and share-alike
applies to it. The FAQ adds: "this does not require you to ShareAlike any copyright or other
rights you have in the individual contents of the database." It also says no bright line
defines "substantial", that the test is both quantitative and qualitative, and that "several
insubstantial portions can add up to a substantial portion".

**Facts are not covered.** The FAQ says "purely factual data … would not" be subject to
copyright, and "use of the facts and ideas embedded within the contents will not require
attribution (or compliance with other applicable license conditions)". It makes an exception
when the use reproduces protected structure.

How this applies to each way Okiri could use the list:

| Use | Is anything shared? | What Okiri must do | Confidence |
|---|---|---|---|
| **A. A rank used only to order teaching**, held server-side (Supabase `word_frequency`, which RLS already hides from clients). Clients receive only "teach these words next" or per-clip band shares | No: the list is used, not distributed. A curriculum *ordered by* frequency is not a copy of the database | **Nothing is required.** Attribution is still good practice, and the Lexique README asks that derivative works cite the papers | *Inferred* from §1(a), §1(k) and §3(b) plus the FAQ text quoted above. **High** for copyright. **Medium** for the database right, if clients eventually receive ranks for thousands of lemmas through per-clip payloads ("insubstantial portions add up") |
| **B. A derived rank table bundled in the app** (lemma, rank, band, part of speech, a form-to-lemma map, syllable counts) | Yes. A substantial portion of the database goes to every user | **Release that file, and only that file, under CC BY-SA 4.0.** Credit New, Pallier et al. and cite the Lexique 4 paper and the version. Link the licence. Say that it was modified (repaired, normalised, re-ranked). Apply no measure that stops users from exercising the licence on it. Recommended: also publish the same file at a public URL, DRM-free | **Verified** for the obligations (§3(a), §3(b), §4). *Inferred* for the application |
| **C. Showing one word's rank in the UI** ("one of the 100 most common words") | One fact at a time | Nothing on its own, and already covered by B | *Inferred* |
| **D. Okiri's lesson content** (`FoundationContent.json`), glosses, example sentences, app code, backend, learners' data | Not derived from Lexique. Choosing which words to teach by using a fact is not adapting the database | **Nothing needs releasing.** Keep Okiri's glosses in a **separate file** keyed by lemma, not as extra columns in the CC BY-SA table. The share-alike boundary then stays around the rank file only | *Inferred*. Keeping the files separate is the safe pattern either way |

**What must be released under share-alike (case B):** the derived rank and lemma file. That
includes any repaired or filtered version of it.

**What need not be released:**
- the app binary and source;
- the lesson JSON;
- the glosses and examples written by the pipeline;
- the backend;
- the clip pool and its derived features (per-clip band shares are Okiri's own measurements);
- all user data.

**DRM.** CC licences forbid applying "effective technological measures" that restrict the
licensed rights (§2(a)(5)(C) and §3(b)(3)). App Store distribution encrypts the app. The FAQ
says this is not a violation when the same file is also available DRM-free elsewhere. Its
example is an upload to your own site, later streamed through an app that applies DRM.
- **Inferred:** FairPlay encrypts the executable, not resource files.
- **Either way:** publishing the derived TSV at a public URL, under CC BY-SA, is cheap
  insurance.

**FLELex (CC BY-NC-SA 4.0).** "NonCommercial" restricts the *use*, not only the sharing. A paid
app using FLELex levels, even only on the server, needs the licensor's permission (*inferred*
from the NC definition, not tested). Ask CENTAL for a commercial licence. If it is granted,
FLELex's per-level distributions are the best source for tagging the A1–C2 band of each word.

### 1.3 Recommendation

1. **Primary:** Lexique 4.15. Use lemma frequencies built from FreqOrtho, re-split by FreqMot
   (the repair in §2.6), with the normalisations listed in §2.1. Pin the version in the build
   script and in the attribution.
2. **Companion:** Lexique 3.83 book frequencies. Use them for reading difficulty and the
   written-French coverage target. They come from the same licensors and licence, so the
   attribution is combined.
3. **Fallback:** if a later Lexique 4 release breaks the frequencies, use Lexique 3.83 film
   frequencies alone. Their curve is almost the same (§2.2), and 92% of the top 1,000
   overlap.
4. **Long term:** add Okiri's own clip-pool counts, if transcripts can be stored, so that the
   ranks match the feed's actual French.
5. **Optional:** a commercial FLELex licence, for per-level tagging.
6. **Do not** use wordfreq (sunset, forms only), raw FrequencyWords (forms only, uncleaned)
   or the Routledge dictionary (all rights reserved).

**Delivery:**
- ship the derived table in the app (case B), with an About → Credits entry;
- publish the same table openly;
- load the same table into Supabase `word_frequency` for clip enrichment.

### 1.4 Verified and inferred

| Claim | Status |
|---|---|
| Lexique 4.15 is CC BY-SA 4.0; its corpus is 316M words of OpenSubtitles 2018 subtitles; FreqMot, FreqLemme and FreqOrtho are as defined | **Verified** (homepage, README, CC text and paper in the zip) |
| Lexique 3.83 is CC BY-SA 4.0 and has film and book frequencies | **Verified** (README and CC text in the zip, and the file header) |
| FLELex is CC BY-NC-SA 4.0, with 3 files and the lemma counts above | **Verified** (download page, through a fetch tool) |
| FrequencyWords content is CC BY-SA 4.0 and a French list exists | **Verified** (README, LICENSE, file downloaded) |
| wordfreq's data is CC BY-SA 4.0 and will not be updated | **Verified** (README) |
| Wiktionary lists Leipzig as CC BY 4.0 and Kelly as CC BY-NC-SA 2.0 | **Verified** that Wiktionary says so. Not verified at the source |
| OpenSubtitles carries no formal licence and asks for attribution | *Inferred* (search summary) |
| CC BY-SA clauses §1(a), §1(k), §3(b) and §4; FAQ on databases, facts, collections and DRM | **Verified** (licence text, and the FAQ page fetched and read) |
| A server-only rank does not trigger share-alike; a bundled table triggers it only for that table; lessons and code are unaffected | *Inferred*, from the verified text |
| FairPlay does not encrypt bundled resources | *Inferred* |
| FLELex NC blocks server-side commercial use | *Inferred* |

### 1.5 For a lawyer, before launch

1. Is a lemma-rank table of 10,000 to 20,000 entries, derived from Lexique, a "substantial
   portion" under the EU database right? Does serving it to clients in small per-clip pieces
   amount to sharing it?
2. Is the CC-compatible pattern sufficient on the App Store? The pattern is: a separate
   CC BY-SA file in the bundle, the same file published DRM-free, and attribution in the app.
3. Is internal, server-only use of a CC BY-NC-SA resource (FLELex) by a paid app commercial
   use? Expected answer: yes. Ask the licensor regardless.

---

## 2. Data: coverage and the audit of Okiri's content

### 2.1 Method

- **Location.** The downloads, scripts and outputs live in the session scratchpad, not the
  repo:
  - downloads: `/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/freq/dl/`
  - scripts: `/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/freq/scripts/analyse.py`,
    `thresholds.py`, `check_mot_vs_ortho.py`, `format_lists.py`
  - outputs: `/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/freq/out/`
- **Safety.** The downloads were treated as untrusted data: parsed as TSV or text only, with
  `python3 -I`. The scratchpad can be wiped, so §3.8 proposes moving the build and audit
  scripts into `ios/tools/`.
- **Lemma frequency.** Each lemma's frequency is the sum of its rows (repaired as in §2.6),
  merged across parts of speech. For example, *être* as a verb and as an auxiliary count as
  one lemma, which is how a learner meets the word.
- **Normalisations.** All are mechanical; no French is invented:
  - Elided clitics are folded into their full lemma: *c'* → *ce*, *l'* → *le*, *j'* → *je*,
    *qu'* → *que*, *n'* → *ne*, *s'* → *se*, and likewise for the others.
  - Lexique quirks are folded in the same way: the lemma *parce qu'* → *parce que*; *toute*,
    *aucune* and *nulle* → their masculine lemma; unaccented *ca* → *ça*.
  - Single-letter tokens other than *y* and *à* are dropped as tokeniser artefacts.
  - Lexique writes *œ* as *oe* (*soeur*, *coeur*), and so do the lists below.
- **Coverage.** Coverage is the share of all tokens Lexique retains that belong to the top N
  lemmas.
  - Lexique has already removed proper nouns, symbols and foreign words, so these figures
    behave like research that counts proper nouns as known.
  - "Knowing a lemma" is assumed to mean recognising all its inflected forms. That is
    optimistic for French verbs.
- **Scanning Okiri's content:**
  - **Which fields.** Every French field of `Resources/FoundationContent.json` was scanned: item
    `fr`, `ex` and `alts`; probe `fr` and `ex`; teaching example and contrast `fr`. Notes and
    rules are English, so they were not scanned.
  - **Levels.** Each concept's level comes from `Models/ConceptTaxonomy.swift`.
  - **Lemmatisation.** Each token is mapped through Lexique's form → lemma table, taking the
    most frequent reading. After a determiner, a noun or adjective reading is preferred, and
    after a subject pronoun a verb reading, when that reading has at least 5% of the top
    reading's frequency.
  - **Names.** A capitalised word inside a sentence whose lower-case form is rare is treated
    as a name.
  - **What "present" means.** A lemma counts as present if *any* reading of *any* token
    matches it. This lenient rule means a word is never reported missing because of a tagging
    choice. The strict count, using the chosen reading only, is 562 of the top 1,000 instead
    of 583.
- **Secondary scan.** French string literals in the bundled Swift data were scanned too
  (`ListeningData`, `ReadingContent`, `ResourcesData` (idioms), `SampleData`,
  `SpeakingPrompts`). A heuristic French detector picked 273 strings. `ConceptTaxonomy` and
  `FoundationCurriculum` were excluded, because they hold labels.

### 2.2 Coverage curves

Share of running text covered by the N most frequent lemmas (or word forms, in the last two
columns):

| Top N | Lexique 4.15 subtitles, lemmas | Lexique 3.83 films (2007), lemmas | Lexique 3.83 books, lemmas | Lexique 4.15, word forms | FrequencyWords, word forms (uncleaned) |
|---|---|---|---|---|---|
| 100 | 66.6% | 65.5% | 58.8% | 58.9% | 56.7% |
| 250 | 77.0% | 76.4% | 68.3% | 70.1% | 67.3% |
| **500** | **83.2%** | 82.9% | 75.1% | 77.0% | 73.8% |
| **1,000** | **88.5%** | 88.4% | 81.5% | 82.8% | 79.4% |
| **2,000** | **92.9%** | 93.0% | 87.6% | 87.8% | 84.5% |
| **3,000** | **95.0%** | 95.2% | 90.8% | 90.3% | 87.1% |
| **5,000** | **97.0%** | 97.2% | 94.2% | 93.2% | 90.1% |
| 8,000 | 98.4% | 98.6% | 96.6% | 95.4% | 92.6% |
| 10,000 | 98.9% | 99.0% | 97.5% | 96.3% | 93.6% |
| 20,000 | 99.7% | 99.8% | 99.5% | 98.3% | 96.2% |

Lemmas needed to reach a coverage level:

| Coverage | Spoken (Lexique 4.15 subtitles) | Spoken (Lexique 3.83 films) | Written (Lexique 3.83 books) |
|---|---|---|---|
| 80% | 355 | 368 | 856 |
| 90% | 1,268 | 1,251 | 2,717 |
| 95% | 3,043 | 2,907 | 5,808 |
| 98% | 6,850 | 6,413 | 11,338 |
| 99% | 10,824 | 9,951 | 15,884 |

**What this means.**
- **The first 500 words do most of the work.** They cover 4 words in 5 of everyday spoken
  French.
- **The 95% listening threshold falls at about 3,000 lemmas** in spoken French. That is the
  B1 target. Reading the same share of books takes about 5,800 lemmas, close to the B2
  target.
- **98% spoken coverage (comfortable listening) falls at about 7,000 lemmas, just under the
  C1 target of 8,000.** 98% of written text needs about 11,000 to 12,000 lemmas. That
  supports a **C2 target of about 12,000 lemmas** (§4).
- **Two caveats.** The 95% and 98% thresholds come from English research
  (`curriculum-map.md` §7), and lexical coverage is not the same as comprehension.

### 2.3 Audit: how much of the top of the list Okiri has

The numbers are lemmas out of the top N (Lexique 4.15 subtitle rank):

| Top N | Taught as an item headword (`items[].fr`) | Present anywhere in FoundationContent | Present in FoundationContent or bundled Swift data | Missing from FoundationContent | Missing from all bundled content |
|---|---|---|---|---|---|
| 100 | 91 | 98 | 99 | 2 | 1 |
| 250 | 202 | 234 | 238 | 16 | 12 |
| **500** | **305** | **395** | **423** | **105** | **77** |
| **1,000** | **420** | **583** | **640** | **412** † | **356** † |
| 2,000 | 533 | 799 | 929 | 1,201 | 1,071 |
| 3,000 | 580 | 908 | 1,079 | 2,092 | 1,921 |
| 5,000 | 623 | 1,023 | 1,246 | 3,977 | 3,754 |

† After removing 5 artefacts from the top 1,000. Three are given names (*jack*, *tom*, *max*),
one is a mis-lemmatisation (*parfaire*, for *parfait*) and one is a likely mis-tag (*laisse*).
Unfiltered, the figures are 417 and 361.

**In the top 100 but never taught as a headword:** *oui, comme, penser, juste, passer, autre,
oh, laisser, donner*. All but *juste* and *autre* do appear in example sentences. The top 100
words, which cover two thirds of speech, are almost all present, mostly through grammar
concepts.

**Headword lemmas per level, by frequency band.** This counts distinct lemmas in the item
headwords of each level, articles and other function words included.

| Level | Lemmas | Ranks 1–500 | 501–1k | 1k–2k | 2k–3k | 3k–5k | 5k–8k | > 8k |
|---|---|---|---|---|---|---|---|---|
| A1 | 366 | 206 | 59 | 56 | 23 | 13 | 5 | 4 |
| A2 | 401 | 198 | 65 | 66 | 26 | 28 | 12 | 6 |
| B1 (8 concepts so far) | 116 | 88 | 9 | 12 | 2 | 4 | 0 | 1 |

**What this shows:**
- **Most taught words are frequent.** 72% of A1's headword lemmas are in the top 1,000, and so
  are 66% of A2's.
- **The volume is the problem, not the choice of words.** A1 and A2 together teach 616
  distinct lemmas as headwords (function words included), against the D5 target of about
  2,000 by the end of A2. Even
  counting every lemma used anywhere in the lessons, only 799 of the top 2,000 appear.
- **Frequency is not yet applied systematically.** The top 500 still has 105 gaps.

### 2.4 The top-1,000 lemmas missing from the lesson content

These are lemmas of the Lexique 4.15 subtitle top 1,000 that appear in **no** French field of
`FoundationContent.json`, in rank order, grouped by Lexique's main part of speech. It is a
classification of real words from the published list, not new French. Marks:
- **‡** appears in other bundled data (reading, listening or idioms in `Models/*.swift`) but
  not in the lessons;
- **†** vulgar or offensive register. These should never be taught proactively; tap-to-learn
  explains them with a register label;
- **°** falls outside the top 1,000 when book frequency is blended in (a geometric mean of
  subtitle and book frequency). It marks words whose rank comes mostly from spoken or
  screen-genre French. The mark covers both genuinely useful spoken words (*ok*, *super*,
  *génial*, *allô*) and crime and action genre vocabulary (*meurtre*, *inspecteur*,
  *vaisseau*). §3.6 explains why a human has to tell these apart.

#### Ranks 1–500: 105 lemmas

- **Nouns (39):** dieu, gars, histoire‡, amour‡, sang‡, chéri, cas, type, police, point,
  putain†, endroit, façon‡, arme, corps, terre‡, mme, chef, propos, confiance‡, plan, agent,
  guerre‡, sécurité, numéro, secret, capitaine, moyen, ordre, haut, retour, prison, peine,
  meurtre°, compte‡, faute, choix‡, esprit, seconde.
- **Verbs (34):** tuer‡, rendre, souvenir‡, occuper, tirer‡, utiliser, sembler‡, foutre†,
  sauver, retourner, servir‡, voler, compter‡, mentir, cacher, imaginer, agir, amener, bouger,
  jeter‡, supposer, ramener, valoir‡, raconter‡, accepter, protéger, enlever, suffire,
  découvrir‡, détester, disparaître, ignorer, descendre, offrir.
- **Adjectives (13):** juste, autre‡, seul, ok°, meilleur, super°, fou, dur, propre‡, génial°,
  passé‡, différent, pire.
- **Adverbs (8):** peut-être, tant, tellement, plutôt, exactement‡, presque‡, ainsi, autant‡.
- **Function words and other (7):** car, dont‡, ni, celui, d'autres‡, derrière, ceux.
- **Interjections (4):** ah‡, eh, hé, merde†.

#### Ranks 501–1,000: 307 lemmas

- **Nouns (142):** dollar°, flic, état, victime, rapport, appel, idiot, preuve, sorte,
  million‡, client, chemin‡, visage, président, force, balle, seigneur, courant, cul†, roi,
  avis, effet, intérieur, mlle°, gamin, crime, lettre‡, général, garde, maître, honneur, loi,
  accident, ligne, relation, dossier, scène‡, con†, situation, recherche, système, voix,
  bateau, liste°, bienvenue‡°, doute, inspecteur°, public, bordel†°, impression, tueur°, paix,
  témoin°, mission°, colère, arrière, décision, ennemi, soin, manière‡, papier, armée, camp,
  club°, information°, fond, vaisseau°, soldat, bar, âme, gosse, mur, moitié, intérêt,
  sentiment, drogue°, trou, forme, contrôle°, danger°, blague°, parole, réunion°, opération,
  compagnie, test°, bord, contact, but‡, signe, travers, projet, centre, pute†°, gueule†,
  doigt, cerveau°, enfer°, combat, risque°, membre, enquête°, officier, dommage°, lieutenant°,
  base°, diable‡°, expérience°, attaque°, bombe°, juge°, connerie†°, milieu, caméra°, machine,
  suspect°, société°, image, monstre°, étranger, honte, don°, nouvelle, niveau°, position°,
  action, pierre‡, peuple, peau, silence, trace, copine°, code‡°, félicitation°, ennui°,
  résultat°, commandant°, rôle, zone°, espoir, adresse°, douleur.
- **Verbs (98):** vérifier, lâcher, permettre, réussir, assurer, remettre, obtenir, couper‡,
  détruire, abandonner, refuser, attraper, pleurer, apprécier‡, blesser, reprendre‡, empêcher,
  mériter, jurer, récupérer°, baiser†, exister, pardonner, créer, rejoindre‡, attaquer,
  prévenir, prouver, réaliser°, embrasser, arranger, sauter‡, danser, ressentir, traiter,
  craindre, mener, épouser, signer, approcher, éviter, lancer, virer°, ficher°, prévoir,
  dégager, souhaiter, surveiller, risquer, signifier°, ravir°, paraître, tenter, diriger,
  échapper, partager‡, brûler‡, crier, souffrir, couvrir, obliger, remarquer, charger,
  appartenir, parier°, douter, plaisanter°, deviner, libérer°, engager, respirer, survivre°,
  contrôler°, fonctionner°, bosser°, supporter, retenir, enfuir°, construire°, grandir°,
  proposer, nettoyer°, forcer, gérer‡°, atteindre, fuir, poursuivre, profiter, remonter,
  impliquer°, recommencer, regretter, coincer°, convaincre°, réparer°, débarrasser°, séparer,
  oser.
- **Adjectives (36):** humain, pauvre, impossible, cool°, vivant, pareil, stupide°, sale,
  américain, incroyable°, amoureux, spécial°, parfait‡, magnifique°, dangereux, personnel,
  censé°, exact°, tranquille, étrange‡, responsable°, capable, entier, mignon°, second,
  merveilleux°, coupable°, horrible°, intelligent°, excellent‡°, bête‡, dingue°, méchant°,
  terrible, inutile, enceinte°.
- **Adverbs (12):** parfois, sûrement, surtout‡, probablement°, simplement, ailleurs, autour‡,
  dedans°, debout, pourtant‡, là-dedans°, environ°.
- **Function words and other (16):** l'un, dès‡, sauf, nul, celle, grâce, certains, hors,
  laquelle, lorsque, selon, moi-même, chacun, tel, soit°, lequel‡.
- **Interjections (3):** tiens, allô‡°, hum°.

**Counts:** 412 missing (105 in the top 500); 56 marked ‡; 10 marked †; 98 marked °.

**How to read the list.**
- **Many entries are core B1 material the map already plans.** *dont*, *lequel* and *celui*
  belong to relative and demonstrative pronouns (wave b). *lorsque*, *ainsi*, *pourtant* and
  *car* are connectors. *sembler* and *paraître* are reporting verbs.
- **Others are everyday words missing from A1–A2,** where a frequency-first plan would
  introduce them early: *peut-être, juste, autre, seul, meilleur, différent, parfois, plutôt,
  presque, rendre, utiliser, offrir, accepter, choix, endroit, façon, histoire*.
- **The subtitle list also carries genre bias:** police, crime, war and science fiction, and
  dubbed American films (*dollar*, *américain*). That is why teaching order needs the review
  step in §3.6, while coverage scoring can use the raw rank.

### 2.5 Taught A1/A2 headwords that are rare (outside the top 5,000)

An item is listed when its rarest single-word content lemma ranks above 5,000. The multiword
parts that Lexique tags as compounds (*la plupart*, *est-ce que*, *jusqu'à*) were excluded as
tokenisation artefacts.

| Level | Concept | Item `fr` (existing content) | Rare lemma | Rank |
|---|---|---|---|---|
| A1 | tu-vs-vous | le vouvoiement | vouvoiement | 33,886 |
| A1 | tu-vs-vous | vouvoyer | vouvoyer | 19,682 |
| A1 | tu-vs-vous | tutoyer | tutoyer | 9,486 |
| A1 | tu-vs-vous | On se tutoie ? | tutoyer | 9,486 |
| A1 | jobs-vocab | le boulanger | boulanger | 8,781 |
| A1 | places-town-vocab | la boulangerie | boulangerie | 7,186 |
| A1 | clothing-vocab | le tee-shirt | tee-shirt | 6,904 |
| A1 | family-vocab | les grands-parents | grands-parents | 6,354 |
| A1 | weather-vocab | il neige | neiger | 5,617 |
| A2 | adverb-formation | patiemment | patiemment | 12,111 |
| A2 | adverb-formation | couramment | couramment | 11,057 |
| A2 | adverb-formation | poliment | poliment | 8,402 |
| A2 | health-vocab | le pharmacien | pharmacien | 8,328 |
| A2 | rhythm-and-stress | le dictionnaire | dictionnaire | 7,836 |
| A2 | travel-transport-vocab | le guichet | guichet | 7,795 |
| A2 | everyday-transactions | un aller-retour | aller-retour | 7,545 |
| A2 | leisure-sports-vocab | la natation | natation | 7,275 |
| A2 | leisure-sports-vocab | faire de la randonnée | randonnée | 7,064 |
| A2 | contractions-au-du | une glace à la vanille | vanille | 6,375 |
| A2 | leisure-sports-vocab | les loisirs | loisir | 5,845 |
| A2 | partitive-articles | de la confiture | confiture | 5,567 |
| A2 | describing-people | bavard | bavard | 5,346 |
| A2 | daily-routine-vocab | se doucher | doucher | 5,272 |
| A2 | describing-people | paresseux | paresseux | 5,267 |
| A2 | shopping-money-vocab | les soldes | solde | 5,155 |

**Recommendation: keep them.** Frequency orders vocabulary; it does not veto it.
- **Survival vocabulary.** *boulangerie*, *guichet*, *aller-retour* and *pharmacien* are what a
  visitor needs on day one. Film subtitles under-represent them.
- **Labels for the register concept.** *tutoyer* and *vouvoyer* name the A1 register concept
  the learner is being taught.
- **Productive adverbs.** *patiemment* and *couramment* exist to show the *-emment* and
  *-amment* pattern. A specialist could check whether a more frequent example shows the same
  pattern, but that is a content question for the pipeline.

**What frequency changes for these items:**
- they are introduced after the frequent items of the same concept (§3.3);
- they carry a "situational" or "label" tag, so the vocabulary estimate does not treat them as
  evidence about the 5k–10k band.

### 2.6 Data-quality notes

1. **Lexique 4.15: FreqMot does not add up to FreqOrtho.** FreqOrtho is the total frequency of
   a written form. The FreqMot values of its rows (one per lemma and part of speech) should
   add up to it. In 4.15:
   - **How widespread:** 163 forms with FreqOrtho above 10 per million fall short by more than
     half.
   - **Examples:**

     | Form | FreqOrtho (per million) | Sum of FreqMot |
     |---|---|---|
     | *la* | 14,962 | 67 |
     | *les* | 9,472 | 1,154 |
     | *des* | 5,856 | 1,510 |
     | *ma* | 2,218 | 0.7 |
     | *ceux* | 179 | 0 |
     | *celle* | 130 | 0 |
     | *plait* | 134 | 0 |
     | *robe* | 65 | 1.2 |

   - **Totals:** 900,470 per million by FreqMot against 950,909 by FreqOrtho. Lexique 3.83 does
     not have the problem: *la* as an article is 14,946 there.
   - **Cause (inferred):** 4.15 was released on 25 November 2026 with 20,797 lemmatisation
     corrections, and the per-row frequencies were probably not recomputed.
   - **Repair:** the build script redistributes each form's FreqOrtho over its rows in
     proportion to FreqMot (equally when every FreqMot is 0). The coverage curves barely move
     (88.6% → 88.5% at 1k), but individual ranks do: *ma* goes from about 15,000 to the top
     100, and *ceux* and *celle* reappear.
   - **Action:** report it on the Lexique forum, and pin a version that checks out.
2. **Proper names inside the list.** *jack*, *tom* and *max* rank in the top 1,000 as nouns, and
   *pierre* and *don* are both names and common nouns. The build needs a reviewed exclusion
   list. That is classification.
3. **Lexique's own lemmatisation quirks.** Some feminine forms are their own lemma (*toute*,
   *aucune*); compounds are tagged as single items (*la plupart*, *parce qu'*, *jusqu'à*); and
   some forms carry a spurious extra row (*parfaire* for *parfait*, a noun reading of
   *laisse*). §2.1 lists the normalisations. A reviewed exceptions file is still needed in
   the build.
4. **Unaccented spellings in subtitles** appear as separate forms (*ca*, *plait*), which is
   why *ça* is normalised. Okiri's own content has a few unaccented `alts` (*tete*, *etes*,
   *gateaux*). These are deliberate accent-tolerant answers, not errors.

---

## 3. How the engine should use frequency

### 3.0 Principles

1. **One frequency table, many readers.** Lessons, feed inserts, tap-to-learn, clip ranking,
   reading and the backend all read the same lemma ranks, so "the 500 most common words"
   means the same thing everywhere.
2. **Frequency orders; it does not author.** A rank picks *which* existing word comes next. A
   word with no approved meaning and example is never taught proactively. It waits for the
   pipeline, or for a real context (a clip line) plus the existing gloss service at tap time.
3. **Two kinds of evidence, never mixed.**
   - **Ranking inputs** may use assumed or weak evidence. Examples: "probably knows the top 300
     at A2", or "watched past this word without tapping".
   - **Certification uses only graded answers.** This covers level-up and the mastery rule, so
     "watching never counts" still holds.
4. **Every number in `Tuning`,** in a new `MARK: Vocabulary frequency (D4/D5)` block (§3.9).

### 3.1 The data file and the frequency service

- **New `Resources/FrenchFrequency.tsv`** (CC BY-SA 4.0) and **`Resources/FrenchFrequency-LICENSE.txt`**.
  - **Columns:** `lemma`, `rank` (teaching rank), `coverage_rank` (raw subtitle rank), `pos`,
    `band` (500/1k/2k/3k/5k/8k/12k), `book_rank`, `flags` (`vulgar`, `name`, `artefact`,
    `teaching_hold`) and `syllables`.
  - **Form map:** a form → lemma map in a second section or file (`form`, `lemma`,
    `share`), so the app can lemmatise a subtitle token offline.
  - **Size:** the top 20,000 lemmas and about 120,000 forms, roughly 2–3 MB uncompressed.
  - **Build:** by a new dev tool `ios/tools/build_frequency_resource.py`, which applies the
    repair, the normalisations and the reviewed flag lists.
- **Okiri's own data stays separate.** Approved glosses and examples for core words go in a
  separate file, for example `Resources/CoreVocabulary.json`, keyed by lemma. This keeps the
  share-alike boundary around the TSV (§1.2, case D).
- **New `Services/WordFrequency.swift`**, pure and Linux-testable:
  - `rank(ofLemma:)` and `lemma(forForm:context:)`, using the same determiner and pronoun
    preference as §2.1;
  - `band(forRank:)` and `isFlagged(_:)`;
  - `profile(of text:) -> [band: share]`, built on `SentenceExtractor` and
    `KeyVocabulary.surfaceTokens`.
- **Models:**
  - `GapItem` (`Models/Models.swift`) gains optional `lemma: String?` and `frequencyRank: Int?`.
    They are tolerant on decode, like the existing optional fields, and are stamped at capture
    and at seed time.
  - `WordGloss` (`Models/Gloss.swift`) gains `frequencyRank: Int?` for the tap card.
- **Attribution:** an About → Credits line. The copy goes in a copy service, not in a view.

### 3.2 The learner's vocabulary: known set and size estimate

**New `Services/VocabularyModel.swift`** (pure). It is persisted through a new
`AppStore` `MARK` block, and the known set stays on the device (`feed-recommender-design.md`
§11).

- **Tracked lemmas.** Each lemma has a small Beta record, fed by:
  - graded answers on any gap whose `lemma` is set (lessons, reviews, quick checks, micro
    lessons);
  - tap-to-learn, as one "unknown" observation;
  - "I knew it", as one "known" observation at the swipe-review weight
    (`swipeReviewEvidenceWeight`).
- **Size estimate.** The model estimates how many words the learner knows in each rank band
  (1–500, 501–1k, 1k–2k, 2k–3k, 3k–5k, 5k–8k, 8k–12k). In each band it multiplies P(known) by
  the band's size.
  - **P(known) per band** comes from the graded answers on that band's words, with a prior
    from the learner's level. Milton & Alexiou's X-Lex figures (`curriculum-map.md` §7) give a
    starting prior: A1 learners know about 1,160 of the top 5,000.
  - **This is the standard X-Lex method,** and Lexique runs a French vocabulary test of its own
    (vocabulaire.lexique.org) that could help calibrate it.
  - **Shown only when defensible:** when every band below the learner's target has at least
    `vocabEstimateMinChecks` graded answers and the 80% interval is narrower than
    `vocabEstimateMaxIntervalShare` of the target ("never print a number the engine cannot
    defend").
- **Assumed known**, for ranking only: ranks up to `vocabAssumedKnownShare` × the size
  estimate, minus lemmas with negative evidence. This replaces the fixed table in
  `feed-recommender-design.md` §5.3 (A1 ≈ 500 … C1 ≈ 8,000).
- **Next words.** The unknown, unflagged lemmas ranked between the assumed-known edge and
  `vocabNextWordsWindow` ranks above it, in rank order. This one list feeds every feature in
  §3.3–3.5.

### 3.3 Full lessons (Learn)

| File | Change |
|---|---|
| `Services/FoundationSeeder.swift` (`staggered`) | Within each concept, order the seeded items by `frequencyRank` (lowest first; unranked items and "situational" or "label" items last), so the first items of a concept that come due are its most frequent words. Concept order is unchanged (taxonomy and prerequisites) |
| `Services/ConceptSelector.swift` (`score`, `practicableSpine`) | (1) Add a **frequency leverage** term for vocabulary-category concepts: `Tuning.selectorFrequencyWeight × Σ_unmastered w(rank)`, normalised over vocabulary concepts. The weight is `w(rank) = 1 / (1 + rank / vocabFrequencyHalfRank)`. A theme carrying many top-1k words then outranks a theme of rarer words at the same level. (2) In the spine order, break `weakestFirst` ties between **new** (never-reviewed) items by rank. Grammar concepts are unaffected: their order is set by prerequisites and leverage |
| `Services/LessonAssembler.swift` | When a lesson introduces new vocabulary items, present them in rank order. No change for review items |
| `Services/LevelProgress.swift` | **Vocabulary gate (D5):** a band is passed only when its concept lessons are passed **and** the vocabulary estimate shows at least `vocabLevelGateShare` of the band's cumulative target known (for example 80% of 2,000 for A2). Graded evidence only. Until the estimate can be shown (§3.2), the gate reads "not yet measured", and the owner decides whether that blocks level-up (open question 2). The band ring could show vocabulary as a second arc |
| `Services/LessonPipeline.swift` / authoring (content, not code) | The §2.4 list becomes the **authoring backlog**. Each missing lemma is classified into an existing or proposed concept (classification is allowed). The pipeline then writes the items. Top-500 lemmas first, A1/A2-appropriate words before B1. `teaching_hold` and `vulgar` lemmas are never added as lesson items |
| `ios/tools/validate_foundation_content.py` | Add a non-blocking report (not an error), so authoring stays frequency-aware: (a) top-1k lemmas still missing, and (b) new A1/A2 headwords ranked above 5,000 without a `situational` note |

**A core-words track alongside the concepts.** Thematic concepts cannot carry 1,000 to 2,000
words per level (`curriculum-map.md` §7).
- **The track.** Add a frequency-ordered **core words** track. It is not a `ConceptTaxonomy`
  concept, so concept ids and certification stay untouched.
- **Its content.** Approved core-word cards (lemma, gloss, an example from the pipeline or from
  a real clip line) are seeded as gaps at a pace of `vocabNewWordsPerDay`, in rank order. They
  arrive through Mix it up and reviews in Learn, and through quick checks and pre-taught words
  in the feed.
- **Persistence.** It needs a new `SourceType` case (for example `.core`) or a flag on
  foundation gaps. A new case is safe for new data, but old builds cannot decode it.
  `CloudSync` and `SnapshotReconciler` need a check.

### 3.4 The For you feed

| Feature | File | Change |
|---|---|---|
| **Quick checks** | `Services/FeedRanker.swift` (`FeedInserts.quickChecks`) | **Today:** saved words first, then met foundation words, each tier shuffled. **Change:** (1) within each tier, sort by `frequencyRank` with a small seeded jitter, so frequent words come up first. (2) Add a **core tier**: up to `quickCheckCoreShare` of the pool comes from the learner's *next words* that have an approved card but no graded evidence yet. Each answer is a sample for the vocabulary estimate. (3) New `FeedReason.coreWord(rankBand)`: "One of the 500 most common French words" |
| **Micro lessons** | `Services/FeedPractice.swift` (`feedMicroLessons`), `FeedPractice.microCandidates` | Inherit the selector's frequency leverage, and choose the 3–4 items of a vocabulary micro lesson by rank among the practicable ones, not in authored order |
| **Tap-to-learn card** | `Services/TranslationService.swift` / `Models/Gloss.swift` (rank attached after lookup); `Services/CaptureBuilder.swift` / `AppStore.capture` (stamp `lemma` and `frequencyRank`) | (1) A badge from `tapBadgeRanks` (top 100, 500, 1,000, 2,000): "Top 100 word: you'll hear it everywhere". (2) Above `tapRareWordRank`: "Rare word: good to know, not a priority". The word still joins Learning (pass-3 rule), at lower review priority. (3) Vulgar lemmas get a register label, never a badge. (4) A tap counts as "unknown" evidence for the estimate |
| **Review priority** | `AppStore.reviewQueue` / `ConceptSelector.weakestFirst` | When due items tie, the more frequent word goes first. A tapped rare word does not crowd out a frequent one |
| **Pre-taught key words** (pass-3 beginner proposal: "2–3 key words taught first") | `Services/FeedModel.swift` (prepare-ahead), new pure helper in `Services/Comprehensibility.swift` | For learners below `preTeachMaxLevel`, pick up to `preTeachWordsPerClip` lemmas from the clip window that are unknown, unflagged, inside the *next words* window and most frequent. Show them on a short card before the clip. The meaning comes from the gloss service, as at tap time. The example is the clip's own line, real French |
| **Clip comprehensibility** | New `Services/Comprehensibility.swift` (already planned in `feed-recommender-design.md` §14); `Services/FeedRanker.swift` (`baseScore`) | `c` is the token-weighted coverage of the clip window's lemmas by known plus assumed-known lemmas. It feeds `f(c)` and the `u_new` usefulness term exactly as in the recommender design §5.3, with `u_new` counting unknown lemmas inside the *next words* window. Until a clip has `lemma_ids`, the device lemmatises the prepared subtitle lines with `WordFrequency` |
| **Talk and Text scenes** (decided, not built) | `Services/TalkScreens.swift`, `Services/ConverseService.swift`, `Services/ScenariosService.swift` | (1) **Lexical ceiling:** after a scene line is generated, compute its band profile. If more than `sceneLexicalCeilingShare` of its tokens are ranked above the learner's band target plus `sceneLexicalCeilingBands`, regenerate once, then accept and label. (2) Suggested replies favour the learner's *next words* and words being learned, so scenes reinforce frequent vocabulary. A pure check; no new French is authored |
| **Progress card** | `Services/FeedPractice.swift` (`progressItems`), `Services/ProfileSummary.swift` | Once the estimate is showable: "You know about 640 of the 1,000 most common words". Never before |

### 3.5 Reading and the backend

| File | Change |
|---|---|
| `Services/KeyVocabulary.swift` (`words(in:)`) | Choose chips by rank inside the learner's *next words* window first, then the rest, instead of order of appearance. Leave out lemmas the learner knows and flagged lemmas. The hand-written stopword list can stay, or be replaced by "top `keyVocabularyFunctionRank` function words" |
| `Services/ReadingLevelEstimator.swift` | Add the share of tokens ranked above `readabilityRareRank`, using **book** rank for written text, as a third feature, alongside sentence length and long-word share. It bumps the band up at `readabilityRareShare` |
| `backend/migrations/0007_word_frequency_lemma.sql` (new) | Add `lemma`, `lemma_rank`, `book_rank` and `flags` to `public.word_frequency`. Its primary key stays (language, form), because `enrich` looks words up by surface form. Load it from the same build output. RLS already keeps it server-only |
| `backend/supabase/functions/enrich` and `_shared/difficulty.ts` | Rarity reads `lemma_rank` (form → lemma rank), not form rank. Store `freq_profile` (shares per band) and `lemma_ids` per clip, as the recommender design specifies. `rareRankThreshold` (2,000) is unchanged, and now means lemmas |

### 3.6 Teaching order versus coverage rank

Two ranks come out of the same data:
- **Coverage rank:** the raw subtitle lemma rank. Used for comprehensibility, clip difficulty
  and the vocabulary estimate's bands, because it measures what learners will actually hear.
- **Teaching rank:** the coverage rank with reviewed adjustments.
  - `vulgar` lemmas are removed from proactive teaching.
  - `name` and `artefact` entries are removed.
  - `teaching_hold` lemmas are moved down `vocabTeachingHoldBands` bands. These are
    genre-skewed words such as *inspecteur*, *vaisseau* and *meurtre*.

**Why a person must review the hold list, not a formula.**
- **A formula drops the wrong words too.** When book frequency was blended in, 137 of the
  subtitle top 1,000 dropped out. They included crime-genre words, but also *ok, super,
  génial, bonsoir, sympa, anniversaire, bière, télé*, which are exactly what a beginner needs.
- **The review is classification.** A specialist marks `teaching_hold` on the °-marked words in
  §2.4, which is allowed under `workplan.md`.

### 3.7 Level targets as rank bands

| Level | Cumulative receptive target (D5) | Rank band "owned" by the level | Spoken coverage at the target | Written coverage at the target |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | 88.5% | 81.5% |
| A2 | ~2,000 | 1,001–2,000 | 92.9% | 87.6% |
| B1 | ~3,000 | 2,001–3,000 | 95.0% | 90.8% |
| B2 | ~5,000 | 3,001–5,000 | 97.0% | 94.2% |
| C1 | ~8,000 | 5,001–8,000 | 98.4% | 96.6% |
| C2 | **~12,000 (proposed)** | 8,001–12,000 | about 99.2% | about 98.2% |

- **What "owned" means.** A band is owned by a level in that the level's new-word introduction
  draws from it first.
- **Survival vocabulary is the exception.** A1/A2 situational words (§2.5) are taught at their
  concept's level whatever their rank.
- **Why 12,000 for C2.** It is the first round figure past 98% written-text coverage (about
  11,300 lemmas). It needs owner sign-off.

### 3.8 Tooling and tests

- **`ios/tools/build_frequency_resource.py`** (new). It needs a Lexique zip path and a pinned
  version, and must:
  - check that the zip's licence file is CC BY-SA;
  - apply the §2.6 repair and the §2.1 normalisations;
  - read the reviewed flag lists from `ios/tools/frequency-flags/*.txt` (classification files);
  - write the TSV, the licence file and a provenance header;
  - fail on sanity checks: *la*, *le*, *de* and *ma* must be in the top 200, and the coverage
    at 1,000 lemmas must lie between 0.85 and 0.92.
- **`ios/tools/vocab_audit.py`** (new): the §2.3–2.5 audit, re-runnable after each authoring
  wave.
- **Tests (Linux harness):**
  - `WordFrequency`: lemmatising elided and hyphenated forms, and name detection;
  - `VocabularyModel`: the estimate converges on a simulated learner; the gate never opens on
    ungraded evidence;
  - `Comprehensibility` coverage;
  - quick-check ordering by rank;
  - `FoundationSeeder.staggered` ordering by rank;
  - the scene lexical-ceiling check.

### 3.9 New `Tuning` constants

All are proposals, to be tuned. Each needs a one-line comment.

| Name | Proposed value | Meaning |
|---|---|---|
| `vocabTargetLemmasA1` … `vocabTargetLemmasC2` | 1,000 / 2,000 / 3,000 / 5,000 / 8,000 / 12,000 | Cumulative receptive lemma target per band (D5). Better exposed as `vocabTargetLemmas(for: CEFRLevel)` |
| `vocabEstimateBandEdges` | [500, 1,000, 2,000, 3,000, 5,000, 8,000, 12,000] | Rank bands the vocabulary estimate samples |
| `vocabEstimateMinChecks` | 20 | Graded answers needed in a band before its estimate counts |
| `vocabEstimateMaxIntervalShare` | 0.15 | Widest 80% interval (as a share of the target) at which the estimate may be shown |
| `vocabLevelGateShare` | 0.8 | Share of the band's cumulative target that must be estimated known to level up |
| `vocabAssumedKnownShare` | 0.8 | Ranks up to this × the size estimate count as assumed known (ranking only) |
| `vocabNextWordsWindow` | 2,000 | Ranks above the assumed-known edge that make up the *next words* |
| `vocabNewWordsPerDay` | 10 | Core-track words introduced per day (1,000 in about 100 days) |
| `vocabFrequencyHalfRank` | 1,000 | Rank at which a word's frequency weight halves, in `w = 1/(1 + rank/half)` |
| `vocabTeachingHoldBands` | 1 | Bands a reviewed `teaching_hold` lemma is moved down in teaching order |
| `selectorFrequencyWeight` | 0.3 | Weight of frequency leverage in `ConceptSelector.score` (vocabulary concepts) |
| `quickCheckCoreShare` | 0.3 | Most of a quick-check pool drawn from unproven *next words* |
| `quickCheckRankJitter` | 200 | Rank-sized seeded jitter, so quick checks are not always in exact rank order |
| `tapBadgeRanks` | [100, 500, 1,000, 2,000] | Thresholds for the tap card's "top N word" badge |
| `tapRareWordRank` | 10,000 | Rank above which the tap card calls a word rare and lowers its review priority |
| `preTeachWordsPerClip` | 3 | Most key words taught before a clip (pass-3 "2–3 key words") |
| `preTeachMaxLevel` | A1 | Highest learner level that gets pre-taught key words |
| `sceneLexicalCeilingShare` | 0.05 | Largest share of a scene line's tokens allowed above the ceiling band |
| `sceneLexicalCeilingBands` | 1 | Bands above the learner's target band the ceiling sits at |
| `keyVocabularyFunctionRank` | 100 | Top-ranked function words never offered as reader chips |
| `readabilityRareRank` | 3,000 | Book rank above which a token counts as rare for reading difficulty |
| `readabilityRareShare` | 0.1 | Rare-token share that bumps a reading estimate up one band |

The backend's `rareRankThreshold` (2,000) lives in `backend/supabase/functions/_shared/config.ts`,
not in `Tuning`, and keeps its meaning (§3.5).

### 3.10 Suggested order of work

1. **Build tool, resource and licence file, plus `WordFrequency`.** These are pure, with no
   behaviour change. Load the same output into `word_frequency` (migration 0007).
2. **Stamp `lemma` and `frequencyRank` on capture and seed. Sort quick checks and seeded items
   by rank, and add the tap badge.** These are small and visible, and fulfil D4 at once for
   existing content.
3. **`VocabularyModel` (tracked set and estimate) and `Comprehensibility`.** Clip ranking by
   coverage comes with the clip-pool `lemma_ids`.
4. **Authoring backlog** from §2.4 (top 500 first), and the core-words track with
   `CoreVocabulary.json` through the pipeline.
5. **Vocabulary gate in `LevelProgress`,** once the estimate is calibrated. Scene lexical
   ceiling when scenes are built.

---

## 4. What "vocabulary targets" means, in plain language

**The idea.**
- **Words are not equally useful.** A few hundred words (*être, avoir, aller, faire, dire,
  vouloir, bien, chose, temps*) come up constantly. Tens of thousands of others are rare.
- **Ranking makes this visible.** If you count every word in a huge amount of real French
  (here, 316 million words of film and TV subtitles) and rank the words from most to least
  used, the top of the list covers most of what people actually say.
- **Some numbers:**
  - knowing the **500** most common words means recognising about **83 of every 100 words** you
    hear;
  - **1,000** words gives about **88 in 100**;
  - **3,000** words gives about **95 in 100**, roughly the point where you can follow a
    conversation and guess the rest from context;
  - books use a wider vocabulary, so the same share of a novel needs about twice as many words.

**What a vocabulary target is.**
- **It is a number of words for each level.** It says how many of these ranked words a learner
  should recognise by the end of the level. The figures you accepted are about 1,000 for A1,
  2,000 for A2, 3,000 for B1, 5,000 for B2 and 8,000 for C1. This plan suggests about 12,000
  for C2.
- **"Lemma" means one dictionary word with all its forms.** *Aller, vais, allons, allé* count
  as one.
- **"Receptive" means recognising and understanding,** which is not the same as producing the
  word yourself. People always understand more words than they use.

**Why it matters for Okiri.**
- **Concept mastery does not show vocabulary.** At the moment a learner could master every A1
  grammar concept and still know only a few hundred words.
- **The target fixes that.** It gives each level a vocabulary yardstick, and it tells the app
  which words to bring in first: the most common ones the learner doesn't know yet.
- **It also tells the feed which clips a learner can follow.** A clip where 95% of the words
  are known is enjoyable; one where only 80% are known is frustrating.

**How it will be measured.**
- **Not by testing every word.** That is impossible. The app samples: a few quick checks on
  words from each frequency band.
- **From the samples it estimates the total,** for example "about 1,400 of the top 2,000".
- **The estimate stays hidden until it is accurate enough.** The app shows it only when it can
  defend the number.

---

## 5. Open questions for the owner

1. **C2 target.** Is about 12,000 lemmas acceptable?
2. **Vocabulary gate.** Should levelling up require the vocabulary estimate, for example 80% of
   the band's target? If so, what happens before the estimate is reliable: block, or allow
   with a note?
3. **Core-words track.** Approve a frequency-ordered word track outside the concept map, with
   pipeline-authored cards, at about 10 new words a day?
4. **Example sentences for core words.** Options:
   - pipeline-authored only;
   - also real clip lines, which needs transcript storage (`backend-clip-pool.md`, open
     question 4);
   - an openly licensed sentence corpus such as Tatoeba. From memory its licence is
     CC BY 2.0 FR; that is **not verified**.
5. **Shipping the rank file.** Bundle it in the app (needs share-alike on that file, the
   attribution screen and a public copy), or keep it server-only? This plan recommends
   bundling.
6. **FLELex.** Should Okiri write to CENTAL/EarlyTracks about a commercial licence for
   per-level tagging?
7. **The *teaching_hold* review.** A specialist pass over the °-marked words in §2.4, and on
   later bands, to mark genre-skewed words. Approve the time?
8. **Survival vocabulary.** Agree that rare but situational A1/A2 words (§2.5) stay, and are
   simply introduced after the frequent words of their concept?
9. **Lexique 4.15 defect.** Report it to the maintainers, and decide whether to pin 4.15 with
   the repair or use 3.83 until it is fixed.

---

## 6. Sources

Read in this session:
- **Lexique homepage**, lexique.org: version 4.15, the licence statement, the Lexique 4
  citation.
- **Lexique 4.15 zip** (`Lexique415.zip`): `README-Lexique.txt`, `CC.BY.SA.txt` and
  `Lexique4.pdf`. The PDF is New, Pallier, Schalchli, Bourgin & Gimenes (2026), "Lexique 4: A
  major upgrade of the 'Lexique' French lexical database", *Behavior Research Methods*
  58(5), 140, and gives the corpus construction and variable definitions.
- **Lexique 3.83 zip**: README, licence file and data. New, Pallier, Brysbaert & Ferrand
  (2004); New, Brysbaert, Véronis & Pallier (2007), *Applied Psycholinguistics* 28(4),
  661–677.
- **OpenLexicon** README (github.com/chrplr/openlexicon): CC BY-SA 4.0 unless stated otherwise,
  and the citation requirement.
- **FLELex download page**, cental.uclouvain.be/cefrlex/flelex/download/: CC BY-NC-SA 4.0 and
  the three files. Also the project page. François, Gala, Watrin & Fairon (2014), LREC.
- **FrequencyWords** README and LICENSE (github.com/hermitdave/FrequencyWords), and
  `content/2018/fr/fr_full.txt`.
- **wordfreq** README (github.com/rspeer/wordfreq): licence and sunset notice.
- **Wiktionary**, "Frequency lists/French" (en.wiktionary.org).
- **Creative Commons:** the Attribution-ShareAlike 4.0 legal code, from the copy in the Lexique
  zip, and the CC FAQ (creativecommons.org/faq): adaptations, collections, databases and the
  *sui generis* right, "substantial portion", facts, and effective technological measures.
- **Okiri:**
  - `docs/curriculum-map.md` §4 and §7;
  - `docs/redesign-pass3-notes.md`;
  - `docs/workplan.md`;
  - `docs/feed-recommender-design.md` §5.3 and §14;
  - `docs/backend-clip-pool.md` (difficulty, `word_frequency`);
  - `ios/FluentFrenchIOS/Services/` (`FeedRanker`, `FeedModel`, `FeedPractice`,
    `ConceptSelector`, `FoundationSeeder`, `KeyVocabulary`, `ReadingLevelEstimator`,
    `LevelProgress`, `Tuning`);
  - `State/AppStore.swift` (`capture`, `foundationSlice`);
  - `Models/Models.swift` (`GapItem`) and `Models/Gloss.swift`;
  - `backend/migrations/0002_clip_pool_schema.sql`;
  - `backend/supabase/functions/enrich/index.ts` and `_shared/config.ts`.

Checked but not read at the source:
- **Leipzig Corpora Collection:** the download page is behind an anti-bot challenge.
- **OPUS OpenSubtitles terms:** the page returned 404; the attribution request is from a
  search summary.
- **French Wiktionary frequency page:** returned HTTP 429.
- **SUBTLEX-FR:** no stand-alone page found.
