```gate
language: ht
primary_source: VOA Kreyòl (Voice of America Haitian Creole service, www.voanouvel.com), article text produced by VOA, counted by Okiri; v0 preview counted from the www.voanouvel.com documents of FineWeb-2 hat_Latn; re-ranked by Okiri's own corrected clip-pool captions once about 20 hours exist
primary_url: https://www.voanouvel.com/
primary_licence: public-domain
licence_url: https://www.voanews.com/p/5338.html
licence_checked: 2026-12-09 [V] (VOA "Copyright Statement" re-read with curl today: "All text, audio and video material produced exclusively by the Voice of America is in the public domain. Credit for any use of VOA material should be given to voanews.com, Voice of America, or VOA"; third-party AFP, AP and Reuters material is excluded and "is not in the public domain")
commercial_use: yes
share_alike: no
lemmatised: no
lemmatiser: Okiri's own spelling and short-form folding code (no third-party licence; Build below); no released Kreyòl lemmatiser fits [I]; the UD Haitian Creole treebanks (CC BY-SA 4.0) are used only as a hand-check test set
version_pin: build: a crawl manifest of VOA Kreyòl article ids (/a/<id>.html) with fetch date and SHA-256, recorded when the list is built; v0 preview: FineWeb-2 commit af9c13333eb981300149d5ca60a8e9d659b276b9, data/hat_Latn/train/000_00000.parquet (296,986,097 bytes, SHA-256 a20a800fdcc8876c15daf42e7d1980dbcefd12037f321048374c9c8affae62f4)
written_by: Claude (AI), session 8 (languages B); migrated 2026-12-09 from the interim docs/curriculum/notes/ht.md §4, primary changed at the migration (see Sources)
```

# Haitian Creole (ht, Kreyòl ayisyen): frequency vocabulary plan

**Status:** reviewed draft, session 8 (languages B), 9 December 2026; migrated the same day from
the interim `docs/curriculum/notes/ht.md` §4 to `docs/languages/STANDARD.md` §2.4. The plan applies
`docs/vocabulary-frequency-plan.md` (French) to Kreyòl: the most-used words surface first, in
lessons and in the feed (owner decision D4). Written by Claude (AI); no native speaker checked it.

**What changed at the migration (substantive; the reviewers did not see it).** The interim primary
was **FineWeb-2 `hat_Latn`** under the **ODC-By 1.0** licence. ODC-By 1.0 is not in the allowed set
of STANDARD §2.4 (CC0, CC BY, CC BY-SA, ODbL, PDDL, MIT, Apache-2.0, public domain, okiri-own), so
it cannot be the primary. The primary is now **VOA Kreyòl**, the public-domain news text of the
Voice of America's Haitian Creole service, which was already the largest single domain in the
interim filtered corpus (17,803 of 77,791 kept documents, 23%) and was already named as a companion
("once licensed and corrected"). Its licence was read today at the source [V]. FineWeb-2 becomes a
server-side cross-check (case A of `vocabulary-frequency-plan.md` §1.2: no table derived from it is
shipped), which also removes the interim Produced Work / Derivative Database question from the
shipped path. Logged in `docs/curriculum/reviews/ht.md` (post-review changes, owner row on the
choice) and in the map's judgement calls.

**Tags.** [V] read today at the named URL; [V computed] counted today from a named file with
Okiri's own script; [V-doc] from another Okiri document (named); [I] the author's knowledge,
unchecked; *(judgement)* a choice.

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **VOA Kreyòl** (www.voanouvel.com) | Written news Kreyòl produced by VOA, actively published (the front page's only 2026-12-09 timestamps equal the fetch time, so currency of publication is [I]) | VOA articles; v0 preview = the www.voanouvel.com documents inside FineWeb-2 `hat_Latn` train | 17,969 documents, 3,576,217 tokens, 56,035 forms in the preview [V computed] | Public domain (VOA Copyright Statement, https://www.voanews.com/p/5338.html) [V VOA Copyright Statement, voanews.com/p/5338.html, read 2026-12-09]; US government work [I for the statute] | [V] | **primary** |
| **CMU Haitian Creole text** (`newswire-all.ht`, `1600_medical_domain_sentences.ht`) | A second written column | Newswire and medical sentences | 13,517 + 1,619 lines; 332,862 + 9,960 tokens [V computed, interim §4] | CMU permissive licence (`COPYING`: use, copy, modify, sell, with conditions 1, 2, 3, 5) [V CMU `COPYING`, www.speech.cs.cmu.edu/haitian/COPYING, read 2026-12-09] | [V] | companion (weighted column; CMU conditions apply; its custom licence is permissive but is not one of the §2.4 identifiers, so it is never the primary) |
| **Okiri clip-pool captions** | Spoken Kreyòl, as the feed is | Okiri's own corrected captions | none counted yet | okiri-own | [V-doc `launch-languages.md` §4.2] | companion now (spoken items), long-term primary at about 20 hours |
| **FineWeb-2 `hat_Latn`** (Hugging Face, commit af9c133) | Large web corpus | Common Crawl web text, filtered | 224,472 documents raw; 77,791 kept, 34,597,942 tokens, 383,426 forms after the interim filter [V computed, interim §4] | ODC-By 1.0 [V FineWeb-2 dataset card, huggingface.co/datasets/HuggingFaceFW/fineweb-2, read 2026-12-09]; Common Crawl Terms of Use [V commoncrawl.org/terms-of-use, read 2026-12-09] | [V] | **cross-check internal** (server-side only; was the interim primary) |
| **Leipzig `hat_community_2017`** | Sentence corpus | Web, Wikipedia-skewed | 23,384 sentences, 271,443 tokens [V computed, interim §4] | CC BY 4.0 claimed; licence page behind an anti-bot check, **not verified** | [I] | cross-check internal, only after the licence is read |
| **UD Haitian Creole treebanks** (Autogramm, Adolphe) | Manual lemmas | 144 Cap-Haïtien sentences; 3,314 Bible-derived sentences | small | CC BY-SA 4.0 [V UD_Haitian_Creole-Autogramm and -Adolphe READMEs, github.com/UniversalDependencies, read 2026-12-09] | [V] | test set for the folding rules; rules are hand-written, not trained on them |
| **Wikipedia ht** | Encyclopaedic text | 72,149 articles, many bot stubs [V-doc `launch-languages.md` §4.2] | — | CC BY-SA | [V-doc] | rejected (share-alike and skewed) |
| **FrequencyWords / OpenSubtitles, wordfreq** | Subtitle lists | — | none for `ht` | — | [V-doc `launch-languages.md` §4.2] for OPUS; [I] for wordfreq | rejected (does not exist) |
| **FLEURS, Common Voice** | Read speech | — | none for Kreyòl | — | [V-doc `launch-languages.md` §2.3] | rejected (does not exist) |
| **CC-100 `ht`**, **NLLB-mined pairs** | Web text, MT pairs | — | 9.1 MB (CC-100) [V-doc `launch-languages.md` §4.2] | Common Crawl terms; mixed | [V-doc] | rejected (not needed; mixed provenance) |
| **MIT-Haiti materials** | Academic Kreyòl | — | — | CC BY-NC-SA on video credits [V-doc `african-creole.md` §3.2, itself I/secondary] | [I] | rejected for ranking (NonCommercial); terms checked by hand only |
| **Valdman et al. 2007 dictionary** | Lemma forms | — | — | all rights reserved [I] | [I] | lemma checks by hand only, never ranked |

**Reason for the choice.** VOA Kreyòl is the only sizeable Kreyòl text whose licence clears
STANDARD §2.4 outright (public domain, commercial use allowed, no share-alike, no derivatives
limit) and that was read at the source today. The Copyright Statement sits on voanews.com; the
www.voanouvel.com footer links to the same page (https://www.voanews.com/p/5338.html), so it
covers the Kreyòl site [V, both re-read by reviewer C on 2026-12-09]. It is edited, current and in the official spelling
far more consistently than general web text, and it is not machine-translated (the interim
filter's main problem: 62% of raw FineWeb-2 documents were dropped as probable MT). Its weaknesses
are register and size: it is news (in the preview head: *prezidan*, *ameriken*, *peyi*), and 3.6M
tokens thin out above about 10,000 forms. CMU newswire adds a second written column; spoken items
(particles, fillers, greetings) must come from clip-pool captions (*bonswa* and *monchè* have 2
occurrences each in the preview [V computed]). The interim licence texts (FineWeb-2 card, ODC-By
1.0, Common Crawl terms, CMU `COPYING`, UD READMEs) were read on 9 December 2026 by the author and
reviewer B [V]; their quotations are kept under "Licence texts read" below.

**Licence texts read** (interim, 9 December 2026, kept for the cross-check and companion sources):

| Source | URL read | Licence wording (quoted) |
|---|---|---|
| FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | YAML header `license: odc-by`; "The dataset is released under the **Open Data Commons Attribution License (ODC-By) v1.0** … The use of this dataset is also subject to CommonCrawl's Terms of Use." [V] |
| ODC-By 1.0 licence text | https://opendatacommons.org/licenses/by/1-0/ | §4.3 "Notice for using output (Contents). Creating and Using a Produced Work does not require the notice in Section 4.2. However, if you Publicly Use a Produced Work, You must include a notice …"; no share-alike term by name [V] |
| Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | "CC strongly recommends that you obtain the advice of legal counsel before making any use, including commercial use, of the Service and/or the Crawled Content. BY USING THE CRAWLED CONTENT, YOU AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD PARTIES IN AND TO THE MATERIAL CONTAINED THEREIN." [V] |
| CMU Haitian Creole data `COPYING` | http://www.speech.cs.cmu.edu/haitian/COPYING (identical to `text/COPYING`) | "Permission is hereby granted, free of charge, to use and distribute this data and its documentation without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of this work … subject to the following conditions: 1. The data must retain the above copyright notice … 2. Any modifications must be clearly marked as such. 3. The author names and institution are retained. 4. Neither the authors nor the institution are used to endorse or promote products … 5. Any commercial, public or published work that uses this data must contain a clearly visible acknowledgment as to the provenance of the data." [V] |
| UD Haitian Creole treebanks (READMEs) | https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Autogramm/master/README.md and `…/UD_Haitian_Creole-Adolphe/master/README.md` | Both "License: CC BY-SA 4.0". Autogramm: 144 sentences, Cap-Haïtien dialect, "Lemmas: manual native". Adolphe: 3,314 sentences, "300,000+ words selected from 1 bible-related source", lemmas "converted with corrections" [V] |
| VOA Copyright Statement (new at the migration) | https://www.voanews.com/p/5338.html | "1. All text, audio and video material produced exclusively by the Voice of America is in the public domain. Credit for any use of VOA material should be given to voanews.com, Voice of America, or VOA. However, voanews.com content may also contain text, video, audio, images, graphics, and other copyrighted material that is licensed for use in VOA programming only. This material is not in the public domain …" and "2. Third Party Content: VOA has individual licenses from Agence France Presse (AFP), the Associated Press (AP) and Reuters … All three agencies' material is copyrighted …" [V, read 2026-12-09] |

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (server-side ranking, case A; a rank file bundled in
the app, case B; glosses in a separate file; a credits entry):

- **The principle (one rule for every source).** Counts are facts: the licence of a text does not
  follow a frequency count of it; what binds a shipped table is the licence of the **database** it
  is extracted from (`vocabulary-frequency-plan.md` §1.2, the CC FAQ point) *(judgement on
  application)*.
- **VOA (primary).** Public domain: a bundled rank table (case B) carries no licence condition.
  VOA asks for credit, so About → Credits names "Voice of America (VOA Kreyòl)". **Only text
  produced by VOA** is counted: articles credited to AFP, AP or Reuters, and any third-party
  material, are excluded at crawl time, because VOA states that material is copyrighted and "may not
  be … stored in a computer except for personal and non-commercial use" [V]. The preview's crude
  agency-name match hits 964 of 17,969 documents (an upper bound: it also matches mentions)
  [V computed]; the build drops credited articles by byline. Okiri ships counts only, never VOA
  sentences as lesson text unless a later content decision allows public-domain quotations.
- **CMU (companion).** If CMU counts contribute to a shipped table: condition 1 (retain CMU's
  copyright notice, the list of conditions and the disclaimer, in the file and in Credits),
  condition 2 (mark the derived counts as modified), condition 3 (keep the author names and
  institution) and condition 5 (a "clearly visible acknowledgment as to the provenance of the
  data": Carnegie Mellon University, Language Technologies Institute) [V, `COPYING` read by the
  author and by reviewer B on 9 Dec 2026].
- **FineWeb-2 (cross-check, server-side only).** Case A: no FineWeb-2-derived number is shipped,
  so no ODC-By notice is required, though credit is good practice. The interim reading stays on
  record in case that ever changes: a bundled table extracted from FineWeb-2 is probably a
  **Derivative Database** under ODC-By 1.0 (definitions re-read on 9 Dec 2026: "Extracting or
  Re-utilising the whole or a Substantial part of the Contents in a new Database" against a
  Produced Work "resulting from using … the Contents (via a search or other query)") and would have
  to be conveyed under ODC-By with its URI and no added restriction (§4.2, §4.4) [V]. Common Crawl
  asks users to respect third-party copyright and to take legal advice before commercial use [V].
  The lawyer question (Produced Work or Derivative Database; Common Crawl's advice) belongs in
  `vocabulary-frequency-plan.md` §1.5, a file outside this session's scope (owner row in
  `reviews/ht.md`).
- **CC BY-SA databases** (UD treebanks, a Wikipedia dump) are never ranked from, so no share-alike
  reaches a shipped table; Wikipedia ht *text* inside FineWeb-2 does not change FineWeb-2's licence
  *(judgement; resolver, 9 Dec 2026)*.
- **Keep glosses separate**, keyed by lemma, as for French.

## Build

- **Collection (primary).** Crawl VOA Kreyòl article pages (`/a/<id>.html`) from www.voanouvel.com,
  keep the article body, drop bylines credited to AFP, AP or Reuters, captions of third-party
  images, comments and navigation; record the manifest (ids, fetch date, SHA-256) as the version
  pin. Until the crawl exists, the v0 preview uses the www.voanouvel.com documents of FineWeb-2
  server-side only.
- **Tokeniser** (Okiri's own script, no third-party licence): lower-casing letter regex keeping
  accented letters (*à è ò é ê ô*) and one apostrophe segment [V computed, used today].
- **Lemmatisation = spelling folding plus short-form folding.** Kreyòl has no inflection, so (rules
  from the interim plan, corrected after review):
  1. NFC-normalise and lower-case; keep *è ò à* (they are spelling, not aids);
  2. fold pronoun short forms to full forms (*m*→*mwen*, *w*→*ou*, *l*→*li*, *n*→*nou*,
     *y*→*yo*) and marker variants (*t*→*te*, *ape*/*pe*→*ap*, *prale*/*apral*/*pra*→*pral*,
     *av*/*a*/*ava* (future)→*va*); ambiguous single letters (*a*, *n*, *l*) are folded only by a
     context rule, otherwise counted separately;
  3. fold verb short/long pairs (`verb-short-and-long-forms`) to the long form, including
     *ka*/*kab*/*kapab*→*kapab* (one direction only). **Exception:** *konn* in marker position
     (directly before a verb) is the habitual marker of `habitual-konn` and is counted as its own
     lemma `konn(HAB)`, never folded into the verb *konnen*; the same context rule as for *a*, *n*,
     *l* decides (resolver, 9 Dec 2026);
  4. count determiner shapes (*la, a, an, lan, nan*) as one lemma `DET`, separately from
     preposition *nan* and future *a* where context decides (rule-based, reviewed);
  5. fold common non-standard spellings to the 1979 form (*eske*→*èske*, French-style *ou*/*w* and
     *qu*/*k* variants) from a variant table seeded from corpus pairs and reviewed by the two AI
     reviewers (no native review);
  6. tag French and English tokens `fr`/`en` but keep them; tag northern forms `nord` and map them
     to the central lemma;
  7. drop numbers, URLs and capitalised mid-sentence names not in the lemma table.
- **Proper nouns and artefacts.** News text is name-heavy (*ayiti*, *ameriken*, *prezidan* in the
  preview top 30 [V computed]): capitalised mid-sentence names not in the lemma table are dropped
  (rule 7); country and nationality words are kept as vocabulary. English leakage (*the* in the
  interim FineWeb-2 top 60) needs a per-paragraph language filter before shipping.
- **Exclusions from ranking:** Bible and Jehovah's Witnesses text; the FineWeb-2 `ht.`/`ht-` MT
  subdomains (138,044 documents; this rule also drops ht.wikipedia.org, 19 documents in the test
  split per reviewer B's count, which is not covered by the MT rationale) [V computed, interim];
  NLLB-mined pairs; song lyrics (counted only for culture items, never stored as text); third-party
  agency text in VOA.
- **Hand-pinned lists** (ranked by hand, not by count): numbers and the fused "year"/"hour" forms
  (`numbers-time`), the five pronouns and short forms, the TMA markers (*te, ap, pral, va, ta,
  konn, fin, sot, fèk*), the determiner shapes and *yo*, *pa*, *se*, *ye*, the question words,
  greetings and politeness formulas (*bonjou*, *bonswa*, *mèsi*, *tanpri*, *souple*, *onè*/*respè*),
  which are under-counted in news text *(judgement)*.
- **Version pin:** the gate block (crawl manifest at build; preview pinned to FineWeb-2 commit
  af9c133 and the train parquet's SHA-256).

## Targets and bands

Cumulative lemma targets from the map (planning numbers, not measured; lower than French above B2
by design, map judgement call 10):

| Level | Cumulative target | Rank band (folded lemmas) | Notes |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Function words and A1 markers first; then the shared A1 vocabulary ids. Top 1,000 forms cover 79.4% of preview tokens before folding [V computed] |
| A2 | ~2,000 | 1,001–2,000 | Includes `agglutinated-article-nouns` |
| B1 | ~3,000 | 2,001–3,000 | Includes `diaspora-and-remittances-vocab`; spoken items (particles) come from clip counts, not from news text |
| B2 | ~5,000 | 3,001–5,000 | News text suits this band |
| C1 | ~7,000+ | 5,001–7,000 | Proverb and lyric lexicon from the clip pool and PD sources |
| C2 | ~10,000+ | 7,001–10,000+ | Literary and rural words; news text thin here |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ht.bandEdges` (proposal;
neither config exists for ht yet): `[500, 1000, 2000, 3000, 5000, 7000, 10000]`, the map's targets
with a 500 split inside A1 as in the French config's first edge *(judgement)*.

## Lessons and feed

- **Vocabulary concepts draw from the bands** of their level: the A1 shared vocabulary ids from
  ranks 1–1,000 (`everyday-vocab` takes about 300 core lemmas there), A2 themes from 1,001–2,000,
  and so on; every vocabulary entry in `notes/ht.md` names its band. Theme lemmas outside the band
  are allowed when the theme needs them (market words, kin terms) *(judgement)*.
- **Marker and function-word concepts** use the ranks for ordering checks, not for content: preview
  ranks *te* 9, *ap* 14, *pral* 29, *ta* 52, *bezwen* 293, *va* 351, *fin* 402, *konn* 573,
  *sot* 598, *fò* 785, *fèk* 1,225; *eske* 1,266 against *èske* 1,896 [V computed]. The interim
  FineWeb-2 ranks quoted in `notes/ht.md` ("FW2 rank n") are kept there as the reviewed figures;
  they rank spelling forms, not lemmas.
- **Feed.** Clip ranking and pre-teaching use the folded ranks: a clip's unknown-word share is
  computed against the learner's band, and the top unknown lemmas above the learner's band are
  pre-taught (`vocabulary-frequency-plan.md`) *(judgement)*. Spoken items are ranked from
  clip-pool captions as soon as they exist.

## Checks

- **Coverage figures** [V computed today, VOA preview: www.voanouvel.com documents of FineWeb-2
  `hat_Latn` train, no filter beyond the host]: 17,969 documents, 3,576,217 tokens, 56,035 forms;
  top 100 forms cover 49.0% of tokens, top 500 69.9%, top 1,000 79.4%, top 2,000 87.4%, top 5,000
  94.3%, top 10,000 97.1%. Head: *nan, yo, a, pou, yon, ki, la, an, te, li, ak, sou, sa, ap, fè,
  di, l, e, gen, se, peyi, pa, prezidan, nou, moun, ke, kote, ameriken, pral, pase, ayiti, apre,
  pran, de, bay, lòt, tou, pandan, konnen, tout*.
- **Interim counts kept** [V computed, 9 Dec 2026, interim notes §4]:

| Corpus | Docs / lines | Tokens | Forms | Top 100 | Top 500 | Top 1,000 | Top 2,000 | Top 5,000 | Top 10,000 |
|---|---|---|---|---|---|---|---|---|---|
| FineWeb-2 `hat_Latn` train (filtered) | 77,791 of 224,472 docs | 34,597,942 | 383,426 | 47.0% | 63.9% | 72.0% | 79.5% | 87.4% | 91.6% |
| FineWeb-2 `hat_Latn` test (religious and French filter only) | 2,212 of 2,282 docs | 1,088,084 | 42,759 | 49.7% | 66.9% | 75.3% | 83.2% | 91.2% | 95.1% |
| CMU `newswire-all.ht` | 13,517 lines | 332,862 | 18,547 | 53.6% | 72.0% | 80.1% | 87.0% | 93.9% | — |
| CMU medical sentences | 1,619 lines | 9,960 | 924 | 72.1% | 95.4% | 100% | — | — | — |
| Leipzig `hat_community_2017` (licence unverified) | 23,384 sentences | 271,443 | 18,716 | 60.8% | 75.8% | 82.0% | 87.7% | 93.5% | — |

  Interim filter, in order: drop Bible and JW domains (5,899 docs); drop `.pdf` URLs; drop
  documents where a 15-word French or 14-word English marker set outnumbers a 16-word Kreyòl marker
  set (737 French, 2,001 English); drop hosts beginning `ht.` or `ht-` (138,044 docs, 79.1M tokens),
  subdomains of multilingual sites that are almost certainly machine-translated *(judgement; host
  list V computed, MT status I)*. Largest kept domains: www.voanouvel.com (17,803 docs),
  netalkolemedia.com (2,394), www.forumhaiti.com (1,033), haitian.participate.nyc.gov (930),
  kreyolenfo.com (873). Interim FineWeb-2 marker ranks: *te* 11, *ap* 19, *ta* 46, *pral* 48,
  *konn* 152, *fin* 213, *va* 521, *sot* 517, *fèk* 1,745; *èske* 293 vs *eske* 562. Reviewer B's
  test-split recount agreed (*te* 13, *ap* 20, *pral* 29, *bezwen* 83).
- **Cross-checks to run at build:** VOA folded ranks against the filtered FineWeb-2 ranks and CMU
  newswire (server-side); UD treebank lemmas as a test of the folding rules.
- **Known data problems:** news register (VOA, and VOA is also 23% of the interim FineWeb-2 corpus,
  so the two are not independent); spoken items under-counted (*bonswa*, *monchè*: 2 each in the
  preview); spelling variation online (*eske* outnumbers *èske* in the preview); English leakage in
  web text; the folding table is AI-reviewed only (owner row); the Leipzig licence is unread; the
  agency-exclusion count above is a crude upper bound.
