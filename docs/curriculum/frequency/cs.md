```gate
language: cs
primary_source: Czech National Corpus, comparative frequency list SYN2015, lemma file syn2015_lemma_utf8.tsv (Ústav Českého národního korpusu FF UK, Michal Křen; 100 million words of written Czech); interim primary, already lemmatised
primary_url: https://wiki.korpus.cz/lib/exe/fetch.php/seznamy:syn2015_lemma_utf8.zip
primary_licence: CC-BY-4.0
licence_url: https://creativecommons.org/licenses/by/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl today; the source's grant "Toto dílo podléhá licenci Creative Commons CC BY 4.0 International — Michal Křen" re-read the same day at https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy)
commercial_use: yes
share_alike: no
lemmatised: yes
lemmatiser: n/a for the primary (lemmatised by the CNC); the subtitle companion and Okiri's captions are lemmatised server-side by Okiri's Common Czech normaliser, then a UD Czech-CAC model (data CC BY-SA 4.0 [V, 9 Dec 2026]) in Stanza or UDPipe, with Simplemma (MIT [V, 9 Dec 2026]) for unknown forms
version_pin: syn2015_lemma_utf8.zip, sha256 4536f9ac59b373f15eb002ae7befe9a4a6700a9c5b5c2b8aa80bbebd1c35fa4f, 1,273,063 bytes; one file syn2015_lemma_utf8.tsv dated 2016-09-14, 3,512,069 bytes, 126,973 lemmas, 98,386,634 tokens [V computed 2026-12-09]
```

# Czech (cs): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim notes, which both AI reviewers checked
(reviewer B re-read every licence at the source; `docs/curriculum/reviews/cs.md`). It applies
`docs/vocabulary-frequency-plan.md` (French) to Czech: the most-used words surface first, in
lessons and in the feed (owner decision D4).

**Licence check today (9 December 2026, migration)** [V]: the CC BY 4.0 legal code was read with
curl at the `licence_url` above. Its grant lets the licensee "reproduce and Share the Licensed
Material, in whole or in part; and produce, reproduce, and Share Adapted Material", with no
non-commercial limit and no share-alike; §3(a) requires that a licensee who shares it "retain
the following if it is supplied by the Licensor with the Licensed Material: identification of
the creator(s) of the Licensed Material …; a copyright notice; a notice that refers to this
Public License; a notice that refers to the disclaimer of warranties". The CNC comparative-lists
page was re-read the same day: "Toto dílo podléhá licenci Creative Commons CC BY 4.0
International — Michal Křen", with its citation text (Licence obligations). The lemma zip was
downloaded again; its checksum, size and counts are in `version_pin` and match the counts of the
interim notes. **The primary passes the licence rule** (CC-BY-4.0 is in the allowed set;
commercial use allowed); the interim primary is kept. The FrequencyWords README ("MIT License for
code." and "CC-by-sa-4.0 for content.") and the LINDAT CNC data licence agreement (research only)
were also re-read today [V].

**Evidence tags** as in the standard: [V] read today at the URL named; [V computed] computed today
from the named file; [V-doc] another Okiri document; [I] unchecked; *(judgement)* a design choice.

---

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| CNC comparative frequency list SYN2015, lemma file | lemmas with frequency and normalised frequency in fiction (B), non-fiction (O) and journalism (P), and a typicality code | SYN2015, 100M words of written Czech | 126,973 lemmas with frequency ≥ 10, 98,386,634 tokens [V computed] | CC BY 4.0 [V] | [V] | **primary (interim)** |
| CNC SYN2015 word-form file | word forms with the same columns | SYN2015 | 334,833 forms [V computed by the author, 9 Dec 2026] | CC BY 4.0 [V] | [V] | cross-check internal |
| FrequencyWords 2018 `cs_full` (H. Dave) | word forms with counts | OpenSubtitles 2018 via OPUS, mostly translated films | 1,729,647 types, 243,412,188 tokens [V computed by the author and reviewer B, 9 Dec 2026] | CC BY-SA 4.0 content, MIT code [V] | [V] | **companion**: re-ranks spoken items after normalisation and lemmatisation |
| Okiri pool captions | lemmas of real Czech speech in the clip pool | Okiri's own clips | not counted yet | okiri-own | [V-doc: `docs/languages/cs.md` §2.1] | **future primary** for A1–B1 once at least 2 million running words are counted |
| ORTOFON v3 and ORAL (CNC) | counts of informal spoken Czech | informal conversation | 2.98M tokens, 243 h (ORTOFON) [V, map Sources] | CNC data licence agreement: research only; no commercial use of the data or of "statistics obtained by using it" [V] | [V] | **rejected** unless the CNC grants a separate written commercial licence |
| Čermák, Křen et al., *A Frequency Dictionary of Czech* (Routledge 2011) | 5,000 most frequent words | a 100-million-word corpus [V Routledge product page, routledge.com/9780415576628, read 2026-12-09]; CNC [I] | 296 pages, print and eBook [V Routledge product page, read 2026-12-09] | publisher's copyright | [V exists] | cross-check internal (print, checking only) |
| MorphoDiTa Czech models, MorfFlex CZ | lemmatisation | — | — | CC BY-NC-SA [V-doc: `docs/languages/cs.md` S15] | [V-doc] | **rejected** (non-commercial) unless ÚFAL grants a commercial licence |
| UD Czech-PDT, FicTree | lemmatiser training data | — | — | CC BY-NC-SA 4.0 [V-doc: S16] | [V-doc] | **rejected** (non-commercial) |

**Why SYN2015 is the interim primary** *(judgement)*: it is the only licence-clear Czech list
that is already lemmatised, which removes the hardest dependency (the best Czech lemmatisers are
non-commercial, `docs/languages/cs.md` §2.3); CC BY carries no share-alike; it is balanced across
three genres, and its genre columns let C1–C2 weight non-fiction (`academic-lexicon`) and fiction
(`rare-and-literary-lexicon`).

**Departures from two Okiri documents, stated (review B6).** (1) `docs/languages/cs.md` §2 sets
"real speech first", makes Okiri pool captions the primary ranking source until ORTOFON is
cleared, and calls OpenSubtitles "check only". (2) `vocabulary-frequency-plan.md` §1.3(6) says
not to use raw FrequencyWords (forms only, uncleaned). This plan uses SYN2015 as the **interim**
primary because pool captions do not exist yet in counted form and ORTOFON is ruled out, and uses
FrequencyWords only **after** normalisation and lemmatisation, which answers the "forms only,
uncleaned" objection. **Roles swap as the brief intends:** once pool-caption counts reach at
least 2 million running words, they become the declared primary for A1–B1, with SYN2015 kept as
the written check and the reading-difficulty source. **Until then the A1–A2 bands are
provisional** and must pass the re-ranking pilot (Checks) before A1–A2 content is authored. Owner
decision: map judgement call 16; review log row 8.

**Its weakness:** it is written Czech; speech-only items sit low or late. Line positions in
`syn2015_lemma_utf8.tsv` (the file is in frequency order; its own rank column has ties and is
blank for many low-frequency lemmas), re-checked today [V computed]: *čau* 18,444, *nashle*
36,158, *vole* 24,909, *kámoš* 6,842, *hele* 4,078; frequent spoken items still rank well: *jo*
654, *prostě* 363, *vlastně* 291, *díky* 272. The lemma convention is the CNC's (*moci*, not the
spoken *moct*).

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2:
- **SYN2015 (CC BY 4.0):** no share-alike. If a derived rank table ships in the app, it carries
  the attribution CC BY §3(a) requires (quoted above), credited to the Czech National Corpus
  (Michal Křen) and marked as modified. The page's own citation text, read today [V]: "Český
  národní korpus: Srovnávací frekvenční seznamy. Ústav Českého národního korpusu FF UK, Praha
  2016. Dostupné z WWW: http://www.korpus.cz". **Credits entry** *(judgement)*: "Český národní
  korpus: Srovnávací frekvenční seznamy. Ústav Českého národního korpusu FF UK, Praha 2016;
  Michal Křen; CC BY 4.0; modified (re-ranked, normalised)." This matches the page's citation
  text, which settles the interim open item on the credit line.
- **FrequencyWords (CC BY-SA 4.0):** if subtitle counts shape a rank table that ships in the app,
  that table, and only that table, is released under CC BY-SA 4.0 (§3(b): "The Adapter's License
  You apply must be a Creative Commons license with the same License Elements, this version or
  later, or a BY-SA Compatible License." [V, read 9 Dec 2026 by the author]), credited to
  FrequencyWords (Hermit Dave) and OpenSubtitles 2018 via OPUS, with the CC BY credit to the CNC
  kept, and published DRM-free at a public URL.
- **Server-side only** (Supabase `word_frequency`; clients get "teach next" and per-clip band
  shares): nothing is shared, so share-alike does not trigger; attribution as good practice.
- **CAC-trained lemmatiser:** a model trained on CC BY-SA data, used server-side, shares nothing;
  if a model or a form→lemma table derived from CAC ships in the app, it is released under CC
  BY-SA 4.0 too [I, inferred].
- **Separate glosses file:** glosses and example content are kept in a separate file keyed by
  lemma and are never part of a released rank table.
- **Not released in any case:** lesson content, glosses, code, backend, clip pool and user data.
- **Fallback if the owner refuses share-alike entirely:** SYN2015 lemma ranks alone (CC BY) plus
  the hand-pinned spoken list and pool-caption counts; the subtitle re-ranking is dropped.
- **Owner decisions** (map judgement call 19): share-alike or server-side only; OpenSubtitles
  provenance (OPUS gives the subtitles no formal licence [V-doc: `vocabulary-frequency-plan.md`
  §1.1]); a commercial ORTOFON/ORAL licence or dropping them; Simplemma's data licences (ODbL
  lemmatization lists, Wiktionary-derived data) if it ships in the app.

---

## Build

1. **Primary:** SYN2015 lemma ranks as published (already lemmatised); no tokenisation step.
2. **Normalise Common Czech first** (subtitle forms and captions) with Okiri's own rule table
   (`docs/languages/cs.md` §2.2 item 2): *-ej* → *-ý*, prothetic *v-*, *-ma* → *-mi*, unified
   plural adjectives, 3pl *-aj*/*-ej* → *-ají*/*-ejí*, *sem* → *jsem*, dropped *-l*; ambiguous
   rewrites flagged, not guessed [I; *(judgement)*].
3. **Form → lemma** with a model trained on **UD Czech-CAC** (CC BY-SA 4.0, `LICENSE.txt` read on
   9 December [V]) in Stanza or UDPipe (code licences [I], Apache-2.0 and MPL-2.0 per
   `docs/languages/cs.md`), server-side; **Simplemma** (MIT [V]) for out-of-vocabulary forms (its
   README reports Czech accuracy 0.95 on UD FicTree [V]).
4. **Lemma linking to SYN2015:** the lemma string matches the CNC convention (*moci*, *jít*); a
   small mapping table fixes spoken lemma spellings.
5. **Tokenisation and normalisation rules** [I; *(judgement)* for the choices]:
   - Unicode NFC; lower case except proper nouns kept for exclusion; *ů*/*ú*, *ě*/*e*, *i*/*y*
     distinct.
   - Clitics and short forms: *-s* contractions (*byls*, *ses*, *sis*) split into the *-l* form and
     the clitic; the spoken *jseš* maps to *být*.
   - Drop tokens with digits or non-letters, single letters other than the prepositions and
     conjunctions *v*, *s*, *z*, *k*, *a*, *i*, *o*, *u*, and subtitle artefacts (the SYN files
     already exclude digits and punctuation [V]).
   - **Missing diacritics** in subtitles: a form that is not itself Czech and has one restoration
     is merged; ambiguous ones (*byt*/*být* type) are dropped.
   - **Common Czech forms** map to the standard lemma (map rule), never to a separate lemma; the
     Common form is stored as a variant for tap-to-learn.
   - **English loans** kept when the lemmatiser accepts them with a Czech ending; bare English
     tokens dropped. Proper nouns and names dropped from the ranking.
   - **Lemma linking** for counting: aspect pairs (*dělat*/*udělat*), transparent diminutives and
     feminine job titles stay separate lemmas in the ranking but are linked (owner decision, map
     judgement call 7).
6. **Hand-pinned lists** *(judgement)*: numerals, personal pronouns and their case forms, *být*
   and the modal verbs, question words, prepositions and conjunctions, greetings and
   thanks (*dobrý den*, *ahoj*, *čau*, *nashle*, *díky*, *děkuju*, *prosím*), and the A1–A2
   particles (*jo*, *no*, *tak*, *hele*, *teda*) are pinned into A1 whatever their written rank
   (`docs/languages/cs.md` §2.2 item 6).
7. **Version pin:** the SYN2015 zip by sha256 (gate block); the FrequencyWords file by commit and
   checksum when the pilot runs.

---

## Targets and bands

Cumulative lemma targets: the default 1k / 2k / 3k / 5k / 8k / 12k (curriculum-map D5), kept for
Czech *(judgement; measure before changing)*; the map's "Vocabulary targets per level" gives the
counting questions for aspect pairs, diminutives and Common Czech forms.

**Rank bands per level** (cumulative lemma targets from the map; ranks are SYN2015 lemma ranks
after the spoken re-ranking) *(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | SYN2015 lemma coverage at that rank [V computed, recomputed 9 Dec 2026 at the migration] | Subtitle form coverage at that many forms [V computed by the author, 9 Dec 2026, `cs_full`] |
|---|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | 63.5% | 66.4% |
| A2 | 1,001–2,000 | ~2,000 | 72.0% | 72.7% |
| B1 | 2,001–3,000 | ~3,000 | 76.8% | 76.1% |
| B2 | 3,001–5,000 | ~5,000 | 82.5% | 80.2% |
| C1 | 5,001–8,000+ | ~8,000+ | 87.0% | 83.6% |
| C2 | 8,001–12,000+ | ~12,000+ | 90.3% | 86.4% |

SYN2015 coverage is of the tokens in the lemma file (lemmas with frequency ≥ 10, 98.4 million
tokens), written Czech. Subtitle coverage counts forms, not lemmas, so it is a floor for spoken
coverage.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.cs.bandEdges`:
`[500, 1000, 2000, 3000, 5000, 8000, 12000]`, the same as French [V-doc:
`ios/Okiri/Models/TargetLanguageConfig.swift`, the French config], because the targets are the
same *(judgement)*. No Czech config exists yet (runtime gate R1, R2).

---

## Lessons and feed

**How the bands relate to the vocabulary concepts** *(judgement)*: the themed vocabulary concepts
name only part of each band (about 960 items at A1, 470 at A2, 480 at B1, 690 at B2, 780 at C1 and
550 at C2, summed from the notes' Form lines; review B7). The rest of each band is taught through
the frequency stream: tap-to-learn in the feed and per-lemma review, in rank order within the
learner's band. That stream counts toward the receptive lemma target, **not** toward level-up,
which counts concepts only; a vocabulary concept is mastered on its own named scope.

**Which bands each vocabulary concept draws from** *(judgement)*: A1 vocabulary concepts
(`everyday-vocab`, `common-verbs`, `common-adjectives` and the themed A1 fields) from ranks
1–1,000 with the pinned items first; A2 fields from 1–2,000; B1 from 1–3,000; B2 from 1–5,000
(`news-and-media-vocab` from the journalism column); C1 from 1–8,000 (`academic-lexicon` weighted
to non-fiction); `rare-and-literary-lexicon` beyond 12,000, weighted to fiction.
`everyday-slang-and-loans` and `colloquial-lexicon` rank by subtitle and, later, pool-caption
counts, not by the written list. Culture-bound items (`holidays-and-customs-vocab`,
`everyday-admin-vocab`) are placed by can-do whatever their rank, and tagged so they do not
distort the coverage audit. The three verbs of `vedet-znat-umet` sit on lines 55, 218 and 391 of
the lemma file [V computed], inside the A1 band, and are taught as a contrast at A2.

**Feed** *(judgement)*: clips are ranked by the share of their lemmas inside the learner's band;
words above the band that a clip needs are pre-taught on its card; per-clip payloads carry band
shares, not per-lemma ranks (Licence obligations). Common Czech forms in captions count as their
standard lemma, with the Common form shown on tap.

---

## Checks

- **Reproduced today** [V computed]: the lemma file's 126,973 lines, 98,386,634 tokens, the
  coverage column above and the line positions under Sources.
- **Cross-checks** (internal): the SYN2015 word-form file; FrequencyWords `cs_full`, where
  subtitles keep spoken forms high (*jo* rank 24, *sem* 110, *hele* 270, *čau* 628, *jseš* 993,
  *dobrej* 1,043, *vole* 1,325, *kámoš* 2,284 [V computed by the author, 9 Dec 2026]); the
  Čermák–Křen frequency dictionary (print) for spot checks.
- **Known data problems:** SYN2015 is written Czech, so spoken items rank low (Sources); the
  rank column is blank for many low-frequency lemmas, so line position is used; FrequencyWords is
  mostly translated film dialogue and is forms only; subtitles often lack diacritics.
- **Re-ranking pilot** (owner, map judgement call 21): fix the formula blending SYN2015 with
  subtitle counts on the top 3,000 lemmas before A1–A2 content is authored; a reviewer checks that
  A1 bands do not lose written survival words.
