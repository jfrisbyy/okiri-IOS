# Galician (gl): the frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (French) to Galician, as `docs/languages/STANDARD.md`
§2.4 requires: the most-used words surface first, in lessons and in the feed (owner decision D4).
The concept map is `docs/curriculum/gl.md`; the readiness brief is `docs/languages/gl.md` (§2 is its
frequency plan, which this file replaces as the build reference).

**Evidence tags.** [V] read today, 9 December 2026, at the URL given; [V-doc] from the named Okiri
document; [V computed] computed today from a downloaded file, with the method stated; [I] my
knowledge, unverified. Galician words below are single forms only (labels, morphemes, function
words), never example sentences.

```gate
language: gl
primary_source: FrequencyWords 2018 (hermitdave; OpenSubtitles 2018), content/2018/gl/gl_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/gl/gl_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file read: MIT, code; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Linguakit (CiTIUS, Universidade de Santiago de Compostela), GPL-3.0 [V: https://raw.githubusercontent.com/citiususc/Linguakit/master/LICENSE read 2026-12-09], run server-side only; Galician contraction splitting and lemmatisation [V: its README lists Galician for the tagger and lemmatiser]
version_pin: master branch file fetched 2026-12-09; 82,724 lines; 962,796 bytes; sha256 9626900dafea823ac52cd6ee70159afc54486f732d3d1be0c4674d5c007a245a; 1,738,143 running tokens [V computed]
```

---

## Sources

The readiness brief (§2.1) ranks *real speech first*: Okiri's own pool captions, then CORILGA and the
Proxecto Nós speech corpora [V-doc `docs/languages/gl.md` §2.1]. None of those can be the gated
primary today: the pool counts do not exist yet, CORILGA's reuse terms are unread (its site did not
answer today), and the Nós speech sets are gated behind a manual access request. The primary must be
a list whose licence was read today and allows commercial use and derivatives. Only one Galician
list meets that: FrequencyWords. It is subtitle text, so spoken-like, which matches the feed.

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `gl_full.txt`** (hermitdave, GitHub) | Word **forms** with counts, lower-cased, no lemmas | OPUS OpenSubtitles 2018, Galician subtitles | 82,724 forms, 1,738,143 tokens [V computed: sum of the count column]; `gl_50k.txt` (50,000 lines) also exists; a 2016 `gl_full.txt` has 73,808 lines [V: both downloaded] | **CC BY-SA 4.0** for content, MIT for code | [V] README and LICENSE read, file downloaded | **Primary**, after lemmatisation (§Build) |
| **CorpusNÓS v3.0** (Proxecto Nós, Hugging Face `proxectonos/corpusnos`) | Raw text to count, any register | Books, press and blogs, governmental, web, encyclopedic, web crawls, translation corpora | 1,917,196,788 tokens, 7,922,447 documents [V: dataset card] | Mixed: the card names TED2020 (CC BY-NC-ND 4.0), mC4 (Apache-2.0) and OSCAR (CC0) as keeping their own licence and states CC BY-SA 4.0 for the rest; it also says users must check each subcorpus's licence and that some files are absent "due to licensing issues" [V: card "Licensing" section]. Only TED2020's NC-ND status is verified as such; the other subcorpora are taken as CC BY-SA on the card's statement; OSCAR's CC0 covers the packaging, not rights in the crawled text [I] | [V] card read; not downloaded | **Companion** for the written profile and for ranks beyond about 8,000, built only from the books, press and blogs, governmental, web, encyclopedic and web-crawl subcorpora under the card's CC BY-SA, Apache-2.0 and CC0 statements; TED2020 excluded (NoDerivatives, NonCommercial) and the whole "Translation corpora" genre (105.5M tokens, mixed parallel sources) excluded until each component licence is read (review 2026-12-09) |
| **Nos_Telexornais-GL** (Proxecto Nós) | TV news speech with automatic transcripts | Galician public TV and radio news, 2019–2022, transcribed with Google Chirp2 | "more than 1,100 hours" [V: dataset description] | Metadata tag `cc-by-4.0`, but the description says the content belongs to the Galician public broadcaster and "is released according to their terms of use" [V: Hugging Face API, gated: manual] | [V] metadata; terms not read | **Candidate spoken companion**, not used until the owner requests access and the broadcaster's terms are read |
| **Nos_ParlaSpeech-GL** | Parliament speech with official transcripts | Galician Parliament sessions, 2015–2022 | "more than 1,600 hours" [V: dataset description] | Tag `cc-by-4.0`; content "released according to their terms of use" [V] | [V] metadata; gated | **Cross-check internal** (formal register) after access |
| **Nos_Transcrispeech-GL** | Manually transcribed speech | Conferences, debates, speeches, interviews | 50 hours [V: dataset description] | Tag `cc-by-4.0` [V]; gated | [V] metadata | **Candidate spoken companion** after access |
| **Okiri pool captions** (TVG, G24, Radio Galega podcasts, creators) | What learners actually hear | Okiri's own counts | Target ≥ 1M running words [V-doc `docs/languages/gl.md` §2.1] | Okiri's own counts (`okiri-own`); storing transcripts needs a terms review [V-doc `vocabulary-frequency-plan.md` §1.1] | [I] not built | **Long-term re-ranking source**; may become the primary in a later revision of this file |
| **CORILGA** (ILG and University of Vigo), spoken corpus, lemmatised | Real conversation and broadcast speech | 1960s to today | 60 to 124+ hours [V-doc `docs/languages/gl.md` §2.1] | Free web access; reuse terms unknown; site did not answer today | [I] | **Cross-check internal** only, until terms are read |
| **CORGA** (Centro Ramón Piñeiro), reference corpus of current Galician | Query interface with frequencies | Written | Large [I] | Query only [V-doc `docs/languages/gl.md` §2.1, itself I] | [I] | **Cross-check internal** (manual spot checks), never shipped |
| **Leipzig Corpora Collection**, Galician | Form lists from 10k up to 1M sentences | Web, news, Wikipedia | Not measured | CC BY 4.0 according to Wiktionary [V: `Wiktionary:Frequency_lists/Galician`, raw page read]; the Leipzig terms page is behind an anti-bot challenge, which I did not get around | Not verified at source | **Cross-check internal**; could be promoted to companion once the licence is read at the source |
| **Common Voice `gl`** | Read sentences with audio | Volunteer read speech | about 335 validated hours, 6,904 speakers [V 2026-12-09: https://commonvoice.mozilla.org/api/v1/stats/languages] | CC0 [V-doc] | [V-doc] | **Rejected** for ranking (read prompts, not natural speech); used for ASR tests |
| **wordfreq** | Zipf form frequencies | Mixed | — | CC BY-SA 4.0 data [V-doc `vocabulary-frequency-plan.md` §1.1] | Galician coverage not checked [I]; not updated | **Rejected** (sunset, forms only) |
| **SUBTLEX-style Galician list** | — | — | — | — | None known to me [I] | n/a |

**Why FrequencyWords is the primary.** (1) Its licence was read today and is on the allowed list.
(2) It is subtitle text, the register closest to the feed. (3) It is standard Galician, not
Spanish: the Spanish markers *muy*, *ya*, *hay*, *también*, *ahora* rank 30,574, 23,604, 12,171,
31,875 and 9,749 with counts of 2 to 12, while the Galician *moi*, *xa*, *hai*, *tamén*, *agora* rank
48, 36, 37, 77 and 46 [V computed: rank lookup in `gl_full.txt`]. Its weaknesses are size (1.7M
tokens, small) and series skew (§Checks); the companions handle both.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], which analysed the same CC BY-SA 4.0 text.
The legal code was read again today [V: Section 4, Sui Generis Database Rights, at the legal code
URL in the gate block].

- **Server-side ranking (case A).** The lemma rank lives in Supabase `word_frequency`, hidden from
  clients by RLS. Clients receive "teach these words next" and per-clip band shares. Nothing is
  shared, so share-alike is not triggered [I, inferred from §1(a), §1(k), §3(b) as in the French
  plan]. Attribution is still given.
- **Bundled rank file (case B).** If a lemma-rank table (lemma, rank, band, part of speech, form to
  lemma map) ships in the app, that file, and only that file, is released under CC BY-SA 4.0: credit
  Hermit Dave's FrequencyWords and OPUS OpenSubtitles 2018 (Lison and Tiedemann), state the version
  pin above, link the licence, say it was modified (lemmatised, contraction-split, filtered,
  re-ranked), and publish the same TSV at a public URL, DRM-free [I, application of the verified
  clauses]. If CorpusNÓS counts are blended in, the file also credits Proxecto Nós and lists the
  subcorpora used; the parts the card labels CC BY-SA, Apache-2.0 and CC0 are compatible with a
  CC BY-SA release [I]. The licences are taken from the card's statement, not from each
  component (only TED2020's NC-ND is verified); the "Translation corpora" genre is excluded until
  its component licences are read, and OSCAR's CC0 is treated as covering the packaging only [I].
- **Glosses stay separate.** Okiri's glosses, example sentences and lesson JSON live in a separate
  file keyed by lemma, never as extra columns in the CC BY-SA table, so the share-alike boundary
  stays around the rank file [V-doc `vocabulary-frequency-plan.md` §1.2, case D].
- **Credits entry.** About → Credits: "Galician word frequencies: FrequencyWords by Hermit Dave
  (CC BY-SA 4.0), from OpenSubtitles 2018 via OPUS; CorpusNÓS by Proxecto Nós (CC BY-SA 4.0)" (the
  second part only if used).
- **The lemmatiser.** Linguakit is GPL-3.0 and runs on the build machine only; it is not shipped, so
  no GPL obligation reaches the app, and its output (lemmas) is not a derivative of its code [I].
- **Upstream chain risk.** OpenSubtitles carries no formal licence and OPUS asks for a citation
  [V-doc `vocabulary-frequency-plan.md` §1.1, itself inferred]. Counts are facts, but the question
  for the lawyer in `vocabulary-frequency-plan.md` §1.5 applies to Galician too.
- **NC, unverified and gated sources** (CORILGA until read, CORGA, TED2020 and the translation
  corpora inside CorpusNÓS) are never shipped and never enter a released rank file.

## Build

Script: the shared builder (`ios/tools/build_frequency_resource.py` pattern) with a Galician plug-in.
Input pinned by the sha256 in the gate block; the build fails if the hash differs.

1. **Read** `gl_full.txt` as `form count`. Forms are already lower-cased, with no digits, apostrophes
   or hyphens [V computed: no line starts with a digit; no apostrophe or hyphen in any form].
2. **Normalise** to Unicode NFC; keep the acute accents (*é* verb against *e* conjunction, *á* against
   *a*) and the diaeresis; never strip diacritics, since they distinguish lemmas [I].
3. **Split contractions before lemmatising** [V-doc `docs/languages/gl.md` §2.2; I for the lists]:
   - preposition plus article: *do, da, dos, das, ao, á, aos, ás, no, na, nos, nas, polo, pola, co,
     coa, cos, coas*; preposition plus indefinite: *dun, dunha, nun, nunha, cun, cunha*; preposition
     plus demonstrative: *neste, nese, deste, desa* and the rest;
   - preposition plus personal pronoun (Normas §15.1.1): *del, dela, deles, delas, nel, nela,
     neles, nelas* (*del* ranks 435, *deles* 498, *dela* 668, *nel* 1,170, *nela* 1,524
     [V computed 2026-12-09, same file, sha256 matches the gate]);
   - comparative *ca* plus article (Normas §14.1.2.2): *có, cá, cós, cás*;
   - pronoun plus pronoun: *cho, cha, llo, lla, mo, ma* and their plurals, and *nolo, nola, volo,
     vola, llelo, llela* with their plurals.
   Each part counts toward its own lemma (*de* and *o*; *che* and *o*; *de* and *el*). 41
   unambiguous contracted forms (the article, indefinite and pronoun-pronoun contractions with
   their plurals, leaving out *nos* and *mas*) make up 4.6% of all tokens [V computed: 80,371 of
   1,738,143, summing the counts of the listed forms; the pronoun, *ca* and *nolo*-type additions
   of the review are not in that sum], so this step changes the top ranks. *nos* is left out
   because it is also the pronoun. *mas* is left out because in subtitles it is ambiguous with
   non-standard Spanish or Portuguese *mas*; the standard Normas list it only as *me* + *as*, and
   the Galician conjunction is *mais* [V 2026-12-09, Normas; *mas* ranks 12,980 with 8 hits,
   *mais* 74, V computed].
4. **Ambiguous short forms.** *o, a, os, as* are article, object pronoun or (for *a*) preposition;
   *nos* is pronoun or contraction; *no* is contraction only. The tagger decides in context only
   when running on text (CorpusNÓS, pool captions); on a bare form list, the count of *a* and *o*
   goes to the article lemma and the pronoun and preposition lemmas are hand-pinned at band 1 [I].
5. **Enclitic pronouns** are written joined to the verb without a hyphen in the standard (*-me, -che,
   -lle, -o, -lo, -nos*) [I]. Linguakit separates them; the verb counts toward its infinitive and the
   pronoun toward its own lemma. The *-lo, -la* allomorphs after *-r* and *-s* count as *o, a*.
6. **Lemmatise** with Linguakit's Galician lemmatiser; on a form list, take the most frequent analysis
   and flag forms with several lemmas for review. Sum counts by lemma.
7. **Filters.** Drop proper nouns (character and place names from series: *lannister* ranks 1,000,
   *stark*, *john*, *james*, *george* and *joe* are in the top 1,500 [V computed]); drop forms with
   count < 3 (52,343 of 82,724 forms [V computed: 30,381 have count ≥ 3]); drop interjection
   artefacts and onomatopoeia; drop forms the RAG dictionary or VOLG does not list and that are not
   proper nouns, after a review that keeps *contact forms* in a separate listening list
   (`contact-forms-in-speech`) [V-doc map §3].
8. **Normative mapping.** A Spanish-origin form heard in speech keeps a listening rank, and its
   standard Galician lemma takes the production rank (map §3, the ranking rule) [V-doc]. The
   primary cannot supply that listening rank: normative, translated subtitles barely contain
   contact forms (*bueno* ranks 1,200 with 132 hits, *pues* 47,013 with 1 hit [V computed
   2026-12-09]). Until pool captions or the Nós speech transcripts exist, the listening list of
   `contact-forms-in-speech` is hand-pinned (step 9).
9. **Hand-pinned lists** (forced into band 1 or 2 whatever their count) [V-doc `docs/languages/gl.md`
   §2.2]: numbers with both *dous* and *dúas* (ranks 124 and 218 [V computed]) and the hundreds;
   personal pronouns with *ti* and *vostede*, *vós*, *nós*; the article and the contractions as
   units for display; particles *pois, ben, home, muller, logo*; greetings and *grazas*; the
   weekdays *luns* to *domingo* (*luns* ranks 1,657 [V computed], so the pin matters); months;
   the contact-form listening list of `contact-forms-in-speech` (*bueno*, *pues* and the others
   the lesson writer selects, each checked against the RAG dictionary [I]), pinned at band 2 for
   listening only, never for production. *vale* is not on it: it is also a form of the Galician
   verb *valer* (rank 214 [V computed]).
10. **Blend** (later). Ranks above about 8,000 come from CorpusNÓS lemma counts (permitted
    subcorpora only), scaled to the subtitle curve; when pool captions reach 1M words, re-rank with
    them and record the change here.

**Version pin.** The gate block's file hash, plus the Linguakit commit used and the date, recorded
in the build output header.

## Targets and bands

**Cumulative lemma targets** (default, curriculum-map D5, and the map's §3 [V-doc]): A1 1,000; A2
2,000; B1 3,000; B2 5,000; C1 8,000; C2 12,000. Galician keeps the default: no Galician CEFR word
list is known [V-doc map §3, itself I], and the default lets cross-language comparison stay simple.

**What the primary can rank.** The subtitle list has 20,249 forms with a count ≥ 5 and the form at
rank 8,000 has 15 occurrences [V computed]. After lemmatisation this is likely about 8,000 to 10,000
reliable lemmas [I]. Ranks past about 8,000 (C1 and C2) therefore come from the CorpusNÓS companion
(§Build step 10).

**Band edges** (default, the same as French):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.gl.bandEdges`. Band 1 is ranks 1–500,
band 2 501–1,000, band 3 1,001–2,000, band 4 2,001–3,000, band 5 3,001–5,000, band 6 5,001–8,000,
band 7 8,001–12,000, band 8 beyond. No language-specific change: the coverage curve (§Checks) is
close to other Romance subtitle lists [I].

## Lessons and feed

**Level to band** (matches `vocabulary-frequency-plan.md` §3.7 level ownership and the band edges
above [V-doc]):

| Level | Bands owned | Ranks | Feed band ceiling (pre-teach above it) |
|---|---|---|---|
| A1 | 1–2 | 1–1,000 | band 2 |
| A2 | 3 | 1,001–2,000 | band 3 |
| B1 | 4 | 2,001–3,000 | band 4 |
| B2 | 5 | 3,001–5,000 | band 5 |
| C1 | 6 | 5,001–8,000 (primary) | band 6 |
| C2 | 7 | 8,001–12,000 (companion only past 8,000) | band 7 |

**Lessons.** Each vocabulary concept of the map draws its words from its level's bands, plus
everything below; a topic word may reach one band up when the topic needs it. Words are
topic-filtered by the generator and ordered by rank inside the band (map ids unchanged):

| Concept (level) | Bands |
|---|---|
| `everyday-vocab`, `common-verbs`, `common-adjectives` (A1) | 1–2 (the top 1,000 lemmas), pinned lists first |
| `numbers-time`, `days-months-seasons` (A1) | hand-pinned lists, whatever the rank |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` (A1) | 1–2; topic words up to band 3 |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` (A2) | 3; topic words up to band 4 |
| `false-friends`, `spanish-galician-doublets`, `confusable-verb-pairs` (A2, re-levelled in review) | picked by contrast, not rank, from bands 1–3, then ordered by rank |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` (B1) | 4; topic words up to band 5 |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building` (B2) | 5, with the CorpusNÓS written rank for news and institutional words; topic words up to band 6 |
| `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `portuguese-continuum` (C1) | 6 (primary); topic words up to band 7 from the companion |
| `connotation-and-nuance`, `rare-and-literary-lexicon` (C2) | 7 (companion), and band 8 for rare and literary words |

Contact forms (`contact-forms-in-speech`) come from the hand-pinned listening list (§Build steps 8
and 9) and are taught for recognition only; the standard lemma is taught for production at its own
rank [V-doc map §3].

**Feed.** Clip transcripts are lemmatised with the same Linguakit pipeline; each clip gets band
shares (Okiri's own measurement, not a copy of the list). Pre-teaching picks the clip's lemmas above
the learner's band ceiling (the level-to-band table above), up to the usual limit; clip ranking prefers clips whose rare-band share
fits the learner (`lexicalProfile` and `rareShareOf` in the server code) [V-doc
`backend/supabase/functions/tests/lemmatise_test.ts`].

## Checks

**Coverage of the primary (forms, not lemmas)** [V computed: cumulative share of the count column of
`gl_full.txt` taken by the top N forms, total 1,738,143 tokens]:

| Top N forms | 100 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 | 20,000 |
|---|---|---|---|---|---|---|---|---|---|
| Token coverage | 46.2% | 64.4% | 71.0% | 77.3% | 80.9% | 85.0% | 88.5% | 91.3% | 94.2% |

Lemma coverage will be higher at each N, since forms of one lemma merge [I]. Hapax forms: 39,999
of 82,724 [V computed].

**Known data problems.**
- **Small corpus.** 1.7M tokens, against 316M for French Lexique 4.15 [V-doc
  `vocabulary-frequency-plan.md` §1.1]. Ranks below about 8,000 are noisy; the companion covers them.
- **Series skew.** Proper nouns of a few series rank high (*lannister* at 1,000) [V computed]; the
  proper-noun filter is mandatory, and topic words of those series (swords, kings) may be inflated
  [I].
- **Translated subtitles.** Galician subtitles are mostly translations of English or Spanish films
  [I]; spoken Galician particles may be under-counted. Pins and pool re-ranking correct this.
- **Spanish contamination is low** (see §Sources) [V computed]; the review still runs the RAG/VOLG
  check of step 7.
- **Ambiguous short forms** *o, a, os, as, nos* cannot be split on a form list (§Build step 4).
- **No contact forms in the primary.** Normative subtitles cannot rank `contact-forms-in-speech`
  (*bueno* 132 hits, *pues* 1 [V computed]); its listening list is hand-pinned until pool captions
  or Nós speech transcripts exist (§Build steps 8–9).

**Cross-checks (internal, never shipped).**
- CorpusNÓS lemma ranks against the subtitle ranks: expect high agreement for the top 1,000 and
  lower for written words, as French (92% against 72%) [V-doc `vocabulary-frequency-plan.md` §1.1].
- CORGA spot checks of 200 random lemmas from bands 3–6, once the build exists.
- Leipzig Galician list and, after access, Nós speech transcripts, as spoken cross-checks.
- The 2016 FrequencyWords Galician list (73,808 forms) [V: downloaded] for rank stability.

**Verified today (9 December 2026).** FrequencyWords README licence statement and LICENSE file;
the Galician 2018 and 2016 files (downloaded, counted, hashed); CC BY-SA 4.0 legal code; CorpusNÓS
card (sizes, licences); Nós speech datasets' metadata through the Hugging Face API; Linguakit
LICENSE (GPL-3.0) and README (Galician supported); UD Galician treebank licences (CTG CC BY-NC-SA
3.0, TreeGal LGPL-LR, PUD CC BY-SA 4.0, so a Stanza model trained on CTG is not chosen); Stanza
Apache-2.0; FreeLing AGPL (COPYING). **Not verified:** Leipzig terms (anti-bot page), CORILGA terms
(site did not answer), CORGA terms, the Nós speech sets' broadcaster and parliament terms.
