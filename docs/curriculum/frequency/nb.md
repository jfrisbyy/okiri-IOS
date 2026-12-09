# Norwegian Bokmål (`nb`): frequency vocabulary plan

**Status:** first version, 9 December 2026 (STANDARD §2.4). Applies
`docs/vocabulary-frequency-plan.md` (French) to Bokmål: the most-used words surface first, in
lessons and in the feed (owner decision D4). Map: `docs/curriculum/nb.md`. Readiness brief:
`docs/languages/nb.md` §2.

**Evidence tags.** [V] read today (2026-12-09) at the URL given; [V computed] computed today from
a downloaded file, method stated; [V-doc] from the Okiri document named; [I] my knowledge,
unverified. Downloads were saved as data in a scratch folder and never executed.

```gate
language: nb
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/no/no_full.txt, lemmatised with Norsk ordbank – bokmål 2005 (full-form release 2026-09-15)
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/no/no_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md: "MIT License for code. CC-by-sa-4.0 for content."; CC BY-SA 4.0 legal code read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Norsk ordbank – bokmål 2005, full-form list 20260915_norsk_ordbank_nob.zip (CC-BY-4.0, Språkbanken catalogue entry oai-nb-no-sbr-110, read 2026-12-09 [V]) plus identity lemmas for uninflected words and the hand-pinned lists below; POS disambiguation by the Humit Tagger (MIT per the same catalogue [V]) or Stanza (Apache-2.0 [I])
version_pin: no_full.txt on master, fetched 2026-12-09: 552,632 lines, 7,634,642 bytes, sha256 28d797f331a7623d0655b725ba77a5e3bfd7cdde1c13ae0fba9c7608070f0ab2; Ordbank zip sha256 edb159b1c8f1310d9498d19c0f398ea4ea81eeca353cdc5d4dcaf7843fbc1ba4 (6,772,125 bytes, Last-Modified 2026-10-30)
```

**What changed against the readiness brief and the map.** Brief §2.1 and map §3 name
**NoTa-Oslo** as the primary ranking source with "terms to confirm". The terms are now confirmed:
the downloadable NoTa-Oslo transcriptions are **CC BY-NC-SA 4.0** (Språkbanken catalogue entry
`oai-tekstlab-uio-no-nota-oslo-transcriptions` [V]), and the full corpus is under a CLARIN
ACA-NC-ND academic licence [V]. NonCommercial fails the licence rule, so NoTa-Oslo becomes an
**internal cross-check** and the spoken-like primary is the OpenSubtitles list. The NoWaC lists
also fail (CC BY-NC-SA 2.0 [V]). The map's §3 was brought into line with this file on
9 December 2026 by the review resolution (`docs/curriculum/reviews/nb.md`); the readiness brief
`docs/languages/nb.md` §2 still names NoTa-Oslo as primary and should be updated by its owner.

**Catalogue source for licence statements below.** Språkbanken's resource catalogue data file,
https://www.nb.no/sprakbanken/ressurskatalog/resources.json (208 records, fetched 2026-12-09),
cross-checked for NoWaC against the rendered page
https://www.nb.no/sprakbanken/ressurskatalog/oai-tekstlab-uio-no-nowac-freq/ [V]. Below,
"catalogue [V]" means a licence or description read in that file today.

---

## Sources

| # | Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|---|
| 1 | **FrequencyWords 2018, `no_full.txt`** (Hermit Dave) | Word forms with counts, lowercased, no lemmas | OPUS OpenSubtitles 2018, Norwegian subtitles | 552,632 form types, 52,728,967 tokens [V computed: line count and sum of the count column] | Content **CC BY-SA 4.0**, code MIT | [V] README and LICENSE read, file downloaded | **Primary** (spoken-like, large, commercial use allowed) |
| 2 | **Norsk ordbank – bokmål 2005**, full-form list of 2026-09-15 (Språkbanken) | Every inflected form of each lemma, UD part of speech and features, compound segmentation (`+`), source (BOB, NAOB, IBM …) | Official Bokmål norm | 1,152,284 form lines; 812,752 distinct lowercased forms outside PROPN [V computed] | **CC BY 4.0** | [V] catalogue `oai-nb-no-sbr-110`; zip and documentation PDF downloaded | **Lemmatiser lexicon**; accepted-forms list for grading |
| 3 | Norsk ordbank – bokmål 2005, database dump of 2022-02-01 (`oai-nb-no-sbr-5`) | Same lexicon in the older database format, 154,824 lemmas | Official Bokmål norm | 15.3 MB tar.gz | **CC BY 4.0** | [V] catalogue | **Companion lexicon** for word classes the 2026 full-form list lacks (see Checks) |
| 4 | **N-grams from the National Library of Norway 2026** (`oai-nb-no-sbr-108`) | Uni-, bi-, trigrams with yearly counts | About 685,000 books and 4,720,000 newspapers digitised by March 2026, 160 billion tokens | Unigram files about 3.1 GB (newspapers) compressed | **CC0** | [V] catalogue | **Companion**: written profile (reading targets), particle-verb bigrams, proper-noun test by capitalisation |
| 5 | N-gram – Norwegian Bokmål (`oai-nb-no-sbr-12`) | Unigram frequency list (separate download) and n-grams | Norwegian Newspaper Corpus plus NST news text, 1,175 million words | `1gram_nob_f1_freq.zip` 15.2 MB, Last-Modified 2016-10-24 [V HTTP HEAD] | **CC0** | [V] catalogue | Cross-check (news register) |
| 6 | **NPSC 2.0**, Norwegian Parliamentary Speech Corpus (`oai-nb-no-sbr-84`) | Orthographic transcripts (Bokmål or Nynorsk) of Storting meetings | 140 hours, 267 speakers, 65,000 sentences | Audio archives of about 20 GB each | **CC0** | [V] catalogue | Companion spoken counts (formal register, down-weighted) |
| 7 | **NB Samtale**, Norwegian Conversation Speech Corpus (`oai-nb-no-sbr-85`) | Transcribed podcasts and live events, five dialect areas, about 25% Nynorsk transcripts | 24 hours, 69 speakers, 12,080 segments | `nb_samtale.zip` 4.05 GB | **CC0** | [V] catalogue | Spoken cross-check, the only open conversational transcript set found; too small to rank alone [I] |
| 8 | Frekvensordliste (bokmål) fra ord i norsk avisspråk (CLARINO, handle 11509/157) | Top 10,000 forms, case-sensitive, punctuation included | Norsk aviskorpus, eleven newspapers, 1998–2022 | 10,000 rows, 141,382 bytes [V downloaded] | **CC BY 3.0** | [V] catalogue | Cross-check (news) |
| 9 | NoTa-Oslo transcriptions (Text Laboratory, UiO) | Conversations and interviews, 166 Oslo speakers, 2004–2006 | About 957,000 tokens | — | **CC BY-NC-SA 4.0** | [V] catalogue | **Cross-check internal only**: the Eastern spoken reference for the two spoken-order checks in brief §2.2 |
| 10 | NoWaC frequency lists (Text Laboratory, UiO) | Web-corpus Bokmål frequencies | About 700 million tokens, .no domain, 2009–2010 | — | **CC BY-NC-SA 2.0** | [V] catalogue and rendered page | **Cross-check internal only** |
| 11 | Norwegian Newspaper Corpus (`oai-nb-no-sbr-4`) | Newspaper text | — | — | **CC BY-NC 4.0** | [V] catalogue | Rejected as a source (NC); its CC0 n-grams (#5) are used instead |
| 12 | wordfreq (Robyn Speer), `nb` | Zipf form frequencies, Bokmål, 5 sources incl. subtitles, news, web | — | — | Data CC BY-SA 4.0 | [V] README: listed as `nb`; data "unlikely to be updated again" | Rejected (sunset, forms only), as for French [V-doc: `vocabulary-frequency-plan.md` §1.3] |
| 13 | Leipzig Corpora Collection, `nob` | Form frequency lists, web and news | — | — | CC BY 4.0 per Wiktionary [V-doc: `vocabulary-frequency-plan.md` §1.1] | **Not verified**: the download page returned an anti-bot challenge today | Not used |
| 14 | Okiri clip-pool captions | What learners hear in the feed | Target ≥ 2M running words [V-doc: brief §2.1] | — | Okiri's own counts | [I] | Long-term re-rank |

**Why this primary.** The feed is spoken, so the ranking should be spoken-like (French chose
OpenSubtitles 2018 through Lexique for the same reason [V-doc: `vocabulary-frequency-plan.md`
§1.3]). The only large open spoken-like Norwegian count list that allows commercial use is
FrequencyWords `no` [V licence]. The open spoken transcript sets (NPSC, NB Samtale) are CC0 but
small or formal, and the conversational reference NoTa-Oslo is NonCommercial. The `no` file is
Bokmål in practice: *ikke* 1,170,584 against Nynorsk *ikkje* 18, and Danish *hvad* 46 against
*hva* 490,108 [V computed: lookups in `no_full.txt`]. Upstream, OpenSubtitles itself has no formal
licence and asks for attribution [V-doc: `vocabulary-frequency-plan.md` §1.1, there marked
inferred].

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]; the CC BY-SA 4.0 definitions of "Share"
(§1) and "Adapted Material" (§1) and the Sui Generis Database Rights section (§4) were re-read
today in the legal code at the `licence_url` [V].

| Use | Obligation |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`, hidden from clients by RLS; clients get "teach these next" and per-clip band shares) | Nothing is shared, so share-alike is not triggered (inferred in §1.2 [V-doc]). Attribution kept as good practice. |
| **B. Bundled rank file** (`nb` lemma, rank, band, POS, form-to-lemma map) in the app | That file, and only that file, is released under **CC BY-SA 4.0**, also published DRM-free at a public URL; it states it was modified (lemmatised, filtered, re-ranked). Because the form-to-lemma map comes from Norsk ordbank (CC BY 4.0), the file also carries the Ordbank attribution; CC BY material may be included in a CC BY-SA adaptation [I, standard CC compatibility]. |
| **C. Glosses and examples** | Kept in a **separate file** keyed by lemma, never as extra columns of the CC BY-SA table, so the share-alike boundary stays around the rank file [V-doc §1.2 D]. |
| **D. Lessons, app code, backend, user data** | Not adapted material; nothing to release [V-doc §1.2]. |
| **CC0 companions** (NB N-gram, NPSC, NB Samtale, N-gram Bokmål) | No obligation; credit as courtesy. |
| **NC sources** (NoTa-Oslo, NoWaC) | Read internally to check orderings only; no derived numbers enter any Okiri file or table [I: conservative reading of NC; `vocabulary-frequency-plan.md` §1.5 question 3 applies]. |

**Credits entry (About → Credits).**
- "Norwegian word frequencies derived from FrequencyWords by Hermit Dave (CC BY-SA 4.0), built
  from OpenSubtitles 2018 (opensubtitles.org; P. Lison and J. Tiedemann, 2016, via OPUS).
  Modified: lemmatised, filtered and re-ranked."
- "Norsk ordbank – bokmål 2005, Språkbanken, National Library of Norway (CC BY 4.0)." The
  rights holder field of the 2026 entry is empty; the 2022 entry names the National Library's
  Språkbanken as distribution rights holder [V catalogue]. Språkrådet and the University of Bergen
  as content owners [I; check the PDF's credit line before shipping].
- Courtesy credit: National Library of Norway n-grams and speech corpora (CC0).

---

## Build

**1. Input and token filter.** `no_full.txt` is lowercased throughout and has no apostrophes
[V computed]. Keep tokens matching letters (with *æ ø å* and accented *é*) and internal hyphens;
drop digit and mixed tokens (e.g. `0g`, an OCR-style artefact, and `70-tallet`) [V computed:
examples seen]; numbers come from the hand list. Non-word tokens are only 0.19% of tokens
[V computed].

**2. Lemmatisation.**
- Map each form to its Ordbank lemma(s) with the 2026 full-form list (NOUN, VERB, ADJ, DET and a
  few PRON/ADV) [V computed: POS counts in the file].
- **Gap:** the 2026 full-form list contains only inflecting classes: *og*, *på*, *hva*, *det*
  and most adverbs, prepositions, conjunctions and interjections are absent [V computed]. Fill
  them from the 2022 database dump (#3) and, failing that, treat an uninflected word as its own
  lemma (identity), checked against Bokmålsordboka headwords [I].
- **Ambiguous forms** (44.5% of Ordbank-matched tokens map to more than one lemma–POS pair
  [V computed]) are resolved by tagging a sample of subtitle-like text (the CC0 NB Samtale and
  NPSC transcripts) with the Humit Tagger (MIT [V catalogue]) or Stanza (Apache-2.0 [I]) and
  splitting each form's count by the observed lemma ratio; equal split only as a last resort.
  The Oslo-Bergen Tagger is GPL [V catalogue]; usable server-side as a tool, but not preferred
  [I].
- **Spurious homographs** must be suppressed: a naive Ordbank lookup ranks rare noun or verb
  readings such as *ikke*/NOUN and *jeg*/NOUN near the top [V computed]. Rule: a function word in
  the hand lists always wins over a NOUN/VERB reading of the same form.

**3. Norwegian-specific tokenisation rules.**
- **Compounds** are written solid. Rank the compound as its own lemma; use Ordbank's
  `segmentation` column (parts separated by `+`, linking *s* and *e* as their own element
  [V: documentation PDF]) to mark a transparent compound as "known when its parts are known"
  (map §3 [V-doc]). Opaque compounds stay their own lemmas.
- **Suffixed definite article and optional forms:** *-en/-a*, *-et*, plural *-ene* and the
  official optional forms (feminine *-a* or *-en*; past *-a* or *-et*) all reduce to one lemma
  through Ordbank [I that every optional form is present; the file is the full norm per its PDF
  [V]].
- **Particle verbs** are separated in the text (verb, then particle such as *opp*, *ut*, *inn*,
  *av*), so a unigram list cannot rank them. Rank particle verbs as own lemmas from NB N-gram
  bigrams (verb form + particle, CC0) and later from the clip pool; fused forms (prefix verbs and
  participles) are ordinary Ordbank lemmas [I].
- **s-verbs** (deponents such as *synes*, *finnes*: 13,260 and 9,721 tokens [V computed]) are
  ranked as their own lemmas, not merged with the base verb [I: linguistic judgement].
- **Contractions:** none in the file (no apostrophes) [V computed]. Colloquial spellings in
  subtitles are mapped through the dialect spelling table of brief §2.2 [V-doc] when it exists;
  otherwise kept as identity lemmas and flagged.
- **Diacritics:** *æ ø å* are letters and never folded. Accent variants merge to the Ordbank
  lemma (*idé* 7,384 and *ide* 1,407; *kafé* 324 and *kafe* 25 [V computed]). *ae/oe/aa*
  tolerance is for grading only, not counting (it would merge real *aa* sequences) [I].
- **Nynorsk and Danish:** negligible in this file (see Sources); any Nynorsk form found is mapped
  through Norsk ordbank – nynorsk 2012 (CC BY 4.0 [V catalogue]) to a Bokmål lemma by a small
  hand table [I].

**4. Proper nouns and artefacts.** The list is lowercased, so names survive as ordinary tokens
(*john* rank 455, *michael* rank 759 [V computed]). Drop a token when it has no Ordbank or
Bokmålsordboka entry and its capitalised form dominates in NB N-gram 2026 (CC0), or when it
appears in NorNE named entities (CC0 [V catalogue]) [method I]. English tokens (*the* 7,831,
*okay* 4,240 [V computed]) are kept only where Ordbank lists the loan (*ok* is common speech
[I]); others are dropped.

**5. Hand-pinned lists** (rank fixed at the top band whatever the counts):
- numbers: *null* to *tolv*, the teens *tretten* to *nitten*, the tens, *hundre*, *tusen*,
  *million*, and the older units-first forms for recognition (`old-counting-order`);
- ordinals *første* to *trettiførste* (`ordinals-and-dates`) [I for the list; *første* in
  Bokmålsordboka, https://ord.uib.no/bm/article/18754.json, read 2026-12-09 [V]];
- days (*mandag* to *søndag*), months (*januar* to *desember*) and seasons (*vår*, *sommer*,
  *høst*, *vinter*) for `days-months-seasons` [I];
- personal pronouns and their object and possessive forms (*jeg, meg, min; du, deg, din; han,
  ham; hun, henne; den, det; vi, oss, vår; dere, deres; de, dem; seg, sin*);
- modal particles (*jo, vel, nok, da, altså, liksom, bare*) [V-doc: brief §2.2];
- greetings and thanks (*hei, hallo, morn, takk, adjø*) and the multiword units *ha det* and
  *tusen takk* as fixed phrases [I];
- question words (*hva, hvem, hvor, hvorfor, hvordan, når*).

**6. Version pin.** Record both sha256 values of the gate block in the build script and in the
attribution; a changed hash on refetch is a new version and reruns Checks.

---

## Targets and bands

Default D5 targets, cumulative lemmas [V-doc: STANDARD §2.4, curriculum-map D5]:

| Level | Cumulative target | Band owned (lemma ranks) |
|---|---|---|
| A1 | 1,000 | 1–1,000 (bands 1–2) |
| A2 | 2,000 | 1,001–2,000 (band 3) |
| B1 | 3,000 | 2,001–3,000 (band 4) |
| B2 | 5,000 | 3,001–5,000 (band 5) |
| C1 | 8,000 | 5,001–8,000 (band 6) |
| C2 | 12,000 | 8,001–12,000 (band 7); beyond is band 8 |

**bandEdges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.nb.bandEdges`:
`[500, 1000, 2000, 3000, 5000, 8000, 12000]` (the French edges, seven edges, ascending, as the
config tests require [V-doc: `backend/supabase/functions/tests/languages_test.ts`]).

**Why the default.** Compounding inflates Norwegian lemma counts, but transparent compounds count
as known through their parts (Build §3), so the cumulative targets measure the same thing as in
French [I]. The provisional coverage figures (Checks) are lower than French at the same ranks
mainly because the naive pass did not remove names, English or spurious homographs [I]; re-check
the targets after the full build and change the edges only with a documented reason.

---

## Lessons and feed

**Lessons.** Each vocabulary concept of the map draws new words from these bands first
(survival words are taught at their concept's level whatever their rank, as for French
[V-doc: `vocabulary-frequency-plan.md` §3.7]):

| Level | Concept | Bands drawn from |
|---|---|---|
| A1 | `everyday-vocab`, `common-verbs`, `common-adjectives` | 1–2 (the core of the ranking; nouns with gender and plural) |
| A1 | `numbers-time`, `ordinals-and-dates`, `days-months-seasons` | hand-pinned lists (numbers, ordinals, days, months, seasons), then 1–3 |
| A1 | `old-counting-order` | hand-pinned list (recognition only; rank not used) |
| A1 | `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` | 1–3, with topic survival words from 4–5 allowed |
| A2 | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | 3, then 4; particle verbs for `daily-routine-vocab` from the bigram ranking |
| B1 | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | 4, then 5 |
| B1 | `false-friends` | any band; selected per native language (en, es, zh-Hans, hi, pt-BR, fr) from map §5, ordered by rank |
| B1 | `particle-verb-meanings`, `confusable-verbs` | particle-verb bigram ranks and verbs in bands 1–4 |
| B2 | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | 5, with the written profile (NB N-gram) as a second ranking |
| B2 | `word-building` | compound parts and affixes from bands 1–5 (Ordbank segmentation) |
| C1 | `academic-lexicon`, `synonym-precision` | 6, written profile weighted |
| C1 | `proverbs-and-references` | hand-curated; rank not used |
| C1 | `colloquial-lexicon` | 5–7 of the subtitle ranking where the written profile is much lower (spoken-only words) |
| C2 | `connotation-and-nuance` | 6–7 |
| C2 | `rare-and-literary-lexicon` | 7–8, written profile |

**One owner per lemma** (build step, added 9 December 2026 after review B) *(judgement)*:
1. **Closed-class words go to grammar.** Every lemma whose Ordbank or hand-list part of speech is
   PRON, DET, ADP, CCONJ, SCONJ, AUX or PART, and the modal particles, is owned by the grammar
   concept that teaches it (for example *ikke* → `negation-ikke`, *på* → `basic-prepositions`,
   *denne* → `demonstratives-spoken`, *kan* → `modal-verbs`). Vocabulary concepts never draw them.
2. **Open-class words go to one vocabulary concept.** Each NOUN, VERB, ADJ, ADV and INTJ lemma
   is tagged with one semantic field from a hand-made field table (food, family, home, body,
   clothing, weather, town, directions, jobs, time, shopping, transport, health, routine,
   leisure, people, feelings, nature, work, technology, housing, admin, news, politics, economy,
   science, arts). Its owning concept is the field's concept at the lowest level whose band range
   contains the lemma's rank; a lemma with no field goes to `everyday-vocab` (A1, ranks 1–1,000),
   `common-verbs` or `common-adjectives` by part of speech, or above rank 1,000 to the feed only
   (pre-teaching, not a lesson concept).
3. **No lemma is taught twice:** a lemma already owned at a lower level is reviewed, not re-taught.
4. **Quotas** (planning numbers, to be re-checked after the full build [I]):

| Level | Grammar-owned closed class | Field concepts | Catch-all concepts | Feed only | Total (= D5 step) |
|---|---|---|---|---|---|
| A1 | ~150 | ~300 (10 field concepts, ~30 each) | ~470 (`everyday-vocab` ~280, `common-verbs` ~110, `common-adjectives` ~80) | 0 (numbers, ordinals, days and months are hand-pinned inside `numbers-time`, `ordinals-and-dates`, `days-months-seasons`, ~80) | 1,000 |
| A2 | ~60 | ~600 (8 field concepts, ~75 each) | — | ~340 | 1,000 |
| B1 | ~40 | ~400 (4 field concepts, ~100 each) plus `false-friends`, `confusable-verbs`, `particle-verb-meanings` (~100) | — | ~460 | 1,000 |
| B2 | ~20 | ~1,000 (5 field concepts, ~200 each) | — | ~980 | 2,000 |
| C1–C2 | — | ~1,400 (C1 and C2 lexical concepts) | — | the rest of the step | 3,000 and 4,000 |

   The cumulative receptive targets of D5 count every lemma met by the learner (lessons plus
   feed pre-teaching), so the feed-only share completes each level's step; the A1 row is
   fully owned by lessons because A1 has no feed pre-teaching outside learner clips [I].

**Feed.**
- **Clip ranking:** each clip's share of tokens outside the learner's known bands (band shares
  computed server-side) orders the feed, as in French [V-doc: `vocabulary-frequency-plan.md` §3.4].
- **Pre-teaching:** before a clip, up to three words of the clip in the learner's next band are
  pre-taught; words in band 8 are glossed, not taught.
- **Tags interact with rank:** Nynorsk-tagged text and non-Eastern dialect clips (brief §1
  [V-doc]) are held back from A1–A2 whatever their band shares.

---

## Checks

**Computed today** [V computed: a Python script read `no_full.txt` and the Ordbank full-form
list, lowercased both, kept letter tokens, mapped forms to Ordbank lemmas excluding PROPN,
split counts equally across ambiguous lemmas, and used the form as its own lemma when absent;
no name, English or homograph filtering]:

| Lemma rank | Share of word tokens covered |
|---|---|
| top 500 | 78.0% |
| top 1,000 | 83.6% |
| top 2,000 | 88.1% |
| top 3,000 | 90.4% |
| top 5,000 | 92.8% |
| top 8,000 | 94.6% |
| top 12,000 | 95.9% |

- Word tokens 52,631,287; form types 535,927; Ordbank alone matches 77.55% of word tokens
  (because of the missing uninflected classes) [V computed].
- **Form overlap with news:** 591 of the top 1,000 lowercase word forms of the subtitle list are
  in the top 1,000 of the newspaper list (#8) [V computed]. As in French, spoken and written
  differ (French: 72% lemma overlap with books [V-doc]); news is not used to rank A1–A2.
- **To run after the full build:** top-1,000 lemma overlap with NB Samtale and NPSC counts (CC0),
  and internally with NoTa-Oslo (NC, read only); the two spoken-order checks of brief §2.2.

**Known data problems.**
1. The 2026 Ordbank full-form list lacks uninflected word classes [V computed]; the 2022 dump or
   identity lemmas fill the gap (Build §2).
2. Spurious homograph readings in Ordbank rank wrongly without disambiguation [V computed].
3. Names and English are present because the list is lowercased [V computed].
4. Subtitle register: translated films over-represent some words (exclamations, police and
   crime words) [I]; the clip-pool re-rank corrects this later.
5. FrequencyWords' upstream is OpenSubtitles, which has no formal licence [V-doc]; the
   question for a lawyer in `vocabulary-frequency-plan.md` §1.5 applies.
6. The FrequencyWords commit could not be pinned (GitHub API not reachable from this session);
   the pin is the file's sha256 and size instead.
7. Leipzig `nob` was not verified (anti-bot page) and is not used.
