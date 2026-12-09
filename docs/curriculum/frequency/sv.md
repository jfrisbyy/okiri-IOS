# Swedish (`sv`): frequency vocabulary plan

**Status:** session 7, 9 December 2026, per `docs/languages/STANDARD.md` §2.4. AI only; no
native speaker has checked any of this. It applies `docs/vocabulary-frequency-plan.md` (French)
to Swedish and replaces the "Okiri pool captions first" ordering of `docs/languages/sv.md` §2.1
for the **primary** slot only. The pool captions stay the long-term spoken re-ranking layer (see
Sources). The reason is that the gate needs a primary source that is pinned and licence-checked
today, and the pool has no Swedish counts yet.

**Evidence tags.** [V] means read today (2026-12-09), with the URL given. [V computed] means
computed today from a downloaded file, with the method given. [V-doc] means taken from the named
Okiri document. [V-att] means attested in the named corpus file. [I] means my knowledge,
unverified. No Swedish example sentences appear here: only lemmas, single forms and labels.

```gate
language: sv
primary_source: Språkbanken Text, Twitter Mix word statistics (stats_twitter.csv, Korp/Sparv-annotated, corpus updated 2022-11-09)
primary_url: https://svn.spraakbanken.gu.se/sb-arkiv/pub/frekvens/stats_twitter.csv.zip
primary_licence: CC-BY-4.0
licence_url: https://creativecommons.org/licenses/by/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence text read at licence_url; the CC-BY-4.0 statement for this file read on https://sprakbanken.se/en/resources/twitter)
commercial_use: yes
share_alike: no
lemmatised: yes
lemmatiser: n/a (the file already carries Sparv lemmas, SALDO lemgrams and compound analysis; Sparv is MIT [V], SALDO is CC-BY-4.0 [V]); the same Sparv pipeline is used for Okiri's own pool counts
version_pin: stats_twitter.csv.zip, 228,854,264 bytes, Last-Modified 2025-04-22, sha256 8a5dd889b9039532a2388806de5899eff94a76672e495e9300a32a0b84bf5926; inner stats_twitter.csv 837,866,259 bytes dated 2025-03-07; 499,986,353 tokens
```

---

## Sources

The choice in one line: **the largest openly licensed, already lemmatised list of informal
written Swedish** (Twitter Mix, CC BY 4.0, no share-alike) is the primary. A subtitle list
(FrequencyWords) is the spoken-like cross-check, and Okiri's own caption and radio counts become
the spoken re-ranking layer once they exist.

| # | Source | What it gives | Corpus and size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| 1 | **Språkbanken Text, Twitter Mix word statistics** (`stats_twitter.csv.zip`) | One row per token type and tag: `token`, `POS` (SUC tagset), `lemma`, `SALDO sense`, `lemgram`, `compound`, `count`. The header was read in the file | Tweets from "a selection of Swedish Twitter users". 499,986,353 tokens, 52,338,086 sentences, corpus updated 2022-11-09 [V https://sprakbanken.se/en/resources/twitter]. The token sum of the file equals the page figure [V computed]. Years covered are not stated on the page [I: roughly the 2010s to 2022] | **CC BY 4.0** for the statistics file, from the page's download table [V same URL]. CC BY 4.0 legal code read [V https://creativecommons.org/licenses/by/4.0/legalcode.en] | [V] page, licence and file (downloaded, 228,854,264 bytes, sha256 in the gate block) | **Primary.** It is lemmatised with lemgrams, has compound analysis, is informal (first and second person, spoken spellings present), and has no share-alike |
| 2 | **FrequencyWords** (hermitdave), `content/2018/sv/sv_full.txt` and `sv_50k.txt` | Word **forms** with counts, not lemmatised and not cleaned | OPUS OpenSubtitles 2018 [V README]. `sv_full.txt` is 12,777,666 bytes (HTTP HEAD, etag `c2ad68e3…`) [V]. `sv_50k.txt` was downloaded (623,913 bytes); its top forms are *jag*, *det*, *är*, *du*, *att* [V-att: `sv_50k.txt`] | Content **CC BY-SA 4.0**, code MIT [V https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md and `/LICENSE`] | [V] | **Cross-check, internal.** Subtitle dialogue is the closest open proxy for speech. It is not lemmatised, and blending it into a bundled file would bring share-alike in, so it ranks nothing on its own |
| 3 | **Okiri pool counts**: Swedish captions of allowlisted channels plus Scribe transcripts of radio (`docs/languages/sv.md` §2.1 rows 1–2) | Spoken forms as said (*dom*, *mej*, *nåt*) | Target ≥ 2M running words before use [V-doc: `docs/languages/sv.md` §2.1] | Okiri's own counts; transcripts are not redistributed [I] | Planned, not built | **Companion: spoken re-ranking layer** (Build step 7). It replaces nothing in the gate block until it exists and is pinned |
| 4 | **Språkbanken, 8 Sidor word statistics** (`stats_attasidor.csv.zip`) | Same Korp format | Easy-Swedish news, 5,704,414 tokens [V https://sprakbanken.se/en/resources/attasidor] | **CC BY 4.0** [V same URL] | [V] page | **Companion**: A2–B1 graded-reading profile and pre-teaching for easy news |
| 5 | **Språkbanken, Swedish Wikipedia word statistics** (`stats_wikipedia-sv.csv.zip`) | Same Korp format | 235,438,718 tokens [V https://sprakbanken.se/en/resources/wikipedia-sv] | **CC BY 4.0** [V same URL] | [V] page | **Companion**: written and encyclopaedic profile for B2–C1 reading (`news-and-media-vocab`, `academic-lexicon`) |
| 6 | **SUC 3.0 word statistics** (`stats_suc3.csv.zip`) | Same Korp format, from a balanced, hand-checked corpus | 1,166,593 tokens [V https://sprakbanken.se/en/resources/suc3] | **CC BY 4.0** for the statistics file (and the scrambled SUCX download) only; the SUC 3.0 corpus itself "requires that every user signs an individual license" [V same URL, read again 2026-12-09 by the review resolver] | [V] page | **Cross-check, internal**: a balanced written baseline for the top 2,000 |
| 7 | **Swedish Kelly list** | 8,425 lemmas with CEFR level (1–6), SALDO sense links | SweWAC web corpus, 114M words [V https://sprakbanken.se/en/resources/kelly] | Stated inconsistently: the text says "CC-BY-SA 3.0, LGPL 3.0", the download table says CC-BY-4.0 for both files [V same URL] | [V] page and `kelly.xml` downloaded (8,425 entries [V computed]) | **Cross-check, internal** (level hints). Nothing derived from it ships until Språkbanken confirms one licence |
| 8 | **SVALex** (and SweLLex) | Per-CEFR-level frequencies from L2 coursebooks | 15,681 entries [V-doc: `docs/languages/sv.md` §2.1, S15] | **CC BY-NC-SA 4.0** [V-doc: same] | [V-doc] | **Cross-check, internal only** (NonCommercial). Never primary, never shipped |
| 9 | **wordfreq** (Robyn Speer) | Form frequencies (Zipf), Swedish included with 5 sources [V README language table] | Wikipedia, subtitles, web, Twitter and Reddit [V README language table, raw.githubusercontent.com, read 2026-12-09]; a snapshot "through about 2021" [V same README] | Code Apache 2.0, data **CC BY-SA 4.0**; "the data is unlikely to be updated again" [V https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md] | [V] | **Rejected**: not lemmatised, not updated, and the author asks that the data not be converted to CSV without attribution |
| 10 | **Leipzig Corpora Collection**, Swedish | Form lists from news and web sentences | not read | CC BY 4.0 per Wiktionary [V-doc: `vocabulary-frequency-plan.md` §1.1, for French]; not read at the source | **Not verified**: https://wortschatz.uni-leipzig.de/en/download/Swedish returned an Anubis anti-bot challenge page today [V], which I did not get around | **Rejected for now** (forms only, written register); revisit only as a cross-check |
| 11 | **RixVox** (KBLab) | Riksdag speech aligned to transcripts, 5,493 h | Formal spoken Swedish [V-doc: `docs/languages/sv.md` §2.1, S10] | CC BY 4.0 [V-doc: same] | [V-doc] | **Companion (later)**: formal spoken register for B2–C1, if transcripts are counted with Sparv |
| 12 | SUBTLEX-style Swedish list | Not found | — | — | [I] no Swedish SUBTLEX is known to me | n/a |

**Why Twitter Mix and not the subtitle list.** Both are informal. Twitter Mix wins on three
counts:
- **It is lemmatised already, with lemgrams.** Lemgrams separate homographs by part of speech
  (*sen* as adverb, preposition and subjunction are separate rows [V-att: Twitter Mix]).
  FrequencyWords would need a full lemmatisation pass with no part-of-speech context.
- **It is CC BY 4.0.** A bundled rank file then carries attribution only, with no share-alike
  boundary to manage.
- **Spoken spellings are present and already folded.** The file has *dom* (141,973 tokens),
  *nåt* (95,542), *mej* (6,842), *sa* (114,549) and *asså* (24,324). Sparv maps *mej* to
  `jag..pn.1`, *nåt* to `någon..pn.1`, *sa* to `säga..vb.1` and most *dom* to `de..pn.1`
  [V-att: Twitter Mix, counts summed over all rows of each lower-cased form].

**Its weaknesses** (handled in Build and Checks): English tokens and hashtags, 24.5% of word
tokens with no lemma, and a written register, so spoken forms are under-counted compared with
real speech.

---

## Licence obligations

Follows `vocabulary-frequency-plan.md` §1.2, with one simplification: the primary is **CC BY 4.0,
not CC BY-SA**, so there is no share-alike boundary for the primary.

| Use | What Okiri must do |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`, hidden from clients by RLS) | Nothing is required for use alone. Credit Språkbanken anyway (good practice, and the page gives a data citation) [V CC BY 4.0 legal code §3(a)(1), creativecommons.org/licenses/by/4.0/legalcode.en, read 2026-12-09: the attribution conditions apply "if You Share the Licensed Material"] |
| **B. Bundled rank file** in the app (lemma, rank, band, part of speech, form-to-lemma map) | **Attribution per CC BY 4.0 §3(a)**: name Språkbanken Text, cite "Språkbanken (2022). Twitter Mix (updated: 2022-11-09). Enriched and distributed by Språkbanken. https://doi.org/10.23695/r5vp-v013" [V citation text on the page], link the licence, and state that the data was modified (filtered, re-ranked, spoken forms folded). Section 2(a)(5)(B) of the licence forbids applying effective technological measures that restrict recipients' rights [V legal code]. As for French, also publish the same TSV at a public URL, DRM-free [I: the cheap insurance of `vocabulary-frequency-plan.md` §1.2]. **No share-alike**: the file may carry any licence Okiri chooses, as long as the attribution stays |
| **C. One word's rank shown in the UI** | Nothing on its own; covered by B |
| **D. Glosses, examples and lesson content** | **Keep them in a separate file keyed by lemma**, never as extra columns of the rank file. This is not required by CC BY, but it keeps the pattern identical across languages and keeps any CC BY-SA companion (FrequencyWords, wordfreq) from ever touching Okiri's content |
| **E. The SALDO lemgrams and sense ids** in the file | SALDO is CC BY 4.0 [V https://sprakbanken.se/en/resources/saldo]. Add SALDO (Borin, Forsberg, Lönngren) to the same credits entry if lemgrams ship in the bundled file |
| **F. Cross-check sources** (FrequencyWords and wordfreq CC BY-SA; Kelly unresolved; SVALex NC) | **Never** merged into the bundled file or used to set a shipped rank. Internal comparison reports only. SVALex is NonCommercial, so even server-side use for a paid app needs the licensor's permission [I, as `vocabulary-frequency-plan.md` §1.2 infers for FLELex] |
| **G. Okiri pool counts** (Sources row 3) | Okiri's own measurements. When they re-rank the list (Build step 7), the bundled file becomes a blend of a CC BY 4.0 source and Okiri's counts; attribution to Språkbanken stays [I] |

**Credits entry (About → Credits):** "Swedish word frequencies: Språkbanken Text, University of
Gothenburg, Twitter Mix word statistics, CC BY 4.0, modified by Okiri. Lemmas: SALDO, CC BY 4.0."

**For the lawyer list** (`vocabulary-frequency-plan.md` §1.5): whether the underlying tweets'
copyright matters for a statistics file licensed CC BY 4.0 by Språkbanken. Expected answer: no,
because Okiri receives only counts [I].

---

## Build

The build script reads the pinned zip, never the live URL, and records the sha256 above.

1. **Read and pin.** Stream `stats_twitter.csv` (tab-separated, header
   `token POS lemma SALDO sense lemgram compound count` [V-att]). Check the zip's sha256 and the
   token total (499,986,353 [V computed]).
2. **Filter artefacts** (counts from the file [V computed]):
   - punctuation tags `MAD`, `MID`, `PAD`: dropped;
   - tokens that are not alphabetic (mentions, URLs, numbers, emoji): 57,903,902 tokens, dropped;
   - proper nouns (`PM`): 56,553,754 tokens, dropped from the ranking. The tag also catches
     *RT* and similar artefacts [V-att]. Names Okiri teaches (countries, cities, *Sverige*) come
     from the hand-pinned lists;
   - **English tokens**: 210 of the top 1,000 rank keys are unlemmatised forms, mostly English
     function words (*the*, *to*, *is*, *you*) and hashtags such as *svpol* [V computed]. Rule:
     drop a form that has no lemgram **and** is in an English stop list or a FrequencyWords
     `en` top-10k list, unless it is also in the Swedish subtitle list above a set rank
     (keeps *ok*, *typ*, *fika*). The hashtag *svpol* is in a hand-written artefact list.
3. **Lemma key.** Use the first lemgram in the `lemgram` field (e.g. `vara..vb.1`) as the rank
   key, with `lemma` as the display form.
   - **Unlemmatised Swedish forms** (24.5% of filtered word tokens [V computed]) are kept as
     form keys, then mapped by a hand table. Known cases in the top 1,000 [V computed]: *som*
     (the relative particle, with no lemgram in the file), *än*, *första*, *många*, *vilken*.
     They are function words and go to the pinned lists, step 5.
   - **Mis-lemmatised *många*.** Its `JJ` rows are unlemmatised, but its `PN` rows (87,577 +
     19,214 tokens) carry the archaic lemgram `mången..pn.1`. The hand table maps
     `mången..pn.1` to *många*, so no spurious lemma *mången* is ranked and the count of *många*
     is not split [V-att: Twitter Mix, rows *många* PN and *Många* PN, checked by reviewer A on
     2026-12-09].
   - **Multiword lemgrams** (`_` in the key) are kept as entries for the phrasing concepts, not
     counted in the single-lemma ranks.
4. **Swedish-specific tokenisation and folding.**
   - **Compounds.** Swedish writes compounds as one word. The `compound` column gives Sparv's
     split [V-att: header]. Rule, as the map says (`docs/curriculum/sv.md`, "Compounds and lemma
     counts" [V-doc]): rank the compound under its own lemgram when SALDO has one. Also add its
     count to each part's **compound-part count**, a separate column used for the "known when
     its parts are known" rule. Transparent compounds do not consume a lemma slot in the
     targets; opaque ones (SALDO entries whose meaning is not the sum of the parts, flagged by
     hand) do [I].
   - **Particle verbs.** In running text the particle is separated from the verb. The stats file
     counts the verb and the particle separately; Sparv marks some particle verbs as multiword
     lemgrams [I]. Build step: rank particle-verb lemgrams (`..vbm.`) as their own entries, and
     do not subtract them from the simple verb [I]. Pin the top particle verbs of the map's
     `particle-verbs` concept by hand (*tycka om*, *hålla på*, *komma ihåg*, *ge upp*, as listed
     in the map [V-doc]).
   - **Spoken spellings** are folded into the standard lemma, so that pool counts and the
     primary count the same word. Mapping as found in the file [V-att: Twitter Mix]:
     - *mej*, *mig* to `jag`; *dej* to `du`; *sej* to `sig`;
     - *nåt*, *nån* to `någon`; *sa* to `säga`;
     - *dom*, *dem* to `de`.

     The fold works on **lemgrams, not forms**: rows of *dom* and *dem* lemmatised as
     `de..pn.1`, and the *dom* rows tagged as the article `en..al.1` (22,001 tokens), are mapped
     to `de..pn.1` [I: the definite plural article *de* is spoken as *dom*, so either fold is
     consistent]. The noun *dom* (verdict, cathedral), `dom..nn.1` (1,484 tokens lower-case, plus
     capitalised rows [V-att: Twitter Mix, checked by reviewer A on 2026-12-09]), is left
     untouched. *å* is mostly unlemmatised (65,637 of 92,087 tokens [V computed]); fold it
     by hand to *och* and *att* in the pool counts only.
   - **Discourse particles** that Sparv leaves without a lemma or tags oddly are pinned by hand
     (step 5): *asså* (24,306 of 24,324 tokens with no lemgram), *ba* (25,162 of 25,278),
     *typ* (counted as the noun `typ..nn.1`), *liksom* (18,916 with no lemgram)
     [V computed for the counts; I for the analysis].
   - **Diacritics.** Unicode NFC. *å*, *ä* and *ö* are separate letters and are never folded to
     *a* or *o* [V-doc: `docs/languages/sv.md` §2.2]. Lower-case everything except the display
     form. *é* in loans (*idé*, *armé*) is kept [I].
   - **Contractions and clitics.** Swedish has no apostrophe clitics in standard spelling [I].
     Tweet spellings like *va* (for *vad* or *var*) are ambiguous: they are not folded
     automatically, but counted in a review list [I].
   - **Ambiguous spoken spellings.** These forms are homographs of other words and are never
     folded to a single lemma [I]: *ja* (*jag*, or the answer word *ja*), *de* (*det*, or the
     pronoun *de*), *sen* (*sedan*, or the adjective *sen*), *å* (*och* or *att*, or the noun *å*,
     river), *va* (*vad*, *var*, or the tag *va*), *dom* (pronoun or article, or the noun *dom*).
     `sv_forms.tsv` lists them with an `ambiguous` flag and all candidate lemmas (step 8).
5. **Hand-pinned lists** (ranked above any frequency, flagged `pinned`):
   - personal and object pronouns in both written and spoken forms (`personal-pronouns`,
     `object-pronouns`, `spoken-reduced-forms`);
   - numbers 0–20, tens, *hundra*, *tusen*, and the spoken forms of `numbers-time`;
   - function words left unlemmatised by the file (*som*, *än*, *många*, *vilken*, *första*);
   - discourse particles of the map (*ju*, *väl*, *nog*, *då*, *ba*, *liksom*, *typ*, *asså*
     [V-doc: `docs/languages/sv.md` §2.2]);
   - greetings and *tack* routines (*hej*, *hej då*, *tack*, *tack så mycket*);
   - days, months, colours (closed sets, taught as sets at A1);
   - question words, possessives and demonstratives (closed sets of the A1 grammar concepts
     `questions-and-inversion`, `possessive-determiners`, `demonstratives-den-har`).
6. **Register blend before the A1 and A2 lists are frozen (now).** Raw Twitter Mix ranks skew
   towards politics and news (Checks 4) and match only 55.8% of Kelly A1 headwords in their top
   1,000 (Checks 2). The ranks that lessons use for A1–A2 are therefore a **blended rank**: the
   geometric mean of the Twitter Mix rank and the ranks in the two CC BY 4.0 companions,
   8 Sidor and SUC 3.0 statistics (Sources rows 4 and 6) [I: a proposal]. A lemma in the
   Twitter top 2,000 that is absent from the top 5,000 of both companions is deferred to B1 or
   later. Kelly and SVALex are used only as internal flags for the hand review (they never set
   a shipped rank). `everyday-vocab`, `common-verbs` and `common-adjectives` draw from the
   blended rank, not the raw Twitter Mix rank.
7. **Spoken re-ranking (later).** Once the pool has at least 2M words of Swedish captions and
   radio transcripts [V-doc target], run the same Sparv pipeline (MIT
   [V https://raw.githubusercontent.com/spraakbanken/sparv/main/LICENSE]) over them. Blend the
   ranks per lemma: the geometric mean of the Twitter Mix rank and the pool rank [I: a
   proposal]. Lemmas over 3× more frequent in speech move up a band. Stanza Swedish
   (Apache-2.0 [V https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE]) is the
   fallback lemmatiser if Sparv cannot run in the worker.
8. **Output.**
   - `sv_frequency.tsv`: lemma, lemgram, POS, rank, band, count per million, compound-part
     count and a `pinned` flag. CC BY 4.0 attribution goes in the header comment.
   - `sv_forms.tsv`: form to lemma, used by the grader and clip enrichment, with an
     `ambiguous` flag and a list of candidate lemmas for the forms of step 4 (*ja*, *de*, *sen*,
     *å*, *va*, *dom*). The grader matches an ambiguous form against every candidate lemma;
     clip enrichment counts it as known if any candidate is known.
   - Glosses stay in a separate file (Licence obligations, D).

**Version pin:** as in the gate block. A new Språkbanken release is a new pin: re-run Checks and
diff the top 5,000.

---

## Targets and bands

**Cumulative lemma targets: the default** (curriculum-map D5, as in `docs/curriculum/sv.md`
"Vocabulary targets per level" [V-doc]):

| Level | Cumulative receptive target | Rank band owned |
|---|---|---|
| A1 | ~1,000 | 1–1,000 (with 1–500 as the core) |
| A2 | ~2,000 | 1,001–2,000 |
| B1 | ~3,000 | 2,001–3,000 |
| B2 | ~5,000 | 3,001–5,000 |
| C1 | ~8,000 | 5,001–8,000 |
| C2 | ~12,000 | 8,001–12,000 |

**Why the default and not a Swedish value.**
- Transparent compounds do not count as lemmas (Build step 4), so the count stays comparable to
  French lemma counts [I].
- Swedish inflection is lighter than French verb inflection [I], so lemma counts do not
  inflate.
- The coverage figures below are too noisy (tweet register, English, unlemmatised tokens) to
  justify a different value.

These are planning numbers, not research findings.

**Band edges** (for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.sv.bandEdges`): the
same seven edges as the shipped default [V-doc: `backend/supabase/functions/_shared/config.ts`
line 67 and `ios/Okiri/Models/TargetLanguageConfig.swift` line 250]:

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

Band 1 is ranks 1–500 and band 7 is ranks 8,001–12,000; band 8 is beyond 12,000, as the server
test describes [V-doc: `backend/supabase/functions/tests/languages_test.ts` line 55].

**Coverage of the primary** ([V computed]: filtered word tokens as in Build step 2, ranked by
first lemgram):

| Top N rank keys | All filtered word tokens (310.9M, incl. unlemmatised) | Lemmatised tokens only (234.7M, lemma keys only) |
|---|---|---|
| 500 | 62.2% | 75.0% |
| 1,000 | 69.2% | 82.1% |
| 2,000 | 75.8% | 88.5% |
| 3,000 | 79.2% | 91.4% |
| 5,000 | 82.9% | 94.4% |
| 8,000 | 86.0% | 96.5% |
| 12,000 | 88.3% | not computed |

The left column is too low: it counts English, hashtags and misspellings in the denominator.
The right column is too high: it drops every unknown word. Real coverage of Swedish tweets lies
in between. Neither is a coverage figure for **speech**; that waits for the pool counts.

---

## Lessons and feed

**Level-to-band mapping** (one table for feed code):

| Level | Band indices it owns | Rank range |
|---|---|---|
| A1 | 1–2 | 1–1,000 |
| A2 | 3 | 1,001–2,000 |
| B1 | 4 | 2,001–3,000 |
| B2 | 5 | 3,001–5,000 |
| C1 | 6 | 5,001–8,000 |
| C2 | 7 | 8,001–12,000 |
| beyond | 8 | above 12,000 |

"Draws from" in the table below may reach back into lower bands for topic words not yet taught
(so an A2 topic set drawing from 2–3 is allowed band-2 words). For clip ranking, "known" means
per-lemma mastery; the bands of the learner's level are only the prior for lemmas the learner
has not met yet.

**Rule (D4).** Within a concept, new items are introduced in rank order from the bands the
concept draws from. Survival and closed-set words are taught at their concept's level whatever
their rank (`vocabulary-frequency-plan.md` §3.7 [V-doc]). The bands below are where each
vocabulary concept of `docs/curriculum/sv.md` draws first. Bands: 1 = 1–500, 2 = 501–1k,
3 = 1k–2k, 4 = 2k–3k, 5 = 3k–5k, 6 = 5k–8k, 7 = 8k–12k, 8 = beyond.

| Level | Concept | Draws from | Notes |
|---|---|---|---|
| A1 | `everyday-vocab` | 1–2 (blended rank, Build step 6) | Nouns with *en*/*ett* and plural |
| A1 | `common-verbs` | 1–2 (blended rank) | Particle verbs from the multiword lemgrams; irregular past forms flagged |
| A1 | `common-adjectives` | 1–2 (blended rank) | With *-t* and *-a* forms |
| A1 | `numbers-time` | pinned | Closed set, spoken forms pinned |
| A1 | `days-months-seasons`, `colors-vocab` | pinned | Closed sets |
| A1 | `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` | 1–3, then survival words beyond | Topic sets. Survival words (menu, sign and shop words) allowed from any band. Compounds count as known when their parts are |
| A2 | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | 2–3, topic words to 4 | Swedish-specific survival terms (as in the map: *Swish*, the health-care line) are pinned |
| A2 | `confusable-everyday-verbs` | 1–3 | The verbs are all high-rank [I]; the concept is contrast, not new lemmas |
| B1 | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | 3–4, topic words to 5 | Agency and system names (*Skatteverket*, *BankID*) are pinned, since the PM filter drops them |
| B1 | `false-friends` | any band | Keyed by native language (en, es, zh-Hans, hi, pt-BR, fr); frequency orders the list within each |
| B1 | `loanwords-and-anglicisms` | 3–5 | The English filter (Build step 2) must not drop established loans; review list |
| B2 | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | 4–5 | Order cross-checked against the 8 Sidor and Wikipedia companions (written news register) |
| B2 | `word-building` | compound-part counts | Taught from the most frequent compound heads and affixes (Build step 4), not from lemma ranks |
| C1 | `academic-lexicon` | 5–6 | Wikipedia companion profile first |
| C1 | `proverbs-and-references`, `synonym-precision` | 5–7 | Frequency orders within the set; selection by hand |
| C1 | `colloquial-lexicon` | 5–7 and the pool | Tweet ranks plus pool counts once built; slang not in SALDO falls into the unlemmatised review list |
| C2 | `connotation-and-nuance` | 6–7 | |
| C2 | `rare-and-literary-lexicon` | 7–8 | Beyond 12k by design |

**Lexis inside grammar and phrasing concepts** (item order within the concept, same rule D4):

| Concept | Ordered by | Notes |
|---|---|---|
| `particle-verbs`, `particle-vs-prefixed-verbs` | rank of the multiword lemgram (`..vbm.`) | Hand-pinned top particle verbs first (Build step 4) |
| `verb-noun-collocations`, `idioms` | rank of the multiword lemgram (keys with `_`) | Selection by hand; rank orders within the set |
| `verb-and-adjective-prepositions` | rank of the verb or adjective lemma | |
| `discourse-particles`, `spoken-fillers` | pinned list (Build step 5) | Particles are partly unlemmatised in the file |
| `confusable-everyday-verbs` | rank of each verb lemma | Contrast, not new lemmas |

**Feed** (as `vocabulary-frequency-plan.md` §3.4 [V-doc]):
- **Pre-teaching.** In a clip, the most frequent lemmas (lowest rank) the learner does not know
  are pre-taught, at most the tuning limit.
- **Clip ranking.** Rank clips by the share of tokens in bands the learner knows. Spoken forms
  in captions (*dom*, *mej*, *nåt*) count through `sv_forms.tsv`, so a clip is not penalised
  for real speech.
- **Compounds.** In a clip, a compound counts as known when it is transparent and its parts are
  known.
- **Easy news** (8 Sidor-like) uses the 8 Sidor companion profile for its level estimate.

---

## Checks

Computed today, method stated; files under the session scratchpad, not committed.

1. **Token total matches the source page.** Summing the `count` column gives 499,986,353, equal
   to the page's "Tokens: 499,986,353" [V computed; V page].
2. **Kelly level agreement** [V computed]. Method: for each Kelly CEFR level, take the share of
   the 1,404–1,405 headwords (`writtenForm` in `kelly.xml`) whose form equals the head word of a
   lemgram at or above the given Twitter Mix rank (lemma keys only).

   | Kelly level | in top 1,000 | in top 2,000 | in top 3,000 | in top 5,000 | in top 12,000 |
   |---|---|---|---|---|---|
   | 1 (A1) | 55.8% | 76.0% | 81.9% | 85.1% | 87.3% |
   | 2 (A2) | 13.5% | 41.7% | 63.5% | 82.1% | 89.3% |
   | 3 (B1) | 3.5% | 17.3% | 34.4% | 61.8% | 81.4% |
   | 4 (B2) | 1.4% | 5.7% | 16.9% | 42.5% | 69.5% |
   | 5 (C1) | 0.8% | 2.6% | 7.2% | 25.9% | 56.1% |
   | 6 (C2) | 0.1% | 0.8% | 1.6% | 6.5% | 20.9% |

   - **Level order is monotone**: higher Kelly levels sit lower in the Twitter Mix ranks, which
     supports the band-to-level mapping.
   - **A1 misses are partly matching artefacts.** Kelly headwords with variants or markers (such
     as *vara (vardagl. va)*) do not match a bare form [V-att: Kelly page example]. A1 misses
     are reviewed by hand before the A1 list is frozen.
   - Kelly is a cross-check only (licence unresolved).
3. **Subtitle cross-check (planned).** Lemmatise FrequencyWords `sv_50k.txt` with Sparv and list
   lemmas that rank in the subtitle top 2,000 but below 5,000 in Twitter Mix. Expected: dialogue
   words (greetings, imperatives, swear words, family address) [I]. These are candidates for
   the hand-pinned lists or for promotion when the pool counts arrive. Not run today.
4. **Known data problems.**
   - **English and hashtags:** 210 of the top 1,000 rank keys are unlemmatised forms, mostly
     English [V computed]. Fixed by Build step 2.
   - **Unlemmatised Swedish:** 24.5% of filtered word tokens have no lemgram [V computed],
     including *som*, *än*, *många*, *vilken*, *första* and the particles *asså*, *ba*. Fixed by
     the hand table and pinned lists.
   - **Mis-lemmatised *många*:** its `PN` rows carry `mången..pn.1`; mapped to *många* by the
     hand table (Build step 3) [V-att: Twitter Mix, rows *många* PN and *Många* PN].
   - ***dom* split** between the pronoun and the article lemgram, folded by lemgram; the noun
     `dom..nn.1` is kept apart (Build step 4) [V-att].
   - **Register:** written social media, not speech. Spoken forms are present but
     under-counted [I]. Topic skew towards politics and news is likely (the hashtag *svpol* is
     in the top 1,000) [V computed for the hashtag; I for the skew]. The blended rank (Build step 6) is the fix
     for A1–A2 now; the pool re-ranking (Build step 7) later.
   - **The corpus selection is not described** beyond "a selection of Swedish Twitter users"
     [V page]: the years and user mix are unknown [I].
5. **Before shipping.**
   - Re-download, check the sha256, run the coverage script again and diff.
   - Have both AI reviewers (`reviews/sv.md`) spot-check the top 500 for artefacts.
   - Confirm the credits entry is in the app.
