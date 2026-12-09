# Tagalog / Filipino (tl): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/tl.md` (the map) and `docs/curriculum/notes/tl.md` (the teaching notes), as
the author left them: 215 concepts, 215 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Tagalog claims that nobody opened at a source today stay [I].
The open items in §5 say which of them matter.

Each reviewer worked without seeing the other's findings:
- **Reviewer A** checked linguistic accuracy, from [I] knowledge of Schachter & Otanes 1972
  (S&O72), Kroeger 1993 and US university course order. A opened none of these works today.
- **Reviewer B** checked learning design, evidence and the frequency-source licence. B
  re-fetched the FineWeb-2 card and API metadata, the ODC-By 1.0 text, the Common Crawl terms,
  the FLEURS card, the FrequencyWords files and calamanCy's card today, and reproduced the
  test-split statistics exactly.

The resolver weighed each finding on its merits and checked these claims itself:
- In `ios/Okiri/State/AppStore.swift` (lines 515–518, 3158–3161), a Foundation item is
  blocked while its concept is unobserved and any prerequisite is unmastered (B1, B2) [V-doc].
- In `ios/Okiri/Models/ConceptTaxonomy.swift` (line 640), `recognitionOnlyIds` is
  `["passe-simple", "literary-tenses"]` (B3) [V-doc].
- `docs/languages/STANDARD.md` line 176 lists the allowed `primary_licence` values without
  ODC-By-1.0, and `docs/languages/tl.md` §2.1 row 5 says FineWeb-2 is "Never the ranking
  source" (B5) [V-doc].
- A script over the implementation list:
  - found three non-pronunciation concepts gated by pronunciation concepts, and no others
    (B2) [V computed];
  - confirmed that `cando.c2.grammar` was served only by two recognition-only rows (B3);
  - found 19 notes blocks with no mastery line, not 17 (B4) [V computed].
- `validate.py` was re-run after every map edit (OK). A script confirmed that the notes blocks
  match the map ids one to one, in order, with the same level and category.

The resolver did not check the Tagalog facts in Reviewer A's findings at a source today:
- the pseudo-verb actor sets;
- *mo/ninyo* with object-focus imperatives;
- clitic order;
- *kita*, stative *naka-*, *nandito*/*ganito*, *kanino*/*gaano*;
- the two reduplication patterns;
- the *nang* functions and the allomorphy.

They are accepted as [I] because they agree with the resolver's own knowledge, and they stay
[I] in the files. Where the resolver refined a fix, the change is described below.

**Result after resolution:**
- **Map:** **217** concepts (A1 55, A2 53, B1 43, B2 28, C1 22, C2 16; 199 count for
  level-up).
  - Two A2 grammar concepts were added: `stative-naka` and `manner-demonstratives-tl`.
  - No id was renamed, deleted or re-levelled. One display name changed: `paki-requests` is
    now "Paki- and pa- requests".
  - 20 descriptions were re-worded, 9 concepts had their prerequisites changed, and two
    concepts gained the `cando.c2.grammar` citation.
- **Notes:** 217 blocks, one per id, in map order, and every block now has a mastery line.
- `validate.py` reports OK.

---

## 1. Reviewer A: linguistic accuracy

| # | Severity | Finding (short) | Concepts |
|---|---|---|---|
| A1 | blocker | The map says all five pseudo-verbs take a ng-actor. That is wrong for *puwede/maaari* and *dapat*, which take the ang-form plus the linker, so learners would produce *puwede ko*-type errors. | `pseudo-verbs-gusto`, `ng-pronouns`, `polite-requests` |
| A2 | blocker | `imperatives-tl` gives "infinitive (-um-, mag-, -in) + ka/kayo". With an object-focus infinitive, the addressee is *mo/ninyo*; *-in* + *ka* means "you will be V-ed". | `imperatives-tl`, `in-object-focus`, `ng-pronouns` |
| A3 | major | The clitic order is stated wrongly. Only one-syllable pronouns precede the particles; two-syllable pronouns follow them. *po* comes early, before *ba*; *din/rin* and *lang* come before *ba*. | `enclitic-order`, `clitic-pronoun-position`, `po-opo-respect` |
| A4 | major | The portmanteau *kita* (*ko* + *ka*) is missing. The map has only the rare dual reading. | `inclusive-exclusive-we`, `ng-pronouns`, `clitic-pronoun-position`, `in-object-focus` |
| A5 | major | Stative *naka-* has no concept, although the map uses *nakatira sa* at A1 and the notes contrast it with *nakaka-*. | `nakaka-adjectives`, `abilitative-maka`, `introducing-yourself` |
| A6 | major | The demonstratives are incomplete: the *nandito/narito* series and the manner series *ganito/ganyan/ganoon* are missing. | `demonstratives-tl`, `sa-marker`, `spoken-fillers` |
| A7 | major | `question-words-tl` lacks *gaano* + *ka-* + root and *kanino*. | `question-words-tl`, `comparatives-mas`, `time-frequency-tl` |
| A8 | major | The formal (*nakatatawa*) and colloquial (*nakakatawa*) reduplication after multi-syllable prefixes is never described, and the notes give a wrong form, *nakakà-*. | `nakaka-adjectives`, `abilitative-maka`, `formal-register`, `recent-perfective-ka` |
| A9 | minor | `nang-vs-ng` lists "too much" as a use of *nang*. It is not one, and the repeated-verb use is missing. | `nang-vs-ng`, `repetitive-actions`, `manner-adverbs` |
| A10 | minor | Allomorphy gaps: the prefix *um-* on vowel-initial roots; *in-*/*ni-* for *-in-*; the *-hin/-han* condition (vowel-final roots without a glottal stop). | `um-verbs-aspect`, `in-object-focus`, `an-locative-focus`, `affix-sound-changes` |
| A11 | minor | The *pa-* request prefix (*pabili*-type) is used but not taught, so the *paki-*/*pa-* contrast is missing. | `paki-requests`, `everyday-transactions`, `polite-requests` |
| A12 | minor | `deep-affixation-recognition` lists *pakiki-* and *mapag-*, which are everyday forms taught earlier; *maki-* … *-in* is doubtful. | `deep-affixation-recognition`, `social-maki`, `word-building`, `cultural-values-vocab` |
| A13 | minor | `reciprocal-mag-an`'s only example, *nag-usap*, has no *-an*. | `reciprocal-mag-an` |
| A14 | minor | A word-final glottal stop is lost phrase-medially and before the linker, which is not said. Separately, "hyphenating CV reduplication" is called an error, but English roots take the hyphen. | `glottal-stop`, `stress-and-accent-marks`, `hyphen-and-loan-spelling`, `english-words-tagalog-grammar` |
| A15 | minor | The *naka-* experience question and the *makiki-* service requests are needed as A2 chunks; their concepts stay at B1. | `abilitative-maka`, `social-maki`, `past-time-reference`, `polite-requests` |
| A16 | minor | *Pakiulit.* (a punctuated one-word clause) and *ang batang kumakain* remain in the example column. | `paki-requests`, `relative-linker-clauses` |

**A's overall view:** 2 blockers, 7 majors, 7 minors.
- **Correct as described:** the marker system, the linker allomorphy, *mga* /maŋa/, *ng*
  /naŋ/, the four aspect forms, *-um-*/*mag-*, the recent perfective, nasal assimilation, the
  stress and glottal classes (no tone), the KWF spelling points, the pronunciation inventory
  and the hard sounds for each native language.
- **Placements:** defensible against S&O72 and university course order [I].
- **Invented text:** the notes have no Tagalog example sentences; the map has the two
  borderline items of A16.

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (short) | File |
|---|---|---|---|
| B1 | major | Core A1 interaction concepts are gated behind clitic placement or full aspect, and the app blocks lesson items until prerequisites are mastered. The affected concepts are `yes-no-questions-ba`, `basic-particles`, `paki-requests` and `pseudo-verbs-gusto` (which passes the gate on to `likes-and-dislikes` and `everyday-transactions`). `question-intonation` sits behind `yes-no-questions-ba`, which is backwards. | map |
| B2 | major | Three productive concepts depend on pronunciation concepts that cannot be scored: `informal-messages` ← `colloquial-contractions`, `reported-speech-daw` ← `d-r-alternation`, `irony-and-understatement` ← `expressive-intonation`. | map |
| B3 | major | `cando.c2.grammar` is served only by recognition-only concepts. No recognition-only mechanism exists for tl in the app, and Proving content §1 says "three" grammar recognition-only concepts where there are four. | map, notes |
| B4 | major | Mastery evidence is often not concrete or not achievable: vague B2–C2 lines ("rated precise", "smooth repairs"), spoken tasks with no tl recogniser, no feed-path evidence, 17 blocks with no mastery line, and a self-contradictory `feelings-vocab`. | notes |
| B5 | major | The licence claim is correct, re-checked at the source. But ODC-By-1.0 is not among STANDARD.md's allowed primary licences, the brief says FineWeb-2 is "never the ranking source", and the map's vocabulary section disagrees with the notes. | notes, map |
| B6 | minor | A credit notice is arguably needed even for a server-only table, because learners see ranked lists (ODC-By §4.3). FLEURS derives from FLoRes, whose licence may be CC BY-SA [I]. | notes |
| B7 | minor | FineWeb-2 over-ranks written-news forms (*ay*, *upang*, *dahil*); there is no demote or hold list. | notes |
| B8 | minor | Invented-text residue: *Pakiulit.*, and clause-like chunks in five descriptions and two notes lines. | map, notes |
| B9 | minor | Evidence tags are too strong: the KWF catalogue was "seen in search results" but listed as checked, FLEURS has no URL, and the Azure claim is tagged [V] where it is [V-doc]. | map |
| B10 | minor | Order and coverage slips. Two rows sit before their prerequisites (`introducing-yourself`/`greetings-politeness`, `nature-and-animals-vocab`/`weather-vocab`). `negation-hindi-huwag` teaches *wala* without `existential-may-wala`. `cando.b2.phonology` rests on one concept. | map |
| B11 | minor | S2 is marked N/A although the grader normalises apostrophes and hyphens; the "(added …)" marker sits in block headings; the README index still says 202. | notes |

**B's overall view:** the completeness table holds up. All shared can-do §2 ids are present,
the notes have exactly 215 blocks in map order, and `validate.py` passes. The notes'
evidence tags are honest: B re-fetched or recomputed every [V] claim. The licence reading
(ODC-By 1.0: commercial use allowed, no share-alike, notice and same-licence conveyance for a
shipped derivative) is correct. There are no blockers. B1–B5 needed resolution before a PASS.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted (refined) | The `pseudo-verbs-gusto` map description and notes block were rewritten with two sets. *gusto, ayaw, kailangan* (formal *ibig, nais*) take a ng-actor. With *puwede/maaari* and *dapat*, the actor's form follows the next verb's focus: the ang-form plus the linker before actor focus, the ng-form before object focus (from A2). Typical errors now name both directions; mastery tests both sets (8 of 10). | A is right that *puwede/dapat* + actor-focus verb takes *ako*. The resolver refined the fix because with an object-focus verb the actor is *ko* [I]; a rule that said only "ang-actor" would be the mirror-image error. |
| A2 | accepted | The map description and example column of `imperatives-tl` now say actor-focus infinitive + *ka/kayo*, object-focus + *mo/ninyo* from A2. The notes Form line, a new typical error (*ka* with *-in*), and a *ka*/*mo* choice item were added. | It would teach a false form. |
| A3 | accepted | `enclitic-order` was restated in the map and notes: one-syllable pronouns, then *na/pa*, then *po/ho*, then the other particles, with two-syllable pronouns after them. The inner order of the rarer particles is marked **unverified** and is not tested. Tile items test the one- vs two-syllable split, using the verified pairs only. | Matches S&O72 as the resolver knows it [I]. The rarer slots are hedged rather than asserted. |
| A4 | accepted (re-description option) | `ng-pronouns` now covers *kita* = *ko* + *ka* (not *ko* + *kayo*): a chunk at A1, productive once `in-object-focus` is known. The `inclusive-exclusive-we` dual reading is rare and recognition only. Map judgement call 4 and the notes §1 list were updated. | This is A's first alternative. No new id was needed, because the form is a pronoun-set fact. |
| A5 | accepted | **Added `stative-naka`** (A2 grammar; prerequisites `ma-adjectives`, `um-verbs-aspect`), with a map row, a level-table row, a bullet, a placement note and a notes block. The block teaches a three-way sort: stative *naka-* vs *nakaka-* vs abilitative *naka-*. | The contrast the notes already relied on now has a concept that teaches it. |
| A6 | accepted (split) | `demonstratives-tl` (A1) now covers *nandito/nandiyan/nandoon* (formal *narito/nariyan/naroon*). **Added `manner-demonstratives-tl`** (A2; *ganito/ganyan/ganoon*, *ganun*, linker + noun). G1, G3 and G15 in notes §1 point to both. | The locative series is needed for A1 where-is answers. The manner series needs the linker and fits A2 *(judgement)*. |
| A7 | accepted | `question-words-tl` now has *kanino* and *gaano* + *ka-* + root (recognised at A1, produced at A2), in the map and notes, with the typical errors *sino* for *kanino* and *gaano* + *ma-*. | A2 duration and degree can-dos need it. |
| A8 | accepted | Both reduplication patterns are now stated in `nakaka-adjectives` (map and notes), `abilitative-maka` (notes) and `formal-register` (map and notes). *nakakà-* was deleted. The grader and analyser keep both types; the formal type is expected only in formal-writing items. | Learners meet both; the grader must accept both. |
| A9 | accepted | *nang* functions (map and notes): past "when", "so that", manner, between repeated verbs, *na* + linker. "Too much" was removed. The function list is tagged [I]; only the spelling distinction keeps [V-doc]. | The KWF list was not re-read today, so the list is not tagged [V]. |
| A10 | accepted | Notes Form lines of `um-verbs-aspect`, `in-object-focus`, `an-locative-focus` and `affix-sound-changes`: prefix *um-*/*in-* on vowel-initial roots, *ni-* before *l/y/w*, and *-hin/-han* only after vowel-final roots without a final glottal stop. These are [I], and the analyser uses the same conditions. | Correct, and needed by form drills. |
| A11 | accepted | `paki-requests` was re-described in the map and notes as *paki-* (you do it) against *pa-* (let me have), both A1 chunks. Display name: "Paki- and pa- requests" (id kept). | The highest-frequency service frame was untaught. |
| A12 | accepted | `deep-affixation-recognition` now lists *magsi-*/*magsipag-* (plural actors), *ipinang-* and rare stacked combinations. *pakiki-*, *mapag-* and *maki-* … *-in* were removed, and the notes explain why. The duplicated "Recognition only." in the level table was cleaned up. | It contradicted the earlier placements. *magsi-* is [I]. |
| A13 | accepted | The example column now has *mag-* … *-an* + root (the help-each-other type), and *usap* is labelled a lexical reciprocal. The notes say the same. | The old example showed a different pattern. |
| A14 | accepted | `glottal-stop` notes and §3: final /ʔ/ drops phrase-medially and before the linker, so pairs are tested in isolation or phrase-finally. `hyphen-and-loan-spelling`: the error is limited to native roots, and English-root CV reduplication is hyphenated. | Affects scoring claims and consistency. |
| A15 | accepted | An A2 placement note in the map, plus `past-time-reference` and `polite-requests` notes: the *naka-* experience question and the *makiki-* requests are A2 chunks. The concepts stay at B1. | This is A's own fix, a *(judgement)*. |
| A16 | accepted | The example column now reads *paki-* + root / *pa-* + root (labels) and "head noun + linker + actor-focus verb (label)". | Invented-text rule. |
| B1 | accepted | New prerequisites: `yes-no-questions-ba` ← `predicate-first-order`; `basic-particles` ← `predicate-first-order`; `paki-requests` ← `predicate-first-order`; `pseudo-verbs-gusto` ← `ng-pronouns`; `question-intonation` ← `five-vowels-tl`. An A1 placement note explains the gate rule, and the notes teach clitic position and *gusto* + infinitive as chunks. | Confirmed in AppStore.swift. B's alternative "let `yes-no-questions-ba` depend on `question-intonation`" was not taken, because it would break B2's own rule (see §4). |
| B2 | accepted | `informal-messages` ← `greetings-politeness`, `demonstratives-tl`; `reported-speech-daw` ← `basic-particles`; `irony-and-understatement` ← `idiomatic-fluency`. A scan confirms that no non-pronunciation concept now depends on a pronunciation concept. | The pronunciation concepts are outside level-up and have no scorer. |
| B3 | accepted | `cando.c2.grammar` was added to `fine-modification` and `self-repair-and-restructuring`, and both descriptions and mastery lines now name focus, marker and clitic control. Proving content §1 now lists four grammar recognition-only concepts and the need for a per-row flag; notes §5 item 10 records it. | Productive C2 control now has productive evidence. |
| B4 | partly | A **default mastery and evidence rule** was added at the head of notes §2. It sets a threshold (8 of 10, on two days), limits items to the app's types, defines "rated X" against the shared CEFR-band rubric scored by the AI judge, makes speaking typed until a recogniser is routed (~100 words per spoken minute), lets feed-path evidence count as recognition items, and sets the recognition-only threshold. Eight named blocks were rewritten with concrete criteria, `feelings-vocab` was fixed, and mastery lines were added to all 19 blocks that lacked one. | Per-block feed clauses were not written into ~200 blocks; one rule covers them (see §4). |
| B5 | partly | Notes §4.1 now records the three conflicts: STANDARD.md line 176, brief §2.1, and the map's vocabulary section. The map's vocabulary section has an "Open" note pointing to notes §4. §5 item 1 names both ways out: add ODC-By-1.0 to STANDARD.md, or make `okiri-own` captions primary with FineWeb-2 as the interim base. Until the owner decides, the map and brief stand. | Choosing the primary source is the owner's call, and STANDARD.md belongs to session 7. This stays an **open major**. |
| B6 | accepted | Notes §4.6: the About → Credits notice is carried in every case, with both links. Notes §4.2: FLEURS counts stay server-side until the FLoRes licence is read. §5 item 11 was added. | Cheap and safe. The FLoRes licence is [I]. |
| B7 | accepted | Notes §4.5 has a hold list: the `formal-connectors` set, *ay* as a production target, formal reduplication types as production targets, and `deep-tagalog-lexicon`. An alternative weight cap is noted. | The author's own counts show the bias. |
| B8 | accepted, with a ruling | The descriptions of `ang-clefts`, `checking-understanding`, `indirect-refusals-hiya`, `hopes-plans-ambitions` and `verb-noun-collocations` were rewritten as labels, along with the example columns of `ang-clefts`, `paki-requests` and `relative-linker-clauses`, and two notes lines (*ano sa tingin mo*, *sa tingin ko lang*). Fixed formulae of up to three words with no writer-built clause are kept as labels (ruling in §4). | Invented-text rule. |
| B9 | accepted | The KWF catalogue moved to "Identified, not opened [I]", in Sources and in the header reference list. The FLEURS URL was added. The Azure claim was retagged [V-doc: `docs/languages/tl.md`]. | Evidence honesty. |
| B10 | partly | `weather-vocab` now precedes `nature-and-animals-vocab` in the implementation list, the level table, the bullets and the notes. `negation-hindi-huwag` gained the prerequisite `existential-may-wala`. `connected-speech-reductions` now covers stress and intonation marking contrast at speed. The reorder of `introducing-yourself` and `greetings-politeness` was **rejected** (see §4). | The rejected reorder would break the category order that the format uses. |
| B11 | accepted | The S2 row was rewritten as covered by grader normalisation (curly and straight apostrophes, hyphen forms, *n* for *ñ*). The "(added …)" markers moved from 13 headings into the first bullet. The README index update stays with the index owner (open item). | Format and honesty. |

## 4. Disagreement log

1. **Pseudo-verb prerequisites (A1 vs B1).**
   - **A's position:** mastery must test both actor sets, which uses infinitives (so it
     implies `um-verbs-aspect`).
   - **B's position:** `pseudo-verbs-gusto` should depend on `ng-pronouns` only, so that
     *gusto ko* + noun is not gated.
   - **Outcome:** B's edge was taken. A's requirement is met within it: A1 mastery uses noun
     complements and the commonest infinitives as chunks, and productive infinitives are
     taught after `um-verbs-aspect` in the notes. `ang-pronouns` is reached through
     `ng-pronouns`, so the ang-set for *puwede/dapat* is not left ungated.
   - **Open only if** the owner wants a second concept for pseudo-verb + infinitive, which
     would be a new id.
2. **`question-intonation` and `yes-no-questions-ba` (B1 internal).**
   - **B's position:** B offered "`yes-no-questions-ba` may depend on `question-intonation`".
   - **Against it:** B2 says no non-pronunciation concept should depend on a pronunciation
     concept.
   - **Outcome:** B2's rule wins. Neither concept now depends on the other, and the notes
     pair them in teaching.
3. **Row order of `introducing-yourself` before `greetings-politeness` (B10, rejected).**
   - **B's position:** a concept should not come before its prerequisite in the
     implementation list or the notes.
   - **Resolver's position:** the implementation list is ordered by category (grammar,
     vocabulary, pronunciation, phrasing, register), as `can-do.md` §4 and every other map
     do. `introducing-yourself` is phrasing and `greetings-politeness` is register, so moving
     one across categories would break the bullets' and the notes' category grouping. The
     app resolves prerequisites by id, not by row position.
   - **Outcome:** rejected. Within one category the dependent now follows its prerequisite
     (the `weather-vocab` swap).
   - **Open:** if the bundle loader ever uses row order as teaching order, a topological
     sort in the loader settles it.
4. **Invented text: what counts as a label (A16, B8; the author's open question).**
   - **Ruling:** a fixed formula or frame of up to three words with no clause built by the
     writer is a label, a citation form of a fixed expression. Examples: *sa loob ng*, *para
     sa*, *puwede po ba*, *para po*, *bayad po*, *mano po*, *utang na loob*, *bahala na*, *sa
     tingin ko*.
   - **Not a label:** anything with a verb and its own arguments, or with sentence
     punctuation. Such items were replaced: *Pakiulit.*, *ang batang kumakain*, *Sino ang …?
     Ako ang …*, *titingnan ko*, *gusto kong maging*, *gumawa ng desisyon*, *ano sa tingin
     mo*.
   - **Agreement:** A and B agreed on every item they both named.
   - **Open:** the owner may want a stricter rule (single words only). Applying it would
     touch about 20 example cells and is mechanical.
5. **Feed evidence granularity (B4, partly).**
   - **B's position:** a feed-path clause in every block.
   - **Outcome:** one default rule at the head of notes §2, as was done for ms.
   - **For per-block clauses:** they are explicit for content authors.
   - **Against:** about 200 near-identical lines that drift, while the rule is mechanical.
   - **Open:** the `MasteryRule` owner decides whether per-concept feed items are needed in
     the data. If so, they can be generated from the rule.
6. **Primary frequency source (B5, partly; the author's §5 item 1).**
   - **Author's position:** filtered FineWeb-2 is the only licence-clear large corpus today,
     so it should be the base ranking.
   - **B's position:** this contradicts STANDARD.md, the brief and the map.
   - **Outcome:** the conflict is recorded in both files and the map and brief stand.
   - **Open:** settled by either (a) session 7 or the owner adding ODC-By-1.0 to STANDARD.md's
     `primary_licence` values, or (b) the owner naming `okiri-own` captions as primary with
     FineWeb-2 as the interim base. The resolver's view is that (b) fits the existing
     documents and (a) is defensible on the licence text *(judgement)*.
7. **Clitic order detail (A3).** A asked to mark the rarer particles' order as unverified
   rather than fixed, and B did not raise it. **Outcome:** A's fix was applied as written.
   **Open:** reading S&O72 ch. 6 settles the full order (notes §5 item 12).
8. **No other conflicts.** A's linguistic findings and B's design findings did not contradict
   each other elsewhere. A16 and B8 overlap and agree.

The only rejection is the cross-category reorder in B10 (item 3). Every other finding was
accepted or partly accepted.

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

What was fixed:
- **Both blockers:** the pseudo-verb actor sets and *mo/ninyo* with object-focus imperatives.
- **The linguistic majors:** clitic order, *kita*, stative *naka-*, the *nandito* and
  *ganito* series, *kanino* and *gaano*, and the reduplication patterns.
- **The design majors:** A1 gating (B1), pronunciation gates (B2) and C2 grammar evidence
  (B3).

The map validates with 217 concepts and the notes have 217 blocks. Two majors stay partly
open: B4 (per-block feed items and rubric sign-off) and B5 (primary frequency source,
an owner decision). They are listed below with the other open items.

**Open items**
1. **No native review.** Every Tagalog form, rule and placement is AI-written [I] and checked
   only by two AI reviewers and an AI resolver. No native-speaker check exists or is
   promised.
2. **Primary frequency source (B5, open major).** Either add ODC-By-1.0 to
   `docs/languages/STANDARD.md` (session 7 or the owner), or name `okiri-own` captions as
   primary with filtered FineWeb-2 as the interim base. The brief (`docs/languages/tl.md`
   §2.1) and the map's vocabulary section must then be reconciled by their owners.
3. **Mastery evidence (B4, open major in part).** The `MasteryRule` owner must sign off the
   §2 default rule, the shared CEFR-band rubric for AI-judged items, and whether per-concept
   feed items are needed in data. Spoken mastery waits for a tl learner recogniser.
4. **FE-21 recognition-only exemption** for `instrumental-ipang`,
   `deep-affixation-recognition`, `regional-tagalog-recognition` and `archaic-literary-forms`.
   The tl bundle also needs a per-row recognition-only flag; `ConceptTaxonomy.recognitionOnlyIds`
   holds only two French ids.
5. **Forms checked only from memory:**
   - the inner order of the rarer clitic particles;
   - the *ni-* allomorph;
   - the *nang* function list;
   - *magsi-*/*magsipag-* as literary;
   - the range of stative *naka-*;
   - the strength order *baka/siguro/malamang*;
   - *sinuman/anuman/kailanman*;
   - which reduplication patterns are productive;
   - *galing* vs *mula*;
   - the KWF hyphen rules.

   Reading S&O72 ch. 5–6 and the KWF *Manwal* would settle most of them.
6. **Licences still unsettled:**
   - Common Crawl third-party-rights clause and word counts (lawyer);
   - the server-side MIT model trained partly on GPL-3.0 data (lawyer);
   - Leipzig Tagalog (not verified);
   - the FLoRes licence behind FLEURS: FLEURS counts stay server-side until it is read.
7. **Spam filter.** Replace the word-list spam filter and the `tl.`/`fil.` subdomain rule
   with a classifier before ranking the 3.6 GB train file.
8. **Index.** `docs/curriculum/README.md` still lists tl at 202 (55/43/39/27/22/16). It
   should read 217 (55/53/43/28/22/16), and that update belongs to the index owner.
9. **Owner choices carried from the author:**
   - whether `interjections-tl` moves from vocabulary to phrasing (a category change only);
   - judgement calls 1–11 in the map;
   - the stricter invented-text rule, if wanted (§4 item 4).
