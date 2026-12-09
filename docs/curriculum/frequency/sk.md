```gate
language: sk
primary_source: FrequencyWords 2018 (OpenSubtitles 2018, via OPUS), content/2018/sk/sk_full.txt; interim primary, lemmatised by Okiri with Stanza
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/sk/sk_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt
licence_checked: 2026-12-09 [V] (legal code read with curl today; the source's grant "CC-by-sa-4.0 for content" re-read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md the same day)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Stanza 1.15.1 (Stanford NLP, Apache License 2.0 [V, https://pypi.org/pypi/stanza/json read 2026-12-09]) with its Slovak model trained on UD_Slovak-SNK (CC BY-SA 4.0 [V UD_Slovak-SNK page, universaldependencies.org, read 2026-12-09]); model-weight terms not read, treated as CC BY-SA-derived
version_pin: hermitdave/FrequencyWords master, content/2018/sk/sk_full.txt, sha256 83e57bd891ba644afee82cddcb8cdc209df2b69bdb6c6771a83907f490348632, 750,446 lines, 50,858,874 tokens [V computed 2026-12-09]
```

# Slovak (sk): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim notes, which both AI reviewers checked
(reviewer B re-read every licence quote at the source; `docs/curriculum/reviews/sk.md`). It applies
`docs/vocabulary-frequency-plan.md` (French) to Slovak: the most-used words surface first, in
lessons and in the feed (owner decision D4).

**Licence check today (9 December 2026, migration; re-read 2026-12-09)** [V CC BY-SA 4.0 legal code, creativecommons.org, read 2026-12-09]: the CC BY-SA 4.0 legal code was read
with curl at the `licence_url` above. Its grant (§2(a)(1)) lets the licensee "reproduce and Share
the Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material",
with no non-commercial limit; §3(b) ShareAlike requires that "The Adapter's License You apply must
be a Creative Commons license with the same License Elements, this version or later, or a BY-SA
Compatible License." The FrequencyWords README was re-read the same day: under "License", "MIT
License for code." and "CC-by-sa-4.0 for content."; the `LICENSE` file is the MIT text ("Copyright
(c) 2016 Hermit Dave"), which covers the code only. The file `sk_full.txt` was downloaded again; its
line count (750,446) and token total (50,858,874) match the author's counts of the same day, and
its sha256 is recorded in `version_pin`. **The primary passes the licence rule** (CC-BY-SA-4.0 is in
the allowed set; commercial use allowed), so the interim primary is kept.

**Evidence tags** as in the standard: [V] read today at the URL named; [V computed] computed today
from the named file; [V-doc] another Okiri document; [I] unchecked; *(judgement)* a design choice.

---

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FrequencyWords 2018 `sk_full` (H. Dave) | word forms with counts | OpenSubtitles 2018 via OPUS, mostly translated films | 50,858,874 tokens, 750,446 types [V computed] | CC BY-SA 4.0 content, MIT code [V FrequencyWords README, raw.githubusercontent.com, read 2026-12-09] | [V] | **primary (interim)**, lemmatised by Okiri |
| Okiri pool captions | Okiri's own counts of what learners hear | the clip pool | target about 2M running words [V-doc: `docs/languages/sk.md` §2.1] | okiri-own, counting only, never redistributed | planned | future primary (roles swap, owner decision) |
| UD_Slovak-SNK + Stanza 1.15.1 | lemmatiser model and program | SNK treebank | — | CC BY-SA 4.0 (treebank) [V UD_Slovak-SNK page, universaldependencies.org, read 2026-12-09]; Apache 2.0 (Stanza) [V Stanza PyPI JSON, pypi.org, read 2026-12-09]; weights not read | [V] | lemmatiser |
| SNK spoken lemma list `s-hovor-6.0` | spoken lemma frequencies | Slovak spoken corpus | 90,946 lemmas, 5,469,884 word tokens [V computed] | no licence stated on the list page or in the file; corpora page: research use free, search access after registration [V SNK corpora page, korpus.sk, read 2026-12-09] | [V] | **cross-check internal only**, never stored or shipped, until JÚĽŠ SAV gives written terms |
| SNK written lists `prim-11.0-public-all` | written lemma and form frequencies | main written corpus | 1,859 million tokens (the corpora page says over 1.85 billion for prim-11.0) [V SNK corpora page, korpus.sk, read 2026-12-09] | as above | [V] | cross-check internal only, same condition |
| wordfreq (`sk`) | word-form frequencies | Wikipedia, subtitles, web | — | CC BY-SA 4.0 data, "unlikely to be updated again" [V wordfreq README, raw.githubusercontent.com, read 2026-12-09] | [V] | rejected: same licence, forms only, frozen |
| Leipzig Corpora Collection | form frequencies | news and web | — | CC BY per earlier Okiri notes [V-doc: `vocabulary-frequency-plan.md` §1.1]; the Slovak page returned an anti-bot page, terms not read | [I] | rejected until read |
| Common Voice `sk` | read sentences | crowd-read text | 57 validated hours [V Common Voice stats API, commonvoice.mozilla.org, read 2026-12-09] | CC0 [V-doc] | [V-doc] | rejected for ranking (too small, read-aloud) |
| SUBTLEX-style Slovak lists | — | — | none known [I] | — | [I] | none |

**Why this primary** *(judgement)*: it is the only sizeable, current, subtitle-based Slovak list
whose licence was read at the source and allows commercial use (wordfreq is also CC BY-SA but is
frozen and gives forms only); subtitles are the closest open proxy for the speech the feed carries
(as Lexique was chosen for French, `vocabulary-frequency-plan.md` §1.3); the Polish and Croatian
plans use the same source, so one pipeline serves all three.

**Kept from the interim notes (author, 9 December 2026; reviewed):**
- **Czech contamination is low:** forms containing the Czech-only letters *ř, ě, ů* are 1,353 types
  and 2,678 tokens, 0.005% of tokens [V computed]; Czech-only function words are rare [V computed].
  The Czech filter (Build) is still applied, but this is not a Czech-mixed list.
- **Spoken particles are visible:** *hej* ranks 48, *no* 45, *teda* 204, *proste* 348, *veď* 328,
  *akože* 1,287, *čau* 706, *jj* 10,001 [V computed]; chat abbreviations are under-represented, as
  expected from subtitles.
- **Its weaknesses:** word forms, not lemmas; mostly translated English-language films, so it
  overstates foreign realia and dubbing language and understates Slovak life: *dolárov* ranks 626
  against *eur* 10,176; *FBI* 1,163; the address *pane* 123; *meniny* 56,697; *halušky* 80,506 [V
  computed]. Hand pins (`numbers-time`, `holidays-and-customs-vocab`, `everyday-admin-vocab`) correct
  this by can-do, not by rank. The raw subtitles behind it carry no formal licence (OPUS) [V-doc:
  `vocabulary-frequency-plan.md` §1.1].
- **Departure from the plan, stated** (review B6): `vocabulary-frequency-plan.md` §1.3 item 6 says
  not to use raw FrequencyWords (forms only, uncleaned) [V-doc]. Here it is not used raw: the
  Stanza lemmatisation, the Czech filter and the normalisation below are the cleaning, and no
  lemmatised, cleaned Slovak list comparable to Lexique exists under a commercial licence. The brief
  (`docs/languages/sk.md` §2.1) puts pool captions first and keeps counts server-side [V-doc];
  FrequencyWords is the **interim** primary until Okiri's own pool captions reach about 2 million
  running words, after which the pool counts lead and FrequencyWords becomes a check. That role
  order is an owner decision (map judgement call 13; review log row 5).

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2, with the CC BY-SA 4.0 §3(b) text read today [V CC BY-SA 4.0 legal code, creativecommons.org, read 2026-12-09]:
- **Server-side ranking only** (Supabase `word_frequency`; clients receive "teach next" and per-clip
  band shares): the list is used, not distributed, so share-alike does not trigger; attribution as
  good practice. Confidence is High for copyright but only **Medium** for the database right if
  clients eventually receive ranks for thousands of lemmas through per-clip payloads ("insubstantial
  portions add up") [V-doc: `vocabulary-frequency-plan.md` §1.2 row A]; so clients get band shares
  only, or the payloads are treated as the bundled case below (review B6).
- **A lemma-rank table bundled in the app** (differs from the brief's server-only plan; an owner
  decision, map judgement call 13): that file, and only that file, is released under CC BY-SA 4.0,
  credited to FrequencyWords (Hermit Dave) and OpenSubtitles 2018 via OPUS, and to UD_Slovak-SNK for
  the lemmatiser model, marked as modified (lemmatised, normalised, Czech-filtered, re-ranked), and
  published DRM-free at a public URL.
- **Not released:** lesson content, glosses (kept in a separate file keyed by lemma), code, backend,
  clip pool and user data. Nothing from the SNK lists enters any shipped or stored file.
- **Credits entry** *(judgement)*: "Slovak word frequencies derived from FrequencyWords by Hermit
  Dave (CC BY-SA 4.0), built from OpenSubtitles 2018 (OPUS); lemmatised with Stanza and a model
  trained on UD_Slovak-SNK (CC BY-SA 4.0)."
- **OpenSubtitles provenance:** OPUS gives the subtitles no formal licence [V-doc:
  `vocabulary-frequency-plan.md` §1.1]; counts are facts, but the same legal answer as for Lexique
  (`vocabulary-frequency-plan.md` §1.5) is needed (owner, map judgement call 13).

---

## Build

**Lemmatiser:** Stanza 1.15.1, licence "Apache License 2.0" [V Stanza PyPI JSON, pypi.org, read 2026-12-09], with its Slovak model trained on
UD_Slovak-SNK, whose `LICENSE.txt` reads: "The treebank is licensed under the Creative Commons
License Attribution-ShareAlike 4.0 International." [V]. The licence of the trained weights was not
read; treat outputs used in a shipped file as falling under the same share-alike *(judgement; map
judgement call 15)*. **Method** *(judgement)*:
1. Forms in a frequency list have no context, so run Stanza's lemmatiser on each form alone and,
   for forms it marks ambiguous or low-confidence, inside short contexts drawn from Okiri's own pool
   captions (never from OpenSubtitles text, which is not stored).
2. Forms with one plausible lemma add their count to it; ambiguous frequent forms (*je*, *sa*, *si*,
   *ho*, *to*, *tom*, *mi*) split by hand rules for the top 500 forms, reviewed by a second AI pass.
3. Unknown forms go to normalisation; what survives unanalysed is dropped from ranking and logged.
Nothing GPL or NonCommercial is used. MorphoDiTa-style Slovak models and the SNK morphological
database are not in the plan until their licences are read.

**Normalisation and tokenisation** [I unless marked; *(judgement)* for the choices]:
- Unicode NFC (decomposed accents from some keyboards composed); the file is already lower case
  (0 upper-case forms in the top 20,000) [V computed].
- Drop tokens with digits or non-letters, single letters other than the prepositions and
  conjunctions *a, i, k, o, s, u, v, z*, and subtitle artefacts.
- **Missing diacritics:** a diacritic-less form that is not itself Slovak and has exactly one
  restoration is merged into the restored form; if ambiguous (length or softness changes the word),
  it is dropped, not guessed.
- **Czech forms:** forms with *ř, ě, ů* or on a reviewed Czech-only word list are removed from the
  Slovak ranking and kept in a separate tagged table that feeds `czech-in-slovak-life`
  (recognition).
- **Clitics and contractions:** Slovak writes its short words (*sa, si, som, by, mi, ho*) as separate
  tokens, so no splitting is needed; the emphatic *-že* (*poďže*) is split off for counting
  *(judgement)*.
- **English tokens** kept only when they are established loans with Slovak inflection.
- **Proper names** dropped, except place, holiday and institution names that vocabulary concepts
  teach.
- **Lemma linking:** aspect pairs, secondary imperfectives and iteratives, diminutives, and
  masculine and feminine job titles stay separate lemmas but are linked, so the learner's
  known-lemma count can treat a transparent pair as one item (owner decision, map judgement call 13).
- **Spoken-form table:** colloquial forms (*hej*, *no*, *jj*, *čau*) keep their own rows linked to
  standard equivalents, for `high-frequency-spoken-forms`.

**Hand-pinned lists** (placed by can-do, not by rank): numbers and prices (`numbers-time`,
`numbers-and-noun-forms`, `telling-the-time`), personal pronouns and *byť*, question words, the
function words of A1, greetings (`greetings-politeness`), days and months, holidays and name days,
everyday administration labels.

**Version pin:** as in the gate block (sha256 of `sk_full.txt`, read today) [V computed].

---

## Targets and bands

Cumulative lemma targets: the default 1k / 2k / 3k / 5k / 8k / 12k (curriculum-map D5), kept for
Slovak *(judgement; measure before changing)*; no open CEFR-levelled Slovak word list is known [I].

**Rank bands per level** (lemma ranks after the steps above) *(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | Form coverage at that many forms, FrequencyWords `sk_full` [V computed] | Lemma coverage at that many lemmas, SNK spoken (reference only) [V computed] |
|---|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | 67.5% | 81.9% |
| A2 | 1,001–2,000 | ~2,000 | 73.6% | 87.1% |
| B1 | 2,001–3,000 | ~3,000 | 76.8% | 89.7% |
| B2 | 3,001–5,000 | ~5,000 | 80.6% | 92.5% |
| C1 | 5,001–8,000+ | ~8,000+ | 84.0% | 94.7% |
| C2 | 8,001–12,000+ | ~12,000+ | 86.7% | 96.2% |

Form coverage is a floor: one Slovak lemma has many forms, so lemma coverage at the same count is
much higher, as the SNK spoken column shows. The SNK figures are facts about that corpus, cited for
calibration; the list itself is not stored, shipped or used to set ranks.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.sk.bandEdges`:
`[500, 1000, 2000, 3000, 5000, 8000, 12000]`, the same as French [V-doc:
`ios/Okiri/Models/TargetLanguageConfig.swift`, the French config], because the targets are the
same. No Slovak config exists yet (runtime gate R1, R2).

---

## Lessons and feed

**How the bands are delivered** (review B4) *(judgement)*: concepts own only part of each band
(`everyday-vocab` about 300 lemmas at A1; the themed sets about 460 at A2, 250 at B1, 610 at B2,
and unsized sets at C1–C2). The rest of each band is taught by the frequency stream, not by
concepts: feed tap-to-learn and per-lemma spaced recall, in rank order. It counts toward the
learner's receptive lemma estimate (the map's cumulative targets), **not** toward level-up, which
counts concepts only (D8).

**Vocabulary concepts and their bands** [V-doc: `docs/curriculum/notes/sk.md`, the Form lines]:
- A1: `everyday-vocab`, `common-adjectives`, `common-verbs` ranks 1–1,000; `family-vocab` mostly top
  2,000; `home-vocab`, `colors-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab` top 3,000;
  `clothing-vocab`, `jobs-vocab` top 5,000; `numbers-time`, `numbers-and-noun-forms`,
  `telling-the-time`, `days-months-seasons` pinned.
- A2: `shopping-money-vocab`, `daily-routine-vocab` top 3,000; `travel-transport-vocab`,
  `health-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab` top 5,000;
  `nature-and-animals-vocab` top 8,000; `diminutives` within the top 3,000; `vediet-and-poznat` and
  `holidays-and-customs-vocab` pinned.
- B1: `work-and-study-vocab`, `technology-internet-vocab`, `false-friends` top 5,000;
  `housing-vocab` top 8,000; `everyday-admin-vocab` pinned; `everyday-slang-and-loans` from pool
  captions.
- B2: `news-and-media-vocab` bands 3,001–5,000 plus headline pins (no cleared written list exists);
  `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`,
  `arts-culture-vocab` 3,001–8,000; `word-building` families of the top 5,000;
  `regional-lexical-variation` from tagged pool captions.
- C1: `academic-lexicon` bands 5,001–8,000 plus pins; `synonym-precision` 5,001–12,000;
  `proverbs-and-references` pinned; `colloquial-lexicon` from pool captions.
- C2: `connotation-and-nuance` 8,001–12,000+; `rare-and-literary-lexicon` beyond 12,000.

**Feed:** clips are ranked by the share of their lemmas in the learner's known bands; up to a few
unknown lemmas per clip are pre-taught from the stream before the clip *(judgement, as French)*.
Czech-tagged tokens never count as unknown Slovak lemmas; they feed `czech-in-slovak-life`.

---

## Checks

- **Counts recomputed today** from `sk_full.txt`: 750,446 lines, 50,858,874 tokens [V computed];
  the form ranks and coverage figures above are the author's, reproduced by reviewer B on the same
  day [V-doc: `docs/curriculum/reviews/sk.md`, Reviewer B].
- **Cross-check internal:** the SNK spoken lemma list (coverage column above), used only for
  calibration until JÚĽŠ SAV gives terms (map judgement call 15).
- **Known data problems:** dubbing bias (foreign realia over Slovak life), Czech forms in files
  labelled Slovak (low, filtered), missing diacritics in some subtitles (restored or dropped), chat
  forms under-represented.
- **To compute after the Stanza step:** the Okiri lemma coverage curve, tagged [V computed] when run.
