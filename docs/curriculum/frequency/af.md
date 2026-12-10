# Afrikaans (`af`): frequency vocabulary plan

**Status:** written 9 December 2026 under `docs/languages/STANDARD.md` §2.4. Documents only; no
code or data in the repository changes. It applies `docs/vocabulary-frequency-plan.md` (French)
to Afrikaans and refines the source table in the readiness brief `docs/languages/af.md` §2, which
it supersedes for the choice of the primary list. The concept map is `docs/curriculum/af.md`.

**Evidence tags** (STANDARD ground rules). **[V]** read today, 9 December 2026, at the URL named;
**[V, computed]** computed today from a file downloaded from the URL named, with the method
stated; **[V-doc]** from the Okiri document named; **[I]** my knowledge, unverified;
*(judgement)* a decision of mine. Licence reasoning is not legal advice (as
`vocabulary-frequency-plan.md` §1.5). Downloads were saved to a private scratch folder, treated
as untrusted data and read only with `python3 -I` scripts; nothing downloaded was executed.

```gate
language: af
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), af_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/af/af_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement "CC-by-sa-4.0 for content" read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md; legal code read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Stanza 1.15.1 (code Apache-2.0 [V] PyPI) with its Afrikaans model, trained on UD Afrikaans-AfriBooms [I] (treebank licence CC BY-SA 4.0 [V] https://universaldependencies.org/treebanks/af_afribooms/index.html); model-weights terms [I]; plus Okiri's own rules for apostrophe clitics, diminutives, ge- participles and separable verbs (okiri-own)
version_pin: hermitdave/FrequencyWords commit 525f9b560de45753a5ea01069454e72e9aa541c6 (HEAD on 2026-12-09 by git ls-remote); content/2018/af/af_full.txt, 204,757 bytes, 18,511 lines, sha256 c3c0a0a2f3935deb9d2d418e9c94a4edc6a5ce96c668d80d14a133b75631cff9
```

**Summary.**
- **Primary: FrequencyWords 2018 `af_full.txt`** (OpenSubtitles 2018 word counts), content
  **CC BY-SA 4.0** [V]. It is the only Afrikaans list I could verify today that is spoken-style,
  downloadable and under a licence the suite allows. It is **small**: 338,484 running words and
  18,511 word forms, of which 9,305 occur once [V, computed]. Its ranks are dependable to about
  rank 3,000 (the form at rank 3,000 occurs 7 times; at rank 5,000, 4 times) [V, computed].
- **Companion: Afrikaans Wikipedia** (dump of 1 December 2026), CC BY-SA 4.0 and GFDL [V], for
  ranks beyond about 3,000 and the written profile. Same licence family, so the merged rank file
  stays CC BY-SA 4.0.
- **Future re-rank:** Okiri's own pool-caption counts once they reach the brief's 2M-word target
  [V-doc `docs/languages/af.md` §2.1], held server-side.
- **Internal cross-check:** OPUS OpenSubtitles v2024 Afrikaans (1,020,646 tokens, 139 documents)
  [V]; no licence is stated for it [I], so it never ships and never ranks.
- **Rejected or blocked:** wordfreq (no Afrikaans list [V]); Leipzig (bot wall today, licence
  unread); no SUBTLEX-style list for Afrikaans is known to me [I].

---

## Sources

| # | Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|---|
| 1 | **FrequencyWords 2018, `af/af_full.txt`** (Hermit Dave) | Word-form counts, lower-cased, no lemmas, apostrophes stripped | OpenSubtitles 2018 (film and TV subtitles) | 18,511 forms, 338,484 tokens [V, computed: sum of the count column] | Content CC BY-SA 4.0, code MIT [V README; MIT text read at https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE] | [V] file downloaded today (HTTP 200, pin in the gate block) | **Primary** |
| 2 | **Afrikaans Wikipedia** dump `afwiki-latest-pages-articles.xml.bz2` | Running encyclopedic text to count and lemmatise | Wikipedia | 170,192,813 bytes compressed, dated 01-Dec-2026 [V https://dumps.wikimedia.org/afwiki/latest/]; token count not computed | "GNU Free Documentation License (GFDL) and the Creative Commons Attribution-Share-Alike 4.0 License"; commercial use allowed [V https://dumps.wikimedia.org/legal.html] | [V] listing and licence page read; dump not downloaded | **Companion**: ranks beyond about 3,000, written profile, tie-breaks |
| 3 | **Okiri pool captions** (manual Afrikaans captions first, then corrected automatic captions) | What learners hear in the feed | Okiri's clip pool | Target ≥ 2M running words [V-doc `docs/languages/af.md` §2.1] | Counts only, never redistributed [V-doc same]; counts are Okiri's own measurements (okiri-own) *(judgement)* | Not built | **Future re-rank** of bands 1–5 once large enough |
| 4 | **OPUS OpenSubtitles v2024, monolingual `af`** | Running subtitle text (keeps *'n*) | OpenSubtitles | 1,020,646 tokens, 139 documents, 138,078 lines [V https://opus.nlpl.eu/opusapi/?corpus=OpenSubtitles&source=af&preprocessing=mono&version=latest]; file `https://object.pouta.csc.fi/OPUS-OpenSubtitles/v2024/mono/af.txt.gz` downloaded, 1,600,301 bytes [V] | No licence stated for OpenSubtitles data [I]; subtitle rights unclear [V-doc `docs/languages/af.md` §2.1] | [V] downloaded | **Cross-check internal** only (Checks); never ranks, never ships |
| 5 | **UD Afrikaans-AfriBooms** | Lemmatised, tagged, parsed text | Public government documents, genre legal and nonfiction [V UD Afrikaans-AfriBooms, universaldependencies.org/treebanks/af_afribooms/index.html, read 2026-12-09] | 49,258 tokens, 1,934 sentences [V https://universaldependencies.org/treebanks/af_afribooms/index.html] | "License: CC BY-SA 4.0" [V same page] | [V] | Lemmatiser training data (via Stanza) and lemma sanity check; too small to rank |
| 6 | **Stanza** 1.15.1 | Tokeniser, tagger, lemmatiser with an Afrikaans model | — | — | Code Apache-2.0 [V https://pypi.org/pypi/stanza/json]; model trained on source 5 [I] | [V] code licence | **Lemmatiser** |
| 7 | **Leipzig Corpora Collection**, Afrikaans news and web | Word counts from news and web | Leipzig | Not checked | CC BY 4.0 per Wiktionary [I]; download terms **not read**: https://wortschatz.uni-leipzig.de/en/download/Afrikaans served an "Anubis" bot check to scripts today and https://downloads.wortschatz-leipzig.de/corpora/ returned 403 [V]. I did not try to get round the check | Licence unverified | **Not used** until the terms are read in a browser; then a candidate companion for the written profile |
| 8 | **VivA corpus portal** (Virtuele Instituut vir Afrikaans) | Lemmatised, tagged written and spoken Afrikaans | VivA | About 300M tokens [V-doc `docs/languages/af.md` §2.1, secondary] | Query access; terms for derived lists unknown [V-doc same, I] | Not checked today | **Cross-check internal** only, and only if VivA's terms allow it; never primary |
| 9 | **NCHLT Afrikaans annotated text corpus** (SADiLaR) | Tagged text | Government text (AfriBooms is based on the Afrikaans section of the NCHLT annotated text corpora and consists of public government documents) [V UD Afrikaans-AfriBooms, universaldependencies.org/treebanks/af_afribooms/index.html, read 2026-12-09] | Small [V-doc] | CC BY 2.5 ZA [V-doc `docs/languages/af.md` §2.1, secondary] (not in the suite's allowed set as written) | Not checked today | Lemmatiser evaluation only |
| 10 | **wordfreq** (rspeer) | Blended word frequencies | Many | — | Data CC BY-SA 4.0, code Apache [V https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md]; the project is sunset [V same] | [V]: Afrikaans is **not** in its supported-languages table | **Rejected** (no `af`) |
| 11 | **SUBTLEX-style list for Afrikaans** | — | — | — | — | None known to me [I] | — |

**Why this choice.**
- **Licence first.** The primary must allow commercial use and derivatives (STANDARD §2.4).
  Sources 1, 2 and 5 are verified today as CC BY-SA 4.0; 3 is Okiri's own counts; 4, 7, 8 and 9
  are unverified or outside the allowed set, so they are at most internal cross-checks.
- **Spoken first.** The map and brief ask for real speech first [V-doc `docs/curriculum/af.md`,
  "Frequency-first and real usage"; `docs/languages/af.md` §2]. Of the allowed sources only
  FrequencyWords is spoken-style (subtitles); Wikipedia is written and encyclopedic.
- **Size is the weakness.** 338,484 tokens is about a thousandth of Lexique's 316M-word subtitle
  corpus [V-doc `vocabulary-frequency-plan.md` Summary] [V, computed]. The plan therefore merges
  the companion beyond rank about 3,000 and re-ranks from the pool captions when they exist
  (Build, step 6).
- **Not `af_50k.txt`.** The full list has 18,511 lines, fewer than 50,000, so the 50k file can add
  nothing [V, computed]; pin the full file.

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], whose reading of CC BY-SA 4.0 I re-checked
today against the legal code at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en: the
page has Section 3 "License Conditions", the "Adapter's License" terms and Section 4 "Sui Generis
Database Rights" as quoted there [V].

| Use | What Okiri must do |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`; clients receive "teach these next" or per-clip band shares) | Nothing is required: the list is used, not shared [V-doc §1.2, inferred there]. Credit anyway. Watch the "insubstantial portions add up" risk if per-clip payloads carry ranks for thousands of lemmas [V-doc §1.2] |
| **B. Bundled rank file** (`af` lemma, rank, band, part of speech, form-to-lemma map) | Release **that file only** under CC BY-SA 4.0: credit Hermit Dave's FrequencyWords and OpenSubtitles (www.opensubtitles.org) as the corpus, and Wikipedia contributors for the companion counts; name the commit pin; link the licence; say it was modified (lemmatised, filtered, merged, re-ranked). No technical measure on it; also publish the same TSV at a public URL, DRM-free [V-doc §1.2] |
| **C. One word's rank shown in the UI** | Nothing on its own; covered by B [V-doc §1.2] |
| **D. Okiri content** (lessons, glosses, examples, app, backend, user data) | Nothing is released. **Glosses live in a separate file keyed by lemma**, never as columns of the CC BY-SA table [V-doc §1.2] |

- **Merging two CC BY-SA 4.0 sources** gives a CC BY-SA 4.0 adapted database; the Wikipedia
  GFDL option is not used *(judgement)*. Wikipedia's dual licence lets Okiri choose CC BY-SA
  4.0 [V https://dumps.wikimedia.org/legal.html].
- **Pool-caption counts** (source 3) are Okiri's own measurements of clips it links; once merged
  into the shipped rank file the file as a whole stays CC BY-SA 4.0 because it is still adapted
  from source 1 *(judgement)*.
- **OPUS v2024** (source 4) and any VivA query results never enter the shipped file or the
  server table; they are used only to find errors *(judgement)*.
- **Credits entry** (About → Credits, and the published TSV header): "Afrikaans word frequencies
  adapted from FrequencyWords by Hermit Dave (CC BY-SA 4.0), built from OpenSubtitles 2018, and
  from Afrikaans Wikipedia (CC BY-SA 4.0); lemmatised with Stanza (Apache-2.0). Modified by Okiri.
  Licence: https://creativecommons.org/licenses/by-sa/4.0/". English wording only; no Afrikaans
  text is authored here.
- **For a lawyer before launch:** whether OpenSubtitles' own terms reach a third-party count list
  (FrequencyWords asserts CC BY-SA for its content [V], but the underlying subtitles are not
  FrequencyWords' work) [I].

---

## Build

**Order of steps** *(judgement)*:
1. **Fetch and pin** `af_full.txt` at the commit in the gate block; check the sha256.
2. **Normalise forms:** Unicode NFC; lower-case; typographic apostrophes to `'` (as
   `normaliseForm` in `backend/supabase/functions/_shared/lexicon.ts` does [V-doc, read today]);
   the deprecated single character U+0149 (ŉ) to *'n* [V-doc `docs/languages/af.md` §2.3].
3. **Repair the apostrophe clitics.** The list has **no** form with an apostrophe: 0 forms contain
   `'`, `’` or `ŉ`, and bare *n* is rank 7 (6,771) and *s* rank 56 (930) [V, computed: scan of the file]. In
   OPUS v2024, which keeps apostrophes, *'n* occurs 16,794 times and bare *n* 30 times [V,
   computed: same tokeniser, lower-cased], so FrequencyWords' *n* is the indefinite article *'n*
   [V, computed by comparison]. Rules:
   - *n* → lemma *'n* (article; pinned, rank kept).
   - *s* → mostly the reduced *is* after a pronoun or adverb (*daar's*, *hy's*) [I]; add its count
     to *is* *(judgement)*.
   - *dis* is its own written form for *dit is* [I]; keep *dis* as a form of both lemmas for
     coverage, rank it under *dit* *(judgement)*.
   - **Possessive *s'n*:** the tokeniser also split *s'n* into *s* + *n*, so part of both counts is
     the possessive. In OPUS v2024 *s'n* occurs 99 times against 16,794 *'n* [V, computed: same
     tokeniser, lower-cased; resolver recount 2026-12-09]. Before mapping *n* to *'n* and *s* to
     *is*, move an estimated share of each to the lemma *s'n*, scaled from the OPUS ratio
     *(judgement)*.
   - ***t*** (rank 204, 178 tokens [V, computed: scan of the pinned file, resolver recount
     2026-12-09]) is an apostrophe fragment, most likely English *it's*/*don't* pieces or *'t* [I];
     drop it after a review of its OPUS contexts *(judgement)*.
   - The merged clitic forms *hys* and *daars* (4 tokens each [V, computed: same scan]) map to
     *hy* + *is* and *daar* + *is* *(judgement)*.
4. **Filter artefacts and names.**
   - **Digits:** drop forms with digits (*6de*, *3de*, *c-4*, *40ste* are in the top 5,000) [V,
     computed]; ordinals come from the pinned numbers list.
   - **Abbreviations:** *asb.*, *dr.*, *st.*, *u.* are the only non-alphabetic forms in the top
     3,000 apart from *6de* and eight hyphenated forms [V, computed: scan of the pinned file,
     corrected by the resolver 2026-12-09 after review A]; map *asb.* to *asseblief*, keep *dr.* as
     a title, drop the rest after review *(judgement)*.
   - **Hyphenated forms:** the top 3,000 has eight: *so-iets*, *bennie-boy*, *ge-eet*, *luit-kol*,
     *christa-maria*, *carl-ludwig*, *bo-op*, *be-eindig* [V, computed: scan of the pinned file,
     resolver recount 2026-12-09]. Rule *(judgement)*: names (*christa-maria*, *carl-ludwig*,
     *bennie-boy*) go to the names filter; hyphen spellings of *ge-* and *be-* forms map to the
     verb lemma (*ge-eet* to *eet*; *be-eindig* to the lemma of *beëindig* [I]); every other
     hyphen compound (*so-iets*, *bo-op*, *luit-kol*) goes to the compound splitter and the
     hand pass.
   - **Proper nouns:** the list is lower-cased, so capitals cannot find them. Use a names list
     (Wikipedia titles of people and places from source 2) plus a hand pass of the top 5,000.
     Examples found: *lollo*, *sara* (ranks 1,009 and 1,018), *emma*, *petra*, *hamburg*,
     *tomczyk*, *christiaan* (ranks 5,001–5,020) [V, computed].
   - **English lines:** *the* (316), *you* (456), *it* (741), *i* (751), *to* (801), *and* (885)
     are English artefacts [V, computed]; drop forms found in an English lexicon and not in the
     Afrikaans lemmatiser lexicon. Keep forms that are also Afrikaans (*is*, *my*, *in*, *of*,
     *me*) [V, computed for their ranks; I for their Afrikaans status]. *hello*, *ok* and *okay*
     are English loans heard in Afrikaans speech [I]: tag them `english-in-everyday-afrikaans`,
     keep them out of the Afrikaans ranking, as the map says for English insertions [V-doc
     `docs/curriculum/af.md` §3].
   - **Genre bias:** dubbed fantasy and period films inflate words such as *majesteit* (rank 127)
     [V, computed]. Down-weight a hand list of genre words below rank 3,000 *(judgement)*.
   - **Dutch flag:** forms in a Dutch lexicon and not in the Afrikaans lexicon are flagged for
     review, not ranked [V-doc `docs/languages/af.md` §2.2].
5. **Lemmatise** with Stanza's Afrikaans model, then Okiri's rules:
   - **Diacritics are kept and are meaningful.** Never fold them: *se* (possessive) and *sê*
     (say), *dié* (stressed demonstrative) and *die* are different words [I]. The list has 470
     forms with diacritics, among them *sê*, *hê*, *gesê*, *môre*, *wêreld* [V, computed]. Grading
     tolerates missing diacritics with a note [V-doc `docs/curriculum/af.md`], but counting does
     not fold them.
   - **ge- participles** to the verb: *gesê* → *sê*, *gedoen* → *doen* [I]; for separable verbs the
     ge- sits after the particle and the participle maps to the whole verb [I].
   - **Separable verbs.** In a word list the particle is a separate form whenever the verb is
     split, so FrequencyWords cannot rejoin them: only joined forms (infinitive after a modal,
     participle) reach the separable lemma [I]. Rejoining is done when counting **running text**
     (sources 2 and 3), with Stanza's parse; for source 1 the separable lemma's rank is taken from
     the companion and pool counts *(judgement)*. Particles (*op*, *af*, *uit*, *aan*, *weg*) keep
     their own ranks as prepositions and adverbs.
   - **Diminutives** count with the base, except lexicalised ones (the words for girl, a little,
     cup: *meisie*, *bietjie*, *koppie*) [V-doc `docs/curriculum/af.md` §3; forms I]. *bietjie* is
     at rank 118 [V, computed].
   - **Plurals** (-e, -s, -ers) and **attributive -e** adjective forms to the base [I].
   - **Compounds** are one word: split transparent compounds with a splitter driven by the
     lemma list (okiri-own code), credit both parts, keep a compound as its own lemma when it is
     opaque or in the top 5,000 as a whole [V-doc `docs/curriculum/af.md` §3].
   - **Double negation:** both *nie* tokens count under one lemma; its rank 2 is real [V,
     computed rank; I for the reason].
   - **Capital after sentence-initial *'n*:** irrelevant to counting (all lower-case) [I].
6. **Merge.** Score = source-1 lemma frequency per million; beyond lemma rank 3,000, or where the
   source-1 count is under 5, blend with source-2 frequency per million (weight 0.3 for source 2)
   *(judgement)*. When pool captions pass 2M words, re-rank bands 1–5 from pool + source 1 and
   keep source 2 for bands 6–8 *(judgement)*.
7. **Hand-pinned lists** (ranked by hand, kept at the top of their bands whatever the counts)
   [V-doc `docs/languages/af.md` §2.2; forms I]:
   - **numbers:** *een* to *twintig*, the tens, *honderd*, *duisend*, *miljoen*, ordinals, with the
     units-before-tens pattern; prices in rand and cents;
   - **pronouns:** *ek*, *jy*, *u*, *hy*, *sy*, *dit*, *ons*, *julle*, *hulle*, and *my*, *jou*,
     *hom*, *haar*, *hul*;
   - **function words:** *die*, *'n*, *nie*, *en*, *maar*, *want*, *omdat*, *dat*, *of*, *vir*,
     *van*, *in*, *op*, *met*, *se*;
   - **greetings and courtesy:** *hallo*, *totsiens*, *dankie*, *asseblief*, *jammer*,
     *goeiemôre*;
   - **address and attitude words:** *oom*, *tannie*, *mos*, *sommer*, *darem*, *nogal*;
   - **days, months, seasons and colours** (closed sets for the A1 concepts; the colour word for
     purple is *pers* [V: af.wiktionary.org/wiki/pers, read 2026-12-09], pending the owner's AWS
     check, map §6);
   - **clothing** (a closed survival set for `clothing-vocab`, added 2026-12-09 after review B).
8. **Version pin:** the commit and sha256 of the gate block, the Stanza version (1.15.1 [V]) and
   its model version, and the afwiki dump date (2026-12-01 [V]) go into the build script and the
   TSV header.

---

## Targets and bands

**Cumulative lemma targets** (receptive, as curriculum-map D5 [V-doc `docs/curriculum/af.md` §3]):

| Level | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| Lemmas | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 |

These are the **default** values, kept *(judgement)*: Afrikaans has no person endings and one
article [V-doc `docs/curriculum/af.md`], so it has fewer forms per lemma than French [I], but that
changes the form count, not the lemma count a learner needs. No Afrikaans research figure is
known to me [I]. **Planning numbers, not research findings.**

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.af.bandEdges`:

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

**Which bands each level owns** *(judgement, added 2026-12-09 after review B; follows
`vocabulary-frequency-plan.md` §3.7 [V-doc])*: the owned band is where a level's new receptive
lemmas come from; lessons and the notes use these band numbers.

| Level | A1 | A2 | B1 | B2 | C1 | C2 | beyond C2 |
|---|---|---|---|---|---|---|---|
| Owned bands | 1–2 (1–1,000) | 3 (1,001–2,000) | 4 (2,001–3,000) | 5 (3,001–5,000) | 6 (5,001–8,000) | 7 (8,001–12,000) | 8 (12,001+) |

A draw above the owned band is allowed only as a pinned closed set or a flagged survival item,
and at most **30%** of a lesson's new items may come from above the owned band *(judgement)*;
subtitles under-represent some everyday fields (clothing, admin, school) [I], which is why topic
sets reach upward.

Seven ascending edges, band 8 beyond 12,000, the same shape as French [V-doc
`backend/supabase/functions/_shared/config.ts` line 67 and `ios/Okiri/Models/TargetLanguageConfig.swift`
line 250, read today]. **Reliability by band:** bands 1–4 (to 3,000) come mainly from source 1;
bands 5–8 depend on the companion, because source 1 counts at rank 5,000 are 4 and only 4,165 forms
occur 5 or more times [V, computed]. Band 8 (beyond 12,000) is ranked only by source 2.

---

## Lessons and feed

**Vocabulary concepts and the bands they draw from** (all 42 vocabulary concepts of
`docs/curriculum/af.md` [V-doc]; band numbers per the edges above; "pinned" = the hand lists in
Build step 7) *(judgement)*:

| Level | Concept | Bands | Notes |
|---|---|---|---|
| A1 | `everyday-vocab` | 1–2 | Order straight from the rank list |
| A1 | `common-verbs` | 1–2 | Separable verbs marked; their rank from the running-text counts |
| A1 | `common-adjectives` | 1–2 | Pairs of opposites may pull a partner from band 3 |
| A1 | `numbers-time` | pinned + 1–3 | Numbers pinned whole |
| A1 | `family-vocab` | pinned + 1–3 | *oom*, *tannie* pinned |
| A1 | `days-months-seasons` | pinned | Closed sets |
| A1 | `colors-vocab` | pinned + 2–4 | Closed set |
| A1 | `directions-vocab` | 1–3 | *robot* (traffic light) pinned [V-doc map] |
| A1 | `food-drink-vocab`, `home-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab`, `jobs-vocab` | 1–2, flagged survival from 3–4 | Topic sets ordered by rank; draws above band 2 flagged, at most 30% per lesson |
| A1 | `clothing-vocab` | pinned + 1–2 | Pinned closed survival set (as colours and days), because subtitles under-represent clothing [I] |
| A2 | `confusable-verbs` | 1–2 | *weet*, *ken*, *leer*, *bring*, *neem*, *sit*, *lê*, *plaas* [V-doc map] |
| A2 | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | 2–5 | Most new items from bands 3–4 |
| B1 | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | 3–5 | Admin words weighted by source 2 (rare in subtitles [I]) |
| B1 | `false-friends` | any band ≤ 5 | Keyed by native language; selection by contrast, order by rank |
| B1 | `words-from-many-sources` | any band ≤ 5 | Selected by etymology (WAT, Ponelis [V-doc map, I]); order by rank |
| B2 | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | 5 (owned), 4 for review, 6 flagged | Source 2 weight matters here |
| B2 | `word-building` | 3–6 | Affixes and compounds whose parts are known; compounds credited via the splitter |
| C1 | `academic-lexicon`, `synonym-precision` | 6 (owned), 5 for review, 7 flagged | |
| C1 | `proverbs-and-references` | not ranked | Multi-word units; rank of the rarest content word used only as a difficulty hint |
| C1 | `regional-lexis` | not ranked | Kaaps, Northern Cape and Namibian words are mostly absent from all three sources [I]; listed from the Kaaps Woordeboek [V-doc map, secondary] |
| C2 | `connotation-and-nuance` | 5–8 | |
| C2 | `rare-and-literary-lexicon` | 7 (owned) and 8 | Source 2 only beyond 12,000 |

**Lessons.** New items are ordered by lemma rank inside each concept; a concept counts as covered
when its band's items are proven, as `vocabulary-frequency-plan.md` §3.3 and §3.7 describe [V-doc].
Rare survival words (below band 4 at A1) stay where the can-do needs them, as French does
[V-doc `vocabulary-frequency-plan.md` §2.5].

**Feed.** As `vocabulary-frequency-plan.md` §3.4 [V-doc]:
- **Pre-teaching:** the most frequent unknown lemmas of a clip, up to the learner's band + 1.
- **Clip ranking** by known-word coverage of the clip's lemmas.
- **English spans** (tagged by the English-span tagger, brief §2.2 [V-doc]) are left out of both
  the numerator and the denominator, so code-switched clips are not marked hard for their English.
- **Kaaps clips** are never marked hard because their words are unranked; they are flagged for
  regional lexis instead *(judgement)*.

---

## Checks

**Coverage of source 1 by its own top forms** [V, computed: cumulative share of the count column of
`af_full.txt` at the pin above, all 18,511 forms, no filtering]. These are **forms, not lemmas**,
and measured on the corpus the list was built from, so they overstate real coverage:

| Top forms | 100 | 250 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 |
|---|---|---|---|---|---|---|---|---|---|
| Share of 338,484 tokens | 62.0% | 72.3% | 78.2% | 83.7% | 88.8% | 91.4% | 94.3% | 96.5% | 98.1% |

Lemma coverage will be higher at each rank once forms are merged [I]; it is to be recomputed after
the build and tagged [V, computed] then.

**Cross-check against OPUS OpenSubtitles v2024** (source 4) [V, computed]: tokenised with the
regex `[\w’'ŉ-]+` on lower-cased lines (847,876 tokens, 31,124 types by this tokeniser), apostrophes
removed to match source 1, then top-N overlap of forms:

| Top N | 100 | 500 | 1,000 | 2,000 |
|---|---|---|---|---|
| Shared forms | 97.0% | 89.6% | 87.1% | 84.0% |

**Caveat:** both come from OpenSubtitles, so this checks the extraction, not the corpus; it is not
an independent check [I]. An independent check is AfriBooms lemma frequencies (source 5) for the
top 500, and VivA if its terms allow (source 8).

**Known data problems** (all [V, computed] from the pinned file unless tagged):
1. **Apostrophes stripped**: *'n* appears as *n*, reduced *is* as *s*; repaired in Build step 3.
2. **Small corpus**: 338,484 tokens; 9,305 of 18,511 forms occur once; rank 5,000 has count 4.
3. **Proper nouns and English lines** in the top 1,000 (Build step 4 lists the examples found).
4. **Digits, abbreviations and hyphens**: *6de*, *3de*, *c-4*, *40ste*, *1o*, *4de* in the top 5,000; *asb.*,
   *dr.*, *st.*, *u.* and eight hyphenated forms (Build step 4) in the top 3,000.
5. **Genre bias** of dubbed films (*majesteit* at rank 127).
6. **Document count unknown** for the 2018 Afrikaans subset; OPUS v2024 has 139 documents [V], so a
   few films can move ranks below about 1,000 [I].
7. **Leipzig not checked**: bot wall today [V]; to be read in a browser before it is used.
8. **Spoken versus subtitle language**: subtitles are scripted and often translated from English
   [I]; pool captions (source 3) are the fix.

**Tests for the build** *(judgement)*: the sha256 pin matches; no output lemma contains a digit; *'n*
and *nie* are in band 1; every pinned word is present; *se* and *sê* are separate lemmas; the
English-artefact list above is absent; the band edges pass `bandEdgesProblems`
(`backend/supabase/functions/_shared/lexicon.ts` [V-doc]).
