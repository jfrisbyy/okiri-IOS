# Languages B: handover (session 8, 24-hour push)

Branch `claude/p24-langs-b`, 9 December 2026. For the owner. Short version first; details below.

**How to read row references.** "pl 10" means row 10 of the Disagreement log in
`docs/curriculum/reviews/pl.md`. "pl C3" means row C3 of that file's "Post-migration check
(reviewer C)" table. "map call 12" means item 12 of "Judgement calls to verify" in the language's
map, `docs/curriculum/<code>.md`.

---

## 1. Summary

**What was done, for 28 languages:** pl cs sk hr ru el tr ja ko zh hi ar id ms vi tl ceb sw ln ht
jam pcm so tw kea ha am zu.

1. **Author.** An AI agent extended each existing A1–C2 concept map against a completeness
   checklist and wrote notes.
2. **Two reviewers.** Two separate AI reviewers checked each language without seeing each
   other's findings. Reviewer A looked at linguistic accuracy. Reviewer B looked at teaching
   order and completeness.
3. **Resolver.** A third AI agent applied or rejected each finding and logged every disagreement.
4. **Migration.** The files were moved to the shared standard (`docs/languages/STANDARD.md`):
   five files per language (map, notes, phonology, frequency plan, reviews), each with a gate
   block that the acceptance suite reads.
5. **Reviewer C.** A fourth AI pass checked only the material the migration added, which
   reviewers A and B never saw (new concepts, new Use and Pitfalls lines, IPA tables, changed
   frequency sources).

**Who checked it.** AI only. **No native speaker and no linguist checked anything, in any
language.** Most language facts carry the tag [I] ("from the model's knowledge, not read at a
source"). The reviews make the uncertainty visible; they do not remove it.

**Result (acceptance suite, run 9 Dec 2026):**
- **Curriculum gate C1–C6: passes for all 28.** (C1 map valid, C2 map complete, C3 notes, C4
  phonology, C5 frequency licence, C6 reviewed.)
- **Runtime gate R1–R7: fails for all 28.** Nothing is wired yet. No language is learnable or
  configured. This is expected for this push.

Command: `python3 ios/tools/languages/acceptance.py --lang pl cs sk hr ru el tr ja ko zh hi ar id
ms vi tl ceb sw ln ht jam pcm so tw kea ha am zu`.

---

## 2. Per-language table

**Columns.**
- *Concepts*: rows in the map's ```` ```concepts ```` blocks (matches `validate.py`).
- *Added*: concepts added this session. **Approximate**: current count minus the pre-session
  total in `docs/curriculum/README.md`, which matches the "before" figure the maps state in their
  revision notes where they state one.
- *Share-alike*: whether the primary's licence requires derived files to carry the same licence.
- *A / B / C*: findings by reviewers A, B and C. *Owner*: Disagreement-log rows with status
  `owner` (+ reviewer C rows marked owner). Every log row is closed for the gate (`open: 0`);
  "owner" means it waits for you or a later check.
- *Runtime fails*: every language fails R1 (device config), R2 (server config), R3 (lexicon) and
  R7 (proving content). The column lists only the extra failures. R4 = no ElevenLabs voice
  language, R5 = no speech-recognition route, R6 = too few seed channels or news outlets.

| Code | Concepts | Added (≈) | Frequency primary | Licence | SA | A | B | C | Owner | Runtime fails beyond R1 R2 R3 R7 |
|---|---|---|---|---|---|---|---|---|---|---|
| pl | 226 | 10 | FrequencyWords 2018 (OpenSubtitles) | CC-BY-SA-4.0 | yes | 15 | 14 | 20 | 11 + 1 | – |
| cs | 225 | 11 | Czech National Corpus SYN2015 lemma list | CC-BY-4.0 | no | 20 | 14 | 7 | 15 + 1 | – |
| sk | 229 | 25 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 12 | 10 | 6 | 10 | R5 |
| hr | 232 | 21 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 16 | 13 | 11 | 13 | R5 |
| ru | 246 | 18 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 19 | 13 | 7 | 15 | – |
| el | 241 | 21 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 16 | 10 | 5 | 14 + 1 | R5 |
| tr | 240 | 16 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 13 | 13 | 9 | 16 + 1 | – |
| ja | 267 | 28 | wordfreq 3.1.1 | CC-BY-SA-4.0 | yes | 14 | 11 | 8 | 12 | – |
| ko | 263 | 44 | FrequencyWords 2018 (NIKL list demoted) | CC-BY-SA-4.0 | yes | 10 | 13 | 9 | 14 | R5 |
| zh | 257 | 25 | wordfreq 3.1.1 | CC-BY-SA-4.0 | yes | 16 | 14 | 22 | 11 | R5 |
| hi | 228 | 27 | wordfreq 3.1.1 | CC-BY-SA-4.0 | yes | 16 | 12 | 12 | 12 | – |
| ar | 238 | 27 | MASC speech corpus transcripts | CC-BY-4.0 | no | 13 | 10 | 11 | 12 | R5 |
| id | 222 | 20 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 14 | 15 | 8 | 12 | – |
| ms | 219 | 20 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 18 | 13 | 10 | 5 | R5 |
| vi | 221 | 21 | FrequencyWords 2018 | CC-BY-SA-4.0 | yes | 20 | 13 | 11 | 11 | – |
| tl | 217 | 15 | FLEURS `fil_ph` transcripts | CC-BY-SA-4.0 | yes | 16 | 11 | 13 | 12 (+1 mirrored) | – |
| ceb | 210 | 10 | FLEURS `ceb_ph` transcripts | CC-BY-SA-4.0 (cautious) | yes | 13 | 11 | 6 | 9 (+1 mirrored) | R5 |
| sw | 221 | 10 | Swahili Wikipedia dump | CC-BY-SA-4.0 | yes | 16 | 13 | 9 | 12 + 1 | – |
| ln | 218 | 11 | WAXAL `lin_asr` transcripts | CC-BY-SA-4.0 | yes | 8 | 12 | 8 | 15 | – |
| ht | 197 | 14 | VOA Kreyòl news | public-domain | no | 12 | 13 | 14 | 17 | R4 |
| jam | 189 | 7 | Patwa Wikipedia dump | CC-BY-SA-4.0 | yes | 15 | 14 | 11 | 8 | R5 |
| pcm | 187 | 5 | UD_Naija-NSC spoken treebank | CC-BY-SA-4.0 | yes | 16 | 15 | 15 | 12 | R4 R5 R6 |
| so | 219 | 13 | FLEURS `so_so` transcripts | CC-BY-SA-4.0 | yes | 14 | 10 | 10 | 14 | – |
| tw | 206 | 11 | WAXAL `aka_asr` transcripts | CC-BY-4.0 | no | 16 | 14 | 14 | 12 | R4 R5 |
| kea | 190 | 11 | FLORES-200 `kea_Latn` text (as in FLEURS) | CC-BY-SA-4.0 | yes | 10 | 11 | 12 | 10 | R4 R5 R6 |
| ha | 210 | 13 | FLEURS `ha_ng` transcripts | CC-BY-SA-4.0 | yes | 13 | 9 | 13 | 11 + 3 | – |
| am | 219 | 10 | FLEURS `am_et` transcripts | CC-BY-SA-4.0 (cautious) | yes | 15 | 14 | 15 | 14 + 1 | R5 |
| zu | 216 | 19 | FLEURS `zu_za` transcripts | CC-BY-SA-4.0 (cautious) | yes | 19 | 12 | 15 | 16 | – |

Notes on the table:
- "Cautious" (ceb, am, zu): the FLEURS card says CC BY 4.0, but FLEURS transcripts are FLORES-200
  sentences, and the FLORES README says CC BY-SA 4.0. The lead set the stricter reading for
  consistency; counsel decides (lead note at the end of each of those review files).
- R6 detail: pcm has 8 channels but 1 news outlet; kea has 4 channels but 1 outlet (2 needed).
- Total concepts across the 28: 6,253.

---

## 3. Owner decisions, by theme (deduplicated)

Each line: **the decision**, then the languages, then where it is recorded.

### 3.1 Licences and lawyer questions

1. **Which licence governs FLEURS transcripts: the card's CC BY 4.0 or FLORES-200's CC BY-SA
   4.0?** Files currently assume BY-SA (share-alike) to be safe. Languages: ceb, am, zu, ha, so,
   kea, tl. Recorded: ceb D14 and C3; ha C12; so 11; kea O6; tl D6; lead notes in reviews/ceb,
   am, zu.
2. **May a rank table derived from a share-alike list ship in the app bundle, or stay
   server-side only?** ("Case A" server-side vs "case B" bundled.) Affects every FrequencyWords,
   wordfreq, Wikipedia and FLEURS primary. Languages: pl sk hr ru el tr ja ko zh hi id ms vi sw
   jam ln so kea ha am zu tl ceb. Recorded: pl 10; sk 8; cs 13; el O7; tr O7; ja D7; zh D15; vi
   14; id O1 (upstream subtitle rights).
3. **FineWeb-2 (ODC-By 1.0): is a derived lemma table a "Produced Work" or a "Derivative
   Database", and what does Common Crawl's terms of use require?** Only matters if FineWeb-2
   becomes a primary again. Languages: sw, kea, so (also ht, ar as companion). Recorded: sw 13;
   kea O6; so 11.
4. **Read the Leipzig Corpora Collection terms (a person, in a browser).** Every file keeps
   Leipzig out of use until then. Languages: pl sk ru el tr ko vi id tl ceb sw ht pcm so ha am
   zu. Recorded: pl 12; sk 9; ru D12; el O5; tr O8; ko D17; vi 14; id O2; tl D10; ceb D11; sw
   17; ht O7; pcm 12; so 14; ha O4; am O8; zu O5.
5. **Other licences not yet read; nothing from them is used until read.**
   - pl: NKJP archive file, tagger models (pl 12).
   - sk: SNK commercial terms, Stanza Slovak weights (sk 9).
   - cs: ORTOFON/ORAL commercial licence, Simplemma data (cs 13).
   - ru: OpenCorpora data behind `pymorphy3-dicts-ru`, believed CC BY-SA 3.0 (ru D11).
   - tr: METU Turkish corpus commercial terms (tr O8).
   - zh: two sources not read (zh D16).
   - ja: sources never checked (ja D14).
   - pcm, sw, tw: Common Voice terms on Mozilla Data Collective (pcm 12; sw 17; tw 14).
   - sw: HCS 2.0 needs a paid ELRA licence; buy or drop (sw 14).
   - tw: WAXAL Akan metadata lists both CC BY 4.0 and CC BY-SA 4.0 (tw 13); MasakhaPOS excluded
     as NonCommercial (tw 14).
   - am: HornMorpho is GPL-3.0; server-only use needs a legal check, as for CAMeL (am O5;
     `docs/writing-systems.md` §6 owner item 5).
   - zu: foma licence before bundling ZulMorph; 73 African Storybook books with no licence
     string; Doke and Vilakazi tone data is all rights reserved (zu O5, O7).
   - hi: Stanza Hindi model kept to evaluation only (hi O7).
6. **Frequency primary versus the language briefs.** The briefs say Okiri's own caption pool is
   the primary. The files use a public list as an interim primary and swap roles when the pool
   reaches about 2M words (5M characters for ja). Confirm, and confirm the switch-over size.
   Languages: pl cs sk ru el tr ja zh hi id ms ha so. Recorded: pl 8; cs 8; sk 5; ru D18; el O7;
   tr O7; ja D7; zh D8; hi O6; id O12; ms 7; ha D4, O2; so 17.

### 3.2 Changes to the standard's licence set

1. **Add `ODC-By-1.0` to the allowed `primary_licence` set** (STANDARD.md §2.4). It allows
   commercial use and has no share-alike. Because it is missing, the migration demoted FineWeb-2
   (the only sizeable licence-clear web text for several small languages) to a cross-check or
   companion. If added, session 8 can restore FineWeb-2 as primary. Languages: ceb, sw, jam, kea,
   tl, ha, am, ht, ar. Recorded: `docs/plan-24h-status.md` (request to session 7); ha M1; am M1;
   sw 20; jam 11; ceb D10; tl D6; kea O9; ht O12; ar OW13.
2. **Add `KOGL-1`** (Korea Open Government Licence type 1: commercial use with attribution). The
   NIKL Korean learner list moved from primary to companion only because the set lacks it. ko.
   Recorded: ko D22; `docs/plan-24h-status.md`.
3. **Add `CC-BY-2.5-ZA`** (the NCHLT Zulu corpus licence: commercial use with attribution). NCHLT
   was demoted to companion for this reason only. zu. Recorded: zu M1.

### 3.3 Level placements that cannot be checked without the reference inventories

The placements are AI judgement. No reference syllabus was opened. Decide whether to accept them
or have a later pass read the named inventory.

- **pl**: dates at A1/A2, `two-way-prepositions` at B1 (pl 3, 4; map call 12). Reference: PRG,
  PSO.
- **cs**: `two-way-prepositions`, `reflexive-svuj`, dates, other AI placements (cs 1, 2, 3, 12).
- **sk**: `telling-the-time` at A1; A2 load (sk 2, 3).
- **hr**: all placements [I]; `future-ii-in-clauses` at A2 (hr O1, D9). Reference: *Hrvatski B1*,
  Croaticum syllabi.
- **ru**: aspect and futures at A1 vs A2; participles at B1 vs B2; spoken clock times (ru D2, D3,
  D15). Reference: TRKI.
- **el**: aspect at A2 (el D9, O3). Reference: CGL.
- **tr**: A1 load and four re-level candidates (tr D4, D12, O4). Reference: Ortak Metin, TYS,
  Maarif, *Yedi İklim*.
- **ja**: `additive-dake-de-naku` at B1; JLPT-to-CEFR mapping not used; level load (ja D3, D8,
  D9).
- **ko**: `-기 위해(서)` at B1; seven B1 rows labelled ISC level 2 (ko D3, D4, D15).
- **zh**: new A2 concept may move to B1; existential sentences at B1 (zh D3, D9).
- **hi**: placements against a learner curriculum (hi O3); the A1 chunk route (hi O10).
- **ar**: A1 78 and A2 52 concepts (ar OW5).
- **id, ms**: UKBI/BIPA placements; `kena-passive` level (id O4; ms 4, 5).
- **vi**: KNL descriptors (vi 11).
- **ht**: clause-final *ye* as an A1 chunk; `sentence-final-particles` C1 → B1 (ht L1, O6).
- **pcm, so**: simple relatives kept late, with `late:` (pcm 3; so 18).
- **tw**: is the past at A2 in a US university syllabus; `quantifiers-tw` at A2 (tw 1, 17).
- **ln**: finer pasts held at B2 recognition (ln L16).
- **am**: level order against a published learner sequence (am O2).
- **zu**: "not yet" produced at A2 (zu O12). Reference: CAPS FAL/SAL.
- **kea**: rows not reordered so prerequisites come first (kea O4).

### 3.4 Recognition-only concepts and the FE-21 exemption

**Decision:** grant the FE-21 exemption so that recognition-only *grammar* concepts can count
for level-up, and put each language's recognition-only ids in `recognitionOnlyIds` when it is
wired. Without this, those concepts can never be mastered.

| Lang | Ids needing the exemption or the list | Recorded |
|---|---|---|
| pl | 2 grammar concepts | pl 11 (map call 18) |
| cs | 3 grammar concepts | cs 14 |
| sk | flag declared in the map header | sk 12 |
| hr | 16 descriptions marked "recognition only" | hr O2 |
| ru | list plus `ConceptTaxonomy.recognitionOnlyIds` | ru D9 |
| el | 7 ids, 2 need FE-21 | el O1 |
| tr | `strong-language-awareness`, `code-switching-recognition` | tr O1 |
| ja | `headline-grammar-recognition`, `classical-japanese-recognition` | ja D13 |
| ko | 7 profile-R ids | ko D14 |
| zh | 10 ids | zh D7 |
| ms | `pronoun-clitics-ku-mu`, `classical-sentence-markers`, `classical-malay-reading` | ms 9 |
| tl | `instrumental-ipang`, `deep-affixation-recognition`, `regional-tagalog-recognition`, `archaic-literary-forms` | tl D9 |
| ceb | the four `-ceb` equivalents of the tl list | ceb D2, D12 |
| sw | `general-relative`, `positional-and-contactive-extensions`, `classical-and-poetic-morphology`, `dialect-morphology-recognition` | sw 12 |
| ln | 15 ids (map §12 item 1) | ln L13 |
| ht | recorded for the FE-21 owner | ht O3 |
| pcm | `deep-naija-recognition` | pcm 13 |
| so | 12 ids; FE-21 for `alliteration-and-verse-forms`, `maay-and-benaadir-recognition` | so 13 |
| tw | `akuapem-variant-recognition`, `biblical-and-literary-forms-recognition` (+2 if the tone-free route is rejected) | tw 12 |
| ha | 14 ids | ha O6 |
| am | 11 ids | am O6 |
| zu | `izibongo-and-poetic-language`, `archaic-and-literary-forms-zu` | zu O4 |

Related: **what counts as a "productive use" for grammar** (for example a tile-order headline
item) needs one definition from the FE-21 owner (zu O14). Whether two jam concepts and pcm
`deep-naija-production` count for level-up is also open (jam 5; pcm 6).

### 3.5 Category convention for script and typing concepts

**Decision:** one category for script-teaching and keyboard-typing concepts across all maps.
Today they differ:
- *pronunciation*: pl, cs, sk, hr, vi, ko, am (typing and script concepts);
- *grammar*: ru, el (script track), ar (`msa-spelling-rules`), ha (`typing-hooked-letters-ha`).

Pronunciation concepts do not count for level-up; grammar ones do. Recorded: pl 14; cs 6; sk 11;
hr D11, O4; ru D17; el O6; vi 17; ar OW7; ha O9.

Related category questions: pl `wiedziec-znac-umiec` as vocabulary or grammar (pl C3); tl
`interjections-tl` as vocabulary (tl D12).

### 3.6 Mastery and feed evidence

**Decision:** accept the per-category default mastery rules (one convention mapped onto
`MasteryRule`) until concept-specific frames are written with the lesson content (session 6).
The feed cannot yet prove long-writing, scene or Say-it concepts; until it can, only the lesson
path proves them. Languages: nearly all. Recorded: pl 6; cs 16; sk 4; ru D5, D6; el D6; tr D6,
O2; ja D6, D11; ko D8, D18; zh D6; hi O5; ar OW4; id O10; ms 6; vi 19; tl D5; sw 9; ln L9, L14;
ht L6, O11; jam 6; pcm 9; so 7; tw 9; ha O7; am O3, O9; zu O10.

Generic Pitfalls lines: el, tr and tl phrasing and register entries use one template line or
register text, not concept-specific learner errors. Decide whether bespoke Pitfalls are written
before content (el C5; tr C9; tl D15 and C12).

### 3.7 Reading aids, display and grading policies

- **vi tone marks:** pick the display style (old *hòa* or new *hoà*) and the *i*/*y* variants;
  grading accepts both. Tone in spoken answers is matched tone-insensitively for counted
  concepts, with tone feedback separate. (vi 13, 15, 18; `docs/writing-systems.md` §6 owner 1.)
- **so:** acute accent on the high-pitched vowel on cards only, or audio only (so 15).
- **kea:** plain ALUPEC in running text, accents only on cards (kea O3).
- **ht:** accent leniency at A1 for heritage learners; reading-gate base set (ht O9, O5).
- **tw:** keep the pitch line on cards; when to fade it (tw 17).
- **ha:** whether formal tasks require hooked letters at A1; when the sound line fades; whether
  its tone marks may be scored later (ha O5, O9; writing-systems §6 owner 3).
- **zu:** tone on pronunciation cards from reference audio, since Doke/Vilakazi cannot be copied
  (zu O7).
- **hi:** accept both learner-gender forms without a setting; accept h-coloured vowels and nukta
  sounds either way on the pronunciation card (hi O8, O9).
- **el:** grader accepts both spellings of τον/έναν (el D2).
- **ru:** кофе as neuter accepted with a note, or marked wrong in formal tasks (ru D13).
- **Tone and pitch scoring:** no pitch scoring until validated; tone items use caption audio,
  not TTS (sw 7, 16; ln L17; hr O8; tr O10 50-item TTS acceptance list).

### 3.8 Content and editorial sensitivity

- **Strong language:** when learners may meet it (feed rule vs an earlier recognition-only
  concept). tr D7, O5; ceb D5; pcm 16; am O8. el: never in Kids (el O9).
- **Religion, taboo and politics:** glosses pass the brief §6 editorial policy; some concepts
  stay on the never-auto list. ru D16; hi O13; ar OW10; id O7; zh D13 (taboo list).
- **Framing:** Japanese gendered speech as "choices, not rules" (ja D15).
- **What counts as a label vs an invented sentence** (short fixed formulas kept): cs 7; tr D5;
  tl D4; so 4; tw 6; ar OW8.

### 3.9 Native review and unchecked [I] facts

**Decision:** accept AI-only status for now, or fund one check (a native reviewer or a paid
linguist, as am and zu propose). Many grammar corrections rest on the model's memory and should
be read at a source before content is written on them. Recorded (examples): el O11; tr O9, O12;
ja D16; ko D20; ar OW11; vi 10, 12; id O5, O6, O11; tl D8; hr O6; sk 7; ru D10; zh D13; ht O1,
O8; kea O1, O8; ln L20; pcm 11, 14; so 10; tw 10; ha O1; am O1, C15; zu O1, O11.

### 3.10 Tooling and index updates (outside this session's files)

- **`docs/curriculum/README.md`**: update every count and the recognition-only lists (section 4
  below gives the numbers). Recorded in every review file (for example pl 13, ha O8, zu O3).
- **`docs/languages/<code>.md`** briefs: stale counts and some stale wording (cs 18; el O2 "MIT";
  tr O3; ms 7; zh D11; vi 16).
- **Prerequisite edges** removed or kept against the "no edits" rule: ko D6; zh D5; ar OW3; hi
  O4; zu O8; tw 5; ln L3, L6; am D3, D4. Confirm.
- **Small checks still to run:** cs 15 (re-ranking pilot); ru D7 (commit coverage script); hr O5
  and id O3 (lemma yield); ja D2 (`non-latin-foundation.md` exclusion).

### 3.11 Writing-system decisions (`docs/writing-systems.md` §6)

1. Vietnamese tone-mark display style (see 3.7).
2. Arabic digits in Okiri's own text: Western (current choice) or Arabic-Indic.
3. Hausa hooked letters at A1 in formal tasks (see 3.7).
4. Croatian *dž*/*đ* leniency.
5. Amharic as wave 6e, with the HornMorpho GPL-3.0 legal check.

Also: Egyptian Arabic house spelling is undecided (ar OW9); Somali Osmanya and Wadaad's writing
as culture notes only, or a C2 recognition concept (so 16).

### 3.12 Per-language appendix: items not covered above

- **pl**: native-language errors for the remaining A2–C2 grammar entries (pl 7); spelling-norm
  details to cite from RJP and PWN (pl 9).
- **cs**: keep the three-layer model as a teaching simplification (cs 10); standard status of
  forms [I] (cs 11); yes/no intonation called "Bohemian", regional or general unknown (cs C7).
- **hr**: sound-change rule order (hr D5); phone numbers wording (hr D8); *se je* and *si* (hr
  D10).
- **ru**: address nouns for strangers, produce or recognise (ru D14).
- **el**: nonverbal "no" (el D3).
- **ko**: `cando.b2.phonology` served by one recognition concept (ko D9); international age
  (ko D19); native-language error coverage (ko D12).
- **hi**: spoken *ne* variation (hi O2).
- **id**: keep `yang-clefts-and-fronting` aligned with ms (id O9).
- **vi**: *biết* vs *quen* (vi 21).
- **tl**: clitic order hedged (tl D7); *sala* stress set removed (tl D14).
- **ceb**: object form after *wala* (ceb D4); enclitic order (ceb D7).
- **sw**: can the feed judge particle stance (sw 2); LX-8 lemmatiser rules (sw 15); confusable
  verbs list unchecked (sw C9).
- **ln**: *lobí*/*lelo*, *yango*, *te*/*ete* (ln L10, L11); yes/no answers (ln L15); MMS outputs
  (ln L12); conversation data (ln L21); radio-free ranking (ln L7).
- **ht**: determiner forms and V15/VD07 checks before content (ht L2, O2); clips fallback
  sources (ht L10); spoken inventories (ht O10).
- **jam**: can/can't pitch cue (jam 3); sentence-initial *a* (jam 4); single-concept can-dos
  (jam 10).
- **pcm**: *abi* as "or" (pcm 4); habitual *kin* left out (pcm 15); band concepts vs the
  vocabulary model (pcm 7).
- **so**: *ayaa*/*baa* ratio (so 2); Leipzig by ordinary means only (so 14); A1–A2 hand-pinned
  until pool transcripts exist (so 12).
- **tw**: production evidence for phonology B1–C2 (tw 11); Fante filter and prefix analyser
  (tw 16).
- **kea**: closed *a* / open *á* contrast (kea O2); spelling-folding table (kea O7).
- **ha**: *dan*/*ɗan* not a confirmed minimal pair (ha C6); **plural after numbers listed as an
  error, possibly wrongly: a grading risk** (ha C10).
- **am**: spoken check columns not counted (am D5); WAXAL protocol (am O4).
- **zu**: ZulMorph wrapper (zu O2); band freeze and domain weights (zu O6); residual-lemma
  concepts (zu O9); *yiza* (zu O13); *bh* phonation (zu O15).

---

## 4. Cross-cutting findings worth knowing

- **FrequencyWords is subtitle-based.** It comes from OpenSubtitles 2018, mostly translated
  films. It under-ranks local realia, chat forms and spoken or colloquial forms, and contains no
  words after about 2018. wordfreq is frozen around 2021. Both are interim; Okiri's caption pool
  is meant to replace them (for example `frequency/pl.md` Checks, `frequency/id.md`,
  `frequency/sk.md`).
- **FLEURS is FLORES-200 text read aloud.** It is translated news and travel prose, not
  conversation. The FLORES README says "FLORES-200: CC-BY-SA 4.0", while the FLEURS card says CC
  BY 4.0. Files now take the stricter reading (share-alike) until counsel decides.
- **Small-language primaries are tiny.** With ODC-By excluded from the licence set, several
  primaries are only 30k–50k words: zu about 30k, am about 32k, kea about 42k, so about 45k, tl
  about 48k, ceb about 49k, ha about 48k. pcm is about 91k (UD treebank), jam about 165k
  (Wikipedia). A1–A2 vocabulary in these languages relies on hand-pinned lists.
- **The share-alike question is everywhere.** 24 of 28 primaries are share-alike. Only cs (CC
  BY), ar (CC BY), tw (CC BY) and ht (public domain) are not.
- **AI reviewers found real errors.** Reviewer C alone found errors in material that had passed
  the migration (for example pl C4 misreported a source; ha C10 a possible grading error). Expect
  more in content written on [I] facts.
- **Four languages have no ElevenLabs voice language** (ht, pcm, tw, kea) and 13 have no
  speech-recognition route (sk hr el ko zh ar ms ceb jam pcm tw kea am).
- **Index files carry stale counts.** `docs/curriculum/README.md` and `docs/languages/<code>.md`
  still show the pre-session totals. Correct counts (A1/A2/B1/B2/C1/C2 = total):

| Code | README / brief says | Correct |
|---|---|---|
| pl | 216 | 61/46/45/33/24/17 = 226 |
| cs | 214 | 60/46/46/32/24/17 = 225 |
| sk | 204 | 60/53/46/29/24/17 = 229 |
| hr | 211 | 60/52/45/30/27/18 = 232 |
| ru | 228 | 67/53/46/36/27/17 = 246 |
| el | 220 | 71/46/48/34/25/17 = 241 |
| tr | 224 | 65/47/49/36/26/17 = 240 |
| ja | 239 | 77/61/56/33/24/16 = 267 |
| ko | 219 | 69/60/52/42/23/17 = 263 |
| zh | 232 | 71/64/51/32/23/16 = 257 |
| hi | 201 | 71/48/43/29/21/16 = 228 |
| ar | 211 | 78/52/40/30/22/16 = 238 |
| id | 202 | 55/46/47/34/24/16 = 222 |
| ms | 199 | 57/49/42/31/24/16 = 219 |
| vi | 200 | 58/52/43/29/23/16 = 221 |
| tl | 202 | 55/53/43/28/22/16 = 217 |
| ceb | 200 | 54/48/41/28/22/17 = 210 |
| sw | 211 (README only) | 51/46/42/37/28/17 = 221 |
| ln | 207, "fails validate.py" (README only) | 47/44/37/43/29/18 = 218, passes |
| ht | 183 (README only) | 46/44/38/30/24/15 = 197 |
| jam | 182 | 48/37/38/26/24/16 = 189 |
| pcm | 182 | 48/38/35/27/23/16 = 187 |
| so | 206 | 55/51/41/31/24/17 = 219 |
| tw | 195 | 53/46/39/29/23/16 = 206 |
| kea | 179 | 51/37/37/27/22/16 = 190 |
| ha | 197 | 53/47/38/31/24/17 = 210 |
| am | 209 | 71/48/36/27/21/16 = 219 |
| zu | 197 | 53/48/45/30/23/17 = 216 |

sw, ln and ht have no `docs/languages/<code>.md` brief. The recognition-only lists in the README
also need the ids from 3.4.

---

## 5. Next steps

### 5.1 Wiring behind the gate (not learnable)

"Behind the gate" means configured but hidden from learners. All 28 pass the curriculum gate, so
all may be wired.

1. **R1: device config.** Add a `TargetLanguageConfig` per language in the `gated` list (not
   `shipped`), with the script fields from `docs/writing-systems.md` §3.1 (G14).
2. **R2: server config.** Add each to `CONFIG.gatedLanguages` with the same code, tokenizer id,
   region and band edges (band edges are in each `frequency/<code>.md`, Targets and bands).
3. **R3: lexicon.** Session 4 runs `seed_lexicon.sh` from the frequency plans; respect the
   share-alike and server-side rules in each plan.
4. **R5: speech routes.** Add `CONFIG.speak.routing` entries for the 13 languages without one.
   R4 (no ElevenLabs voice) for ht, pcm, tw, kea needs another voice source or stays failing.
   R6: find a second news outlet for pcm and kea.
5. **R7: proving content.** Author concept content or a starter set (session 6), using the notes
   files as input and starting with A1–A2.
6. Run `acceptance.py --require-wired` after wiring.

### 5.2 Writing-system gaps, by priority (`docs/writing-systems.md` §4)

Top ten by launch impact:
1. **G1** diacritic-only differences grade as correct (vi blocker; tr pl cs sk hr el ht ha tw).
2. **G3** backend tokenisers cut words at combining marks (hi blocker; ar).
3. **G4** tap targets come from spaces (ja zh blocker; vi ar am zu).
4. **G5** no text language tag (ja zh blocker).
5. **G6** Codex script-teaching caps ko/ru learners at A1 (blocker on merge; 0.25 day).
6. **G7** no right-to-left support (ar blocker; 5–8 days).
7. **G8** no reading-aid (ruby, romanisation) rendering (ja zh blocker; others major).
8. **G2** locale-blind casing (tr).
9. **G10** no keyboard detection or key rows (ha tw and Latin-diacritic languages).
10. **G14** no script profile in config (all; prerequisite for the rest).

Then G9, G11–G13, G15–G17 (major or per-language blockers), and G18–G20 (minor).

### 5.3 What a later pass should verify first

1. **Grading risks.** Facts a grader would act on: ha plural after numbers (ha C10), Polish
   numeral agreement (fixed, still [I]), vi tone handling, ht determiner forms (ht O2), kea
   blocked forms (kea O1).
2. **Licence answers** that change what ships: FLEURS/FLORES, share-alike bundling, ODC-By,
   KOGL-1, CC-BY-2.5-ZA, then Leipzig.
3. **A1–A2 grammar resting on [I]** in the languages with the fewest written sources: ha, am, zu,
   kea, ln, tw, so, pcm, jam. Read the named grammar at the page (Newman or Jaggar for ha; Leslau
   for am; Poulos and Msimang or Doke for zu).
4. **Level placements** against the reference inventories named in 3.3, starting with the
   largest languages (ru, tr, ja, ko, zh, pl).
5. **Index files** (section 4 table), which is quick and removes confusion for other sessions.
