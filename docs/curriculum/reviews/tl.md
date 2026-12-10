# Tagalog / Filipino (tl): reviews and disagreement log

```gate
language: tl
reviewer_a: workflow reviewA:tl 2026-12-09
reviewer_b: workflow reviewB:tl 2026-12-09
resolver: workflow resolver:tl 2026-12-09
migration: session 8 migration agent 2026-12-09 (format to STANDARD; see Post-review changes)
reviewer_c: workflow post-migration checker:tl 2026-12-09 (migration additions only; see Post-migration check)
independent: yes
findings_a: 16
findings_b: 11
applied: 27
rejected: 0
owner: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 1
evidence_tags_upgraded: 3
evidence_claims_corrected: 5
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **What was reviewed:** the map
`docs/curriculum/tl.md` and the interim notes `docs/curriculum/notes/tl.md` (then one file
holding the teaching notes, the completeness check, the pronunciation notes and the frequency
plan), as the author left them: 215 concepts, 215 notes blocks, `validate.py` OK. Interim format:
`docs/curriculum/notes/README.md` §4. The same day the files were migrated to
`docs/languages/STANDARD.md` (five files); the reviewers did not see the migrated form (see
"Post-review changes (migration)").

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Tagalog claims that nobody opened at a source stay [I].

**Independence.** Two separate agent runs, each given only the language's files, the format and
the cited references, never the other's findings:
- **Reviewer A** checked linguistic accuracy, from [I] knowledge of Schachter & Otanes 1972
  (S&O72), Kroeger 1993 and US university course order. A opened none of these works.
- **Reviewer B** checked learning design, completeness, evidence and the frequency-source
  licence. B re-fetched the FineWeb-2 card and API metadata, the ODC-By 1.0 text, the Common
  Crawl terms, the FLEURS card, the FrequencyWords files and calamanCy's card, and reproduced the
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

**Result after resolution:** 217 concepts (A1 55, A2 53, B1 43, B2 28, C1 22, C2 16; 199 count
for level-up). Two A2 grammar concepts were added (`stative-naka`, `manner-demonstratives-tl`);
no id was renamed, deleted or re-levelled; one display name changed (`paki-requests` is now
"Paki- and pa- requests"); 20 descriptions were re-worded, 9 concepts had their prerequisites
changed, and two concepts gained the `cando.c2.grammar` citation. 217 notes blocks, each with a
mastery line. `validate.py` OK.

**Blockers.** Reviewer A raised two blockers (A1, A2); both were applied by the resolver, so no
blocker is outstanding and no concept is marked pending. The interim verdict was **PASS WITH
OPEN ITEMS**; every open item is now an `owner` row in the log below and a map judgement call
(calls 12–22).

**Outcome column.** `applied`: the change is in the files. A finding marked "partly" in the
interim resolution is `applied` here, with the part not taken logged. `rejected (see log)`: not
applied, reason in the log. `owner`: an owner decision is needed. Gate counts: 27 findings
applied, 0 rejected and 0 left to the owner as whole findings; one sub-point (the cross-category
reorder in B10) was rejected and is log row D3, and the parts of A3, A10, B3, B4, B5 and B11 that
need the owner are log rows D5–D11.

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `pseudo-verbs-gusto`, `ng-pronouns`, `polite-requests` | blocker | The map says all five pseudo-verbs take a ng-actor. That is wrong for *puwede/maaari* and *dapat*, which take the ang-form plus the linker, so learners would produce *puwede ko*-type errors. | applied (refined: actor form follows the next verb's focus) |
| A2 | map, notes | `imperatives-tl`, `in-object-focus`, `ng-pronouns` | blocker | `imperatives-tl` gives "infinitive (-um-, mag-, -in) + ka/kayo". With an object-focus infinitive, the addressee is *mo/ninyo*; *-in* + *ka* means "you will be V-ed". | applied |
| A3 | map, notes | `enclitic-order`, `clitic-pronoun-position`, `po-opo-respect` | major | The clitic order is stated wrongly. Only one-syllable pronouns precede the particles; two-syllable pronouns follow them. *po* comes early, before *ba*; *din/rin* and *lang* come before *ba*. | applied (rarer particle order hedged; owner, log D7) |
| A4 | map, notes | `inclusive-exclusive-we`, `ng-pronouns`, `clitic-pronoun-position`, `in-object-focus` | major | The portmanteau *kita* (*ko* + *ka*) is missing. The map has only the rare dual reading. | applied (re-description in `ng-pronouns`; no new id) |
| A5 | map, notes | `nakaka-adjectives`, `abilitative-maka`, `introducing-yourself` | major | Stative *naka-* has no concept, although the map uses *nakatira sa* at A1 and the notes contrast it with *nakaka-*. | applied (`stative-naka` added) |
| A6 | map, notes | `demonstratives-tl`, `sa-marker`, `spoken-fillers` | major | The demonstratives are incomplete: the *nandito/narito* series and the manner series *ganito/ganyan/ganoon* are missing. | applied (split: `demonstratives-tl` extended, `manner-demonstratives-tl` added) |
| A7 | map, notes | `question-words-tl`, `comparatives-mas`, `time-frequency-tl` | major | `question-words-tl` lacks *gaano* + *ka-* + root and *kanino*. | applied |
| A8 | map, notes | `nakaka-adjectives`, `abilitative-maka`, `formal-register`, `recent-perfective-ka` | major | The formal (*nakatatawa*) and colloquial (*nakakatawa*) reduplication after multi-syllable prefixes is never described, and the notes give a wrong form, *nakakà-*. | applied |
| A9 | map, notes | `nang-vs-ng`, `repetitive-actions`, `manner-adverbs` | minor | `nang-vs-ng` lists "too much" as a use of *nang*. It is not one, and the repeated-verb use is missing. | applied (function list tagged [I]) |
| A10 | notes | `um-verbs-aspect`, `in-object-focus`, `an-locative-focus`, `affix-sound-changes` | minor | Allomorphy gaps: the prefix *um-* on vowel-initial roots; *in-*/*ni-* for *-in-*; the *-hin/-han* condition (vowel-final roots without a glottal stop). | applied (forms [I]; owner, log D8) |
| A11 | map, notes | `paki-requests`, `everyday-transactions`, `polite-requests` | minor | The *pa-* request prefix (*pabili*-type) is used but not taught, so the *paki-*/*pa-* contrast is missing. | applied (display name changed, id kept) |
| A12 | map, notes | `deep-affixation-recognition`, `social-maki`, `word-building`, `cultural-values-vocab` | minor | `deep-affixation-recognition` lists *pakiki-* and *mapag-*, which are everyday forms taught earlier; *maki-* … *-in* is doubtful. | applied |
| A13 | map, notes | `reciprocal-mag-an` | minor | `reciprocal-mag-an`'s only example, *nag-usap*, has no *-an*. | applied |
| A14 | notes (now phonology), notes | `glottal-stop`, `stress-and-accent-marks`, `hyphen-and-loan-spelling`, `english-words-tagalog-grammar` | minor | A word-final glottal stop is lost phrase-medially and before the linker, which is not said. Separately, "hyphenating CV reduplication" is called an error, but English roots take the hyphen. | applied |
| A15 | map, notes | `abilitative-maka`, `social-maki`, `past-time-reference`, `polite-requests` | minor | The *naka-* experience question and the *makiki-* service requests are needed as A2 chunks; their concepts stay at B1. | applied (A2 chunks; concepts stay at B1) |
| A16 | map, notes | `paki-requests`, `relative-linker-clauses` | minor | *Pakiulit.* (a punctuated one-word clause) and *ang batang kumakain* remain in the example column. | applied (label rule, log D4) |

**A's overall view:** 2 blockers, 7 majors, 7 minors.
- **Correct as described:** the marker system, the linker allomorphy, *mga* /maŋa/, *ng*
  /naŋ/, the four aspect forms, *-um-*/*mag-*, the recent perfective, nasal assimilation, the
  stress and glottal classes (no tone), the KWF spelling points, the pronunciation inventory
  and the hard sounds for each native language.
- **Placements:** defensible against S&O72 and university course order [I].
- **Invented text:** the notes have no Tagalog example sentences; the map has the two
  borderline items of A16.

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | A1 prerequisites (`yes-no-questions-ba`, `basic-particles`, `paki-requests`, `pseudo-verbs-gusto`, `question-intonation`) | major | Core A1 interaction concepts are gated behind clitic placement or full aspect, and the app blocks lesson items until prerequisites are mastered. The affected concepts are `yes-no-questions-ba`, `basic-particles`, `paki-requests` and `pseudo-verbs-gusto` (which passes the gate on to `likes-and-dislikes` and `everyday-transactions`). `question-intonation` sits behind `yes-no-questions-ba`, which is backwards. | applied |
| B2 | map | `informal-messages`, `reported-speech-daw`, `irony-and-understatement` | major | Three productive concepts depend on pronunciation concepts that cannot be scored: `informal-messages` ← `colloquial-contractions`, `reported-speech-daw` ← `d-r-alternation`, `irony-and-understatement` ← `expressive-intonation`. | applied |
| B3 | map, notes | `cando.c2.grammar`; Proving content §1 | major | `cando.c2.grammar` is served only by recognition-only concepts. No recognition-only mechanism exists for tl in the app, and Proving content §1 says "three" grammar recognition-only concepts where there are four. | applied (FE-21 exemption and per-row flag: owner, log D9) |
| B4 | notes | mastery lines (§2 blocks) | major | Mastery evidence is often not concrete or not achievable: vague B2–C2 lines ("rated precise", "smooth repairs"), spoken tasks with no tl recogniser, no feed-path evidence, 17 blocks with no mastery line, and a self-contradictory `feelings-vocab`. | applied (default mastery and evidence rule; per-block feed clauses and rubric sign-off: owner, log D5) |
| B5 | notes, map | frequency plan §4.1; map vocabulary targets | major | The licence claim is correct, re-checked at the source. But ODC-By-1.0 is not among STANDARD.md's allowed primary licences, the brief says FineWeb-2 is "never the ranking source", and the map's vocabulary section disagrees with the notes. | applied (migration: primary is now FLEURS `fil_ph`, FineWeb-2 an internal cross-check; ODC-By admission: owner, log D6) |
| B6 | notes | frequency plan §4.2, §4.6 | minor | A credit notice is arguably needed even for a server-only table, because learners see ranked lists (ODC-By §4.3). FLEURS derives from FLoRes, whose licence may be CC BY-SA [I]. | applied (FLORES licence read in the migration: CC BY-SA 4.0, log D13) |
| B7 | notes | frequency plan §4.5 | minor | FineWeb-2 over-ranks written-news forms (*ay*, *upang*, *dahil*); there is no demote or hold list. | applied |
| B8 | map, notes | example column; five descriptions; two notes lines | minor | Invented-text residue: *Pakiulit.*, and clause-like chunks in five descriptions and two notes lines. | applied (label rule, log D4) |
| B9 | map | Sources and evidence tags | minor | Evidence tags are too strong: the KWF catalogue was "seen in search results" but listed as checked, FLEURS has no URL, and the Azure claim is tagged [V] where it is [V-doc]. | applied |
| B10 | map | row order; `negation-hindi-huwag`; `cando.b2.phonology` | minor | Order and coverage slips. Two rows sit before their prerequisites (`introducing-yourself`/`greetings-politeness`, `nature-and-animals-vocab`/`weather-vocab`). `negation-hindi-huwag` teaches *wala* without `existential-may-wala`. `cando.b2.phonology` rests on one concept. | applied (cross-category reorder sub-point rejected, see log D3) |
| B11 | notes | S2 row; block headings; README index | minor | S2 is marked N/A although the grader normalises apostrophes and hyphens; the "(added …)" marker sits in block headings; the README index still says 202. | applied (README index count: owner, log D11) |

**B's overall view:** the completeness table holds up. All shared can-do §2 ids are present,
the notes have exactly 215 blocks in map order, and `validate.py` passes. The notes'
evidence tags are honest: B re-fetched or recomputed every [V] claim. The licence reading
(ODC-By 1.0: commercial use allowed, no share-alike, notice and same-licence conveyance for a
shipped derivative) is correct. There are no blockers. B1–B5 needed resolution before a PASS.

## Resolution detail

The interim resolution table, unchanged (decision, what changed, why).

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

## Disagreement log

Every rejected finding or sub-point, every point where A and B disagreed, and every open item of
the interim verdict and of the interim notes §5. `owner` rows are also map judgement calls.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Pseudo-verb prerequisites (A1 vs B1) | Mastery must test both actor sets, which uses infinitives (so it implies `um-verbs-aspect`). | `pseudo-verbs-gusto` should depend on `ng-pronouns` only, so that *gusto ko* + noun is not gated. | B's edge taken. A1 mastery uses noun complements and the commonest infinitives as chunks; productive infinitives are taught after `um-verbs-aspect` in the notes. `ang-pronouns` is reached through `ng-pronouns`, so the ang-set for *puwede/dapat* is not left ungated. | Meets both: no A1 gate, both actor sets tested. A second concept for pseudo-verb + infinitive would be a new id; offered to the owner as map call 22, not needed for correctness. | resolved |
| D2 | `question-intonation` and `yes-no-questions-ba` (B1 internal) | — | B offered "`yes-no-questions-ba` may depend on `question-intonation`". | Neither depends on the other; the notes pair them in teaching. | B2's own rule: no non-pronunciation concept depends on a pronunciation concept. | resolved |
| D3 | Row order of `introducing-yourself` before `greetings-politeness` (B10, sub-point rejected) | — | A concept should not come before its prerequisite in the implementation list or the notes. | Rejected. Within one category the dependent now follows its prerequisite (the `weather-vocab` swap). | The list is ordered by category, as `can-do.md` §4 and every other map do; the app resolves prerequisites by id, not row position. If the bundle loader ever uses row order as teaching order, a topological sort settles it (map call 12). | owner |
| D4 | Invented text: what counts as a label (A16, B8; the author's question) | Replace the punctuated and clause-like items. | Replace the clause-like chunks in five descriptions and two notes lines. | Ruling: a fixed formula or frame of up to three words with no writer-built clause is a label (*sa loob ng*, *para sa*, *puwede po ba*, *para po*, *bayad po*, *mano po*, *utang na loob*, *bahala na*, *sa tingin ko*); anything with a verb and its own arguments, or sentence punctuation, was replaced (*Pakiulit.*, *ang batang kumakain*, *Sino ang …? Ako ang …*, *titingnan ko*, *gusto kong maging*, *gumawa ng desisyon*, *ano sa tingin mo*). | A and B agreed on every item they both named. The owner may want a stricter rule (single words only), which would touch about 20 example cells (map call 13). | owner |
| D5 | Feed evidence granularity and mastery sign-off (B4, partly) | — | A feed-path clause in every block. | One default mastery and evidence rule at the head of the notes, as for ms. | Per-block clauses are explicit but would be ~200 near-identical lines that drift. The `MasteryRule` owner signs off the default rule and the CEFR-band rubric and decides whether per-concept feed items are needed in data; spoken mastery waits for a tl recogniser (map call 14). | owner |
| D6 | Primary frequency source (B5; the author's §5 item 1) | — | Filtered FineWeb-2 as primary contradicts STANDARD.md, the brief and the map. | Migration: the primary is now FLEURS `fil_ph` (treated as CC BY-SA 4.0), with caption counts as re-ranker; FineWeb-2 (ODC-By 1.0) is an internal cross-check. Map and brief now agree with the plan. | ODC-By 1.0 is not in the STANDARD §2.4 allowed set. Whether it joins the set (so FineWeb-2 can rank again), and the lawyer questions on Common Crawl's third-party-rights clause and the GPL-trained server-side model, are owner items (map call 15). | owner |
| D7 | Clitic order detail (A3) | Mark the rarer particles' order as unverified rather than fixed. | — (not raised) | A's fix applied as written: the rarer inner order is hedged and not tested. | Reading S&O72 ch. 6 settles the full order (map call 16). | owner |
| D8 | Forms checked only from memory (interim open item 5; notes §5 items 5 and 12; A10) | — | — | Kept as [I] and listed: the *ni-* allomorph, the *nang* function list, *magsi-*/*magsipag-*, the range of stative *naka-*, *baka*/*siguro*/*malamang*, *sinuman*/*anuman*/*kailanman*, productive reduplication patterns, *galing* vs *mula*, the KWF hyphen rules. | Reading S&O72 ch. 5–6 and the KWF *Manwal* settles most; no content is written on them until then (map call 17). | owner |
| D9 | FE-21 recognition-only exemption and a per-row flag (B3; interim open item 4) | — | `cando.c2.grammar` must not rest on recognition-only concepts. | `fine-modification` and `self-repair-and-restructuring` now serve it productively; the exemption is still needed for `instrumental-ipang`, `deep-affixation-recognition`, `regional-tagalog-recognition`, `archaic-literary-forms`. | The FE-21 exemption and a per-row flag in the tl bundle are the owner's decision; `ConceptTaxonomy.recognitionOnlyIds` holds two French ids (map call 18). | owner |
| D10 | Leipzig corpus and machine-translated web text (interim open items 6–7; notes §5 items 3–4) | — | — | Not settled: Leipzig served an anti-bot page; the `tl.`/`fil.` subdomain sites are only inferred to be machine translation [I]; the spam filter is a word-list heuristic. | Needs a retry from a normal browser and a classifier before the FineWeb-2 cross-check runs on the train file (map call 19). | owner |
| D11 | `docs/curriculum/README.md` count (B11; interim open item 8) | — | Update the index from 202. | Outside this session's files. | The index owner updates tl to 217 (55/53/43/28/22/16) (map call 20). | owner |
| D12 | `interjections-tl` category (interim open item 9; notes §5 item 8) | — | — | Filed as vocabulary (counts for level-up). | Moving it to phrasing is a category change only, no rename; the owner's call (map call 21). | owner |
| D13 | FLoRes licence behind FLEURS (B6; notes §5 item 11) | — | FLEURS derives from FLoRes, whose licence may be CC BY-SA [I]. | Read in the migration: the FLORES README states "FLORES-200: CC-BY-SA 4.0" [V, 9 Dec 2026]. The frequency plan treats FLEURS `fil_ph` as CC BY-SA 4.0 (the stricter licence) and ships derived counts, if ever, as their own CC BY-SA file. | Both licences are in the allowed set; the stricter reading costs only a separate file and the attribution. | resolved |
| D14 | The *sala* stress set in `stress-and-accent-marks` (post-migration check C3) | — | — | Removed from the minimal pairs; the other Wikipedia sets (*baba*, *bata*, *pito*, *kaya*) stay. | Wikipedia's glosses conflict with the checker's [I] dictionary knowledge; a dictionary settles it (map call 23). | owner |
| D15 | Phrasing and register **Pitfalls** hold register guidance, not learner errors (post-migration check C12) | — | — | Kept as written; the field mapping is disclosed in the notes header. | Replacing the 65 entries with typical errors is new authoring, the owner's call (map call 24). | owner |

No other conflicts: A's linguistic findings and B's design findings did not contradict each
other elsewhere, and A16 and B8 overlap and agree.

## Verdict

**PASS (curriculum documents), with owner items.** Both blockers (A1, A2), all seven of A's
majors and all five of B's majors are applied; no concept is pending. Owner items D3–D12 are
map judgement calls 12–21 (and call 22 from D1). None of them makes the files teach something
false as they stand, but D7 and D8 must be settled before content is authored on the forms they
name, and D6 before FineWeb-2 counts shape any shipped order.

**Open, and not an owner decision:** no native review. Every Tagalog form, rule and placement is
AI-written [I] and checked only by two AI reviewers and an AI resolver. No native-speaker check
exists or is promised.

## Post-review changes (migration)

Made on 9 December 2026 by the session 8 migration agent, after the two reviews and the
resolution; **the reviewers did not see these**:
1. **Format.** The interim notes file was split into the five STANDARD files: the map (with a
   new `## Completeness checklist` coverage block), the notes (`### \`id\`` entries with Form /
   Use / Pitfalls / Teach and prove / Sources), `docs/curriculum/phonology/tl.md`,
   `docs/curriculum/frequency/tl.md` and this review file (the interim resolution table is kept
   unchanged under "Resolution detail"). No concept was added, renamed, removed or re-levelled
   (217).
2. **Primary frequency source changed** from filtered FineWeb-2 (ODC-By 1.0) to FLEURS `fil_ph`,
   because ODC-By 1.0 is not in the STANDARD §2.4 allowed set (log D6). The gate declares
   CC BY-SA 4.0, not the card's CC BY 4.0, because the FLORES README read today states
   CC BY-SA 4.0 for FLORES-200 (log D13). The CC BY-SA 4.0 and CC BY 4.0 legal codes, the
   FLEURS card and API metadata, the FLORES README and ODC-By 1.0 were read with curl on
   9 December 2026 [V]; `licence_checked: 2026-12-09 [V]`. The FLEURS `fil_ph` TSVs were
   downloaded, checksummed and counted [V computed]. The map's "Open" note in "Vocabulary
   targets per level" was replaced by a "Settled in the migration" note.
3. **New text not reviewed:** the coverage block's domain and `specific` rows and their notes;
   the per-entry **Sources** field in the notes (built from the map's source column); the
   **Pitfalls** of the 46 vocabulary entries (new, [I]); the pronunciation and vocabulary
   **Use** fields (the map descriptions); phrasing and register **Pitfalls**, which are the former
   "Register boundary" text; the phonology file's IPA tables, allophones and minimal pairs,
   checked against Wikipedia "Tagalog phonology" read today [V, secondary] (the article gives
   five vowel phonemes /i ɛ a ɔ u/, which the file reconciles with the map's historical
   three-vowel account), and its Speech technology notes (TTS: `fil` on the ElevenLabs list per
   the acceptance suite's table, quality not measured); the frequency plan's FLEURS counts,
   proposed band edges `[1000, 2000, 3000, 5000, 7000, 10000]` and its "Lessons and feed"
   section.
4. **Map:** a migration note in the header; judgement calls 12–22 added (every former open
   item); the reference to the interim notes' §4 and §5 repointed.

## Post-migration check (reviewer C)

**Who and what.** A third, independent AI checker (lens: linguistic accuracy and evidence
honesty), run on 9 December 2026 after the migration, given STANDARD §2, this file's
"Post-review changes (migration)" list and the five tl files. It checked **only the migration
additions**: the coverage block rows (all 72 rows read), the 46 vocabulary **Pitfalls** (all
read), the phrasing and register **Pitfalls** (all read), the **Use** and **Sources** fields of
about 30 entries, the phonology file (IPA tables, allophones, every minimal pair, Speech
technology notes) and the frequency file. AI only; no native speaker.

**Re-checked at the source today:**
- Wikipedia "Tagalog phonology" (raw wikitext, curl, 9 Dec 2026) [V, secondary]: the five vowel
  phonemes /i ɛ a ɔ u/, the consonant table, the allophones and the homograph table match the
  phonology file, except C1–C3 below. *baba*/*babá*/*babà*/*babâ*, *bata*/*batà*,
  *pito*/*pitó* and *kaya*/*kayâ* are in the article with the glosses the file gives.
- Licences (curl, 9 Dec 2026) [V]: the CC BY-SA 4.0 legal code at `licence_url` (HTTP 200; the
  §2(a)(1) grant quoted in the frequency file is verbatim; License Elements "Attribution and
  ShareAlike"; no NonCommercial or NoDerivatives term); the FLEURS card (`license: - cc-by-4.0`);
  the Hugging Face API (commit `70bb2e84…`, last modified 2026-05-15, `['cc-by-4.0']`); the
  FLORES README ("FLORES-200: CC-BY-SA 4.0"). `commercial_use: yes` and `share_alike: yes` are
  accurate; the primary did change in the migration (FineWeb-2 → FLEURS `fil_ph`), as declared.
- FLEURS `fil_ph` TSVs downloaded at the pinned commit: all three sha256 checksums match the gate
  block; the counts reproduce within one token (C13) [V computed].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | phonology | Inventory, consonant table | minor | /tʃ dʒ/ sat in rows labelled "Plosive"; the source's own allophone table lists them as (marginal) affricates. Row labels now say so. | applied |
| C2 | phonology | Inventory, main allophones | minor | Only /p b/ were said to be unreleased phrase-finally; the source says this of all the stops, and /d/ + /j/ → [dʒ] was missing. Fixed to the source. | applied |
| C3 | phonology | `stress-and-accent-marks`, minimal pairs | major | The *sala* set copied Wikipedia's glosses ('fault' for unaccented *sala*), which conflict with dictionary senses known to the checker (*salà* 'fault, error'; *sala* 'living room') [I]. A minimal pair with doubtful glosses would be taught; the set was removed and a dictionary check logged. | applied; owner (D14, map call 23) |
| C4 | notes | `family-vocab`, Pitfalls | major | Said Tagalog "splits siblings by age (*ate*, *kuya*)" instead of brother/sister words; *kuya* and *ate* mark both age and gender (older brother, older sister). Rewritten: neutral *kapatid*, *kuya*/*ate* as age-and-gender titles, neutral *pinsan* (gendered cousin words expected by es, pt-BR, fr). | applied |
| C5 | frequency | Status and "Why FLEURS" | minor | Called FLEURS "the only Tagalog text in the allowed set whose licence was read"; the source table itself lists FrequencyWords 2016 and wordfreq `fil` as CC BY-SA 4.0 [V]. Reworded to the real reasons (transcribed speech; the others are as small, or forms-only and frozen) *(judgement)*. | applied |
| C6 | notes | `colors-vocab`, Pitfalls | minor | The native colour words named omitted the common native *dilaw*; added. | applied |
| C7 | notes | `weather-vocab`, Pitfalls | minor | "wind measurement rather than a warning level" set up a false contrast (the signals warn of expected wind strength). Reworded: a signal number read as a wind speed measured on the spot rather than a public warning of the winds expected. | applied |
| C8 | notes | `arts-culture-vocab`, Pitfalls | minor | "OPM taken as any music made in the Philippines" stated a narrower sense of OPM than its common use. Reworded: OPM read as one genre rather than a label for Filipino popular music across genres; *teleserye* glossed as the Filipino TV drama serial [I]. | applied |
| C9 | notes | `false-friends`, `spanish-loan-layer`, Pitfalls | minor | French speakers were credited with assuming "the Spanish sense, spelling and stress" of loans. Now es and pt-BR, with fr only through shared Romance roots; the respelling example made concrete (*k* for *c*/*qu*, *s* for *z*). | applied |
| C10 | notes | `inclusive-exclusive-we`, Pitfalls (pre-migration text, met in the spot-check) | minor | "All six native languages lack the split" contradicted the next clause (zh-Hans 咱们/我们). Now en, es, fr, pt-BR and hi lack it; zh-Hans colloquial split as possible positive transfer [I]. | applied |
| C11 | map | Completeness checklist rows | minor | All 72 rows read; no false claim found. *g-core-irregular-verbs* "no irregular conjugation" is [I] and stays tagged; suffixed stems such as *kunin*, *dalhin* are morphophonology (`affix-sound-changes`), not conjugation classes. No change. | applied (no change needed) |
| C12 | notes | phrasing and register entries, Pitfalls | minor | These hold the former "Register boundary" text (some read only "neutral" or "formal"), not learner errors as STANDARD §2.2 asks. Not false, and the mapping is disclosed in the notes header, but not what the field is for. | owner (D15, map call 24) |
| C13 | frequency | Checks, FLEURS counts | minor | Re-count gave 43,844 tokens and 8,334 types against 43,843 and 8,335; every other figure identical. The difference is which duplicate transcription is kept; the re-count is recorded in Checks. | applied |

**Spot-check without findings:** the other vocabulary Pitfalls (*bigas*/*kanin*, *merienda*,
*masakit*/*may sakit*, *palengke*, *sari-sari*, *tag-init*/*tag-ulan*, *sukli*/*bayad*,
*para po*, *hiya*/*tampo*/*kilig*, *Undas*, *sige*, *load*, *barangay*, *nasawi*/*sugatan*,
*ka-* … *-an*, *pala-*/*mapag-*, swardspeak, *salawikain*) agree with the checker's knowledge
[I]; the phonology Speech technology notes match `acceptance.py` (`fil` in the ElevenLabs
Eleven v4 table) and the brief (no `tl` recogniser routed) [V-doc]. No target-language sentence
was found in the migration text; no id was renamed or deleted. No owner row asked for this
check, so none is closed. Gate counts are unchanged (the suite reads only `open`, which stays
0); `reviewer_c` was added to the gate block.

## Evidence pass (sources fetched)

Date 2026-12-09. Pages were read through WebFetch (a summarising fetch tool); every upgrade rests on a passage it returned. JIPA "Illustrations of the IPA" has no Tagalog article cited by the files, so none was fetched. The Ortograpiyang Pambansa itself is not cited with a URL and was not fetched; the KWF rules stay [V, secondary] via Wikipedia.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Tagalog phonology | https://en.wikipedia.org/wiki/Tagalog_phonology | fetched 2026-12-09 | vowel and consonant tables, allophones, nasal assimilation, loan sounds, stress, tuldik, glottal elision, homograph table, dictionary classes, no tone/rhythm/aspiration statements | 0 | 4 |
| 2 | Wikipedia, Filipino orthography | https://en.wikipedia.org/wiki/Filipino_orthography | fetched 2026-12-09 (first 100,000 of 141,957 characters) | 28 letters since 1987, 2013 Ortograpiyang Pambansa and 2014 Manwal, glottal hyphen, tuldik optional, ng/nang, e/i o/u, loans | 2 | 1 |
| 3 | Glottolog reference 117594 | https://glottolog.org/resource/reference/id/117594 | fetched 2026-12-09 | Schachter and Otanes 1972 bibliographic details | 0 | 0 |
| 4 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 1(7) elements, 2(a)(1) grant, 3(a), 3(b) | 0 (already [V]) | 0 |
| 5 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched 2026-12-09 | 2(a)(1), 3(a), no NC or SA term | 0 (already [V]) | 0 |
| 6 | FLEURS dataset card | https://huggingface.co/datasets/google/fleurs (README at raw/main/README.md) | fetched 2026-12-09 (landing page returned navigation only; the raw README was read in parts) | YAML licence, "All datasets are licensed under ... (CC-BY)", fil_ph config, rows 1,884 + 418 + 964 = 3,266, FLoRes derivation sentence | 0 (already [V]) | 0 |
| 7 | FLORES README | https://github.com/facebookresearch/flores | fetched 2026-12-09 | "FLORES-200: CC-BY-SA 4.0" | 0 (already [V]) | 0 |
| 8 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | 3.1 commercial use, 4.3 notice | 0 (already [V]) | 0 |
| 9 | Azure Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09 | pronunciation assessment table (33 locales, no fil-PH); fil-PH in speech to text, text to speech, language identification | 0 (map source line retagged) | 0 |
| 10 | wordfreq README | https://github.com/rspeer/wordfreq | fetched 2026-12-09 | CC BY-SA 4.0 data, "unlikely to be updated again", fil sources | 0 (retagged with URL) | 0 |
| 11 | FrequencyWords README | https://github.com/hermitdave/FrequencyWords | fetched 2026-12-09 | "CC-by-sa-4.0 for content", OpenSubtitles source (content/2018 path not listed on the page, 404 claim not re-checked) | 0 (retagged with URL) | 0 |
| 12 | KWF library record | https://library.kwf.gov.ph/bib/1571 | unreachable: Anubis bot-protection page | none | 0 | 0 |

Upgrades (3, [I] to [V]): phonology "Unwritten" glottal-stop hyphen line, phonology "Variable vowels" line (both source 2), map Himmelmann (2005) bibliographic entry (source 1 reference list; pages not checked). The `licence_checked` value was not changed: every licence statement in the gate block was re-read and matches.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/tl.md | Length, stress, tone | dictionary classes *malumay*, *mabilis*, *malumi*, *maragsa* tagged [V, secondary] | only *malumay* is named by the article; the other three classes downgraded to [I] (map [V-doc]) | 1 |
| 2 | phonology/tl.md | `stress-and-accent-marks` Target | four classes tagged [V, secondary] | four classes [I]; accent marks stay [V, secondary] | 1 |
| 3 | phonology/tl.md | Inventory, vowels | schwa accepted by the KWF "only" in loans from other Philippine languages | "in some loans" (article wording) | 1 |
| 4 | phonology/tl.md | Inventory, consonants | /ɾ/ free variation between [ɾ], [r], [ɹ] | adds [ɽ], which the article marks "citation needed" | 1 |
| 5 | tl.md | Orthography, accent marks | the rules say the marks are "not mandatory" (quoted) | the article says optional, used to show pronunciation or tell homophones apart; quotation removed | 2 |

No correction contradicts a reviewer finding or a resolved log row (D14 on the *sala* set is untouched; the article's homograph table does list *sala* with the glosses D14 doubted, so the owner row stands for a dictionary check).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (14 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-tl-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `tl.md:152` | [V Glottolog, glottolog.org/resource/reference/id/117594, re… | hold | Glottolog 117594: UC Press, Berkeley and Los Angeles, 1972, x+566pp., reprinted 1983 |
| 2 | `tl.md:157` | [V Wikipedia Tagalog phonology reference list, en.wikipedia.… | hold | Tagalog phonology raw: Himmelmann 2005, Routledge |
| 4 | `phonology/tl.md:38` | [V Wikipedia Tagalog phonology, en.wikipedia.org/wiki/Tagalo… | hold | raw: [ə] ⟨ë⟩ accepted by the KWF in loanwords from other Philippine languages |
| 12 | `frequency/tl.md:85` | [V FrequencyWords README, github.com/hermitdave/FrequencyWor… | hold | FrequencyWords README: CC-by-sa-4.0 content |
| 13 | `frequency/tl.md:86` | [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12… | hold | wordfreq README: fil, 3 sources; data CC BY-SA 4.0 |
