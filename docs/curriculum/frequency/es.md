# Spanish (es): frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (the French plan, owner decisions D4 and D5) to
Spanish, in the format of `docs/languages/STANDARD.md` §2.4. The concept map it feeds is
`docs/curriculum/es.md` (243 concepts, 46 of them vocabulary).

**Evidence tags** (STANDARD ground rules): **[V]** read today, 2026-12-09, at the URL given;
**[V-doc]** from the named Okiri document; **[V computed]** computed today from a downloaded file,
with the method stated; **[I]** my knowledge or judgement, unverified. Licence reasoning is not legal
advice (as in `vocabulary-frequency-plan.md` §1.5).

**Revised 2026-12-09 (review resolution, `docs/curriculum/reviews/es.md`):** the variety flag
thresholds, the numbers pinned list, the part-of-speech and domain sources (§Build 11), the
vocabulary mastery rule (§Lessons and feed), the description of the analysis scripts (§Build 10)
and the band-edge wiring note were added or corrected. No computed figure changed.

**No new Spanish.** This file names words only as single-word labels or data points read from the
lists (for example a form and its rank). It contains no example sentences.

```gate
language: es
primary_source: FrequencyWords 2018 (Hermit Dave; OpenSubtitles 2018), content/2018/es/es_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/es/es_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md, "CC-by-sa-4.0 for content"; CC BY-SA 4.0 legal code read)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Lemmatization lists, Spanish (Michal Měchura, lemmatization-es.txt, ODbL-1.0, licence file read 2026-12-09 [V]) plus Okiri's hand-pinned rules (§Build); simplemma (MIT code [V]; mixed-licence data) as a build-time fallback only
version_pin: repo HEAD 525f9b560de45753a5ea01069454e72e9aa541c6 (git ls-remote, 2026-12-09); es_full.txt 14,547,688 bytes, 1,202,520 lines, sha256 b4794c425f3500c21a0ff9367175e36795a978c928a36670e9ad6ae206fb7728; lemma list repo HEAD 943c9d5f04ed714d9a76970fdb00437e94bb9afb, lemmatization-es.txt sha256 6d3638c27bd9f6ee326e69c8ea7d04e9be589b1a8aaa376d307e5a9db6e94129
```

**In short.**
- **Primary:** FrequencyWords 2018 Spanish (word forms with counts from OpenSubtitles 2018), CC BY-SA
  4.0. It is the only candidate whose licence I could read today **and** that allows commercial use
  and derivatives. It is spoken-like, which matches the feed.
- **It is not lemmatised**, so Okiri lemmatises it at build time with the ODbL Spanish lemma list
  plus hand-pinned rules for what that list lacks (function words, adverbs, numerals, enclitic
  pronouns, contractions).
- **Its bias:** subtitle Spanish is mostly translated, often Peninsular-leaning, and full of
  anglophone names. The variety policy of the map (Latin American taught, Peninsular recognised)
  is applied as a reviewed teaching-rank adjustment, not by switching sources.
- **Cross-checks, internal only:** ELELex (CC BY-NC-SA 4.0, verified), SUBTLEX-ESP, CORPES XXI,
  Davies & Davies (licences not open or not verified).
- **Bands:** the default edges `[500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]`, as in the map.

---

## Sources

### Candidates

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `es_full.txt`** (Hermit Dave, GitHub) | Lower-cased word **forms** with raw counts, one per line (`form count`) | OPUS OpenSubtitles 2018 (README links `opus.nlpl.eu/OpenSubtitles2018.php`) | 1,202,520 forms, 423,290,924 tokens [V computed: line count and sum of counts of the downloaded file] | **CC BY-SA 4.0** for content, MIT for code | **[V]**: README ("MIT License for code. CC-by-sa-4.0 for content.") and LICENSE (MIT) read at raw.githubusercontent.com/hermitdave/FrequencyWords/master/; file downloaded, size and checksum in the gate | **Primary** |
| **Lemmatization lists, Spanish** (Michal Měchura, `lemmatization-es.txt`) | 497,560 lemma–form pairs (tab-separated) | Hunspell dictionaries and other sources named in the README | 497,560 lines [V computed]; 11,141,155 bytes [V, git tree] | **ODbL 1.0** | **[V]**: README ("Available under the Open Database License") and the LICENCE file (ODbL text) read in a shallow clone of github.com/michmech/lemmatization-lists | **Companion** (the lemmatiser's table) |
| **simplemma** (Adrien Barbaresi) | A Python lemmatiser; Spanish evaluated on UD ES-AnCora at 0.96 in its README table | Lemma dictionaries from Měchura's lists (ODbL), Kaikki/Wiktionary, FreeLing, spaCy lookups, Unimorph, Wikinflection (CC BY 4.0); correction lists from UD es_ancora (CC BY 4.0) and es_gsd (CC BY-SA 4.0) | — | Code **MIT**; data under the licences of its sources | **[V]**: LICENSE (MIT), README "Credits and licenses", `licenses/UD_Treebanks.txt` and `licenses/Other.txt` (which points to FreeLing's COPYING) read in a shallow clone; FreeLing's COPYING says data components other than the listed third-party ones are AGPL [V, raw.githubusercontent.com/TALP-UPC/FreeLing/master/COPYING] | **Build-time fallback only**; its output is never shipped as a table, because its Spanish data may include AGPL-licensed FreeLing entries [I: which entries come from FreeLing was not checked] |
| **ELELex** (CEFRLex, CENTAL, UCLouvain) | Lemma frequencies per CEFR level (A1–C1) from textbook reading activities and simplified readers; FreeLing tagset | Spanish-as-a-foreign-language textbooks and readers | 14,290 items [V] | **CC BY-NC-SA 4.0** | **[V]**: cental.uclouvain.be/cefrlex/elelex/download/ ("Feel free to download and use ELELex for your own research or teaching"; licence line read) | **Cross-check, internal** (NonCommercial: never primary, never shipped); ask CENTAL for a commercial licence, as for FLELex |
| **Leipzig Corpora Collection, Spanish** | Word-form frequency lists, 10k to 1M sentences, news and web | News, web, Wikipedia | `spa_news_2023_1M.tar.gz` exists: 292,700,730 bytes, Last-Modified 12 Jan 2024 [V, HTTP HEAD on downloads.wortschatz-leipzig.de/corpora/] | **CC BY 4.0** according to Wiktionary [V that Wiktionary says so, en.wiktionary.org/wiki/Wiktionary:Frequency_lists/Spanish]; not verified at source | **[I]** for the licence: wortschatz.uni-leipzig.de served an anti-bot proof-of-work page, which I did not get around | **Companion candidate** for written register, once the licence is read at source; forms only |
| **wordfreq** (Robyn Speer) | Zipf-scale form frequencies, Spanish supported | OpenSubtitles 2018, SUBTLEX, Wikipedia, news, web, Twitter, Google Books | — | Code Apache 2.0, data CC BY-SA 4.0 | **[V]**: README (data "unlikely to be updated again"; the license section; the FAQ asks that it not be converted to CSV) | **Rejected** as primary (sunset, forms only, author asks not to flatten it); may be queried as a cross-check |
| **SUBTLEX-ESP** (Cuetos, González-Nosti, Barbón & Brysbaert 2011, *Psicológica* 32) | Word-form frequencies from film and TV subtitles | About 41 million words, films and series of 1990–2009 | — | Not found | **[V, secondary]**: bibliographic details from a web search summary; no download page or licence found today (crr.ugent.be/archives/679 returned 404) | **Cross-check, internal** only if a copy with clear terms is obtained |
| **CORPES XXI frequency dictionary** (RAE) | Lemma frequencies; a reduced list of 5,024 lemmas by a usage index is described in a paper by Rojo | 21st-century corpus, Spain, the Americas, the Philippines and Equatorial Guinea, written and oral | — | RAE terms, not read | **[I]**: rae.es returned HTTP 403 to every request today; the facts in this row come from a web search summary only | **Cross-check, internal** if the terms allow it. Best match to the pan-Hispanic variety policy, so worth a licence enquiry |
| **EsPal** (Duchon et al. 2013, BCBL) | Word properties and frequencies, written and subtitle | Spanish corpora [I] | — | Not found on the page | **[I]**: www.bcbl.eu/databases/espal/ loaded but showed no licence text | **Cross-check, internal** at most |
| **Davies & Davies, *A Frequency Dictionary of Spanish*, 2nd ed.** (Routledge 2018) | Top 5,000 lemmas with thematic lists | Web corpus, 21 countries | 5,000 lemmas | All rights reserved [I] | **[V-doc]** `docs/curriculum/es.md` § Vocabulary targets | **Cross-check, internal** for the top 5,000; never shipped |
| **PCIC Nociones específicas** (Instituto Cervantes) | Level-tagged thematic vocabulary inventories | — | — | Instituto Cervantes copyright [I] | **[V-doc]** `es.md` | **Cross-check, internal** for the level of thematic words |
| **Wiktionary Spanish frequency lists** | A directory: Leipzig (CC BY 4.0), OpenSubtitles 50k lists (CC BY-SA 4.0), Leeds lists (CC BY 2.5), Wikisource-based lists 1–50,000, RAE CREA forms, a Chilean list (Lifcach) | Various | — | As stated per link | **[V]** that the page says so; the linked lists were not opened | A directory, not a source |
| **Okiri's own clip-pool counts** | Counts from transcripts the pool already processes | YouTube captions, all varieties | Grows with the pool | Okiri's own; transcript storage needs a terms review [V-doc `vocabulary-frequency-plan.md` §1.1] | [I] | **Long-term companion**: the best fix for the variety skew (§Checks) |

**Licence texts and files re-read in the evidence pass (2026-12-09) [V].**
- https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ("MIT License for
  code. CC-by-sa-4.0 for content.") and `.../LICENSE` (MIT); `es_full.txt` downloaded again:
  1,202,520 lines, 423,290,924 tokens, sha256 `b4794c42…`, the same as the version pin.
- https://creativecommons.org/licenses/by-sa/4.0/legalcode.en (definitions of "Share" and "Adapted
  Material"; the grant to "reproduce and Share the Licensed Material, in whole or in part; and
  produce, reproduce, and Share Adapted Material"; no NonCommercial term).
- https://opendatacommons.org/licenses/odbl/1-0/ (sections 4.3 Produced Work notice and 4.4 share
  alike; definitions of Derivative Database and Produced Work).
- https://creativecommons.org/share-your-work/licensing-considerations/compatible-licenses/ (the
  list of licences compatible with BY-SA 4.0).
- https://github.com/michmech/lemmatization-lists (README: "Available under the Open Database
  License"; file `LICENCE`) and `lemmatization-es.txt` downloaded again: 497,560 lines, sha256
  `6d3638c2…`, the same as the version pin.
- Not reachable on 2026-12-09: https://cental.uclouvain.be/cefrlex/elelex/download/ (HTTP 503; the
  ELELex terms above stay as recorded by the authoring pass earlier on 2026-12-09), https://www.rae.es/banco-de-datos/corpes-xxi
  (HTTP 403), https://wortschatz.uni-leipzig.de/en/download/Spanish (bot-check page), so the
  CORPES XXI, Leipzig and ELELex rows are unchanged.

### Why FrequencyWords is the primary

1. **Licence.** It is the only candidate whose licence I read today that allows commercial use and
   derivatives (CC BY-SA 4.0). ELELex is NonCommercial [V]; SUBTLEX-ESP, CORPES XXI, EsPal and
   Leipzig could not be confirmed at source today; Davies & Davies is a commercial book.
2. **Register.** Subtitles are the closest open proxy for the speech of the feed (the French plan
   makes the same choice: Lexique 4.15 is also OpenSubtitles 2018 [V-doc]).
3. **Size.** 423 million tokens [V computed], ten times SUBTLEX-ESP's 41 million [V, secondary].
4. **Cost of the gap.** It is not lemmatised. That is solvable at build time with an ODbL lemma
   table (§Build), and the lemma ranks are what the engine uses (`vocabulary-frequency-plan.md`
   §3.5: rarity reads `lemma_rank`).

**What would change the choice.** If the RAE's terms allow a derived lemma list from CORPES XXI, it
becomes the better primary for the variety policy (balanced Spain and the Americas, lemmatised)
[I]. Ask the RAE; until then it is an internal cross-check at most.

---

## Licence obligations

The analysis follows `vocabulary-frequency-plan.md` §1.2 [V-doc]. Two licences are involved here,
not one, because the lemma table is ODbL.

**CC BY-SA 4.0 (FrequencyWords counts).** Read today in the legal code [V]:
- **Commercial use is allowed** (no NonCommercial term). The licence grants the right to "reproduce
  and Share the Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted
  Material" [V].
- **"Adapted Material"** is material "derived from or based upon the Licensed Material" and
  "translated, altered, arranged, transformed, or otherwise modified in a manner requiring
  permission" [V]. A re-ranked, lemmatised, filtered table derived from the counts is Adapted
  Material [I, as in the French plan].
- **"Share"** means providing material to the public [V]. Running a query on Okiri's server is not
  sharing; bundling a file in the app is [I, as in the French plan].

**ODbL 1.0 (the lemma table).** Read today in the repository's LICENCE file and on
opendatacommons.org [V]:
- A **Produced Work** (a work made from the database, such as a rank table built with its help)
  that is publicly used must carry a notice saying the database was used, under ODbL [V for the
  notice requirement; I for its application here].
- A **Derivative Database** that is publicly used (for example a form-to-lemma map shipped in the
  app) must itself be offered under ODbL: section 4.4 says "Any Derivative Database that You
  Publicly Use must be only under the terms of: i. This License; ii. A later version of this
  License similar in spirit to this License; or iii. A compatible license" [V ODbL 1.0 §4.4,
  https://opendatacommons.org/licenses/odbl/1-0/, read 2026-12-09]; that a form-to-lemma map is a
  Derivative Database is [I].

How this applies, case by case (cases A–D as in `vocabulary-frequency-plan.md` §1.2):

| Use | Is anything shared? | What Okiri must do | Confidence |
|---|---|---|---|
| **A. Server-side ranking only** (Supabase `word_frequency`, lemma ranks used to order teaching and to score clips; clients receive "teach these next" and per-clip band shares) | No | Nothing is required. Credit the sources anyway | [I], high for copyright, medium for the database right if per-clip payloads add up (same caveat as French) |
| **B. A bundled rank file**, e.g. `Resources/SpanishFrequency.tsv` (lemma, rank, band, pos, flags) | Yes | Release **that file only** under CC BY-SA 4.0: credit Hermit Dave's FrequencyWords and OpenSubtitles/OPUS, link the licence, say it was modified (lemmatised, filtered, re-ranked), apply no measure that stops users exercising the licence; also publish the same file DRM-free at a public URL. Add the ODbL Produced Work notice for the lemma table used to build it | [I], from the verified text |
| **B2. A bundled form-to-lemma map** (for offline lemmatisation of subtitles) | Yes | It is a Derivative Database of the ODbL list: ship it as a **separate** file under **ODbL 1.0**, built from the lemma list and Okiri's rules only, **without** FrequencyWords counts in it, so the two share-alike licences never meet in one file. If a per-form share column is wanted, keep that map server-side | [I]. Creative Commons' list of licences compatible with BY-SA 4.0 names only BY-SA 4.0 (or a later or ported BY-SA), the Free Art License 1.3 and GPLv3 (one-way), so ODbL is not designated compatible [V, https://creativecommons.org/share-your-work/licensing-considerations/compatible-licenses/, read 2026-12-09]; whether ODbL accepts CC BY-SA as a "compatible license" is [I], so separating them is the safe pattern |
| **C. One word's rank in the UI** ("top 500 word") | One fact at a time | Nothing on its own | [I] |
| **D. Okiri's lessons, glosses, examples, code, backend, user data** | Not derived from either database | Nothing to release. Keep Okiri's glosses in a **separate glosses file** keyed by lemma (e.g. `Resources/SpanishCoreVocabulary.json`), never as columns of the CC BY-SA table | [I] |
| **simplemma output** | Not shipped | Use only at build time to suggest lemmas for forms the ODbL table lacks; every accepted suggestion is re-entered as an Okiri rule (§Build), so no simplemma data table is distributed. If that is ever not possible, review the FreeLing (AGPL) provenance first | [I] |

**Credits entry** (About → Credits, copy in the copy service, not a view):
- FrequencyWords by Hermit Dave, CC BY-SA 4.0, from OpenSubtitles 2018 (OPUS; P. Lison and
  J. Tiedemann 2016), www.opensubtitles.org. wordfreq's README states that OpenSubtitles data "may
  be used with attribution to OpenSubtitles" [V, wordfreq README]; the OPUS page itself returned 404
  today, so OPUS's own citation request is [I].
- Lemmatization lists by Michal Měchura, ODbL 1.0.
- Modified by Okiri: lemmatised, filtered, re-ranked. The published file's URL.

**Not used commercially:** ELELex (CC BY-NC-SA 4.0), SUBTLEX-ESP, CORPES XXI, EsPal, Davies &
Davies, PCIC. Server-side use of a NonCommercial resource by a paid app is still commercial use
[I, as the French plan says of FLELex], so ELELex stays an offline review aid until CENTAL grants a
licence. Same lawyer questions as `vocabulary-frequency-plan.md` §1.5, plus: is mixing CC BY-SA
counts and an ODbL lemma table in one build acceptable when the outputs are kept in separate files?

---

## Build

A new step of the shared builder (`ios/tools/build_frequency_resource.py`, proposed in
`vocabulary-frequency-plan.md` §3.1 [V-doc]) with a Spanish profile. All inputs are pinned in the
gate block; the build refuses to run on a different checksum.

**1. Read and clean forms** (FrequencyWords is already lower-cased [V computed: no upper-case
entries seen in the top 20,000]):
- Keep forms matching Spanish letters (`a–z`, `á é í ó ú ü ñ`). 95 of the top 20,000 forms fail
  this test [V computed]; they are handled as below, not silently dropped.
- **Abbreviations** fold to their lemma: `sr.` → señor, `sra.` → señora, `srta.` → señorita,
  `dr.` / `dra.` → doctor, `ud.` / `vd.` → usted, `uds.` → ustedes. The forms were seen in the top
  20,000 [V computed]; the mapping is [I].
- **Artefacts** dropped: hyphen-cut stutters (`que-`, `yo-`, `pero-`, `no-`), single letters with a
  full stop, subtitle markup (a colour code such as `ch00ffff` is in the top 20,000 [V computed]),
  `mm-hmm` and similar.
- **NFC** normalisation; typographic apostrophes to `'` (as `normaliseForm` in
  `backend/supabase/functions/_shared/lexicon.ts` [V-doc]).

**2. Diacritics.** Spanish written accents distinguish words, so accents are **never** stripped
wholesale.
- **Kept apart (different lemmas):** que / qué, si / sí, el / él, tu / tú, mi / mí, te / té,
  se / sé, mas / más, de / dé, and the interrogatives como / cómo, donde / dónde, cuando / cuándo,
  quien / quién. All pairs are present with large counts in both spellings [V computed, e.g. si
  2,348,665 and sí 2,350,514]. Subtitles drop accents sometimes, so a share of the unaccented counts
  belong to the accented word [I]; no correction is attempted (no tagged data to estimate it).
- **Merged (one lemma) per OLE 2010** [I]: sólo → solo (sólo 741,588 and solo 590,343 [V computed]),
  the accented demonstratives (ésta → esta etc.), aún stays separate from aun (they are different
  words [I]).
- **Unaccented misspellings folded** where only one reading exists: `aqui` → aquí, `asi` → así,
  `tí` → ti (all three seen in the top 5,000 [V computed]); the fold list is reviewed, never
  generated.

**3. Contractions.** `del` → de + el, `al` → a + el; each token counts once for each lemma [I, the
standard analysis]. Both are absent from the ODbL list [V computed], so they are pinned.

**4. Enclitic pronouns.** Infinitives, gerunds and affirmative imperatives carry attached object
pronouns (`dime`, `hazlo`, `dámelo`, `vámonos`, `decirle` are all in the top 5,000 and none is in
the ODbL list [V computed]).
- Split rule: strip one or two clitics from the right (`me te se lo la le nos os los las les`),
  remove a written accent added only for stress, and accept the split only if the remaining stem is
  a known verb form (imperative, infinitive or gerund); then count the verb lemma and each pronoun.
  Special cases: the dropped `-s` / `-d` before `nos` / `os` [I].
- Guard list against false splits: words that merely end in a clitic-like string (`menos`,
  `realmente`, `durante`, `siete`, `lejos`; all seen in the top 5,000 [V computed]) are not verbs,
  so the stem test rejects them; `-mente` adverbs are excluded outright.
- 259 of the 811 top-5,000 forms missing from the ODbL list end in a clitic-like string [V computed];
  a manual pass confirms which are true clitic forms.

**5. Lemmatisation and ambiguity.**
- Look-up in the ODbL table (form → lemma). Coverage: only 42.6% of letter-only tokens are forms
  that the table lists [V computed], because the table lists inflected forms and lacks most
  invariable words; 811 of the top 5,000 forms are missing from it [V computed].
- **Identity rule:** a form that is itself a lemma, or is on the pinned function-word list, maps to
  itself. Without this rule the naive look-up maps `para` → parar, `como` → comer, `nada` → nadar,
  `así` → asir, and these appear among the top 60 "lemmas" [V computed]. This is the main data
  trap.
- **Genuinely ambiguous forms** (`fue` → ser or ir; `sé` → saber or ser [V, both in the table]) are
  split between lemmas by a fixed ratio estimated from UD Spanish-AnCora (CC BY 4.0 per simplemma's
  licence notes [V]) [I: method, not yet run]; 8.6% of letter-only tokens are ambiguous forms in the
  table [V computed].
- Missing forms: simplemma suggestion at build time, accepted into the rule file by review; else the
  form stays its own lemma and is flagged for review.
- Lemmas: verbs as infinitive, nouns as masculine singular unless the feminine is a separate word,
  adjectives as masculine singular [I, the ODbL table's convention to be confirmed on load].

**6. Compounds and multiword units.** Spanish writes compounds closed (`cumpleaños`, in the top
5,000 [V computed]); keep them as one lemma. Separable verbs do not exist [I]. FrequencyWords is
unigrams only, so multiword expressions (fixed prepositional phrases, discourse markers, idioms)
cannot be ranked from it; they stay with the map's phrasing concepts and are ordered by the map,
not by frequency [I].

**7. Proper nouns, foreign words and genre words.**
- Names from translated anglophone content are high: `john`, `sam`, `york`, `michael`, `david`,
  `peter`, `harry`, `mary` are in the top 5,000 forms [V computed]. Flag `name` using a names list
  (Wiktionary proper-noun entries via Kaikki, CC BY-SA [I]) plus a review of the top 20,000.
- English tokens (`ok`, `okay`, `hey`, `the`) are flagged `foreign`; `ok` (rank 456 [V computed]) is
  kept for recognition as a loan with a register label [I].
- Genre-skewed words (crime, police, space) get `teaching_hold`, reviewed by hand, never by formula
  (the French plan found that a formula drops beginner words too [V-doc §3.6]).
- `vulgar` flag from a reviewed list; never taught proactively.

**8. Variety flags** (map variety policy [V-doc `es.md`]):
- `variety:ES` for Peninsular-only forms that the learner recognises but does not produce:
  `vosotros` (rank 765), `os` (344) [V computed ranks]; recognition targets from **A2**, the level
  of the map's `vosotros-recognition` [V-doc `es.md`]; the vosotros verb endings fold to their
  verb lemma (they are inflections), so the flag sits on the pronoun lemmas.
- Lexical pairs where the regions differ (car, computer, mobile phone, and others from the map's
  `regional-lexical-variation`) get a reviewed `pair` link; the Latin American member takes the
  better of the two teaching ranks, the Peninsular member keeps its coverage rank. Observed skew:
  `coche` 408 against `carro` 2,412, `móvil` 2,244 against `celular` 2,492, while `computadora`
  2,249 outranks `ordenador` 3,218 [V computed form ranks].
- `variety:AR` (voseo forms `vos`, `tenés`, `sos`; ranks 1,351, 7,202, 5,404 [V computed]) for
  recognition from **B1**, the level of the map's `voseo-recognition` [V-doc `es.md`]. `sos` also collides with the distress-signal reading [I].

**9. Hand-pinned lists** (always in the rank table, ranked at least into the band of their concept,
whatever their count; labels and closed-class words only):
- **Numbers:** cardinals to a million (the hundreds, *mil*, *millón*), the forms used to read years,
  and ordinals to the tenth with *primer* and *tercer* (`numbers-time`, as extended on 2026-12-09).
- **Pronouns:** subject (including usted, ustedes), object, reflexive, prepositional with conmigo and
  contigo (`prepositional-pronouns`); vos and vosotros flagged for recognition.
- **Function words:** articles, demonstratives, possessives, the simple prepositions, the frequent
  conjunctions, the accented interrogatives.
- **Days, months and seasons** (`days-months-seasons`), **colours** (`colors-vocab`).
- **Greetings and politeness** (single words: hola, adiós, gracias and the like;
  `greetings-politeness`).
- Each pinned list is a reviewed file under `ios/tools/frequency/es/`, versioned with the build.

**10. Version pin and reproducibility.** The gate block pins the repo commits and checksums; the
build writes them into the TSV header and the licence file. The figures marked [V computed] in this
file came from three throwaway analysis scripts run in a session scratchpad, which is not kept;
**they are provisional until the builder is committed under `ios/tools/`** and recomputes them
(reviewer A re-derived the checksum, line, byte and token counts, the ranks quoted and the raw
coverage figures independently on 2026-12-09 [V-doc `reviews/es.md`]). What each script did, so
that the builder can reproduce it:
- **`cov.py` (raw coverage):** read `es_full.txt` (`form count` per line), sum all counts for the
  token total, sort by count descending, and report the cumulative share of tokens at the top N
  forms (N = 500 … 20,000); also count forms with count 1 (singletons).
- **`lem2.py` (approximate lemma coverage):** keep letter-only forms (§Build 1 test); map each form
  to a lemma by (1) the identity rule: a form on the 60-word pinned function-word list, or a form
  that is itself a lemma in the ODbL table, maps to itself; (2) otherwise the ODbL table's lemma
  (how ambiguous forms were resolved in this approximation was not recorded [I]); (3) otherwise the form itself. Sum counts per
  lemma, rank, and report the cumulative share of letter-only tokens at the top N lemmas. Names are
  not removed and enclitics not split.
- **`unk.py` (gaps):** list the top-5,000 forms absent from the ODbL table, count those ending in a
  clitic-like string, and list the forms failing the letter test; this gave the 811, 259 and 95
  figures.
- **Ranks quoted** (variety pairs, `ok`, `vale`, voseo forms) are positions in `es_full.txt`
  sorted by count, 1-based.

**11. Part of speech and domains** (needed by §Lessons and feed; neither source provides them:
FrequencyWords is form plus count, the ODbL list lemma plus form [V computed]):
- **POS:** each lemma's main part of speech is taken from UD Spanish-AnCora (CC BY 4.0 per
  simplemma's licence notes [V]; licence to be read at source before use [I]) by majority tag of the
  lemma; lemmas absent from AnCora, and the top 5,000 lemmas in any case, get their POS confirmed
  in the review pass. The result fills the `pos` column of the rank file.
- **Domains:** a reviewed, Okiri-owned file `ios/tools/frequency/es/domains.tsv` (`lemma | concept
  id`) covers at least the top 3,000 lemmas. Rule: one owning concept per lemma; a lemma with no
  thematic owner belongs to `everyday-vocab` (nouns and other words), `common-verbs` (verbs) or
  `common-adjectives` (adjectives) by its POS. Survival words of a thematic A1/A2 concept are listed
  there whatever their rank. Assignment is by AI review against the map's concept descriptions, not
  by formula [I, a proposal].

---

## Targets and bands

**Targets.** The default cumulative receptive lemma targets, as in the map's § Vocabulary targets
per level [V-doc `es.md`] and curriculum-map D5:

| Level | Cumulative lemmas | Band(s) the level owns | Approximate token coverage at the target |
|---|---|---|---|
| A1 | ~1,000 | 1–2 (ranks 1–1,000) | ~83% |
| A2 | ~2,000 | 3 (1,001–2,000) | ~88% |
| B1 | ~3,000 | 4 (2,001–3,000) | ~91% |
| B2 | ~5,000 | 5 (3,001–5,000) | ~93% |
| C1 | ~8,000 | 6 (5,001–8,000) | ~95% |
| C2 | ~12,000 | 7 (8,001–12,000) | ~96% |

Coverage column: [V computed, approximate]. Method: `es_full.txt` letter-only forms (99.6% of
tokens) mapped through the ODbL table with the identity rule and a 60-word pinned function list,
other forms kept as their own lemma, then the cumulative share of tokens by lemma rank (`lem2.py`).
Proper nouns are **not** removed and enclitic forms are **not** split, so these figures
underestimate true lemma coverage; with the raw forms, the top 1,000 forms cover 74.9% and the top
8,000 forms 90.3% [V computed, `cov.py`]. They are lower than the French Lexique figures (88.5% at
1,000 [V-doc]) for those reasons, not necessarily because Spanish needs more words [I]. Recompute
after the build.

**Why keep the defaults.** No verified per-CEFR vocabulary size exists for Spanish comparable to
the French X-Lex figures [V-doc `es.md`, which records the search]; the map already uses these
numbers; and keeping the French edges makes band shares comparable across languages. ELELex
(A1–C1, 14,290 items [V]) can test the A1–B2 edges internally once lemma ranks exist (§Checks). If
the recomputed coverage at 3,000 lemmas is well below 95%, revisit C1 and C2 (allowed by
`launch-languages.md` §3.3 [V-doc via `es.md`]).

**Band edges.** For `TargetLanguageConfig.bandEdges` and `CONFIG.languages.es.bandEdges` (Spanish
is not yet in either config [V-doc: only `fr` is configured in
`backend/supabase/functions/_shared/config.ts`]):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

Seven ascending edges, eight bands, as `bandEdgesProblems` and the languages test require
[V-doc `lexicon.ts`, `languages_test.ts`]. When Spanish is wired, the same edges go into **both**
`TargetLanguageConfig` (device; the French edges are mirrored there, `TargetLanguageConfig.swift`
[V-doc `ios/Okiri/Models/TargetLanguageConfig.swift`, `bandEdges` property]) and `CONFIG.gatedLanguages` / `CONFIG.languages` on the
server; the acceptance suite's R2 check compares the two. Band 1 = ranks 1–500, band 8 = beyond 12,000. Bands
use the **coverage rank**; teaching order uses the **teaching rank** (coverage rank with the
reviewed holds, flags and variety pairs of §Build), as in `vocabulary-frequency-plan.md` §3.6
[V-doc].

---

## Lessons and feed

**Rules shared with French** (`vocabulary-frequency-plan.md` §3.3–§3.7 [V-doc]): new items in a
vocabulary concept are ordered by teaching rank; a level's new-word introduction draws from the
band it owns first, then from lower bands not yet known; survival words of a thematic A1/A2 concept
are taught at the concept's level whatever their rank; flagged lemmas (`name`, `foreign`,
`vulgar`, `teaching_hold`) are not taught proactively; `variety:ES` lemmas are recognition targets
from A2 and `variety:AR` lemmas from B1, never production targets. Which lemmas belong to which
concept, and their part of speech, come from §Build 11.

**Mastery of a vocabulary field** (shared with `notes/es.md`): a thematic vocabulary concept
(including `everyday-vocab`, `common-verbs`, `common-adjectives`, `colors-vocab` and
`days-months-seasons`) is mastered when the learner has produced **N distinct lemmas from the
concept's band list** below, each once in a typed or spoken answer: N = 8 at A1–A2, 10 at B1 and
above [I, a proposal]. Contrast concepts (`saber-vs-conocer`, `false-friends`,
`motion-verbs-deixis`, `confusable-verb-pairs`) keep the proofs in their notes.

**Which bands each vocabulary concept draws from** (all 46 vocabulary concepts of `es.md`):

| Concept id | Level | Draws from | Notes |
|---|---|---|---|
| `everyday-vocab` | A1 | Bands 1–2 | The spine: the top-ranked nouns, pronouns and function words not owned by another concept |
| `common-verbs` | A1 | Bands 1–2, verbs | Top verb lemmas by teaching rank; ambiguous forms split per §Build 5 |
| `common-adjectives` | A1 | Bands 1–2, adjectives | Masculine singular lemmas |
| `numbers-time` | A1 | Pinned list | Closed set, all members, any rank |
| `days-months-seasons` | A1 | Pinned list | Closed set |
| `colors-vocab` | A1 | Pinned list, then bands 1–3 | Basic colours pinned, others by rank |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` | A1 | Bands 1–3, survival words any rank | Thematic: lemmas tagged with the domain, most frequent first; regional pairs per §Build 8 |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | A2 | Band 3 first, then bands 1–2 not yet known; survival words any rank | Thematic |
| `saber-vs-conocer` | A2 | Both lemmas are in band 1 [I] | A contrast concept: it reuses known lemmas, draws no new band |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | B1 | Band 4, then lower bands not yet known | Thematic; `technology-internet-vocab` uses the regional pairs |
| `false-friends` | B1 | Lemmas of bands 1–5 matched against each native language's look-alikes | Per native language (en, pt-BR, fr chiefly; few look-alikes for zh-Hans and hi [I]); a reviewed list |
| `motion-verbs-deixis`, `confusable-verb-pairs` | B1 | Lemmas already in bands 1–3 | Contrast concepts: no new band |
| `regional-lexical-variation` | B1 | The `pair` links of §Build 8, bands 1–5 | Both members shown; the Latin American member produced |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | B2 | Band 5, then lower bands | Thematic; subtitle ranks under-rank news vocabulary [I], so the Leipzig news list is the natural companion once its licence is read |
| `word-building` | B2 | Derivational families across bands 3–6 | Families grouped by shared stem; the rank of the base orders them |
| `prepositional-verbs` | B2 | Verb lemmas of bands 1–5 | Ordered by the verb's rank; the governed preposition is from the map |
| `academic-lexicon`, `synonym-precision` | C1 | Band 6 | Subtitles under-represent academic words [I]; a written companion is needed before C1 content |
| `regional-colloquial-lexicon` | C1 | Band 6–7 lemmas with `variety:*` flags | Recognition |
| `anglicisms-and-calques` | C1 | `foreign`-flagged and loan lemmas, any band | Recognition and the DPD norm |
| `proverbs-and-references` | C1 | Not frequency-ranked | Multiword; ordered by the map |
| `connotation-and-nuance` | C2 | Lemmas of bands 1–7 | Reuses known lemmas |
| `rare-and-literary-lexicon` | C2 | Bands 7–8 | Literary words; a written companion is needed |

**The feed** (as `vocabulary-frequency-plan.md` §3.4 [V-doc]):
- **Pre-teaching:** for learners below `preTeachMaxLevel`, up to `preTeachWordsPerClip` unknown,
  unflagged lemmas from the clip window, inside the learner's next-words window, most frequent
  first. Spanish subtitle tokens are lemmatised with the same rules (contractions, enclitics), on
  the server, or on the device with the ODbL form map (case B2).
- **Clip ranking:** clip comprehensibility uses coverage ranks and the per-clip band shares
  (`freq_profile`). Clips tagged es-ES are not penalised for `variety:ES` lemmas from A2, and clips
  tagged es-AR not for `variety:AR` lemmas from B1 (they are recognition targets then); below those
  levels they count as unknown [I, a proposal].
- **Quick checks and tap-to-learn badges:** "top 100 / 500 / 1,000 / 2,000 word" from coverage
  rank; never on `vulgar`, `name` or `foreign` lemmas.

---

## Checks

**Coverage figures computed today** (`es_full.txt`, pinned in the gate) [V computed]:

| Top N | Raw forms: share of all tokens | Approx. lemmas: share of letter-only tokens |
|---|---|---|
| 500 | 68.6% | 77.5% |
| 1,000 | 74.9% | 83.1% |
| 2,000 | 80.6% | 88.1% |
| 3,000 | 83.8% | 90.6% |
| 5,000 | 87.4% | 93.2% |
| 8,000 | 90.3% | 95.1% |
| 12,000 | 92.5% | 96.4% |
| 20,000 | 94.8% | 97.7% |

Method: sum of counts per line (`cov.py`, §Build 10); lemma column as in § Targets and bands (`lem2.py`, §Build 10), with
names unremoved and enclitics unsplit. 570,410 of the 1,202,520 forms (47%) occur once [V
computed]; they are noise for ranking and are cut at the build.

**Cross-checks to run after the build** (all internal; none of these lists is shipped or copied
into Okiri files):
1. **ELELex** (CC BY-NC-SA 4.0 [V]): for each CEFR level A1–C1, the share of ELELex's level words
   that fall inside Okiri's band for that level. A low share at A1/A2 points to missing survival
   words; a check, never an input.
2. **Davies & Davies top 5,000** (all rights reserved [I]): overlap of the top 1,000 and 5,000
   lemmas, to find words the subtitle corpus under-ranks.
3. **CORPES XXI** (if the RAE terms allow consulting it): the pan-Hispanic check of the variety
   pairs.
4. **SUBTLEX-ESP** (if obtained): rank correlation of the top 5,000 forms, as a second subtitle
   corpus of a different period.
5. **Leipzig news** (once its licence is read): written-register ranks for the B2 news concepts.
6. **Okiri clip pool:** once transcripts can be counted, compare lemma ranks per variety tag; this is
   the long-term fix for the variety skew.

**Known data problems** (all [V computed] unless tagged):
- **Function-word gap in the lemma table:** 811 of the top 5,000 forms are missing from the ODbL
  table (function words, adverbs, numerals, enclitic forms, names), and the naive look-up maps
  `para`, `como`, `nada`, `así` to unrelated verbs. The identity rule and pinned lists are mandatory.
- **Anglophone names and English tokens** from translated content in the top 5,000.
- **Peninsular-leaning subtitle vocabulary** (`coche` above `carro`, `vale` at rank 176, `os` at 344),
  yet not uniformly (`computadora` above `ordenador`): handled by the reviewed variety pairs, not
  by a formula.
- **Dropped accents** inflate unaccented forms (`aqui`, `asi` in the top 5,000); the true share of
  qué counted as que is unknown.
- **Subtitle artefacts:** colour codes, hyphen-cut stutters, abbreviations with full stops.
- **Raw corpus provenance:** OpenSubtitles carries no formal licence of its own [I, as in the
  French plan]; Okiri uses only counts derived from it under FrequencyWords' licence.
- **Unverified today:** the Leipzig, SUBTLEX-ESP, CORPES XXI and EsPal licences (pages blocked,
  missing or silent). Each stays [I] in the source table until read at source.

**Acceptance.** `python3 ios/tools/languages/acceptance.py --lang es -v`: C5 checks the gate keys,
the licence class, `commercial_use: yes`, the dated [V] licence check and the six sections.
