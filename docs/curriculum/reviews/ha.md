# Hausa (ha): reviews and disagreement log

```gate
language: ha
reviewer_a: workflow reviewA:ha 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:ha 2026-12-09 (pedagogy, completeness, evidence and licence)
resolver: workflow resolver:ha 2026-12-09; migration to STANDARD.md by session 8 on 2026-12-09
independent: yes
findings_a: 13
findings_b: 9
applied: 22
rejected: 0
owner_rows: 11
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 2
evidence_tags_upgraded: 2
evidence_claims_corrected: 1
q2_check: 4 sampled, 0 errors, upgrades stand
```

**What was reviewed.** `docs/curriculum/ha.md` (the map) and `docs/curriculum/notes/ha.md` (the
interim notes: per-concept blocks, completeness check, pronunciation notes and frequency plan),
as the author left them on 9 December 2026: 210 concepts, 210 notes blocks, `validate.py` OK.
The interim format was `docs/curriculum/notes/README.md` §4. The same day the files were migrated
to `docs/languages/STANDARD.md` (session 7's standard): the completeness check became the map's
coverage block, the pronunciation notes became `phonology/ha.md` and the frequency plan
`frequency/ha.md`. The reviewers did not see the migrated files; what changed in substance is in
"Post-review changes (migration)" at the end.

**Independence.** Reviewer A (linguistic accuracy) and reviewer B (pedagogy and completeness,
plus evidence tags and the frequency-source licence) were separate workflow agents with no shared
context; neither saw the other's findings. A resolver then judged each finding on its merits.

**AI only.** Both reviewers and the resolver are AI. **No native speaker or Hausa linguist
checked any of this work, and none is promised.** Every grammar correction below comes from the
reviewers' and the resolver's memory of Newman (2000), Jaggar (2001), Cowan and Schuh (1976) and
Kraft and Kirk-Greene [I]. None of those books was opened at the page today. The open items
say which claims matter most.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy and Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver judged each finding on its merits and checked these claims against the repository:
- the `MasteryRule.swift` header (recognition and recall on two days, a productive use for
  grammar, an exemption only through `Concept.productive == false`) [V-doc];
- `ConceptTaxonomy.recognitionOnlyIds` [V-doc];
- the prerequisite rows that B3 and B4 name, in the implementation list;
- the notes' §1 rows for G24, G28, P5 and S3;
- the evidence tags that B6 names;
- the §4.6 wording that B7 quotes.

The resolver did not re-open the FineWeb-2 or ODC-By pages; Reviewer B's re-check of both today
is accepted as reported.

**Result after resolution:**
- `docs/curriculum/ha.md` still has **210 concepts**, and the notes still have **210 blocks**:
  one per id, in map order, each with the map's level and category [V computed, resolver
  script].
- One concept was re-levelled: `statives-ha` moved from B1 to A2. Per-level counts are now
  53/47/38/31/24/17, and the level-up count stays at 190 (46/42/36/29/22/15).
- `python3 docs/curriculum/validate.py docs/curriculum/ha.md` reports OK [V computed].
- No id was renamed or deleted, and no prerequisite was removed.

**Severity.** Neither reviewer raised a **blocker**. The interim verdict was **PASS** (kept
verbatim below), so no blocker had to be resolved in the migration.

---

## Reviewer A (linguistic accuracy)

Reviewer A judged level placements against Newman 2000, Jaggar 2001, Cowan and Schuh's *Spoken
Hausa*, and Kraft and Kirk-Greene's *Teach Yourself Hausa*, all from memory [I]. No official
CEFR-style inventory exists for Hausa. Reviewer A opened no external source and ran
`validate.py` (OK). Overall: good, no blockers; five majors (A1–A5) to fix before content is
written; all corrections are themselves [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `allative-za-ha`, `tone-and-length-in-grammar`, `independent-pronouns-ha` | major | The allative was described as *za* + independent pronoun. Standard Hausa uses the short object-type pronouns (2sg *ka*, not *kai*). The allative is spelled like the future and differs only in tone, which the map never said. The prerequisite pointed to the wrong pronoun set. | applied |
| A2 | map, notes | `negation-ba-ba`, `have-da`, `negation-full-ha` | major | The negative continuous and negative "have" take no final *ba*, but the map and notes imply that every negative closes with *ba*. Negative "have" is *ba* + short pronoun + *da*, not only "negative continuous + *da*". | applied |
| A3 | map, notes | `potential-aspect-ha`, `tone-and-length-in-grammar` | major | The potential differs from the completive by falling tone, not by length (both are long). Its 2f, 1pl, 2pl and 3pl forms (*kya, ma, kwa, sa*) are spelled differently from every positive set, and *sa* is a homograph of the negative-continuous *sa*. | applied |
| A4 | map, notes | `possessive-pronouns-ha`, `genitive-linker` | major | The possessive list mixed two kinds of form. There are two series: -na, -nka … after masculine and plural nouns, and -ta, -rka … after feminine nouns. 1sg -ta (after a feminine noun) looks like 3sg feminine -ta. The typical-error line also got the French transfer the wrong way round. | applied |
| A5 | map, notes | `continuous-aspect`, `verbal-nouns-ha`, `statives-ha`, `location-with-continuous-ha` | major | The A1 continuous needs verbal nouns and statives, which the map placed at B1. Learner courses bring them in alongside the continuous. | applied (in part; remainder logged, see log D1) |
| A6 | map, notes | `ejectives-k-ts`, `implosives-b-d`, `typing-hooked-letters-ha`, `informal-messages` | minor | Hook minimal pairs are real (*kasa*/*ƙasa*, *da*/*ɗa*, *dan*/*ɗan*, *kafa*/*ƙafa*), so accepting plain letters in chat at every level will accept some wrong words. Grading needs a pinned-pair rule. | applied |
| A7 | map, notes | `noun-gender-ha` | minor | The gender rule ran the wrong way. Nearly all feminine nouns end in -a, but many masculine ones do too (*ruwa*, *nama*), and *mace* is feminine without the -a. | applied |
| A8 | map, notes §3 | `f-and-p-variation`, `dialect-lexical-differences-ha` | minor | The f/h dialect direction was partly reversed. Standard has h where western dialects keep f in some words (the word for four), and [ɸ]/[p] is free or social variation. | applied |
| A9 | map, notes §1 and §3 | `alphabet-and-spelling-aloud`, `typing-hooked-letters-ha` | minor | The phonemic glottal stop (the apostrophe in *a'a*, *jami'a*) was missing from the inventory and from the alphabet concept. | applied |
| A10 | map, notes §3 | `two-r-sounds-ha` | minor | The two r's are a retroflex flap and an apical tap/trill. The Spanish advantage was overstated, because the flap is new to Spanish speakers. | applied |
| A11 | map, notes | `tone-and-length-in-grammar`, `relative-completive`, `potential-aspect-ha`, `allative-za-ha` | minor | `tone-and-length-in-grammar` left out the key pairs: general vs relative completive (length), completive vs potential, and future vs allative. | applied |
| A12 | map, notes | `pluractional-verbs`, `common-adjectives`, `numbers-with-nouns-ha`, `yes-no-questions-ha` | minor | Four examples were mismatched. (a) *kashe-kashe* is a noun pattern, not a verb pluractional. (b) *kyau* is an abstract noun, not an adjective. (c) "first" is *na farko*. (d) *ko* also opens questions. | applied |
| A13 | map, notes §3 (now phonology/ha.md) | `question-intonation`, `downdrift-and-tone-in-speech` | minor | Question intonation was vague. The pattern is a raised final high, and a falling contour on a final low, not a generic rise. | applied |

## Reviewer B (pedagogy and completeness)

Reviewer B re-checked on 9 Dec 2026: `validate.py` (OK; all 60 can-dos served); the 210 notes
blocks against the map; the 103 shared ids at their default levels; the FineWeb-2 `hau_Latn`
test-split figures, recomputed from the parquet (5,579 docs, 2,420,415 tokens, 76,605 types);
and the licences at the source [V]: FineWeb-2 README (`license: odc-by` plus Common Crawl ToS),
ODC-By 1.0 §3.1, §4.2, §4.3, the Common Crawl terms, FLEURS (cc-by-4.0), MasakhaPOS (data CC
BY-NC 4.0, code MIT), kaikki (2,010 words) and Common Voice (moved to Mozilla Data Collective).
Overall: sound, the evidence base honest; PASS WITH OPEN ITEMS once B1–B3 are fixed.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | `potential-aspect-ha`, `discourse-particles-ha`, `definite-reference-n-r`, `habitual-kan`, `islamic-everyday-formulas-ha`, `standard-hausa-awareness`, `kunya-and-indirectness`, `respect-and-court-register-ha`, `ideophones-and-intensifiers` | major | Several level-up concepts were described as "recognised first, production not required" but were not on the recognition-only list. `MasteryRule` would then block level-up or force production. | applied |
| B2 | notes | `idiomatic-fluency`, `self-repair-and-restructuring`, `social-meaning-of-variation`, `debate-and-persuasion`, `building-consensus`, `genre-conventions`, `sequencing-a-story`, `introducing-yourself` | major | Mastery evidence was not tied to `MasteryRule`: the two-day rule and recall were missing, and "spoken" was counted as proof. No feed path was named. Several blocks named evidence nobody can grade ("conversation rating", "fluency rating", "discussion items", "debate task", "consensus task", "write in a genre", "6-event spoken story", "unprompted spoken introduction"). | applied (in part; remainder logged, see log D5) |
| B3 | map, notes | `continuous-aspect`, `verbal-nouns-ha`, `likes-and-dislikes`, `want-so`, `imperative-ha`, `subjunctive-ha`, `relaying-the-main-point`, `reported-speech-ce`, `question-words-ha`, `completive-aspect`, `tone-and-length-in-grammar` | major | Several A1/A2 concepts need forms taught later: (a) the continuous needs verbal nouns (B1); (b) likes needs *so* (A2); (c) the imperative's polite subjunctive (A2); (d) the A2 relay uses *ce* (B1); (e) question words and the relative sets (A2); (f) the A1 completive tests the completive/subjunctive contrast (A2). | applied |
| B4 | map, notes | as listed | minor | Prerequisites were missing: `discourse-particles-ha` → `spoken-fillers`, `hedging-and-nuance`, `irony-and-understatement`; `potential-aspect-ha` → `fine-aspect-mood-choice-ha`; `subjunctive-ha` → `polite-requests`; `tone-and-length-in-grammar` → `subjunctive-ha`, `wordplay-and-humour`. | applied |
| B5 | notes §1 (now map coverage block), map, notes | `subjunctive-ha`, `written-cohesion`, `reference-tracking-long-text-ha`, `alphabet-and-spelling-aloud` | minor | Four §1 rows over-claimed coverage. G24 said motion verb + subjunctive was in `subjunctive-ha`, but it was not. G28 named no concept for ellipsis. P5 reading aloud was taught nowhere. S3 was answered with "policy" instead of a concept or an N/A reason. | applied |
| B6 | notes | `person-aspect-complex`, `tone-awareness-ha`, `noun-plurals-ha`, `completive-aspect`, `relative-completive` | minor | Some tags broke the standard: "[V, secondary … via map]" for checks the author did not make today, plus the undefined "[V-att in map]" and "map [M]". All [V] and [V computed] claims that B re-checked held. | applied |
| B7 | notes §4.6 (now frequency/ha.md) | — | minor | The licence conclusion is right. But §4.6 said server-only ranks carry "no obligation", which contradicts the ODC-By §4.3 Produced-Work notice. It also did not address the hook restorer trained on CC BY-SA Wikipedia, or the fact that ODC-By covers the database and not the page copyright. | applied |
| B8 | notes §4.5 (now frequency/ha.md) | `everyday-vocab`, `news-and-media-vocab`, `society-politics-vocab` | minor | The news-heavy FineWeb-2 list replaces the brief's spoken-first ranking, but the "news-only cap" was not operational. FLEURS (48k tokens) is too small to be the fallback primary for the top 1,000. | applied |
| B9 | notes | `home-vocab`, `weather-vocab`, `clothing-vocab`, `alphabet-and-spelling-aloud`, `question-intonation`, `two-r-sounds-ha`, `diphthongs-ai-au`, `tone-and-length-in-grammar` | minor | Required fields were missing. Most vocabulary blocks had no size target and no sound-line field, several pronunciation blocks had no minimal-pair line, and "80% discrimination" did not match the app's earn line (~85%). | applied (in part; remainder logged, see log D6) |

**Counts:** 22 findings (A: 5 major, 8 minor; B: 3 major, 6 minor). Outcomes: **22 applied**
(19 in full; A5, B2 and B9 in part, the remainder resolved in log rows D1, D5 and D6), **0
rejected**, 0 left to the owner as findings. Owner decisions arising from the review are log rows
with status `owner`.

---

## Disagreement log

Every point where the reviewers, the author or the resolver disagreed (D1–D8), every open item of
the interim verdict (O1–O9, now owner rows) and the migration's owner question (M1). Each
`owner` row is also a judgement call in the map (`docs/curriculum/ha.md`, "Judgement calls to
verify", calls 13–22, and call 6 for D3).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Where verbal nouns and statives sit (A5 vs B3a) | Re-level `verbal-nouns-ha` to A2 or state lexical learning at A1; consider statives at A2 | Keep the B1 system, make A1 lexical learning explicit, add `common-verbs` as a prerequisite of `continuous-aspect` | B's option for verbal nouns, A's for statives: `verbal-nouns-ha` stays B1 as the system, A1 learns verbal nouns as words, `common-verbs` → `continuous-aspect`, `statives-ha` moves to A2 | Re-levelling `verbal-nouns-ha` alone would not remove the A1 need | resolved |
| D2 | The potential: forms (A3) and mastery path (B1) | Describe the full set, tone not length | Make it recognition-only or split production into a later concept | Both applied: full set described, recognition only at B1, production in `fine-aspect-mood-choice-ha` (C2) | No conflict; no new id needed | resolved |
| D3 | Plain letters in chat (A6 vs the author's map policy) | Real hook pairs make blanket acceptance unsafe | (no finding) | Plain letters stay accepted except where the plain form is the other word of a pinned pair in that slot; those pairs are tested by listening | Closes a real grading hole; the pairs stay [I] until a dictionary page is read (map judgement call 6) | resolved |
| D4 | Launch frequency primary (B8 vs the author and the brief) | (no finding) | FineWeb-2 acceptable only with an operational news filter and a smaller FLEURS role | Filter and FLEURS role fixed in review; after the migration FLEURS is the primary (M1) and the pool switch-over size stays with the owner | The brief prefers pool transcripts; the switch-over size (≥ 1.5M words) and the news threshold (≥ 20 per million) are *(judgement)* | owner |
| D5 | Mastery evidence depth (B2) | (no finding) | A feed-evidence and lesson-evidence line in every phrasing, register and C1–C2 block | Category defaults in the notes preamble, hand-written lines in the eight named blocks and three more; the migrated **Teach and prove** field holds them | The defaults are countable and match `MasteryRule`; per-entry refinement is content authoring (O7) | resolved |
| D6 | Vocabulary size targets (B9) | (no finding) | A size target and sound-line field in each vocabulary block | Preamble defaults for both, explicit targets where blocks were edited | Same reason as D5; refinement is O7 | resolved |
| D7 | `discourse-particles-ha`: recognition-only or productive (B1) | (no finding) | Recognition-only, or productive evidence at B1 | Productive at B1 for *dai*, *fa*, *to*; the rest produced in `hedging-and-nuance` (B2) and `irony-and-understatement` (C1), which list it as a prerequisite *(judgement)* | Frequent and easy to grade in a typed reply | resolved |
| D8 | Swapping the allative's prerequisite (A1 vs the no-delete rule) | Change `independent-pronouns-ha` to `object-pronouns-ha` | (no finding) | `object-pronouns-ha` added, `independent-pronouns-ha` kept | Prerequisites may be added, not removed; the description names the right set, so content is correct either way | resolved |
| O1 | Grammar corrections rest on AI memory [I] | Allative frame and tone; negative continuous and negative "have"; potential forms and falling tone; two possessive series; general/relative completive length pairs; f/h direction; question intonation; hook pairs; *ne*/*ce* polarity; habitual frequency; geminates; participle patterns | (agrees these are [I]) | Read Newman (2000) or Jaggar (2001) at the page before content is written on these | No source was opened; AI only | owner |
| O2 | Launch frequency primary and switch-over (D4) | — | — | See D4 and M1 | Owner decision | owner |
| O3 | Counsel questions | — | ODC-By §4.2a for a bundled table or per-clip payloads; Common Crawl terms for counts-only use; restorer outputs and CC BY-SA; Common Voice licence at Mozilla Data Collective | Listed in `frequency/ha.md` Licence obligations | Legal reading needs counsel | owner |
| O4 | Leipzig licence | — | Not verified (anti-bot page, not circumvented) | Kept as rejected-until-checked in `frequency/ha.md` | Needs a manual licence check | owner |
| O5 | Sound line: verified marked lexicon | — | Only ~236 of the top 1,000 FLEURS forms have verified marks | Audio only until a verified source exists | A paid linguist is an owner decision; no native speaker is assumed | owner |
| O6 | FE-21 recognition-only exemption | — | Three grammar ids need it (`praise-epithet-and-verse-recognition`, `ajami-and-older-texts-recognition`, `potential-aspect-ha`) | `recognitionOnlyIds` must list all 14 ids when Hausa is wired | Owner's FE-21 decision | owner |
| O7 | Per-entry evidence lines and size targets (D5, D6) | — | Wanted in every entry | Category defaults apply until entries are refined by hand | Content-authoring scope | owner |
| O8 | Curriculum index counts | — | — | `docs/curriculum/README.md` should read ha 210 (53/47/38/31/24/17), not 197 | Out of scope for this session (file owned elsewhere) | owner |
| O9 | Author's open questions | — | Neither reviewer objected to the category | Sound-line fading (automatic from B2?); a joking-relationships (*abokin wasa*) concept; `typing-hooked-letters-ha` stays grammar *(judgement)* | Design decisions for the owner | owner |
| M1 | Frequency primary licence under the standard (migration) | — | — | FineWeb-2's ODC-By 1.0 is commercial and has no ND term but is not in `STANDARD.md` §2.4's allowed set; FLEURS (CC BY 4.0, re-read 9 Dec 2026) is now the primary and FineWeb-2 a companion for ranks past ~300, pending the owner: add `odc-by-1.0` to the allowed set, accept it as a companion, or wait for the pool | The suite's licence rule; no source was dropped | owner |
| E1 | MasakhaPOS code licence (evidence pass) | — | — | `frequency/ha.md` row corrected: README says the code is based on the HuggingFace implementation (Apache 2.0), the sidebar shows an MIT link; data is CC BY-NC | Reviewer text above says "code MIT"; the fetched README does not support MIT alone; no effect on the decision (data NonCommercial, rejected) | resolved |

---

## Post-review changes (migration)

Substantive changes made on 9 December 2026 while migrating to `STANDARD.md`, which neither
reviewer saw. No concept id was added, renamed, re-levelled or removed; `validate.py` still
reports OK with 210 concepts.
1. **Map coverage block.** `## Completeness checklist` added to `docs/curriculum/ha.md` with a
   row for each of the 65 domains of `STANDARD.md` §3.3 and seven `specific` rows; built from the
   interim §1 table. One domain is `n/a` (`g-case-system`: no case morphology on nouns); one
   carries `late:` (`g-determiners-definiteness`: no articles; the previous-reference -n/-r starts
   at A2). Domains the interim checklist did not name (for example `g-adverbs`,
   `g-future-anteriority`, `g-sequence-of-tenses`, `v-confusable-verbs`) were mapped to existing
   concepts with an [I] note; none needed a new concept.
2. **Notes restructured** to the five fields. The interim fields were carried over without loss
   (mapping in the notes header). **New text:** the **Pitfalls** of the 45 vocabulary, 20
   pronunciation and 70 phrasing and register entries (the interim format had no such field):
   from the map's contrast notes where one exists, otherwise [I]; and the **Sources** field of
   every entry, quoting the map row's sources and attested forms.
3. **Frequency primary changed** from FineWeb-2 (ODC-By 1.0) to FLEURS `ha_ng` (CC BY 4.0) to
   meet the standard's licence rule; FineWeb-2 is kept as a companion pending the owner (log M1).
   The CC BY 4.0 legal code, the FLEURS card and its commit, and ODC-By §3.1 were re-read today
   [V]. Proposed band edges `[500, 1_000, 2_000, 3_000, 5_000, 7_000, 10_000]` are new
   *(judgement)*.
4. **Phonology file.** IPA consonant and vowel tables transcribed today from the Wikipedia
   article "Hausa language" (which cites Schuh and Yalwa 1999) [V, secondary]. They add three
   things the interim notes did not say: four diphthongs (/ai, au, iu, ui/; the map teaches *ai*
   and *au* only), ch' [tʃʼ] in some dialects but not Kano, and the creaky-voiced [j̰] value of
   'y. The **Common errors** line of each of the 20 pronunciation entries is new (map contrast
   notes or [I]); a **Speech technology notes** section gathers existing claims and marks
   unmeasured ones "not measured".
5. **Map judgement calls 13–22** added for the owner rows above, and a migration line in the
   map header.

---

## Interim resolution table (9 Dec 2026, kept verbatim)

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `allative-za-ha` re-described in the map row, implementation line and notes: *za* + short object-type pronoun (*ni, ka, ki, shi, ta, mu, ku, su*) + place, spelled like the future and told apart by tone (verify). `object-pronouns-ha` **added** as a prerequisite; `independent-pronouns-ha` was kept, not swapped (see D8). Future/allative added to `tone-and-length-in-grammar`, and the typical error "*kai* after *za*" added. | The resolver's own recall [I] agrees: the greeting question uses *ka*. The correction is low-risk and stays (verify). |
| A2 | accepted | The `negation-ba-ba` map row and notes now give the negative continuous set by label (*ba na, ba ka, ba kya, ba ya, ba ta, ba ma, ba kwa, ba sa, ba a*) and say it takes no final *ba*. Grader rule added: a final *ba* there is an error, and its absence is not. `have-da` now has *ba* + short pronoun + *da* with no final *ba*, plus a variant (verify). | Agrees with the resolver's recall [I]. As written, the block would have taught a wrong form. |
| A3 | accepted | `potential-aspect-ha` re-described with the full set (*na, ka, kya, ya, ta, ma, kwa, sa, a*, long with falling tone, verify). The singular forms are spelled like the completive and told apart by tone, not length; *kya, ma, kwa, sa* are distinct in writing, and *sa* is flagged as a homograph. "Only in length and tone" was removed. The pair was added to `tone-and-length-in-grammar`. | Agrees with the resolver's recall [I]. |
| A4 | accepted | `possessive-pronouns-ha` (map and notes) now gives the two series by label, flags 1sg -ta against 3sg feminine -ta, and states the rule: the linker agrees with the thing owned, the suffix with the owner. The typical-error line was corrected (fr and hi transfer helps the linker, en his/her helps the suffix). *sunana* stays (verify). | The French claim was wrong as written, and the series table prevents learners building the 1sg form on the -r- series. |
| A5 | partly | `statives-ha` **re-levelled B1 → A2** (the note is in the map revision and in the notes header). `verbal-nouns-ha` stays at B1, re-described as the formation *system*. `continuous-aspect` now says A1 verbal nouns are learnt as words on `common-verbs` cards and gains `common-verbs` as a prerequisite. | Re-levelling `verbal-nouns-ha` would still leave A1 needing verbal nouns. Lexical learning at A1 plus the system at B1 fixes the real problem and matches B3(a). See D1. |
| A6 | accepted | `ejectives-k-ts` and `implosives-b-d` (map and notes) pin *kasa*/*ƙasa*, *kafa*/*ƙafa*, *da*/*ɗa* and *dan*/*ɗan* as labels. Map grading note 2 gains the pinned-pair rule, judgement call 6 records the confirmation [I], and `typing-hooked-letters-ha` notes the exception. | The resolver also recalls these pairs [I]. The rule removes a real grading hole. |
| A7 | accepted | `noun-gender-ha` (map and notes) re-described as A proposed. | Correct [I], and the concept's own example contradicted the old rule. |
| A8 | accepted | `f-and-p-variation` (map row, inventory notes and notes block) now reads: Standard f is often [ɸ] and sometimes [p]; western dialects keep f where Standard has h (the word for four); loans vary. It stays recognition only and (verify). | Agrees with the resolver's recall [I]. |
| A9 | accepted | Glottal stop added to `alphabet-and-spelling-aloud` (map and notes), the map's inventory notes, notes §3 consonants and §1 P1. The shared apostrophe is noted in `typing-hooked-letters-ha` and in a §3 segmenter note. | A real gap. |
| A10 | accepted | `two-r-sounds-ha` (map and notes), the inventory notes and §3 now name a retroflex flap and an apical tap/trill. The es contrast notes (map and §3 table) now say the flap is new. | Correct [I], and it matches the notes' own §3. |
| A11 | accepted | The `tone-and-length-in-grammar` map row and notes list six families: general/relative completive, completive/subjunctive, completive/potential, future/allative, linker/definite -n, and the imperative pattern. The block says map note 3 uses these families. | Without them, the A2 core contrast had no item families. |
| A12 | accepted | (a) `pluractional-verbs` describes the verb pattern by label and tags *kashe-kashe* as the noun pattern. (b) `common-adjectives` labels *kyau* a noun used with *mai*/*da*. (c) `numbers-with-nouns-ha` adds *na/ta farko*. (d) `yes-no-questions-ha` says *ko* comes as a tag or at the start. | Small, correct [I]. |
| A13 | accepted | `question-intonation` (map and notes) and notes §3 Tone now give the final-syllable rule (raised high; falling final low) as [I] (verify). The card is told to model that, never a generic rise. | Gives the contour display a concrete target. It stays (verify). |
| B1 | accepted | Five concepts were **added to the map's recognition-only list**, with "recognition only" in their rows and notes: `potential-aspect-ha`, `islamic-everyday-formulas-ha`, `standard-hausa-awareness`, `kunya-and-indirectness`, `respect-and-court-register-ha`. Production of the potential now sits in `fine-aspect-mood-choice-ha` (C2, re-described, prerequisite added). The other four were rewritten with productive evidence at their level: `discourse-particles-ha` (*dai/fa/to* in a typed reply at B1, the rest produced in B2/C1 concepts), `definite-reference-n-r` (typed cloze at A2), `habitual-kan` (one typed habitual form) and `ideophones-and-intensifiers` (typed recall of intensifiers; ideophones recognised). The FE-21 exemption now covers three grammar ids (§5 item 10). | Each concept now has a mastery path that `MasteryRule` can book. See D2 and D7. |
| B2 | partly | The §2 preamble restates mastery in `MasteryRule` terms (earn line, recognition and recall on two days, a typed or SceneJudge productive use for grammar, recognition-only exemption, both paths through `recordConceptAnswer`) and gives default lesson and feed evidence per category. "Ratings" are declared practice. The eight named blocks were rewritten with SceneJudge or multiple-choice evidence and a feed line, and so were `relaying-the-main-point`, `polite-requests` and `hedging-and-nuance`. | Category defaults cover the remaining phrasing and register blocks. Separate feed and lesson lines in all ~60 of those blocks is content-authoring work (D5). |
| B3 | accepted | (a) As A5. (b) `likes-and-dislikes` is taught as fixed chunks at A1, with the grammar in `want-so`. (c) `imperative-ha`: A1 mastery is the bare imperative and *kada*; the polite subjunctive is recognised at A1 and produced from A2. (d) `relaying-the-main-point`: *ce* is a fixed chunk here, and the system is in `reported-speech-ce`. (e) `question-words-ha`: past questions are whole chunks at A1, and the rule comes at A2. (f) `completive-aspect`: the completive/subjunctive listening test moved to A2. | Each inversion is resolved by a stated chunk policy or by moving evidence, without moving shared ids. |
| B4 | accepted | All seven prerequisites added (map rows and implementation list). Each affected notes block names its new prerequisite. `validate.py` OK. | As proposed; no cycles. |
| B5 | accepted | `subjunctive-ha` (map and notes) adds the second verb after a motion verb in the future or a command. `reference-tracking-long-text-ha` adds ellipsis, and the G28 row now names it. `alphabet-and-spelling-aloud` adds reading aloud, and the P5 row was updated. The S3 row is now an explicit N/A-as-concept with the fading rule as a policy reference. | The rows now match what the concepts teach. |
| B6 | accepted | Retagged: `person-aspect-complex`, `tone-awareness-ha` and `noun-plurals-ha` → [V-doc: `docs/curriculum/ha.md`, Wikipedia V secondary 8 Dec]; `completive-aspect` and `relative-completive` → [V-doc: map, V-att …]; every "map [M]" → [V-doc: map, counted 8 Dec]. A grep finds none of the old tags left. | Follows the evidence-tag rule. |
| B7 | accepted | §4.6: the server-only bullet now says there is no conveying obligation but the §4.3 notice is still required once a Produced Work is publicly used (About → Credits). Added the database-vs-page-copyright sentence, and a line that the restorer's outputs are not an adaptation of Wikipedia (inferred; for counsel). | Removes a contradiction inside §4.6 and covers the restorer. |
| B8 | accepted | §4.5 now has a concrete news filter. A FineWeb-2 lemma enters A1–A2 only if it also occurs in FLEURS or Common Voice sentences, or in the first pool batch at ≥ 20 per million (threshold *(judgement)*). Otherwise it is deferred to `news-and-media-vocab` (B2), and its slot goes to the next eligible rank. FLEURS is re-roled as cross-check and eligibility filter, able to rank only the top ~300 if FineWeb-2 is refused. | The safeguard is now operational. Whether FineWeb-2 or the pool is the primary stays an owner decision (D4). |
| B9 | partly | The preamble now requires the sound line (verified source only) in every vocabulary entry, sets a default size target per level, and declares "no pair family" the default for pronunciation blocks. Explicit targets added to `home-vocab`, `weather-vocab`, `clothing-vocab`, `common-adjectives` and `ideophones-and-intensifiers`. Minimal-pair lines added to every pronunciation block that lacked one. "80% discrimination" replaced by "per MasteryRule (earn line, two days)". | Defaults close the gap. Per-block targets for every other vocabulary block are content planning (D6). |

**Counts:** 22 findings (A: 5 major, 8 minor; B: 3 major, 6 minor). Decisions: **19 accepted,
3 partly** (A5, B2, B9), **0 rejected**.

---

---

## Interim verdict (9 Dec 2026, kept verbatim)

**PASS.** No blocker or major finding is open. All eight majors (A1–A5, B1–B3) are fixed in
`docs/curriculum/ha.md` and `docs/curriculum/notes/ha.md`: A5 and B2 partly, with the remainder
logged as content-authoring work, not open majors. The map has 210 concepts (53/47/38/31/24/17;
190 for level-up), the notes have 210 blocks, and `validate.py` reports OK. Both reviewers and
the resolver were AI, and no native speaker checked this work.

**Open items** (none is a major; logged so they are not hidden):
1. **Grammar corrections still rest on AI memory [I].** These claims need a reading of Newman
   (2000) or Jaggar (2001) at the page:
   - the allative frame and its tone against the future;
   - the negative continuous set and negative "have";
   - the potential forms and their falling tone;
   - the two possessive series;
   - the general/relative completive length pairs;
   - the f/h direction;
   - the question-intonation rule;
   - the hook minimal pairs;
   - *ne*/*ce* polarity;
   - the habitual's frequency;
   - geminates and participle patterns.
2. **Launch frequency primary** (D4): FineWeb-2 against pool transcripts, and the switch-over
   size, are an owner decision. So is the news-filter threshold (≥ 20 per million,
   *(judgement)*).
3. **Counsel:**
   - whether ODC-By §4.2a reaches a bundled rank table or per-clip payloads;
   - whether the Common Crawl terms add anything for counts-only use;
   - the inference that the restorer's outputs carry no CC BY-SA;
   - the Common Voice licence at Mozilla Data Collective.
4. **Leipzig licence** not verified (anti-bot page; not circumvented).
5. **Sound line:** only ~236 of the top 1,000 FLEURS forms have verified marks. A marked lexicon
   is an owner decision, and no native speaker is assumed.
6. **FE-21 exemption** now needed for three grammar ids (`praise-epithet-and-verse-recognition`,
   `ajami-and-older-texts-recognition`, `potential-aspect-ha`). `recognitionOnlyIds` must list
   all 14 recognition-only ids when Hausa is wired.
7. **Per-block evidence and size targets** (D5, D6): the category defaults apply until blocks
   are refined by hand.
8. **Index out of scope:** `docs/curriculum/README.md` still shows ha at 197
   (51/40/35/30/24/17). It should read 210 (53/47/38/31/24/17).
9. **Author's open questions** carried forward (notes §5):
   - automatic sound-line fading;
   - a joking-relationships (*abokin wasa*) concept;
   - the category of `typing-hooked-letters-ha`: it stays grammar, following the Greek
     precedent. Neither reviewer objected *(judgement)*.

---

## Post-migration check (reviewer C)

**Who and what.** A third independent AI checker (workflow reviewer C, 9 Dec 2026; lens:
linguistic accuracy and evidence honesty), with no access to reviewers A and B's context, checked
**only** the material listed in "Post-review changes (migration)" above: the map's coverage block
(all 65 domain rows and seven `specific` rows), the new **Pitfalls** text of the 135 vocabulary,
pronunciation, phrasing and register entries in `notes/ha.md` (all read) and the "Contrast notes
(map)" lines added to grammar entries (all read), the IPA tables, varieties and concept entries of
`phonology/ha.md`, and `frequency/ha.md`. **AI only:** no native speaker or Hausa linguist was
involved; grammar judgements below are [I] unless tagged.

**Re-checked today [V, 9 Dec 2026]:**
- the Wikipedia "Hausa language" Phonology section (consonant and vowel tables, glottalic
  consonants, diphthongs, tones) against `phonology/ha.md`: the phonemes, allophones, the ch'
  note, [j̰] for 'y and the four diphthongs match the source; one column placement was wrong (C1);
- https://creativecommons.org/licenses/by/4.0/legalcode.en (§2(a)(1), §3(a), no NC or ND term);
- https://creativecommons.org/licenses/by-sa/4.0/legalcode.en (§2(a)(1), §3(b) "same License
  Elements", no NC or ND term);
- the FLEURS card (`license: cc-by-4.0`; "the speech version of the FLoRes machine translation
  benchmark") and the Hugging Face API (commit `70bb2e84b976b7e960aa89f1c648e09c59f894dd`,
  `license:cc-by-4.0`);
- the FLORES repository README ("FLORES-200: CC-BY-SA 4.0");
- https://opendatacommons.org/licenses/by/1-0/ §3.1 ("These rights explicitly include commercial
  use").

**Did the primary change?** Yes, as item 3 above says: FineWeb-2 (ODC-By 1.0, not in the allowed
set) → FLEURS `ha_ng`. That change stands. The licence recorded for FLEURS was tightened (C11).
Commercial use is allowed under every reading; the gate's `commercial_use: yes` is accurate.

**No change needed (checked):**
- the coverage `n/a` row (`g-case-system`) and the `late:` row (`g-determiners-definiteness`);
- the other coverage rows except C8 and C9;
- the vowel table, tone notes, Sound and spelling, Prosody, Connected speech, Varieties and
  Speech technology sections (claims tagged; unmeasured items say "not measured");
- the boilerplate vocabulary, phrasing and register Pitfalls (generic but not false).

The *ai*/*au* values "closer to [ei] and [ou]" are a pre-review map claim already marked
(verify); they were left as they are.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | `phonology/ha.md` | Inventory, consonant table | minor | j ⟨y⟩ and j̰ ⟨'y⟩ were placed in the post-alveolar column; the cited table puts them in the palatal column. Moved, and the column renamed "Palatal / velar, palatalised" | applied |
| C2 | `notes/ha.md`, `phonology/ha.md` | `implosives-b-d` Pitfalls / Common errors | minor | "Yoruba or Igbo first-language learners also lack them" overstated the map's contrast note ("lack most of them"). Aligned to the map | applied |
| C3 | `notes/ha.md`, `phonology/ha.md`, map contrast notes | `alphabet-and-spelling-aloud` | minor | Pinyin "c, q, x, z mislead": q and x are not Boko letters. Now c and z (Hausa c [tʃ], z [z]), with q and x noted as absent | applied |
| C4 | `notes/ha.md`, `phonology/ha.md` | `ejectives-k-ts` Pitfalls / Common errors | minor | "pinyin c and ts letter values": ts is not a pinyin spelling. Now pinyin c [tsʰ] and z [ts] against Hausa ts (ejective) and c [tʃ] | applied |
| C5 | `phonology/ha.md`, `notes/ha.md` | `palatalised-labialised-consonants-ha` Minimal pairs | minor | Bare label only, though the cited source gives a real near-minimal set. Added /kʲʼaːɽa/ 'grass', /kʼaːɽaː/ 'to increase', /kʷʼaːɽaː/ 'shea-nuts' [V, secondary: Wikipedia, citing Schuh and Yalwa 1999 p. 91], with the note that final length also differs | applied |
| C6 | `phonology/ha.md`, `notes/ha.md`, map grading note 2 | `implosives-b-d` Minimal pairs | major | *dan*/*ɗan* is given as a minimal pair but no separate word *dan* is glossed. Plain *dan* is the commonest web spelling of *ɗan* (4,844 against 1,170 [V computed]) or a spelling of *don* [I]. The phonology and notes now call it "not a confirmed pair". Whether grading note 2 should keep it pinned is an owner decision: pinning it could reject the commonest chat spelling. Map judgement call 23 | owner |
| C7 | `phonology/ha.md` | `ejectives-k-ts`, `implosives-b-d` Minimal pairs | minor | The hook pairs (*da*/*ɗa*, *kasa*/*ƙasa*, *kafa*/*ƙafa*) are pairs in spelling and may also differ in tone and length [I]. Said so, so they are not taught as pure segmental minimal pairs | applied |
| C8 | `ha.md` | Coverage `v-confusable-verbs` | minor | "come/go pairs follow the ventive grade" is wrong for the commonest pair: *zo* and *je* are separate verbs. Reworded: the ventive gives *kawo* beside *kai* and *tafo* beside *tafi*, and *zo*/*je* are learnt as a pair [I] | applied |
| C9 | `ha.md` | Coverage `g-number` | minor | "Noun stays singular after a number" was stated as a rule, next to a [V, secondary] tag that the source (Wikipedia) does not support for this claim; the notes themselves say "often singular". Now "often singular, though plurals also occur [I] (verify)", and the tag is limited to the plural-class count | applied |
| C10 | `notes/ha.md` | `numbers-with-nouns-ha`, `noun-plurals-ha` Pitfalls (pre-migration text) | minor | Both list a plural noun after a number as a learner error; reviewer C recalls [I] that plurals also occur there. This is a grading risk if a grader marks a plural wrong. Not edited, because it is reviewed pre-migration grammar text and the claim needs a grammar at the page. Map judgement call 24 | owner |
| C11 | `frequency/ha.md` | Gate block, Sources, Licence obligations | major | The gate recorded CC BY 4.0 and `share_alike: no` from the FLEURS card. But the transcripts Okiri counts are the FLoRes sentences, and the FLORES README licenses them CC BY-SA 4.0 [V]. The gate now records the stricter `CC-BY-SA-4.0` (still in the allowed set; `commercial_use: yes` holds) with `share_alike: yes`, the CC BY-SA legal code is the `licence_url` (read today), and the obligations say a bundled rank file goes out under CC BY-SA 4.0, kept separate from the glosses | applied |
| C12 | `frequency/ha.md` | Licence obligations, For counsel | minor | Whether the card's CC BY 4.0 or FLoRes's CC BY-SA 4.0 governs the transcripts is a legal reading. Added to the counsel list; map judgement call 25 | owner |
| C13 | `frequency/ha.md` | Status | minor | "post-review change M3" pointed to a row that does not exist. Now points to item 3 of "Post-review changes (migration)" and log row M1 | applied |

**Counts:** 13 findings (3 major, 10 minor; no blocker): **10 applied, 3 owner** (C6, C10,
C12), **0 rejected**, 0 open.
- No concept id was added, renamed, re-levelled or removed, and no prerequisite changed.
- No target-language sentence was added. The only new forms are single forms used as labels
  (*kawo*, *kai*, *tafo*, *tafi*, *zo*, *je* [I]) and the IPA set quoted from the cited source.
- The gate counts above (findings_a/b, applied, owner_rows) are reviewers A and B's and were not
  changed: the suite does not count reviewer C's rows. `open` stays 0.
- No earlier owner row asked for this check, so none is marked resolved.

## Evidence pass (sources fetched)

Date 2026-12-09. Reviewer text above is kept as written; the tables list what this pass read.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Hausa language (Phonology, writing, dialects, grammar, speakers) | https://en.wikipedia.org/wiki/Hausa_language | fetched 2026-12-09 (pages 0-200k chars; BBC/DW/RFI/VOA standard dialects, consonant and vowel tables, tones, gender, Zaria and Bauchi, speaker numbers, hooked consonants) | about 12; existing `[V, secondary]` tags hold; macron and Newman p. 397 not stated there | 2 | 1 downgrade (r spelling) |
| 2 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 3 (2(a)(1), 3(b), no NC/ND) all hold | 0 | 0 |
| 3 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched 2026-12-09 | 3 (2(a)(1), 3(a), no NC/ND) all hold | 0 | 0 |
| 4 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | 3 (3.1 quote, 4.2, 4.3) hold | 0 | 0 |
| 5 | FLEURS dataset card (README raw) | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | fetched 2026-12-09 (card page itself returned navigation only; the `data/ha_ng` tree page was truncated, file names not seen) | 4 (license cc-by-4.0, "CC-BY" sentence, 2009 n-way FLoRes sentences, ha_ng config) hold; file names not verified | 0 | 0 |
| 6 | Hugging Face API, google/fleurs | https://huggingface.co/api/datasets/google/fleurs | fetched 2026-12-09 | 2 (commit 70bb2e84..., lastModified 2026-05-15) hold | 0 | 0 |
| 7 | FLORES README | https://github.com/facebookresearch/flores | fetched 2026-12-09 | 1 (FLORES-200: CC-BY-SA 4.0) holds; dev/devtest content not stated there, so `[I]` stays | 0 | 0 |
| 8 | MasakhaPOS README | https://github.com/masakhane-io/masakhane-pos | fetched 2026-12-09 | 2 (data CC BY-NC; code licence) | 0 | 1 |
| 9 | kaikki.org Hausa | https://kaikki.org/dictionary/Hausa/index.html | fetched 2026-12-09 | 2: 2,010 words holds; 2,193 entries not found on the page; no licence line | 0 | 0 |
| 10 | WALS Hausa | https://wals.info/languoid/lect/wals_code_hau | fetched 2026-12-09; feature table empty | 0 (family and codes only) | 0 | 0 |
| 11 | PHOIBLE Hausa | https://phoible.org/languages/haus1257 | fetched 2026-12-09; lists 5 inventories (31-46 segments), no segment lists | 0 | 0 | 0 |
| 12 | BBC News Hausa | https://www.bbc.com/hausa | unreachable: fetch tool blocked for this host | 0 (existing `[V-att: BBC Hausa]` tags untouched) | 0 | 0 |
| 13 | Schuh and Yalwa, Hausa (JIPA / IPA Handbook) | no stable URL found (doi guess resolved to a different article) | unreachable: not located | 0 (read only via Wikipedia, kept `[V, secondary]`) | 0 | 0 |

Sources 5-7: the file's licence tags were re-read and stand; `licence_checked` is unchanged.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | frequency/ha.md | Sources table, MasakhaPOS | code MIT [V: README] | code: README says "based on HuggingFace implementation (License: Apache 2.0)", sidebar MIT link | https://github.com/masakhane-io/masakhane-pos |
| 2 | phonology/ha.md | Inventory, vibrant row | both r spelled ⟨r⟩ (under Wikipedia spelling tag) | marked [I]: Wikipedia text gives no spelling for r | https://en.wikipedia.org/wiki/Hausa_language |

Upgrades: (1) `ha.md` "Hooked consonants" (implosive ɓ ɗ, ejective ƙ and ts, creaky 'y), now `[V Wikipedia]`; (2) `ha.md` "Hausa of BBC News Hausa" (standard dialects used by BBC, DW, RFI, VOA), now `[V Wikipedia]`. The rest of that sentence (Freedom Radio, Kannywood, published writing) stays `[I]`.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 4 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (4 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ha-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `ha.md:92` | [V Wikipedia "Hausa language", https://en.wikipedia.org/wiki… | hold | Hausa language raw: BBC, Deutsche Welle, RFI and VOA use Dauranci and Kananci |
| 1 | `ha.md:652` | [V Wikipedia "Hausa language", https://en.wikipedia.org/wiki… | hold | raw: implosive and ejective (glottalic) consonants |
| 2 | `frequency/ha.md:77` | [V: README, https://github.com/masakhane-io/masakhane-pos, r… | hold | masakhane-pos README: POS dataset CC-BY-4.0-NC |
| 3 | `frequency/ha.md:77` | [V, read 2026-12-09]… | hold | README: 'based on HuggingFace implementation (License: Apache 2.0)'; repo LICENSE file is MIT |
