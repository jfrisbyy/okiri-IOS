# Hausa (ha): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/ha.md`
(the map) and `docs/curriculum/notes/ha.md` (the teaching notes), as the author left them: 210
concepts, 210 notes blocks, `validate.py` OK. Format: `docs/curriculum/notes/README.md` §4.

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

---

## 1. Reviewer A: linguistic accuracy

Reviewer A judged level placements against Newman 2000, Jaggar 2001, Cowan and Schuh's *Spoken
Hausa*, and Kraft and Kirk-Greene's *Teach Yourself Hausa*, all from memory [I]. No official
CEFR-style inventory exists for Hausa. Reviewer A opened no external source today and ran
`validate.py` (OK).

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | The allative was described as *za* + independent pronoun. Standard Hausa uses the short object-type pronouns (2sg *ka*, not *kai*). The allative is spelled like the future and differs only in tone, which the map never said. The prerequisite pointed to the wrong pronoun set. | `allative-za-ha`, `tone-and-length-in-grammar`, `independent-pronouns-ha` |
| A2 | major | The negative continuous and negative "have" take no final *ba*, but the map and notes imply that every negative closes with *ba*. Negative "have" is *ba* + short pronoun + *da*, not only "negative continuous + *da*". | `negation-ba-ba`, `have-da`, `negation-full-ha` |
| A3 | major | The potential differs from the completive by falling tone, not by length (both are long). Its 2f, 1pl, 2pl and 3pl forms (*kya, ma, kwa, sa*) are spelled differently from every positive set, and *sa* is a homograph of the negative-continuous *sa*. | `potential-aspect-ha`, `tone-and-length-in-grammar` |
| A4 | major | The possessive list mixed two kinds of form. There are two series: -na, -nka … after masculine and plural nouns, and -ta, -rka … after feminine nouns. 1sg -ta (after a feminine noun) looks like 3sg feminine -ta. The typical-error line also got the French transfer the wrong way round. | `possessive-pronouns-ha`, `genitive-linker` |
| A5 | major | The A1 continuous needs verbal nouns and statives, which the map placed at B1. Learner courses bring them in alongside the continuous. | `continuous-aspect`, `verbal-nouns-ha`, `statives-ha`, `location-with-continuous-ha` |
| A6 | minor | Hook minimal pairs are real (*kasa*/*ƙasa*, *da*/*ɗa*, *dan*/*ɗan*, *kafa*/*ƙafa*), so accepting plain letters in chat at every level will accept some wrong words. Grading needs a pinned-pair rule. | `ejectives-k-ts`, `implosives-b-d`, `typing-hooked-letters-ha`, `informal-messages` |
| A7 | minor | The gender rule ran the wrong way. Nearly all feminine nouns end in -a, but many masculine ones do too (*ruwa*, *nama*), and *mace* is feminine without the -a. | `noun-gender-ha` |
| A8 | minor | The f/h dialect direction was partly reversed. Standard has h where western dialects keep f in some words (the word for four), and [ɸ]/[p] is free or social variation. | `f-and-p-variation`, `dialect-lexical-differences-ha` |
| A9 | minor | The phonemic glottal stop (the apostrophe in *a'a*, *jami'a*) was missing from the inventory and from the alphabet concept. | `alphabet-and-spelling-aloud`, `typing-hooked-letters-ha` |
| A10 | minor | The two r's are a retroflex flap and an apical tap/trill. The Spanish advantage was overstated, because the flap is new to Spanish speakers. | `two-r-sounds-ha` |
| A11 | minor | `tone-and-length-in-grammar` left out the key pairs: general vs relative completive (length), completive vs potential, and future vs allative. | `tone-and-length-in-grammar`, `relative-completive`, `potential-aspect-ha`, `allative-za-ha` |
| A12 | minor | Four examples were mismatched. (a) *kashe-kashe* is a noun pattern, not a verb pluractional. (b) *kyau* is an abstract noun, not an adjective. (c) "first" is *na farko*. (d) *ko* also opens questions. | `pluractional-verbs`, `common-adjectives`, `numbers-with-nouns-ha`, `yes-no-questions-ha` |
| A13 | minor | Question intonation was vague. The pattern is a raised final high, and a falling contour on a final low, not a generic rise. | `question-intonation`, `downdrift-and-tone-in-speech` |

**Reviewer A overall:** good overall, with no blockers. The TAM sets, object and indirect-object
pronouns, *ne*/*ce* polarity, linker, statives, participles, grades, particles and sound
inventory checked out from memory. No invented sentences were found. Five majors (A1–A5) were to
be fixed before content is written. All corrections are themselves [I].

## 2. Reviewer B: learning design and evidence

Reviewer B re-checked these today:
- `validate.py` (OK; all 60 can-dos served);
- the 210 notes blocks against the map (one per id, level and category matching);
- the 103 shared can-do ids at their default levels;
- the FineWeb-2 `hau_Latn` test-split figures, recomputed from the parquet (5,579 docs,
  2,420,415 tokens, 76,605 types; the top-N ranks reproduce);
- licences, re-fetched at the source [V]:
  - FineWeb-2 README: `license: odc-by`, plus the Common Crawl ToS;
  - ODC-By 1.0 §3.1, §4.2, §4.3;
  - the Common Crawl terms of use;
  - FLEURS (cc-by-4.0);
  - MasakhaPOS (data CC BY-NC 4.0, code MIT);
  - kaikki (2,010 words);
  - Common Voice (moved to Mozilla Data Collective).

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | Several level-up concepts were described as "recognised first, production not required" but were not on the recognition-only list. `MasteryRule` would then block level-up or force production. | `potential-aspect-ha`, `discourse-particles-ha`, `definite-reference-n-r`, `habitual-kan`, `islamic-everyday-formulas-ha`, `standard-hausa-awareness`, `kunya-and-indirectness`, `respect-and-court-register-ha`, `ideophones-and-intensifiers` |
| B2 | major | Mastery evidence was not tied to `MasteryRule`: the two-day rule and recall were missing, and "spoken" was counted as proof. No feed path was named. Several blocks named evidence nobody can grade ("conversation rating", "fluency rating", "discussion items", "debate task", "consensus task", "write in a genre", "6-event spoken story", "unprompted spoken introduction"). | `idiomatic-fluency`, `self-repair-and-restructuring`, `social-meaning-of-variation`, `debate-and-persuasion`, `building-consensus`, `genre-conventions`, `sequencing-a-story`, `introducing-yourself` |
| B3 | major | Several A1/A2 concepts need forms taught later: (a) the continuous needs verbal nouns (B1); (b) likes needs *so* (A2); (c) the imperative's polite subjunctive (A2); (d) the A2 relay uses *ce* (B1); (e) question words and the relative sets (A2); (f) the A1 completive tests the completive/subjunctive contrast (A2). | `continuous-aspect`, `verbal-nouns-ha`, `likes-and-dislikes`, `want-so`, `imperative-ha`, `subjunctive-ha`, `relaying-the-main-point`, `reported-speech-ce`, `question-words-ha`, `completive-aspect`, `tone-and-length-in-grammar` |
| B4 | minor | Prerequisites were missing: `discourse-particles-ha` → `spoken-fillers`, `hedging-and-nuance`, `irony-and-understatement`; `potential-aspect-ha` → `fine-aspect-mood-choice-ha`; `subjunctive-ha` → `polite-requests`; `tone-and-length-in-grammar` → `subjunctive-ha`, `wordplay-and-humour`. | as listed |
| B5 | minor | Four §1 rows over-claimed coverage. G24 said motion verb + subjunctive was in `subjunctive-ha`, but it was not. G28 named no concept for ellipsis. P5 reading aloud was taught nowhere. S3 was answered with "policy" instead of a concept or an N/A reason. | `subjunctive-ha`, `written-cohesion`, `reference-tracking-long-text-ha`, `alphabet-and-spelling-aloud` |
| B6 | minor | Some tags broke the standard: "[V, secondary … via map]" for checks the author did not make today, plus the undefined "[V-att in map]" and "map [M]". All [V] and [V computed] claims that B re-checked held. | `person-aspect-complex`, `tone-awareness-ha`, `noun-plurals-ha`, `completive-aspect`, `relative-completive` |
| B7 | minor | The licence conclusion is right. But §4.6 said server-only ranks carry "no obligation", which contradicts the ODC-By §4.3 Produced-Work notice. It also did not address the hook restorer trained on CC BY-SA Wikipedia, or the fact that ODC-By covers the database and not the page copyright. | — |
| B8 | minor | The news-heavy FineWeb-2 list replaces the brief's spoken-first ranking, but the "news-only cap" was not operational. FLEURS (48k tokens) is too small to be the fallback primary for the top 1,000. | `everyday-vocab`, `news-and-media-vocab`, `society-politics-vocab` |
| B9 | minor | Required fields were missing. Most vocabulary blocks had no size target and no sound-line field, several pronunciation blocks had no minimal-pair line, and "80% discrimination" did not match the app's earn line (~85%). | `home-vocab`, `weather-vocab`, `clothing-vocab`, `alphabet-and-spelling-aloud`, `question-intonation`, `two-r-sounds-ha`, `diphthongs-ai-au`, `tone-and-length-in-grammar` |

**Reviewer B overall:** sound, and the evidence base is honest. B would give PASS WITH OPEN ITEMS
once the majors B1–B3 are fixed. The remaining findings are tag, format and wording fixes.

---

## 3. Resolution table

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

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Where verbal nouns and statives sit (A5 vs B3a) | **A:** re-level `verbal-nouns-ha` to A2, or state lexical learning at A1; consider statives at A2. **B:** keep the B1 *system*, make A1 lexical learning explicit, and add `common-verbs` as a prerequisite of `continuous-aspect`. | **Resolved: B's option for verbal nouns, A's option for statives.** `verbal-nouns-ha` stays B1 as the system, A1 learns verbal nouns as words, `common-verbs` → `continuous-aspect`, and `statives-ha` moves to A2. A re-level of `verbal-nouns-ha` alone would not remove the A1 need. |
| D2 | The potential: forms (A3) and mastery path (B1) | **A:** re-describe the full set, with tone not length. **B:** make it recognition-only or split production into a later concept. | **No conflict; both applied.** The full set is described, the concept is recognition-only at B1, and production goes to `fine-aspect-mood-choice-ha` (C2), which needs no new id. |
| D3 | Plain letters in chat (A6 vs the author's map policy) | **Author:** plain letters accepted in chat at every level, with judgement call 6 left to verify. **A:** real hook pairs make that unsafe. | **Resolved for A,** with a narrow exception: plain letters stay accepted except where the plain form is the other word of a pinned pair in that slot. Those pairs are tested by listening. Still [I] until a dictionary page is read. |
| D4 | Launch frequency primary (B8 vs the author and the brief) | **Brief:** spoken pool transcripts first. **Author:** FineWeb-2 (licence verified) as launch primary until the pool reaches ≥1.5M words. **B:** acceptable only with an operational news filter and a smaller FLEURS role. | **Partly settled.** The filter and the FLEURS role are fixed. **Open:** the owner decides the primary and the switch-over size (notes §5 items 1 and 9). |
| D5 | Mastery evidence depth (B2) | **B:** a "Feed evidence" and "Lesson evidence" line in every phrasing, register and C1–C2 block. **Resolver:** category defaults in the preamble, plus hand-written lines in the blocks named or edited. | **Partly accepted.** The defaults are countable and match `MasteryRule`. Per-block lines are content-authoring work (open item 7). |
| D6 | Vocabulary size targets (B9) | **B:** a size target and sound-line field in each vocabulary block. **Resolver:** a preamble default for both, and explicit targets where blocks were edited. | **Partly accepted** for the same reason as D5. |
| D7 | `discourse-particles-ha`: recognition-only or productive (B1) | **Author:** recognised at B1, used at B2, with no B2 concept carrying it. **B:** either make it recognition-only or state productive evidence at B1. | **Resolver chose productive at B1** for *dai*, *fa* and *to* (frequent and easy to grade in a typed reply). The rest are produced in `hedging-and-nuance` (B2) and `irony-and-understatement` (C1), which now list it as a prerequisite *(judgement)*. |
| D8 | Swapping the allative's prerequisite (A1 vs the no-delete rule) | **A:** change the prerequisite from `independent-pronouns-ha` to `object-pronouns-ha`. **Resolver:** the brief allows *adding* prerequisites. | **Added, not swapped.** `object-pronouns-ha` was added and `independent-pronouns-ha` kept (A1, harmless). The description now names the right set, so the content is correct either way. |

No finding was rejected.

---

## 5. Verdict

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
