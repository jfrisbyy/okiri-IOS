# French (fr): the frequency vocabulary plan

**Status:** gate copy for owner review, 9 December 2026. Documents only; nothing here changes code.
It restates, in the format of `docs/languages/STANDARD.md` §2.4, the French decision already taken
in `docs/vocabulary-frequency-plan.md` (Lexique 4.15, CC BY-SA 4.0; owner decisions D4 and D5,
`docs/curriculum-map.md` §4): the most-used words surface first, in lessons and in the feed. That
plan stays the long-form reference (coverage curves, the content audit, the engine changes); this
file is the gate copy, with the licence re-read and the data file re-downloaded today. The concept
map is `docs/curriculum/fr.md` (ids owned by `ios/Okiri/Models/ConceptTaxonomy.swift`); there is
no readiness brief for French (`docs/languages/fr.md` does not exist; French is the shipped
language).

**Evidence tags.** [V] read today, 9 December 2026, at the URL given; [V-doc] from the named Okiri
document; [V computed] computed today from the downloaded Lexique 4.15 file, with the method stated;
[I] my knowledge, unverified. French words below are single forms only (labels, lemmas, function
words), never example sentences.

```gate
language: fr
primary_source: Lexique 4.15 (New & Pallier, lexique.org; 25 November 2026), Lexique4.15.txt in Lexique415.zip, subtitle frequencies (316M words, OpenSubtitles 2018)
primary_url: https://www.lexique.org/databases/Lexique/Lexique415.zip
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (lexique.org homepage read: "Lexique est distribuée sous une licence CC BY-SA 4.0", linking legalcode.fr; README-Lexique.txt in the zip read: "License: CC BY SA40.0"; CC.BY.SA.txt in the zip read (Attribution-ShareAlike 4.0 International, Sections 3 and 4); CC BY-SA 4.0 legal code read at licence_url (definitions of Adapted Material and Share, Section 4))
commercial_use: yes
share_alike: yes
lemmatised: yes
lemmatiser: n/a (Lexique gives a lemma per form and part of speech; Okiri applies only mechanical folds and the 4.15 frequency repair, ios/tools/build_frequency_resource.py)
version_pin: Lexique 4.15; Lexique415.zip 44,086,774 bytes, Last-Modified 25 Nov 2026 18:06:51 GMT, ETag "6b0723bb-2a0b5f6", sha256 4919964adc4e45ef17c93bdc816152bc8f0857e4c29654299b517e366fd93166; Lexique4.15.txt 34,029,308 bytes, 189,863 data rows, sha256 c130159d971a01e65ea79d66acd3ef504b1c31f549985780402bce323403b497 [V computed, downloaded 2026-12-09]
```

---

## Sources

The decision is not reopened: `vocabulary-frequency-plan.md` §1.1–§1.3 compared the candidates on
7 December 2026 and chose Lexique [V-doc]. What changed today is only re-verification: the licence
statement, the licence text and the data file were read again, and the 4.15 data defect still
holds (§Checks).

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **Lexique 4.15** (lexique.org, `Lexique415.zip`) | 189,863 rows (one per form, lemma and part of speech) for 170,783 distinct forms: lemma, part of speech, gender, number, verb features, IPA, syllables, prevalence, FreqMot, FreqOrtho, FreqLemme, contextual diversity [V computed: header and row counts of `Lexique4.15.txt`] | OPUS OpenSubtitles 2018 French subtitles, tagged and cleaned by the authors | "316 millions de mots", 190,000 forms [V: homepage and README] | **CC BY-SA 4.0** | [V] homepage, README and licence file in the zip, legal code online; file downloaded and hashed | **Primary** (coverage and teaching rank, server lexicon) |
| **Lexique 3.83** (book frequencies) | Lemma, part of speech, film and **book** frequencies | Books about 15M words; films about 50M words (New et al. 2007) | about 140,000 forms | CC BY-SA 4.0 | [V-doc `vocabulary-frequency-plan.md` §1.1, verified there 7 Dec]; not re-downloaded today | **Companion**: `book_rank` for reading difficulty (`--book` input of the builder) and the written-French coverage target |
| **Lexique 3.83** (film frequencies) | The SUBTLEX-FR-style subtitle counts | 50M words of subtitles, 2007 | as above | CC BY-SA 4.0 | [V-doc] | **Fallback** if a later Lexique 4 release breaks the frequencies: 92% of the top 1,000 lemmas overlap [V-doc §1.1] |
| **FrequencyWords 2018 `fr_full.txt`** (hermitdave) | Word **forms** with counts, not lemmatised, uncleaned | OpenSubtitles 2018 | 834,768 lines [V computed: `wc -l` of the file fetched 2026-12-09, matching V-doc §1.1]; file present today, 10,161,151 bytes [V: HTTP HEAD on raw.githubusercontent.com] | CC BY-SA 4.0 content, MIT code [V: README "License" section read today] | [V] | **Cross-check internal** (form-level coverage, §Checks) |
| **FLELex** (CENTAL UCLouvain, LPL, EarlyTracks) | Lemma frequency **per CEFR level** from FFL textbooks and readers | FFL textbooks | 14,236 (TreeTagger versions) or 17,871 (CRF Tagger version) lemmas [V cental.uclouvain.be/cefrlex/flelex/download/, read 2026-12-09; V-doc §1.1] | **CC BY-NC-SA 4.0** [V: https://cental.uclouvain.be/cefrlex/flelex/download/ read today, links the by-nc-sa 4.0 licence] | [V] | **Cross-check internal only** (NonCommercial). Never in the server lexicon; a commercial licence is an open owner question (`vocabulary-frequency-plan.md` §5 q6) |
| **wordfreq** | Zipf form frequencies | Mixed, to about 2021 | — | CC BY-SA 4.0 data | [V-doc §1.1] | **Rejected** (sunset, forms only, author asks not to convert it) |
| **Leipzig Corpora Collection**, French | Form lists, web and news | Written | — | CC BY 4.0 according to Wiktionary [V-doc §1.1] | Not verified at the source (anti-bot page) | **Cross-check internal**, if ever |
| **Lonsdale & Le Bras, *A Frequency Dictionary of French*** (Routledge 2009) | Top 5,000 lemmas | 23M words, spoken and written | 5,000 | All rights reserved [V-doc `curriculum-map.md` §7] | [V-doc] | **Cross-check internal only**, manual; never shipped |
| **Okiri pool captions** | What learners actually hear in the feed | Okiri's own counts | Not built | `okiri-own`; storing transcripts needs a terms review [V-doc §1.1] | [I] | **Long-term re-ranking source** |

**Why Lexique 4.15 is the primary.** (1) Its licence was read today and is on the allowed list
(commercial use allowed, derivatives allowed under share-alike). (2) It is the only French list
with both that licence and lemmas, so no external lemmatiser is needed [V-doc §1.1]. (3) It is
subtitle text (spoken-like), the register of the feed. (4) It is large: 316M words. Its weakness is a frequency defect in 4.15, repaired in
the build (§Build step 2, §Checks).

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]. Today the CC BY-SA 4.0 text was read again
in the copy inside the zip (`CC.BY.SA.txt`, Section 3(a) attribution conditions, Section 4) and in
the legal code at the gate block's `licence_url` (the definitions of *Adapted Material* and
*Share*, and Section 4: a database holding "all or a substantial portion" of the contents is
Adapted Material "but not its individual contents") [V].

- **Server-side ranking (case A, the current design).** The owner decided that the word-rank list
  stays off the app (pass 3, evening) [V-doc `docs/feed-engine-build-plan.md` "Where this plan
  overrides earlier documents", D10]. The lemma ranks live in the server lexicon (`lemmas`,
  `lemma_forms`, migration 0010), built by `ios/tools/build_frequency_resource.py` and never
  committed [V-doc `backend/seed/lexicon/README.md`]. Clients receive opaque lemma ids and
  frequency **bands** only, no ranks [V-doc `feed-engine-build-plan.md` §`lex.bands`]. Using a rank
  to order teaching is use, not sharing, so share-alike is not triggered [I, inferred in §1.2 from
  §1(a), §1(k), §3(b)]. Medium confidence for the database right if thousands of per-clip band
  values add up to a "substantial portion" (lawyer question 1, §1.5) [V-doc].
- **Bundled rank file (case B, not chosen today).** If the owner ever ships a rank table, that file
  and only that file is released under CC BY-SA 4.0: credit New, Pallier et al. and cite the
  Lexique 4 paper (New, Pallier, Schalchli, Bourgin & Gimenes 2026, *Behavior Research Methods*
  58(5), 140) [V: homepage], state the version pin above, link the licence, say it was modified
  (repaired, folded, filtered, re-ranked), apply no DRM to it, and publish the same TSV at a public
  URL [V-doc §1.2].
- **Glosses stay separate.** Okiri's glosses, examples and lesson JSON live in their own files keyed
  by lemma (for example `Resources/CoreVocabulary.json`), never as columns of a Lexique-derived
  table, so the share-alike boundary stays around the rank data [V-doc §1.2 case D, §3.1].
- **Credits entry.** About → Credits: "French word frequencies: Lexique 4.15 by Boris New and
  Christophe Pallier et al. (lexique.org), CC BY-SA 4.0"; add "and Lexique 3.83" when book ranks are
  used. The copy goes in a copy service, not a view [V-doc §3.1]. Attribution is given even in case
  A, as the README asks derivative work to cite the papers [V-doc §1.2].
- **The builder's `LICENSE.txt`.** The server load folder carries the licence text with the
  attribution line; the builder refuses a licence file that is not CC BY-SA 4.0 [V-doc builder
  docstring].
- **Upstream chain.** OpenSubtitles carries no formal licence and OPUS asks for a citation
  (Lison & Tiedemann 2016) [V-doc §1.1, itself inferred]. Counts are facts; the lawyer questions of
  §1.5 apply.
- **NC and all-rights-reserved sources** (FLELex, Lonsdale & Le Bras) are never loaded into the
  lexicon, never shipped, and used only for manual internal checks.

## Build

Script: `ios/tools/build_frequency_resource.py --language fr --source "Lexique 4.15"` with the
French settings already in its `LANGUAGES["fr"]` table [V-doc]. Input pinned by the sha256 of
`Lexique4.15.txt` in the gate block; the build output's `PROVENANCE.json` records the input hashes.
Downloads are untrusted data, parsed as TSV with `python3 -I`, never executed.

1. **Read** `Lexique4.15.txt` (tab-separated, 37 columns with `N_` prefixes: `1_Mot`, `4_Lemme`,
   `5_Cgram`, `10_FreqMot`, `11_FreqOrtho`, `26_SyllNb` …) [V computed: header line].
2. **Repair the 4.15 defect.** Each form's FreqOrtho is re-split over its rows in proportion to
   FreqMot (equally when all are 0) [V-doc §2.6; builder default]. Without it the article *la*
   gets 67 per million instead of 14,962 (§Checks).
3. **Diacritics.** Normalise to NFC and keep every accent: *a* (verb form) and *à*, *ou* and *où*,
   *du* and *dû* are different words [I]. Lexique writes *œ* as *oe* (*soeur*, *coeur*: 268 forms
   contain *oe*, none contain *œ* [V computed]); the server maps *œ* in clip text to *oe* before
   lookup, and display uses *œ* [I, proposed].
4. **Elision and apostrophes.** Elided clitics are their own rows in Lexique (*c'*, *l'*, *qu'*,
   *j'* …); the builder folds them into the full lemma: *c'* → *ce*, *l'* → *le*, *j'* → *je*,
   *d'* → *de*, *qu'* → *que*, *n'* → *ne*, *m'*, *t'*, *s'*, *jusqu'*, *lorsqu'*, *puisqu'*,
   *quoiqu'*, *quelqu'*, *presqu'*, *parce qu'* [V-doc builder `lemma_folds`]. Clip text is
   tokenised at the apostrophe so the elided part reaches the same lemma; *aujourd'hui* and the
   hyphen-apostrophe compounds (*chef-d'oeuvre*, *main-d'oeuvre*) stay whole (114 forms carry an
   apostrophe [V computed]).
5. **Other folds already in the builder:** *toute* → *tout*, *aucune* → *aucun*, *nulle* → *nul*,
   unaccented *ca* → *ça*; single-letter tokens other than *y* and *à* flagged as artefacts
   [V-doc builder].
6. **Contractions and determiner inflections (proposed for builder v2).** Lexique gives the
   contracted articles and several determiner inflections their own lemma: *au*, *du*, *aux*
   (tagged ART:def), *des* (ART:ind), *la* and *les*, *une*, *ma*, *mes*, *ta*, *sa*, *ses*,
   *cette*, *ces*, *cet* [V computed: `4_Lemme` of those rows]. The current builder keeps them; the
   coverage rank is still right for each unit, and the learner meets them as units. Proposal: for
   the **teaching** rank, keep each as a display unit but count *au*, *du*, *aux* also towards *à*,
   *de* and *le*, so the preposition and article ranks are not under-counted. A builder change
   needs the owner; until then this is recorded, not done.
7. **Compounds and multiword units.** Lexique lists 4,915 hyphenated and 282 spaced forms
   [V computed]. Hyphenated compounds are lemmas (*peut-être*, *week-end*, *après-midi*,
   *grand-mère*, *c'est-à-dire* are in the top 3,000); a few multiword units are too (*parce que*,
   *est-ce que*, *afin de*, *la plupart*) [V computed]. Clip tokenisation must try the longest
   Lexique match first so these resolve as one lemma [I, proposed]. Inverted subject pronouns
   (*-tu*, *-il*, *-t-elle*) are split off the verb at the hyphen [I].
8. **Filters (reviewed flag lists, `ios/tools/frequency-flags/fr/`).** None is committed yet
   [V-doc `frequency-flags/README.md`]. Candidates found today [V computed: ranks after steps 2–5]:
   - `name`: *jack* (575), *tom* (837), *max* (988); *pierre* (951) is also a common noun, so it is
     reviewed, not dropped [V-doc §2.6].
   - `artefact`: subtitle credit words *sous-titrage* (1,967), *sous-titre* (2,687), *synchro*
     (3,585), and *traduction* (1,704) is checked for credit-line inflation; spurious Lexique rows
     such as a noun reading of *ma* (step 2 gives it 18% of the form, an artefact of near-zero
     FreqMot) [V computed].
   - `vulgar`: *merde* (246), *putain* (306) and the like: never taught proactively, still glossed
     on tap; `strong-language-awareness` (C1) teaches them as register [V-doc map].
   - `teaching_hold`: genre-skewed words such as *inspecteur* (719) and *flic* (504), moved down
     `teachingHoldBands` (1) bands in teaching order [V-doc §3.6; `config.ts`].
9. **Hand-pinned lists** (taught at their concept's level whatever the rank) [V computed ranks]:
   - numbers: *un* 15 … *dix* 699 are in band 1–2, but *onze* 4,303, *treize* 6,510, *quatorze*
     6,683, *seize* 6,175, *soixante* 8,002, *quatre-vingt* 14,261 and *quatre-vingt-dix* 20,468 are
     not, so the whole number system is pinned for `numbers-time` (A1);
   - weekdays (*vendredi* 1,446 to *mercredi* 2,625) and months (*mars* 2,152 to *février* 4,461),
     pinned for `days-months-seasons` (A1);
   - personal pronouns including *nous* 36, *elles* 254, *eux* 311, *soi* 2,187; possessive and
     demonstrative determiners as units (step 6);
   - greetings and politeness: *bonjour* 202, *salut* 195, *bonsoir* 664, *merci* 85, *pardon* 370,
     *excuser* 259, *plaire* 204, *désolé* 213 (all already in bands 1–2);
   - spoken particles kept despite their interjection tag: *hein* 255, *euh* 361, *ben* 1,005,
     *bah* 2,592, *ouais* 145 (recognition at A1–A2, with *ouais* in the informal register of
     `informal-messages` and `dropped-ne-in-speech`; production of *hein*, *ben*, *bon*, *euh* in
     `spoken-fillers` (B1) [V-doc notes/fr.md `spoken-fillers`]; `argot-and-familiar-speech` (C1)
     only for true argot).
   - Belgian and Swiss *septante* (38,441) and *nonante* (34,245) are not pinned; `french-varieties`
     (C1) teaches them by contrast [V computed; V-doc map].
10. **Ranks out.** `lemmas.tsv` (coverage rank, `book_rank` from Lexique 3.83 when `--book` is
    given, flags, syllables) and `forms.tsv` (form → lemma with share). The teaching rank applies
    the flags (§Targets and bands) [V-doc builder; §3.6].

**Version pin.** The gate block's hashes plus the builder's `TOOL_VERSION` and run date, recorded
in `PROVENANCE.json` by the builder [V-doc].

## Targets and bands

**Cumulative receptive lemma targets** (curriculum-map D5, accepted by the owner; C2 is a proposal)
[V-doc `curriculum-map.md` §4, `docs/curriculum/fr.md` "Vocabulary targets per level"]:

| Level | Cumulative lemmas | Rank band owned | Band numbers | Spoken coverage at the target [V computed] |
|---|---|---|---|---|
| A1 | 1,000 | 1–1,000 | 1–2 | 88.5% |
| A2 | 2,000 | 1,001–2,000 | 3 | 92.9% |
| B1 | 3,000 | 2,001–3,000 | 4 | 95.0% |
| B2 | 5,000 | 3,001–5,000 | 5 | 97.1% |
| C1 | 8,000 | 5,001–8,000 | 6 | 98.4% |
| C2 | 12,000 (proposed) | 8,001–12,000 | 7 | 99.2% |
| (beyond) | — | 12,001+ | 8 | gloss-on-tap only, except as below |

**General rule** *(judgement, resolver 2026-12-09)*: a thematic concept at level L draws from
its own bands and those below; it may reach the next band (L+1) for survival or topic words only,
as the Lessons table states per concept. Band 8 words enter lessons only through the C2
concepts `connotation-and-nuance` and `rare-and-literary-lexicon`, and there only when Lexique
3.83 `book_rank` places them inside the top 20,000 written lemmas, or as named variety items of
`french-varieties` (C1) [I for the cap; owner may change it].

French keeps the default: these figures were set for French in the first place, from the same list
(`vocabulary-frequency-plan.md` §3.7: 95% spoken coverage at about 3,000 lemmas, 98% at about
6,900; C2 12,000 is the first round figure past 98% written coverage) [V-doc]. Survival words of
A1/A2 concepts (*boulangerie*, *guichet*) are the exception: taught at their concept's level
whatever their rank [V-doc §2.5, §3.7].

**Band edges** (already wired, unchanged):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

for `TargetLanguageConfig.bandEdges` (French entry, `ios/Okiri/Models/TargetLanguageConfig.swift`)
and `CONFIG.languages.fr.bandEdges` (`backend/supabase/functions/_shared/config.ts`), both already
holding these values [V-doc: read today]. Band 1 is ranks 1–500, band 2 501–1,000, band 3
1,001–2,000, band 4 2,001–3,000, band 5 3,001–5,000, band 6 5,001–8,000, band 7 8,001–12,000,
band 8 beyond [V-doc `feed-engine-build-plan.md` `lex.bands`]. Lexique ranks reliably to the end
of band 7: the lemma at rank 12,000 still has 1.22 occurrences per million, about 385 tokens in
316M words [V computed].

## Lessons and feed

**Lessons.** Each vocabulary concept of the French map draws its words from these bands,
topic-filtered by the generator and ordered by teaching rank inside the band. Ids are those of
`ConceptTaxonomy.swift`, unchanged.

| Concept (level) | Bands |
|---|---|
| `everyday-vocab`, `common-verbs`, `common-adjectives` (A1) | 1–2 (top 1,000), pinned lists first |
| `numbers-time`, `days-months-seasons` (A1) | hand-pinned lists (§Build step 9), whatever the rank |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` (A1) | 1–3; a topic word beyond 2,000 only when the topic needs it (survival words) |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` (A2) | 2–3, up to 4 for topic words |
| `savoir-vs-connaitre` (A2) | contrast pair, picked by contrast not rank: *savoir* 35, *connaître* 139 [V computed] (band 1) |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` (B1) | 3–4 |
| `false-friends`, `leaving-verbs`, `bringing-taking-verbs` (B1) | picked by contrast, then ordered by rank; the verb sets sit in bands 1–3 (*laisser* 89, *partir* 112, *sortir* 127, *quitter* 344; *amener* 408, *apporter* 451, *emmener* 350, *emporter* 1,304) [V computed] |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` (B2) | 4–5, with Lexique 3.83 `book_rank` for written and institutional words |
| `word-building`, `nominalisation` (B2) | morphology concepts: bases from bands 1–4, derived forms from 4–6 |
| `academic-lexicon`, `administrative-french`, `synonym-precision` (C1) | 5–6, `book_rank` first |
| `proverbs-and-references`, `anglicisms-and-neologisms`, `french-varieties` (C1) | by topic and contrast, not rank; ranks only order them (*septante*, *nonante* are band 8) |
| `connotation-and-nuance`, `rare-and-literary-lexicon` (C2) | 7–8 |

Vocabulary growth beyond the thematic concepts is the core-words track: the learner's next unknown
lemmas in teaching-rank order, in word packs whose order stays on the server [V-doc
`feed-engine-build-plan.md` "Word pack"; `vocabulary-frequency-plan.md` §3.3].

**Feed.** Clip transcripts are lemmatised server-side against `lemma_forms` (the same folds and
tokenisation as §Build); each clip stores lemma ids, counts and band shares (`lex.lemmaIds`,
`lex.counts`, `lex.bands`), Okiri's own measurement, never a copy of the list [V-doc
`feed-engine-build-plan.md`]. Pre-teaching picks up to `preTeachWordsPerClip` unknown, unflagged
lemmas from the clip window inside the learner's next-words window, most frequent first; clip
ranking uses comprehensibility from lemma coverage (FE-6), and `rareRankThreshold` (2,000) counts
lemmas, not forms [V-doc `vocabulary-frequency-plan.md` §3.4–§3.5; `config.ts` for
`rareRankThreshold`]. `preTeachWordsPerClip` (3) and `preTeachMaxLevel` (A1) are proposed
parameters, not yet in `config.ts`: pre-teaching is for learners at or below A1 only [V-doc
`vocabulary-frequency-plan.md` §3.4–§3.5 parameter table, not yet in config.ts]. The tap card's
"Top 500 word" badge is a band, not a rank.

## Checks

**Coverage of the primary (lemmas)** [V computed today: `Lexique4.15.txt` read with `python3 -I`;
step 2 repair applied; folds of §Build steps 4–5; lemmas ranked by summed repaired FreqOrtho;
coverage = cumulative share of the 949,922 per-million total over 65,125 lemmas; the
method is fully stated here; the script that ran it was a session scratch file and is not in the
repository, so committing it (or the same logic) under `ios/tools/frequency/` is an owner item,
`reviews/fr.md` log and map judgement call 13]:

| Top N lemmas | 100 | 250 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 10,000 | 12,000 | 20,000 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Spoken coverage | 66.7% | 77.1% | 83.3% | 88.5% | 92.9% | 95.0% | 97.1% | 98.4% | 98.9% | 99.2% | 99.7% |

Lemmas needed: 80% at 340, 90% at 1,241, 95% at 3,009, 98% at 6,814, 99% at 10,789 [V computed].
These match the 7 December figures (83.2%, 88.5%, 92.9%, 95.0%, 97.0% at 500–5,000; 98% at
6,850) within 0.1 point [V-doc §2.2], so the file has not changed in substance. The builder's
sanity check (coverage at 1,000 between 0.85 and 0.92; *la*, *le*, *de*, *ma* in the top 200)
passes on these numbers: 88.5%, and ranks 10, 5, 3, 59 [V computed].

**Known data problems.**
- **The 4.15 FreqMot defect is still present** in the file downloaded today: *la* FreqOrtho
  14,961.7 against summed FreqMot 67.3; *ma* 2,218.3 against 0.7; *les* 9,471.7 against 1,153.5;
  *des* 5,856.1 against 1,510.4; *ceux* 179.3, *celle* 129.6 and *plait* 134.1 against 0; totals
  900,470 (FreqMot) against 950,909 (FreqOrtho) per million [V computed]. 169 forms with FreqOrtho
  above 10 fall short by more than half (the plan counted 163; the threshold or tie handling
  differs slightly) [V computed]. The repair is mandatory; it is not yet reported to the
  maintainers (`vocabulary-frequency-plan.md` §5 q9).
- **Repair side effect.** Proportional re-splitting amplifies tiny spurious rows: *ma* as a noun
  gets 18% of the form [V computed]. The `artefact` review list must catch such rows.
- **Determiners as lemmas.** *la*, *les*, *une*, *des*, *au*, *du*, *aux*, *ma*, *cette* … are
  separate lemmas (§Build step 6) [V computed]. Coverage is unaffected; the teaching rank of *à*
  and *de* is slightly under-counted until builder v2.
- **Proper names and genre skew** (*jack*, *tom*, *max*; *inspecteur*, *flic*) and **subtitle
  credit words** (*sous-titrage*, *synchro*) in the top 3,600 [V computed]; the reviewed flag
  lists handle them.
- **Spoken skew.** Subtitles over-represent crime and drama and under-represent written and
  institutional words; only about 72% of the top 1,000 also rank in the book top 1,000 [V-doc
  §1.1]. B2–C1 written concepts use `book_rank`.
- **Varieties.** OpenSubtitles French is mostly France French [I]; Belgian and Swiss numerals
  rank beyond 34,000 [V computed], consistent with D12 (standard European French taught).

**Cross-checks (internal, never shipped).**
- Lexique 3.83 film ranks: 92% overlap at the top 1,000 [V-doc §1.1]; re-run after each build.
- FrequencyWords `fr_full.txt` form coverage (79.4% at 1,000 forms against Lexique's 82.8%) [V-doc
  §2.2] as an uncleaned sanity bound.
- FLELex per-level lemma lists, manual spot checks of level placement only (NC: no data enters the
  lexicon).
- Lonsdale & Le Bras top 5,000, manual spot checks of 200 random lemmas from bands 3–5.
- The audit of Okiri's content against the top 1,000 (`vocabulary-frequency-plan.md` §2.3) is
  re-run with `ios/tools/frequency/analyse.py` after the lexicon load.

**Verified today (9 December 2026).** lexique.org homepage (version 4.15, CC BY-SA 4.0 statement,
download link, Lexique 4 citation); `Lexique415.zip` downloaded (size, Last-Modified, ETag, sha256)
and listed; `README-Lexique.txt` (version history, licence line), `CC.BY.SA.txt` (Sections 3 and 4)
and `Lexique4.15.txt` (header, row count, sha256, all figures marked [V computed]); CC BY-SA 4.0
legal code online (definitions, Section 4); FLELex download page (CC BY-NC-SA 4.0); FrequencyWords
README licence line and the French 2018 file's presence and size. **Not re-verified today:**
Lexique 3.83 (verified 7 December), the Lexique 4 paper inside the zip (not opened), Leipzig terms,
OPUS OpenSubtitles terms, Lonsdale & Le Bras.
