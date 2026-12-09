# German (de): the frequency vocabulary plan

**Status:** written 9 December 2026 (session 7, STANDARD §2.4). Documents only; nothing here
changes code or data. It applies `docs/vocabulary-frequency-plan.md` (French) to German: the
most-used words surface first, in lessons and in the feed (owner decision D4). There is no German
readiness brief (`docs/languages/de.md` does not exist), so the resource discussion in
`docs/curriculum/de.md` §3 is the starting point; this file supersedes its "Frequency resources"
table for the build. AI only: no native speaker has checked any of it.

```gate
language: de
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/de/de_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/de/de_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md, "CC-by-sa-4.0 for content"; CC BY-SA 4.0 legal code read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: simplemma (MIT code; lemma data from Měchura's lemmatization-lists ("Open Database License", version not stated in the README), Kaikki Wiktionary and others, per its README, read 2026-12-09 [V]) for the context-free form list, plus a hand ambiguity table; spaCy de_core_news_sm 3.7.0 (MIT, [V] model card 2026-12-09) for contextual recounts and separable-verb rejoining
version_pin: repo HEAD 525f9b560de45753a5ea01069454e72e9aa541c6 (git ls-remote, 2026-12-09); de_full.txt 17,479,451 bytes, 1,157,685 lines, sha256 a5fc13f4efaaf70fd9226d11295fd3cd4c2264852ee1fad22c0abaf64acec8dc
```

**Evidence tags** follow STANDARD ground rules: [V] read today (9 December 2026) at the URL
given; [V-doc] from an Okiri document; [V computed] computed today from the downloaded file;
[I] my knowledge, unverified.

**In one paragraph.** German has no openly licensed, lemmatised, spoken-register frequency list
that I could verify today. The best verified option is **FrequencyWords** (subtitle word forms
from OpenSubtitles 2018, content CC BY-SA 4.0): 1.16M forms over 156M tokens [V computed]. It is
spoken-like, which matches the feed, but it is **lower-cased and not lemmatised**, so the build
lemmatises it (simplemma plus a hand table), merges clitic splits and old spellings, filters
subtitle artefacts and names, and later re-weights separable verbs and noun/verb homographs with a
contextual recount over CC-licensed or Okiri-owned text. The research-grade German lists
(DeReWo, SUBTLEX-DE) are not usable as a primary: DeReWo forbids commercial use [V];
SUBTLEX-DE's terms could not be read [V: page 404].

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords** 2018, `de_full.txt` (hermitdave, GitHub) | Word forms with raw counts, one per line, lower-cased | OPUS OpenSubtitles 2018 (film and TV subtitles; German originals and dubbed/translated foreign films mixed) [I for the mix] | 1,157,685 forms; 156,169,536 tokens [V computed: line count and sum of counts]; a 50k cut `de_50k.txt` also exists [V] | **CC BY-SA 4.0** for content, MIT for code [V: README "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file is the MIT text] | [V] file downloaded today, pinned in the gate | **Primary** |
| **Leipzig Corpora Collection** (Wortschatz, Universität Leipzig), German news/web/Wikipedia corpora, incl. Austrian and Swiss subcorpora [I] | Word-form frequency lists, 10k to 1M+ sentences per corpus | Web, news, Wikipedia | not checked | CC BY 4.0 **per Wiktionary** [V that en.wiktionary `Wiktionary:Frequency_lists/German` says "(CC BY-4.0)", read today]; at the source **not verified**: wortschatz-leipzig.de and its download pages returned an anti-bot (Anubis) challenge today, which I did not get around | [I] at the source | **Companion, pending**: written-register list for reading difficulty and the D-A-CH variant weighting, once its licence is read at the source. Not used until then |
| **DeReWo** (Leibniz-Institut für Deutsche Sprache, Mannheim), lemma and form lists from DeReKo | Lemma frequency classes from the largest written German corpus | DeReKo (written: press, fiction, specialist) [I] | list sizes from 30,000 to 326,946 lemmas, plus 100,000-entry word-form lists [V DeReWo page, ids-mannheim.de/digspra/pb-s1/projekte/methoden/derewo/, read 2026-12-09] | **No commercial use**: "Die kommerzielle Nutzung von DeReWo-Listen ist nicht erlaubt"; passing the lists on without their documentation is also forbidden [V: https://www.ids-mannheim.de/digspra/kl/projekte/methoden/derewo/ (redirects to …/pb-s1/…), read 2026-12-09 with curl after WebFetch got HTTP 403; quote confirmed, and "Die Referenzierung oder die Weitergabe der DeReWo-Listen ohne die dazugehörige Dokumentation ist nicht erlaubt"] | [V] | **Rejected.** As with FLELex (`vocabulary-frequency-plan.md` §1.2), non-commercial terms restrict use, not only sharing, so even server-side use by a paid app is excluded [I, same reasoning as the French plan]. Not even an internal cross-check without written permission |
| **SUBTLEX-DE** (Brysbaert, Buchmeier, Conrad, Jacobs, Bölte & Böhl 2011) | Subtitle word frequencies, good for spoken German | ~25M words of subtitles [V-doc: `curriculum/de.md` §3, itself [I]] | — | Research release; commercial terms unknown [I]. The Ghent CRR pages tried (crr.ugent.be/archives/534, /SUBTLEX-DE/) returned 404 today [V] | [I] | **Cross-check internal only**, if its terms are found to allow even that; never shipped, never the primary |
| **wordfreq** (Robyn Speer) | Zipf form frequencies for German from Wikipedia, subtitles, news, books, web, Twitter, Reddit [V: README language table, German row] | mixed, to ~2021 | — | Apache-2.0 code, **CC BY-SA 4.0** data; includes Google Books Ngrams data under Google's terms [V: README "License"] | [V] | **Rejected as a source** (README: "the data is unlikely to be updated again" [V]; forms only; the author asks that it not be flattened to CSV, `vocabulary-frequency-plan.md` §1.1 [V-doc]). May be used as an internal sanity check of rank order |
| **Wiktionary frequency lists** (en.wiktionary `Frequency_lists/German`) | A directory: a 2009 subtitle list, user lists, links to Leipzig and FrequencyWords | various | — | Wiktionary text CC BY-SA [V: page footer]; linked lists vary | [V] page read today | Directory only |
| **Jones & Tschirner, *A Frequency Dictionary of German*** (Routledge 2006; 2nd ed. Tschirner & Möhring 2020 [V that Wiktionary lists it]) | Top ~4,000 lemmas with examples | mixed spoken and written | ~4,000 lemmas [I] | All rights reserved [I] | [I] | **Cross-check internal only**, by hand (spot checks of the A1–B1 bands); nothing copied or shipped |
| **Goethe-Institut word lists** (Start Deutsch 1, A2, Zertifikat B1) | Exam vocabulary by level | exam specifications | ~650 (A1, "circa 650 Wörter/Einträge"), ~2,400 (B1, "circa 2400 lexikalische Einheiten") [V: https://www.goethe.de/pro/relaunch/prf/de/A1_SD1_Wortliste_02.pdf and https://www.goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf, read 2026-12-09] | B1 list: "© 2016 Goethe-Institut und ÖSD" [V Goethe-Zertifikat B1 Wortliste, goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf, read 2026-12-09]; the A1 list's text has no © line, so its terms stay [I] | [V] | **Internal build gate** for the A1–A2 general vocabulary draw (see Lessons and feed) and cross-check for level placement; not a ranking, never shipped |
| **Okiri's own clip pool** (German YouTube captions) | Counts from transcripts the pool already processes, with a contextual parser | YouTube captions | grows with the pool | Okiri's own counts; storing transcripts needs the terms review (`backend-clip-pool.md`, open question 4) [V-doc via `vocabulary-frequency-plan.md` §1.1] | [I] | **Long-term companion**: re-weights separable verbs, case-sensitive homographs and spoken forms toward what the feed actually says |

**Why FrequencyWords.** It is the only German list whose licence I could read today and which
allows commercial use and adaptation (CC BY-SA 4.0 has no NonCommercial or NoDerivatives term:
the legal code grants the right to "produce, reproduce, and Share Adapted Material" [V]). It is
subtitle-based, so it matches the spoken German of the feed, as Lexique 4 does for French
(`vocabulary-frequency-plan.md` §1.3 [V-doc]). Its weaknesses (forms, not lemmas; lower case;
no cleaning) are fixed in the build (§Build) and are listed in §Checks. Leipzig (CC BY 4.0, a
lighter licence) would be preferable for written German, but its licence could not be read at the
source today, so it cannot be the primary in this session.

**Underlying corpus rights.** OpenSubtitles carries no formal licence; OPUS asks users to cite
Lison & Tiedemann (2016) and link opensubtitles.org (`vocabulary-frequency-plan.md` §1.1, there
[I]). Okiri uses counts derived from the corpus, not its text [I that counts are facts, not
protected expression; see §1.2 of the French plan].

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (the analysis of CC BY-SA 4.0, verified there and
re-read today at `licence_url`: §1 "Share means to provide material to the public…", "Adapted
Material means material … derived from or based upon the Licensed Material…", and §4 on Sui
Generis Database Rights [V]):

| Use | Shared? | What Okiri must do | Confidence |
|---|---|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`, hidden from clients by RLS); clients receive only "teach these next" and per-clip band shares | No | Nothing required. Credit anyway | [I], as French case A: high for copyright, medium for the database right if per-clip payloads add up to a substantial portion |
| **B. A bundled rank file** (`lemma`, `rank`, `band`, `pos`, optionally a form-to-lemma map) in the app | Yes | Release **that file only** under CC BY-SA 4.0; credit "FrequencyWords by Hermit Dave, from OpenSubtitles 2018 (opensubtitles.org; Lison & Tiedemann 2016)"; link the licence; state that it was modified (lemmatised, filtered, merged, re-ranked); no measure that blocks the licence on it; publish the same TSV at a public URL, DRM-free | Obligations [V] in the legal code; application [I] |
| **C. One word's rank shown in the UI** | One fact | Nothing on its own; covered by B | [I] |
| **D. Lessons, glosses, examples, code, backend, user data** | Not adapted from the list | Nothing. Keep **glosses in a separate file keyed by lemma**, never as extra columns of the CC BY-SA table | [I] |

**German-specific points.**
- **The lemmatiser's data.** simplemma's code is MIT [V], but its German lemma dictionaries come
  from sources under other licences, among them Měchura's lemmatization-lists (**ODbL**) and
  Wiktionary entries packaged by the Kaikki project [V: simplemma README "Credits and licenses", read 2026-12-09; the README states no licence for the Kaikki data, so "CC BY-SA" is [I]: Wiktionary text is CC BY-SA per its page footer]. A
  **form-to-lemma map** shipped in the bundle would be derived from those databases as well as from
  FrequencyWords, and ODbL's share-alike is not the same licence as CC BY-SA [I]. **Rule:** ship
  only `lemma, rank, band, pos` in the CC BY-SA file; keep the form-to-lemma map server-side
  (case A) or rebuild it from CC BY-SA-only sources (UD German GSD, CC BY-SA 4.0 [V: its
  LICENSE.txt]) before bundling. Question for the lawyer, added to `vocabulary-frequency-plan.md`
  §1.5 when that file is next edited: can an ODbL-derived lemma map sit inside a CC BY-SA file?
- **spaCy's German model** is published under MIT [V: model card], but it is trained on the TIGER
  corpus [V: model card "Sources"], whose own licence I did not read; TIGER is generally
  distributed under a research-only licence [I]. We use it as a tool (its outputs are counts), not
  redistribute it, so no obligation is expected [I]. Question for the lawyer, to add to
  `vocabulary-frequency-plan.md` §1.5 when that file is next edited (and logged in
  `curriculum/de.md` §6 item 12): does using an MIT-licensed model trained on the research-licensed
  TIGER corpus in a commercial pipeline raise any obligation?
- **Credits entry** (About → Credits): "German word frequencies: FrequencyWords (Hermit Dave),
  CC BY-SA 4.0, derived from OpenSubtitles 2018 (opensubtitles.org). Lemmatised and filtered by
  Okiri." Plus the simplemma credit if any of its output is bundled.
- **Leipzig**, if adopted later as companion, is CC BY (no share-alike) per Wiktionary [V that
  Wiktionary says so]: attribution only, after its licence is read at the source.

## Build

**Pipeline** (offline script, one run per pin; the output is the `word_frequency` rows for `de`):

1. **Read** `de_full.txt` at the pinned commit and checksum (gate block). Parse `form count`.
2. **Artefact filter.** Drop forms containing digits (20,160 entries [V computed]), URLs and
   subtitle-site names (`board.tv4user.de`, `subcentral.de` appear in the top 20,000 [V computed]),
   subtitle colour codes (`ch00ffff` rank 2,484, `chffff00` [V computed]), credit words used as
   subtitle boilerplate (`untertitel` rank 1,320 is a real word but inflated [V computed];
   down-weight, do not drop), single letters other than real words, and English stop words that
   leak from untranslated lines (`the` 557, `you` 952, `yeah` 1,232, `my` 1,923 [V computed]).
   Interjections that are genuinely used in spoken German (`okay` 118, `hey` 126, `ok` 150
   [V computed]) are kept and merged (`ok` → `okay`).
3. **Abbreviations.** Forms ending in a full stop (`mr.`, `dr.`, `nr.`, `st.`, `l.a.` [V computed])
   are mapped to their word (`dr.` → `Doktor` as an abbreviation entry) or dropped; `mr`, `mrs`,
   `sir` (ranks 795, 2,357, 207 [V computed]) are dubbing artefacts of English-language films and
   are **excluded from teaching bands** but kept in the table flagged `foreign`.
4. **Clitics and contractions.** The tokeniser that built the list split apostrophe clitics:
   there are no entries with an apostrophe, and `s` (rank 74) and `n` (rank 383) stand alone
   [V computed]. Map `s` → `es` and `n` → `ein`/`einen` (split by the ratio of the full forms, a
   documented approximation), and colloquial `ne`, `nen`, `nem` (ranks 325, 1,076, 1,750
   [V computed]) → `ein` as **spoken variants** of the article (flag `colloquial`). The fused
   preposition-article forms `im`, `am`, `zum`, `zur`, `ins`, `vom`, `beim` (ranks 64 to 317
   [V computed]) are **kept as their own entries** and also credited to their preposition and
   article: learners meet them as units (they are taught in `curriculum/de.md` under the
   preposition concepts [V-doc]), and `im` alone outranks most nouns.
5. **Spelling normalisation.** Old-orthography forms are folded into the reformed spelling (`daß`,
   rank 782 → `dass`, rank 24 [V computed]; the general `-ß`/`-ss` rule after short vowels from the
   1996 reform [I]). **ß is kept** everywhere else (21,801 entries contain it [V computed]); Swiss
   *ss* spellings are matched by folding ß → ss **at lookup time** (the variety policy,
   `curriculum/de.md` "Variety" [V-doc]), not in the table.
6. **Case.** The file is lower-cased (only 6 entries contain a capital [V computed]), so the
   noun/verb and pronoun distinctions that German marks with capitals are lost: `essen` (rank 266)
   merges *essen* and *Essen*; `sie` (rank 2) merges *sie* and polite *Sie*. The lemmatiser
   proposes all lemmas for a form; counts are split by a **ratio table** built from a contextual
   recount (step 9). Until that exists, the hand table (step 8) gives the split for the top 3,000
   ambiguous forms, tagged [I].
7. **Lemmatisation.** simplemma, `lang='de'`, non-greedy, on each surviving form; its stated
   accuracy for German is 0.97 on UD German GSD [V: README table], measured in context, so on an
   isolated form list it will be lower [I]. Each form's count goes to its lemma; forms the
   lemmatiser does not know stay as their own lemma and are queued for review if in the top
   20,000.
8. **Hand-pinned lists** (ranked first in their concepts whatever the corpus says, and their
   lemmatisation checked by hand): personal pronouns in all cases (*ich, mich, mir*…; *Sie* split
   from *sie*), articles and their case forms, *sein/haben/werden* and the modal verbs, numbers
   0–1,000 and ordinals, days and months (with Austrian *Jänner* [V-doc]), greetings and
   politeness formulas (*hallo* rank 164, *tschüss* rank 1,060 [V computed]; Austrian and Swiss
   greetings recognised per the variety policy), question words, the core prepositions and
   conjunctions, and the modal particles of `modal-particles` (*doch, mal, ja, halt, eben*:
   *mal* is rank 57 [V computed]). These lists are written from the concept map, not the corpus.
9. **Separable verbs (the main German defect of a form list).** In main clauses the particle
   stands apart from the finite verb, so a form list counts the stem verb and a bare particle:
   `zurück` (rank 162), `ab` (182), `fest` (608) appear as words [V computed], and *fängt* is
   credited to *fangen*, not *anfangen* [I]. Fix, in two stages:
   - **Now:** for the top 2,000 verbs, a hand list of high-frequency separable verbs whose particle
     forms are pooled: a share of the bare particle counts (`an`, `auf`, `aus`, `ab`, `zurück`,
     `mit`, `vor`, `zu`, `ein`, `los`, `weg`, `fest`) is reassigned to the separable verbs that use
     them, proportional to their infinitive and *ge*-participle counts (which are written as one
     word: *anfangen*, *angefangen*). Documented as an approximation [I].
   - **Later:** a contextual recount with spaCy `de_core_news_sm` (MIT [V]) over Okiri's own clip
     transcripts and the CC BY-SA tagesschau explainers (`content-sources/…/germanic-nordic.md`
     §1.2 [V-doc]); the TIGER label for the separable particle (`svp`, [V: model card parser label list, https://huggingface.co/spacy/de_core_news_sm/raw/main/README.md, 2026-12-09]) rejoins particle and
     verb. The recount gives the ratios for steps 6 and 9; the ranks stay FrequencyWords-based
     (the primary) until the owner switches.
10. **Compounds.** Following the policy in `curriculum/de.md` §3 [V-doc]: compounds are split with
    a compound splitter (a frequency-based splitter written in the build script, using this same
    list as the dictionary of parts, so no new licence enters [I]); a **transparent** compound
    whose head and modifier both rank inside the level's band is **not counted** toward the lemma
    target and is credited as "known when its parts are known"; an **opaque** compound (meaning
    not predictable, e.g. the hand list built for `word-building`) keeps its own entry and rank.
    Frequent compounds (top 20,000 as forms) keep their own rank either way, so *Krankenhaus*
    (rank 811), *Fernseher* (2,589) [V computed] remain teachable as words.
11. **Proper nouns.** The file has no case, so names cannot be found by capitals. Filter with a
    names list (first names and place names) built from Wikidata labels (CC0 [I]) and by a rule:
    a form whose lemma is unknown and which is in the names list is dropped. Top-2,100 examples
    that must go: *alice, pete, simon, joey, jenny, adam, lisa, eric* [V computed]. Country and
    city names that are vocabulary (*Deutschland*, *Rom*) are kept via the hand list.
12. **Dubbing artefacts.** Units and terms from translated US films (*meilen*, *pfund* near rank
    2,050 [V computed]) are flagged `translation-artefact` and kept out of A1–A2 bands unless a
    concept needs them.
13. **Output.** `lemma, pos, rank, band, count, flags` for the top 30,000 lemmas, with the pin
    (commit, sha256, script version) in the header. Glosses in a separate file (§Licence
    obligations).

## Targets and bands

**Cumulative receptive lemma targets** (curriculum-map D5, the default, kept for German as in
`curriculum/de.md` §3 [V-doc]):

| Level | Cumulative lemma target | Band "owned" by the level |
|---|---|---|
| A1 | ~1,000 | 1–1,000 |
| A2 | ~2,000 | 1,001–2,000 |
| B1 | ~3,000 | 2,001–3,000 |
| B2 | ~5,000 | 3,001–5,000 |
| C1 | ~8,000 | 5,001–8,000 |
| C2 | ~12,000 | 8,001–12,000 |

**Why the French numbers hold for German.** German lemma lists look larger than French ones for
the same vocabulary because compounds are written as one word (`curriculum/de.md` §3 [V-doc]).
The targets therefore count **compound-split lemmas** (§Build step 10): transparent compounds are
not counted. Without this rule the German targets would have to be set much higher for the same
coverage [I]. These are planning numbers, not research findings.

**Coverage (form level, not lemma level).** Token coverage of the top N **word forms** in
`de_full.txt` before any filtering [V computed: cumulative count of the first N lines divided by
the sum of all counts, 156,169,536]: top 1,000 forms 77.6%; 2,000 82.9%; 3,000 85.6%; 5,000
88.6%; 8,000 91.1%; 12,000 92.9%; 20,000 94.8%; 50,000 97.1%. Lemma coverage at the same N is
higher (several forms fold into one lemma), and was **not computed** today because the lemmatiser
was not run in this session. The French spoken figures (88.5% at 1,000 lemmas, `vocabulary-
frequency-plan.md` §3.7 [V-doc]) are not comparable to these form figures.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.de.bandEdges` (or
`CONFIG.gatedLanguages`):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

The same edges as French [V-doc: `TargetLanguageConfig.swift` line 250 and `config.ts` line 67
carry these values]. The 500 edge splits A1 into a survival core and the rest of A1, which fits
German well: the hand-pinned function words (§Build step 8) fill most of ranks 1–500 [I]. Ranks
above 12,000 fall in the open band 8.

**Survival vocabulary is the exception.** A1/A2 situational words (rooms, foods, clothes,
transport) are taught at their concept's level whatever their rank, as in French §3.7.

## Lessons and feed

**Which bands each vocabulary concept of the map draws from.** New words for a concept are drawn
first from its own level's band (the **primary** range), then from earlier bands (review), and
from later bands only for the hand-pinned or situational words the concept needs. That
**situational overflow** is capped at 20% of a lesson's new words *(judgement)*, except for the
A1 hand-pinned sets and A1 topic lists (survival exception). Where a row gives a primary and an
overflow range, the primary range wins; the notes' Band lines quote the same numbers. Concept ids
are those of `docs/curriculum/de.md` [V-doc].

**Subtitle rank orders words inside an approved set, never into it (A1–A2).** The subtitle list
is skewed towards crime-film vocabulary: in `de_50k.txt` *töten* is rank 389, *Polizei* 406,
*Waffe* 610, *Mörder* 874, *Mord* 909 and *Leiche* 966, while *Brötchen* is 8,261, *Fahrkarte*
10,762, *Bäckerei* 11,355 and *Kartoffel* 14,091 [V computed: raw form ranks, https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/de/de_50k.txt, downloaded
2026-12-09]. So the A1–A2 general concepts draw only lemmas that are also in the Goethe Start
Deutsch 1 or A2 word list, ordered by subtitle rank inside that set, and a **genre stop list**
(crime, weapons, violence, police, English honorifics such as *Mr.*/*Sir*) is excluded below B1
*(judgement; the list is reviewed once built, `curriculum/de.md` §6 item 13)*. The Goethe overlap
is a **build gate**, not an optional check (§Checks).

| Level (band) | Concepts | Draws from |
|---|---|---|
| A1 (bands 1–2, ranks 1–1,000) | `everyday-vocab`, `common-verbs`, `common-adjectives` | Ranks 1–1,000, only lemmas also in the Goethe Start Deutsch 1 or A2 list, ordered by rank inside that set; genre stop list excluded; separable verbs marked (§Build step 9) |
| A1 | `numbers-time`, `days-months-seasons`, `colors-vocab`, `directions-vocab` | **Hand-pinned closed sets**, whatever their rank |
| A1 | `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `jobs-vocab` | Topic lists (situational), ordered by rank inside the topic; words above rank 3,000 allowed (survival exception); Austrian and Swiss food and place names recognised, not taught |
| A1 phrasing | `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information` | Formulas from the hand-pinned greetings and politeness list; their content words from band 1–2 |
| A2 (band 3, 1,001–2,000) | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | Topic lists, rank-ordered. Primary: ranks 1,001–2,000 (own band), review 1–1,000; overflow: situational survival words at any rank, at most 20% of a lesson's new words; Goethe A2 overlap and genre stop list as for A1; `daily-routine-vocab` uses the separable and reflexive verbs of the step 9 list |
| A2 | `confusable-verbs` | Fixed pairs from the map; all are in the top 2,000 forms [I] |
| A2 phrasing | `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did` | Function words and formulas from bands 1–3 |
| B1 (band 4, 2,001–3,000) | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | Topic lists. Primary: ranks 2,001–3,000 (own band); overflow: 3,001–5,000, at most 20% of a lesson's new words; `everyday-admin-vocab` is written-register, so once a written companion exists (Leipzig, pending) it ranks by that list instead [I] |
| B1 | `false-friends` | Keyed by native language (en, es, zh-Hans, hi, pt-BR, fr); pairs chosen among ranks 1–5,000 |
| B1 | `separable-prefix-meanings` | The separable verbs of ranks 1–3,000 grouped by particle (§Build step 9 list) |
| B1 phrasing | `modal-particles`, `spoken-fillers`, `idioms` and the other B1 phrasing concepts | Modal particles and fillers are hand-pinned and very frequent in subtitles (*mal* rank 57, *doch* in the top 100 [V computed]); idioms are multiword and **not ranked** by this list |
| B2 (band 5, 3,001–5,000) | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | Topic lists. Primary: ranks 3,001–5,000 (own band); overflow: 5,001–8,000, at most 20% of a lesson's new words. Subtitles under-represent news vocabulary [I], so these concepts are the first to switch to a written companion list once one is licensed |
| B2 | `word-building`, `anglicisms-and-denglisch` | Compound and derivation families built from the split (§Build step 10); anglicisms from forms flagged `foreign` that are genuinely German usage (*okay*, *Handy* rank 899 [V computed]) |
| B2 phrasing | `verb-noun-collocations` and the other B2 phrasing concepts | Multiword; not ranked by this list; content words from bands 1–5 |
| C1 (band 6, 5,001–8,000) | `academic-lexicon`, `synonym-precision`, `proverbs-and-references`, `colloquial-lexicon` | `colloquial-lexicon` from forms flagged `colloquial` (§Build step 4) and the subtitle-typical slang that ranks high in this list (*scheiße* is in the top 300 [V computed]; its teaching is governed by `strong-language-awareness`); the others: primary ranks 5,001–8,000 (own band), overflow 8,001–12,000 at most 20% of a lesson's new words |
| A1–B1 grammar | `perfekt-haben-sein`, `perfekt-participle-types`, `praeteritum-narrative` (strong and mixed verbs) | Verbs ordered by lemma rank; ranks 1–2,000 first, so the principal parts learnt first are the most frequent [I for the effect] |
| A2–B1 grammar | `dative-verbs`, `prepositional-object-verbs`, `n-declension`, `separable-verbs`, `separable-prefix-meanings` | Members ordered by lemma rank; A2 and B1 items from bands 1–4 (ranks 1–3,000); the lists themselves come from the map and notes, the ranks only order them |
| C1 grammar | `funktionsverbgefuege` | Noun–verb pairs ordered by the rank of the noun; nouns from ranks 1–8,000 first |
| C2 (band 7, 8,001–12,000; band 8 above) | `connotation-and-nuance`, `rare-and-literary-lexicon` | Ranks above 8,000 and literary sources (Gutenberg and DTA texts, `germanic-nordic.md` §1.2 [V-doc]) |

**The feed.**
- **Pre-teaching.** For a clip, the words above the learner's estimated band that carry the most
  tokens are pre-taught (up to the per-clip limit in `vocabulary-frequency-plan.md` §3.4
  [V-doc]). Separable verbs are matched as one lemma when the clip's transcript is parsed (the
  contextual step 9), never as stem plus particle.
- **Clip ranking.** Per-clip band shares are computed server-side from the clip transcript and
  the `de` rank table (case A: nothing shared). Compounds whose parts are known count as known
  (§Build step 10), so a German clip is not judged harder just because it is compound-rich.
- **Variety.** A clip tagged AT or CH is scored with ß/ss folding and the Variantenwörterbuch
  variants mapped to their standard lemma [I for the mapping source's licence; the mapping is
  written by Okiri].

## Checks

**Cross-checks** (internal; nothing copied):
- **Goethe-Institut lists** (A1 ~650, B1 ~2,400 entries [V: https://www.goethe.de/pro/relaunch/prf/de/A1_SD1_Wortliste_02.pdf, https://www.goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf, read 2026-12-09]):
  a **build gate**, not only a cross-check. The A1–A2 general draw is restricted to lemmas in
  Start Deutsch 1 or A2 (Lessons and feed); the build fails if that set is empty for a band. The
  share of their entries in ranks 1–1,000 and 1–3,000 of the built list is also reported;
  expected high for A1, and a low share flags a lemmatisation or case-split error [I]. The
  overlap is not computed today (the lemmatiser was not run). The lists are publisher's
  copyright: used internally only, never shipped [I].
- **Jones & Tschirner** top ~4,000 by hand for the A1–B1 bands [I].
- **wordfreq** German rank order as a sanity check of the top 5,000 [I].
- **Leipzig** (once its licence is read): spoken (subtitle) vs written rank divergence, as the
  French plan did with Lexique 3 books (72% top-1,000 overlap in French [V-doc]).

**Computed today** [V computed, from `de_full.txt` at the pinned checksum, with a short Python
script that sums the second column and inspects the first]:
- 1,157,685 entries; 156,169,536 tokens.
- Form coverage: 77.6% (top 1,000), 82.9% (2,000), 85.6% (3,000), 88.6% (5,000), 91.1% (8,000),
  92.9% (12,000), 94.8% (20,000), 97.1% (50,000), 98.3% (100,000).
- Top of the list: *ich, sie, das, ist, du, nicht, die, es, und, der* (ranks 1–10): a
  conversational, second-person-heavy profile typical of subtitles.
- 6 entries with a capital letter; 0 with an apostrophe; 20,160 with a digit; 21,801 with ß;
  100 entries with characters outside German letters and the hyphen in the top 20,000.

**Known data problems.**
1. **Not lemmatised, lower-cased** (§Build steps 6–7): homographs (*essen/Essen*, *sie/Sie*,
   *arm/Arm*) and all inflected forms need the lemmatiser and a ratio table; errors here move
   words across bands.
2. **Separable verbs split** (§Build step 9): stems over-counted, particles counted as words,
   separable verbs under-ranked until the contextual recount.
3. **Clitics split by the original tokeniser** (`s`, `n` as words) (§Build step 4).
4. **Old spelling** (*daß* rank 782) mixed in (§Build step 5).
5. **Dubbing and translation artefacts**: English words, *Mr./Sir/Mrs.*, imperial units and
   American names, because much of the corpus is dubbed or translated foreign film [I for the
   share; examples V computed]. **Genre skew**: crime and police vocabulary ranks inside the top
   1,000 while everyday shop words rank above 8,000 (Lessons and feed, [V computed]); handled by
   the Goethe gate and the genre stop list below B1.
6. **Subtitle boilerplate**: site names, colour codes, credit words (§Build step 2).
7. **Register**: spoken and informal (*scheiße* top 300, *okay* top 120 [V computed]); written,
   administrative and news vocabulary are under-ranked [I]. A written companion is needed for
   B1 `everyday-admin-vocab` and the B2 topic concepts.
8. **Variety**: OpenSubtitles German is overwhelmingly Germany-German [I]; Austrian and Swiss
   lexis is under-represented, which is why AT/CH variants are mapped at lookup, not ranked.
9. **Corpus rights**: OpenSubtitles has no formal licence (§Sources); the CC BY-SA licence covers
   the derived list, not the subtitles [I].

**Lemma-level numbers to compute when the build runs** (not done today): lemma coverage at each
target; the size of the transparent-compound discount; the share of Goethe A1 and B1 entries per
band; the top-1,000 overlap with the contextual clip-pool recount.

**Sources read today (9 December 2026).**
- https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md (licence statement)
  and …/LICENSE (MIT code licence); …/content/2018/de/de_full.txt and …/de_50k.txt (downloaded);
  `git ls-remote https://github.com/hermitdave/FrequencyWords HEAD`.
- https://creativecommons.org/licenses/by-sa/4.0/legalcode.en (CC BY-SA 4.0 legal code).
- https://www.ids-mannheim.de/digspra/kl/projekte/methoden/derewo/ (DeReWo terms).
- https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/German (directory; Leipzig CC BY 4.0
  claim).
- https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md (wordfreq status and licence).
- https://raw.githubusercontent.com/adbar/simplemma/main/README.md and …/LICENSE (lemmatiser);
  https://pypi.org/pypi/simplemma/json (released version 2.0.0, MIT).
- https://huggingface.co/spacy/de_core_news_sm/raw/main/README.md (model card, version 3.7.0,
  MIT, TIGER sources; `svp` in the parser label list), re-read 2026-12-09 in the review resolution.
- https://www.goethe.de/pro/relaunch/prf/de/A1_SD1_Wortliste_02.pdf and https://www.goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf (Goethe word lists, introductions read in the review resolution, 2026-12-09).
- https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE (Apache-2.0, an alternative
  contextual lemmatiser) and https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/master/LICENSE.txt
  (CC BY-SA 4.0).
- Not readable today: wortschatz-leipzig.de (Anubis anti-bot challenge, not bypassed);
  crr.ugent.be SUBTLEX-DE pages (404).
