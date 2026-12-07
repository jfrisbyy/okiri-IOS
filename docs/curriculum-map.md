# Okiri curriculum map: beginner to mastery (A1 to C2)

**Status:** final concept list for implementation, 7 December 2026. It applies the owner's
answers to D1–D13 (section 4) to the earlier draft. First deliverable of the decision
"Curriculum from beginner to fluency, worked backwards" (`redesign-pass3-notes.md`, "Decided
(7 December 2026, latest)").

**What this is.** For each CEFR level it sets out what a learner can do at the end of it,
the concepts that level needs (as `ConceptTaxonomy` ids), the vocabulary target, what is
authored today, what each concept needs so that *both* paths (full lessons and the feed) can
prove mastery, and what feed media a learner at that level can follow. C1 is Okiri's
"fluent"; C2 is the top level and is fully mapped (D1).

**What this is not.** It contains no French content and no word lists. Where it names French
forms (*au*, *je voudrais*), they are labels for a grammar point, as in the taxonomy. All new
French goes through the authoring pipeline in `workplan.md`.

**How to read it.** Sections 1 to 4 (summary, gaps, authoring order, decisions) take about
ten minutes. Section 5 gives the placement decisions and section 6 the new concepts. Section
7 covers the levels one by one. Sections 8 to 11 give the shared templates and the sources.
Appendix A holds the per-concept table. The final section, "Implementation list", is the
change to apply to `ConceptTaxonomy.swift`.

**Counts were computed from the files** (`ConceptTaxonomy.swift` and
`FoundationContent.json`, 7 December 2026). Before this revision: 181 concepts, of which 82
are authored, with 998 items. After it: 234 concepts (53 new, 17 moved to another level).
Authored content is unchanged at 82 concepts and 998 items, because moving a concept changes
its band, not its content.

**Update (B1/A1 content merge, December 2026).** The staged B1 groups and the three new A1
pronunciation concepts (`ios/tools/content-staging/b1/`) are now merged: 117 concepts are
authored, with 1,426 items (A1 48 / 588, A2 32 / 385, B1 37 / 453). The table and total
below carry these counts; the gap analysis in sections 2 and 3 predates the merge.

**Sources and judgement.** Can-do statements paraphrase the CEFR Companion Volume (section
11). Placement and new-concept decisions rest on three things: counts from the content
files, the CEFR scales, and my general knowledge of French-as-a-foreign-language syllabi.
Where the last of these carries a claim, it is marked *(judgement)*. Nothing here has been
checked against the Beacco référentiels yet (D13).

---

## 1. Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through simple, predictable exchanges when the other person slows down and helps | Handles routine daily tasks; talks about the past and about plans in simple sentences | Independent: travel, work, opinions and stories on familiar topics | Talks with fluent speakers on most topics without strain; follows and builds an argument | Practical fluency: implicit meaning, register, slang, and long complex texts | Understands virtually everything with ease; conveys fine shades of meaning; mediates between texts, people and cultures |
| **Taxonomy concepts, before → after** | 35 → 52 | 39 → 40 | 41 → 47 | 36 → 45 | 30 → 33 | 0 → 17 |
| **Moved in / out (D2)** | +10 | +4 / −10 | −4 | +2 | −3 | +1 |
| **New concepts (D1, D3, D9)** | 7 | 7 | 10 | 7 | 6 | 16 |
| **Counted for level-up** (excluding pronunciation, D8) | 43 | 37 | 45 | 43 | 32 | 15 |
| **Authored (full v2 content)** | 48 | 32 | 37 | **0** | **0** | **0** |
| **Authored items** | 588 | 385 | 453 | 0 | 0 | 0 |
| **Unauthored phrasing/register concepts (need schema extension)** | 4 | 6 | 10 | 14 | 15 | 10 |
| **Measured French vocabulary, X-Lex, of the top 5,000 lemmas** (Milton & Alexiou 2009) | ~1,160 | ~1,650 | ~2,420 | ~2,630 | ~3,210 | ~3,525 |
| **Okiri receptive target, cumulative lemmas** (D5; the C2 figure is a new proposal) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** (standard European French only, D12) | Learner-directed, very slow, with visuals, French and English subtitles | Slow and clear, images help, French subtitles | Standard speech at moderate speed on familiar topics | Normal speed: news, most films | Fast, overlapping, familiar speech and slang | Anything in the standard variety: dense debate, literary readings, wordplay-heavy comedy |
| **Proving content on the feed path** (Say-it lines, scene prompts and recall quick checks tagged to a concept) | 0 | 0 | 0 | 0 | 0 | 0 |

**Total:** 234 concepts, 117 authored, 1,426 items. That leaves 117 concepts unauthored: 4 at
A1, 8 at A2, 10 at B1, 45 at B2, 33 at C1 and 17 at C2.

| Level | Before | Moved out | Moved in | New | After |
|---|---|---|---|---|---|
| A1 | 35 | 0 | 10 | 7 | 52 |
| A2 | 39 | 10 | 4 | 7 | 40 |
| B1 | 41 | 4 | 0 | 10 | 47 |
| B2 | 36 | 0 | 2 | 7 | 45 |
| C1 | 30 | 3 | 0 | 6 | 33 |
| C2 | 0 | 0 | 1 | 16 | 17 |
| **Total** | **181** | **17** | **17** | **53** | **234** |

## 2. Main gaps, ranked by impact on a beta

1. **A1 and A2 are no longer fully authored.** Adding concepts (D3, D9) puts 7 unauthored
   concepts at A1 and 8 at A2 (`relative-qui-que` moves down unauthored). Levelling up
   needs every concept in the band mastered, so **nobody can certify A1 until the 7 new A1
   concepts are authored.** The 17 level moves themselves need no new content: 124 items
   move from A2 to A1 and 36 from B1 to A2 with their concepts, and 7 items need a
   level-fit review (section 5).
2. **B1 is 89% unauthored: 42 of 47 concepts.** A learner who completes A2 reaches a level
   where only 5 concepts can be taught. Learners who already did French at school are
   likely to place around A2 or B1, so this is the next wall a beta meets. About 500 items,
   126 probes and 42 teaching cards are needed.
3. **The feed path cannot prove mastery of any concept today, at any level.** The mastery
   rule needs answers on two different days, both recognition and recall, and, for grammar,
   one productive use. What the feed has now:
   - **Micro lessons** ask only multiple-choice and true/false questions, so they test
     recognition (`FeedPractice.microItem`).
   - **Quick checks** test word meanings by recognition, and they are not linked to any
     concept.
   - **Speaking prompts** number 19, at A2–B2 only, and none is tagged with a concept
     (`SpeakingPrompts.swift`).
   - **Talk and Text scenes** are decided but not built. The 8 existing `ConverseScenario`s
     carry no concept tags.

   So a learner who only uses the feed can never level up. Fixing this takes engine work
   (concept-tagged recall checks, Say-it lines and scene targets) and new content for all
   234 concepts (D6).
4. **The situational schema extension has not landed, and it now gates more of the map.**
   59 of the 152 unauthored concepts are phrasing or register concepts (A1: 4, A2: 6, B1:
   10, B2: 14, C1: 15, C2: 10). They need the optional `whenToUse`, `situation` and `frame`
   fields (`spec-concept-map.md` §9.2). Neither the loader nor the validator has them yet.
5. **Mediation and online interaction have no practice format.** The 20 mediation and
   online-interaction concepts (section 6) ask the learner to pass on, summarise or steer
   something. That needs a source (a text, a message or a thread) plus a free response,
   graded as D7 sets out: a pattern match on target forms, with an LLM check on top. No
   current item type carries a source text *(judgement, from reading the schema in
   `workplan.md`)*.
6. **Vocabulary is barely modelled.** The vocabulary concepts hold 185 items at A1, 85 at A2
   and 12 at B1, while about 1,000 to 2,000 words are expected by the end of A2. A learner
   can master every A1 concept while knowing a few hundred words. Concept mastery alone does
   not show that a level's vocabulary is in place (D4, D5).
7. **Pronunciation cannot be proven yet.** Say-it is graded from a transcript only
   (`roadmap.md`), so it cannot judge articulation. The 19 pronunciation concepts stay out
   of the level-up requirement until phoneme-level scoring exists (D8).
8. **The clip-difficulty thresholds are starting values.** No published speech-rate
   threshold per CEFR level exists that I could verify. Section 10 gives the values the owner
   accepted (D11); they are recalibrated from beta signals.

## 3. Authoring order

0. **Engine prerequisites, in parallel with step 1. These are code, not content.**
   - (a) Concept-tagged quick checks with a recall format, typed or choose-the-form.
   - (b) Concept-tagged Say-it lines, with accepted variants for transcript grading.
   - (c) Scene prompts with target concepts and a "correct use" check (D7).
   - (d) The situational schema extension.
   - (e) Band reach and the placement cap, which `spec-concept-map.md` §7 says must land
     before any B2, C1 or C2 content.
   - (f) The taxonomy change in the "Implementation list", including the refresh of
     persisted concept levels.
   - (g) A mediation task format: a source text or thread plus a free response (gap 5).

   *Status (engine, December 2026):* (a), (b) and the judge for (c) are built, and the
   mastery rule is enforced in one place (`MasteryRule`, used by both paths; the level
   follows it, pronunciation excluded per D8). They reuse the authored items as their
   source — a typed fill-blank or translation for recall, an item's example sentence said
   from its English for Say it, and the items' blanks, alternatives and framed headwords
   as the scene judge's target forms — so no new French was needed to make A1 and A2
   provable from the feed. Talk and Text scene cards themselves are not built yet; the
   judge (`SceneJudge.swift`) is ready for them.
1. **A1 and A2 completion.** Author the 7 new A1 concepts, then the 8 unauthored A2
   concepts (`relative-qui-que` and the 7 new ones), and run the 7 level-fit reviews from
   section 5. This makes A1 and A2 certifiable again.
2. **B1, wave a: the forms most used in conversation, which unlock scenes.**
   `conditionnel-present`, `en-y-pronouns`, `negation-beyond-pas`, `plus-que-parfait`,
   `past-participle-agreement`, `si-clauses-present`, `infinitive-complements`,
   `leaving-verbs`, `work-and-study-vocab`, `expressing-opinion`*, `sequencing-a-story`*,
   `complaints-and-problems`* and `cause-and-consequence`*. (* needs the schema extension.)
3. **Feed proving content for A1 and A2 (92 concepts).** Write Say-it lines, scene prompts
   and recall quick checks, so that most beta learners can level up from the feed. The
   authored items can be reused as the source wherever the pipeline allows.
4. **B1, wave b:** `pronoun-order`, `imperative-with-pronouns`, `relative-dont-ou`,
   `interrogative-pronouns`, `si-clauses-imperfect`, `future-after-quand`,
   `subjunctive-after-emotion`, `gerund-en-participle`, `reversed-verbs-manquer-plaire`,
   `demonstrative-pronouns`, `possessive-pronouns`, `irregular-comparatives`,
   `impersonal-expressions`, `pronominal-verbs-uses`, `reported-speech-present`,
   `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`,
   `bringing-taking-verbs`, `hopes-plans-ambitions`* and `spoken-vs-written-french`*.
5. **B1, wave c:** `written-homophones`, `liaison-rules`, `intonation`, and the four B1
   mediation and online concepts (needs step 0g). Then the feed proving content for B1.
6. **B2,** in prerequisite order, through the same pipeline and audits as every other band,
   with the stricter specialist review for register, idiom and nuance (`workplan.md`).
7. **C1,** the same way.
8. **C2,** the same way.

## 4. Owner decisions (7 December 2026)

The owner answered D1–D13 on 7 December 2026. These answers replace the recommendations in
the earlier draft wherever they differ.

| # | Decision | Owner's answer |
|---|---|---|
| D1 | End point | **C2 is in scope and must be fully mapped.** C2 is reachable, and the map defines C2 as its own level (the C1→C2 difference). C1 is no longer the end point. |
| D2 | Misplaced concepts | **Fix them.** Move each misplaced concept to the level where it belongs. The concept id stays the same (ids are still never renamed or removed); only its band changes. Where only an early slice belongs lower, split it into a new lower concept. There is no beta yet, so no learner certificates need migrating. |
| D3 | New concepts | **Add all of them**, at whatever level they belong, so the whole map is aligned. No grandfathering is needed before beta. |
| D4 | Frequency resource | **Frequency matters: the most-used words must surface first**, so learners get the words they need as early as possible. Research the resource and its licence, and plan frequency-first vocabulary across lessons and the feed (`docs/vocabulary-frequency-plan.md`). |
| D5 | Vocabulary targets | **Accept the proposed targets** (about 1k, 2k, 3k, 5k and 8k+ lemmas, plus a C2 figure). |
| D6 | Feed path proving | **Approved.** Both paths must be able to level a learner up. |
| D7 | Correct use in a scene | **As recommended:** pattern match on target forms first, with an LLM check on top. |
| D8 | Pronunciation | **Transcript match is accepted for practice now. Build phoneme-level scoring.** Pronunciation stays out of the level-up requirement until phoneme scoring exists. |
| D9 | Mediation and online interaction | **In scope.** Add the concepts. |
| D10 | Native review | **No native review.** B2, C1 and C2 content goes through the authoring pipeline and the audits like every other band, with no "preview" label. |
| D11 | Clip-difficulty thresholds | **Accepted** as starting values, recalibrated from beta signals. |
| D12 | French varieties in the feed | **Standard European French only**, at every level, for now. |
| D13 | Beacco référentiels | The owner is finding the books. Work goes ahead meanwhile; the concept list is checked against them when they arrive. |

**Where this revision applies them.** D1: the C2 section in section 7 and the C2 vocabulary
target. D2: section 5. D3 and D9: section 6. D10: no band carries a "preview" label or a
review gate anywhere in this document. D12: the feed media lines in section 7 and the clip
rules in section 10.

---

## 5. Placement decisions (D2)

**Rule.** The id stays; only the band moves. A concept moves whole when its authored items
fit the lower level and all its prerequisites already sit there. It is split only when its
main content belongs higher and just an early slice is needed lower.

**Authored items are never re-tagged to another concept.** An item's content id is
`<skillId>.<n>`, and learner gaps follow it (`workplan.md`, engine-10-6), so moving an item
between concepts would orphan its history. A split therefore creates a new, empty concept,
and its content is written new. A move costs no content work: the items travel with the
concept. "Content impact" lists the items that move and the few that use a form above their
new level. Those go to the specialist pipeline for a level-fit review; nothing is edited
here.

Flags M1–M13 come from the earlier draft. M14–M19 were found while checking A1 content for
forms taught later, and while re-reading the B2–C2 descriptors.

| Flag | Id | Current level | New level | Decision | Reason | Content impact |
|---|---|---|---|---|---|---|
| M1 | `contractions-au-du` | A2 | A1 | Move | A1 places, directions and food need au/du; 74 A1 example strings in 23 A1 skills already use au, aux or du. | 13 items move with the concept. No re-tag. Level-fit check: none found. |
| M2 | `partitive-articles` | A2 | A1 | Move | Ordering food and drink at A1 needs du / de la; 48 A1 strings in 15 skills already use them. | 12 items move. No re-tag. |
| M3 | `countries-prepositions` | A2 | A1 | Move | Saying where you live and where you are from is the central A1 introduction task. | 13 items move. Review `countries-prepositions.6` (a passé composé with être, used as a fixed chunk). |
| M4 | `near-future` | A2 | A1 | Move | Talking about plans with aller + infinitive is standard A1 syllabus content (judgement); its only prerequisite is A1. | 12 items move. No re-tag. Its dependent `futur-simple` stays A2. |
| M5 | `adjective-agreement` | A2 | A1 | Move | `colors-vocab` and `common-adjectives` (A1) already teach agreement; nationality adjectives in self-introduction need it. | 12 items move. No re-tag. `adjective-placement` stays A2. |
| M6 | `everyday-transactions` | A2 | A1 | Move | CEFR A1 interaction includes asking for and giving things, numbers, prices and times; its 13 items are fixed shop and café lines. It already teaches *je voudrais* as a chunk, which covers the A1 slice of `polite-requests`. | 13 items move. No re-tag. Its *je vais prendre* item relies on `near-future`, which moves to A1 too. |
| M6 | `polite-requests` | A2 | A2 | Keep | Its subject is stacking softeners (conditional of *pouvoir*, *ça vous dérange si*, negative questions), which is A2 work. The A1 slice (asking for things with *je voudrais*) is already taught by `everyday-transactions`, which moves to A1. | None. |
| M7 | `liaison` | A2 | A1 | Move | Compulsory liaisons (article + noun, pronoun + verb) occur in the first A1 phrases. Its items are all A1-level phrases. | 12 items move. No re-tag. `liaison-rules` stays B1. Pronunciation is outside the level-up rule until phoneme scoring exists (D8). |
| M8 | `intonation` | B1 | B1 | Split: new `question-intonation` (A1) | Only question intonation is needed at A1; the attitudinal and request-versus-order uses stay B1. | `intonation` is unauthored, so nothing is re-tagged. Add `question-intonation` as a prerequisite of `intonation` (recommended). |
| M9 | `imparfait` | B1 | A2 | Move | CEFR A2 production describes past activities, experiences and how things were; the imparfait of description is usual A2 syllabus content (judgement). `imparfait-vs-pc` (narration) stays B1. | 12 items move. No re-tag. Its items pair it with the passé composé, which is A2. The proposed `past-description-chunks` is withdrawn. |
| M10 | `object-pronouns` | B1 | A2 | Move | Direct and indirect object pronouns are usual A2 syllabus content (judgement); every prerequisite is A1 or A2. | 12 items move. Review `object-pronouns.11` (participle agreement with a preceding object, which is B1 `past-participle-agreement`). |
| M11 | `relative-qui-que` | B1 | A2 | Move | *Qui* and *que* relatives are usual A2 content (judgement); its prerequisite `object-pronouns` moves to A2 with it. | Unauthored: nothing moves. |
| M11 | `savoir-vs-connaitre` | B1 | A2 | Move | Both verbs are everyday A2 vocabulary; the distinction is usually taught when they first appear (judgement). | 12 items move. Review `savoir-vs-connaitre.10` (uses *y*, which stays B1). |
| M12 | `spoken-vs-written-french` | B1 | B1 | Split: new `dropped-ne-in-speech` (A2) | A2 media drop the *ne*; recognising that is the A2 slice. *On* for *nous* is covered by `on-pronoun` and intonation questions by `questions`. The full spoken-versus-written contrast stays B1. | Unauthored, so nothing is re-tagged. |
| M13 | `administrative-french` | C1 | C1 | Split: new `everyday-admin-vocab` (B1) | Bank, post office and appointments are B1 needs; forms, contracts and official correspondence stay C1. | Unauthored, so nothing is re-tagged. |
| M14 (new) | `modal-verbs` | A2 | A1 | Move | A1 `common-verbs` already teaches *pouvoir*, *vouloir* and *devoir* in 8 of its strings, and `tu-vs-vous` in 6; asking whether you can do something is A1 interaction. | 12 items move. No re-tag. |
| M15 (new) | `stressed-pronouns` | A2 | A1 | Move | Forms like *moi* and *toi* appear in 28 strings across 12 A1 skills (greetings, *et toi ?*, *chez moi*). | 13 items move. Review `stressed-pronouns.10` (uses a comparative, which stays A2). |
| M16 (new) | `on-pronoun` | A2 | A1 | Move | *On* for "we" appears in 29 strings across 17 A1 skills; it is how spoken French says "we". | 12 items move. Review `on-pronoun.3` and `on-pronoun.12` (passé composé, imparfait) and `on-pronoun.5` (a future chunk) for A1 level fit. |
| M17 (new) | `passe-simple` | C1 | B2 | Move | B2 reading includes contemporary literary prose, which is mostly narrated in the passé simple (judgement); the concept is recognition-only. Prerequisites are B1 and B2. | Unauthored: nothing moves. `literary-tenses` stays C1. |
| M18 (new) | `conditional-of-report` | C1 | B2 | Move | B2 listening and reading include most TV news and press articles, where the conditional of unverified report is routine. Prerequisites are B1 and B2. | Unauthored: nothing moves. |
| M19 (new) | `regional-accents` | C1 | C2 | Move | The CEFR self-assessment grid allows a C2 listener time to get used to an unfamiliar accent; the C1 cells do not mention accents. Under D12 the feed carries no regional audio, so the concept cannot be practised there before C2 anyway. | Unauthored: nothing moves. Pronunciation is outside the level-up rule (D8). |

**Totals.** 17 level moves (10 to A1, 4 to A2, 2 to B2, 1 to C2), 3 splits (creating
`question-intonation`, `dropped-ne-in-speech` and `everyday-admin-vocab`) and 1 concept kept
where it is (`polite-requests`). 124 authored items move from A2 to A1 and 36 from B1 to A2.
Seven items need a level-fit review: `countries-prepositions.6`, `stressed-pronouns.10`,
`on-pronoun.3`, `on-pronoun.5`, `on-pronoun.12`, `object-pronouns.11` and
`savoir-vs-connaitre.10`.

**Considered and kept.** These also showed up in A1 content or in common syllabi, but stay
where they are:
- `imperative` (A2). A1 content uses it only in fixed direction and instruction phrases,
  which `directions-vocab` already teaches as vocabulary. Forming it is A2 work.
- `reflexive-verbs` (A2). A1 uses only the naming chunk, which `introducing-yourself` will
  teach as a phrase.
- `demonstrative-adjectives` (A2). Four A1 strings use it; it is often taught at A1 or A2
  *(judgement)*, and A1 is already the largest band.
- `negation-beyond-pas` (B1). The A1 `negation` concept already teaches the commonest
  forms in the present. This concept should be scoped to what A1 does not cover: position
  around compound tenses, the forms as subjects, and the restrictive form.
- `literary-tenses` (C1). Recognition of the other literary tenses goes with C1 literary
  reading, and `literary-and-journalistic-register` (C1) depends on it.
- `french-varieties` (C1). Its content is lexical and can be taught from text. D12 keeps
  non-standard audio out of the feed, so it is proven through lessons and recall checks.

**Graph check.** After the moves, splits and new concepts, every prerequisite resolves, none
sits above its dependent's level, the graph has no cycle, and the insertion order in the
implementation list keeps every prerequisite ahead of its dependents. This was checked with
a script against the parsed taxonomy; the harness test `ConceptTaxonomyTests` will check it
again once the change lands.

## 6. New concepts (D3, D9)

**53 new concepts.**
- 20 from the D3 list. The draft proposed 21; `past-description-chunks` is withdrawn
  because it existed only in case `imparfait` stayed at B1, and `imparfait` moves to A2.
- 2 from D2 splits: `question-intonation` and `dropped-ne-in-speech`. The third split,
  `everyday-admin-vocab`, was already on the D3 list.
- 15 mediation and online-interaction concepts at A1–C1 (D9).
- 16 at C2 (D1), of which 4 are mediation or online interaction.

By category: phrasing 30, grammar 7, register 6, vocabulary 6, pronunciation 4. None of the
ids collides with an existing one.

**How mediation and online interaction are covered.** The 2020 Companion Volume adds two
online-interaction scales (online conversation and discussion; goal-oriented online
transactions and collaboration) and three groups of mediation scales (mediating a text,
mediating concepts, mediating communication). The self-assessment grid has a cell for online
interaction and for each mediation group at every level from A1 to C2. Some individual
scales inside those groups have no descriptor at some levels *(recalled, not re-checked)*,
so the concepts follow the grid cells. Each level gets at least one concept per group:

| Level | Online interaction | Mediating a text | Mediating concepts | Mediating communication |
|---|---|---|---|---|
| A1 | `simple-online-posts` | `relaying-simple-information` | `relaying-simple-information` | `relaying-simple-information` |
| A2 | `online-transactions`, `informal-messages` | `relaying-the-main-point` | `group-task-language` | `relaying-the-main-point` |
| B1 | `online-comments-and-replies` | `summarising-a-short-text` | `checking-understanding` | `informal-go-between` |
| B2 | `online-collaboration` | `relaying-detailed-arguments` | `facilitating-a-discussion` | `facilitating-a-discussion` |
| C1 | `online-tone-and-register` | `synthesis-of-sources` | `steering-a-discussion` | `explaining-cultural-references` |
| C2 | `managing-online-friction` | `explaining-how-a-text-works` | `building-consensus` | `cross-cultural-mediation` |

The Companion Volume's mediation can run within one language or between two. Okiri can only
practise the French side: the learner reads or hears a source and produces French. Whether
some sources may be in English (for example, passing on an English notice to a
French-speaking friend) is an open question for the owner. Either way, these concepts need
the mediation task format (section 3, step 0g).

| Id | Level | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|---|
| `introducing-yourself` | A1 | phrasing | Name, age, nationality, where you live and the languages you speak: the central A1 exchange. | `present-irregular`, `avoir-expressions`, `countries-prepositions`, `greetings-politeness` | D3 |
| `likes-and-dislikes` | A1 | phrasing | Saying what you like, love or hate, with the definite article these verbs take. | `present-er-verbs`, `definite-articles` | D3 |
| `alphabet-and-spelling-aloud` | A1 | pronunciation | The letters, accents and symbols needed to spell a name or an email address aloud. | `accent-marks` | D3 |
| `sound-spelling-patterns` | A1 | pronunciation | How common letter groups are pronounced, and the silent third-person plural verb ending. | `silent-final-consonants`, `nasal-vowels` | D3 |
| `question-intonation` | A1 | pronunciation | The rising melody that turns a statement into a yes/no question. | `questions` | D2 split (M8) |
| `simple-online-posts` | A1 | phrasing | Posting a short message about what you did or liked, reacting to a post, and filling in an online form with personal details. | `introducing-yourself`, `likes-and-dislikes` | D9 online |
| `relaying-simple-information` | A1 | phrasing | Passing on a name, time, price or place taken from a sign, a notice or another person. | `numbers-time`, `c-est-il-y-a` | D9 mediation |
| `invitations-and-arrangements` | A2 | phrasing | Suggesting, accepting, declining, fixing a time and place, and apologising. | `modal-verbs`, `near-future`, `days-months-seasons` | D3 |
| `informal-messages` | A2 | register | How informal messages open and close, and the common abbreviations of texting. | `greetings-politeness`, `tu-vs-vous` | D3 |
| `nature-and-animals-vocab` | A2 | vocabulary | Animals, the countryside and the natural world. | `weather-vocab` | D3 |
| `dropped-ne-in-speech` | A2 | register | Recognising that everyday speech often drops the ne of a negative, and knowing not to copy it in writing. | `negation` | D2 split (M12) |
| `online-transactions` | A2 | phrasing | Ordering goods, making a booking and following a website's simple instructions. | `everyday-transactions`, `shopping-money-vocab` | D9 online |
| `relaying-the-main-point` | A2 | phrasing | Telling someone the main point of a short, simple text, message or announcement. | `relaying-simple-information`, `everyday-connectors` | D9 mediation |
| `group-task-language` | A2 | phrasing | Asking what others think, making suggestions and finding agreement in a simple shared task. | `invitations-and-arrangements` | D9 mediation |
| `cause-and-consequence` | B1 | phrasing | Giving reasons and results beyond the basic connectors. | `everyday-connectors` | D3 |
| `complaints-and-problems` | B1 | phrasing | Explaining what is wrong, complaining and asking for it to be put right. | `polite-requests`, `passe-compose-avoir` | D3 |
| `hopes-plans-ambitions` | B1 | phrasing | Talking about wishes, intentions and plans. | `conditionnel-present`, `futur-simple` | D3 |
| `reported-speech-present` | B1 | grammar | Reporting what someone says or asks with a present reporting verb, shifting pronouns but not tenses; relaying a message. | `questions`, `possessive-adjectives` | D3 |
| `housing-vocab` | B1 | vocabulary | Renting, moving and problems with a flat. | `home-vocab` | D3 |
| `everyday-admin-vocab` | B1 | vocabulary | Bank, post office, appointments and simple forms. | `numbers-time`, `polite-requests` | D3; D2 split (M13) |
| `online-comments-and-replies` | B1 | phrasing | Commenting on posts about experiences and opinions, replying in some detail, and asking for clarification in a thread. | `expressing-opinion`, `informal-messages` | D9 online |
| `summarising-a-short-text` | B1 | phrasing | Passing on the information in a clear, well-structured text on a familiar subject. | `relaying-the-main-point`, `reported-speech-present` | D9 mediation |
| `checking-understanding` | B1 | phrasing | Repeating back, asking for clarification and confirming that everyone has understood. | `questions`, `group-task-language` | D9 mediation |
| `informal-go-between` | B1 | phrasing | Passing on in French the main sense of what someone said, for a person who could not follow it. | `reported-speech-present` | D9 mediation |
| `concession-and-opposition` | B2 | phrasing | Conceding a point and contrasting two ideas, beyond what argument-connectors covers. | `argument-connectors`, `subjunctive-after-conjunctions` | D3 |
| `hypothesis-beyond-si` | B2 | grammar | Conditions and hypotheses expressed with other conjunctions, the conditional or a gerund instead of si. | `si-clauses-past`, `subjunctive-after-conjunctions` | D3 |
| `present-participle` | B2 | grammar | The present participle, as distinct from the gerund and from the verbal adjective that agrees. | `gerund-en-participle` | D3 |
| `nominalisation` | B2 | vocabulary | Turning verbs and adjectives into nouns, as written argument does. | `word-building` | D3 |
| `online-collaboration` | B2 | phrasing | Coordinating a group task in a thread or shared document: linking to others' contributions and sorting out misunderstandings. | `online-comments-and-replies`, `polite-disagreement` | D9 online |
| `relaying-detailed-arguments` | B2 | phrasing | Passing on the detailed information and arguments of a complex text in your own field. | `summarising-a-short-text`, `reformulating`, `reported-speech` | D9 mediation |
| `facilitating-a-discussion` | B2 | phrasing | Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil. | `checking-understanding`, `polite-disagreement` | D9 mediation |
| `absolute-participial-clauses` | C1 | grammar | Participle clauses with their own subject, as in formal written narrative. | `present-participle`, `past-participle-agreement` | D3 |
| `wordplay-and-humour` | C1 | phrasing | Recognising and making puns and plays on words. | `idiomatic-fluency`, `written-homophones` | D3 |
| `synthesis-of-sources` | C1 | phrasing | Summarising and combining several documents into one coherent account. | `relaying-detailed-arguments`, `written-cohesion` | D3; D9 mediation |
| `online-tone-and-register` | C1 | register | Reading the intent and implication behind online messages, and matching register to the platform and the reader. | `online-collaboration`, `register-switching` | D9 online |
| `steering-a-discussion` | C1 | phrasing | Weighing up viewpoints, summarising what has been said and tactfully steering a group towards a conclusion. | `facilitating-a-discussion`, `debate-and-persuasion` | D9 mediation |
| `explaining-cultural-references` | C1 | phrasing | Explaining a cultural reference or an implicit meaning, and heading off a misunderstanding before it happens. | `proverbs-and-references`, `facilitating-a-discussion` | D9 mediation |
| `written-narrative-tenses` | C2 | grammar | Using the passé simple and passé antérieur actively and consistently in a written narrative. | `literary-tenses` | D1 |
| `literary-concession-and-hypothesis` | C2 | grammar | The rarer concessive patterns (quelque… que, quoi que and their kin) and the inverted hypotheticals of formal writing. | `concession-and-opposition`, `hypothesis-beyond-si`, `stylistic-inversion`, `literary-tenses` | D1 |
| `nominal-style` | C2 | grammar | The noun-heavy style of headlines, notes and formal reports, and the verbless sentence used for effect. | `nominalisation`, `literary-and-journalistic-register` | D1 |
| `connotation-and-nuance` | C2 | vocabulary | The social and emotional charge of near-synonyms: pejorative, appreciative, dated or ironic. | `synonym-precision` | D1 |
| `rare-and-literary-lexicon` | C2 | vocabulary | Low-frequency and literary vocabulary met in demanding reading, recognised rather than produced. | `academic-lexicon` | D1 |
| `prosody-for-precision` | C2 | pronunciation | Using stress, rhythm and intonation to make finer points of meaning clear. | `expressive-intonation` | D1 |
| `fine-modification` | C2 | phrasing | Degree adverbs, limiting clauses and modal nuance that pin a claim down exactly. | `hedging-and-nuance`, `synonym-precision` | D1 |
| `genre-conventions` | C2 | phrasing | How a review, critique, report, formal letter and essay are organised, and writing each to its conventions. | `written-cohesion`, `literary-and-journalistic-register` | D1 |
| `self-repair-and-restructuring` | C2 | phrasing | Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices. | `reformulating`, `spoken-fillers` | D1 |
| `allusion-and-wordplay` | C2 | phrasing | Catching and making allusions, twisted set phrases and jokes that rely on shared references. | `wordplay-and-humour`, `proverbs-and-references` | D1 |
| `social-meaning-of-variation` | C2 | register | What word choice, grammar and pronunciation signal about a speaker's age, background and attitude. | `register-switching`, `argot-and-familiar-speech` | D1 |
| `institutional-and-diplomatic-register` | C2 | register | The language of official speeches, institutional statements and diplomatic letters, euphemism included. | `administrative-french`, `impersonal-soutenu` | D1 |
| `explaining-how-a-text-works` | C2 | phrasing | Explaining how a text presents its facts and arguments: its evaluative slant, register, understatement and irony. | `synthesis-of-sources`, `irony-and-understatement` | D1; D9 mediation |
| `building-consensus` | C2 | phrasing | Guiding a discussion of complex, abstract topics: drawing out reasoning, then summarising, evaluating and linking contributions towards agreement. | `steering-a-discussion` | D1; D9 mediation |
| `cross-cultural-mediation` | C2 | register | Mediating between French speakers and people from another community, allowing for sociocultural and sociolinguistic differences. | `explaining-cultural-references`, `social-meaning-of-variation` | D1; D9 mediation |
| `managing-online-friction` | C2 | phrasing | Anticipating and defusing misunderstandings, friction and emotional reactions online, and guiding a group's redrafting. | `online-tone-and-register` | D1; D9 online |

---

## 7. Level by level

Can-do statements are paraphrased in my own words from the CEFR Companion Volume scales:
overall oral comprehension, reading, oral production, written production and spoken
interaction, plus vocabulary range, grammatical accuracy and phonological control. The
online-interaction and mediation rows paraphrase the Companion Volume's self-assessment grid
(sources in section 11). They are not quotations. In the concept lists, "(from A2)" marks a
concept moved here under D2 and "(new)" a concept added under D1, D3 or D9.

### A1: Breakthrough

**Can do at the end of A1**

| Skill | Can do |
|---|---|
| Listening | Follows very slow, carefully spoken French with pauses about concrete, familiar things: greetings, numbers, prices, times, simple instructions |
| Reading | Understands very short, simple texts one phrase at a time (signs, menus, short messages), rereading as needed |
| Speaking | Describes self, home and what they do in simple, separate phrases |
| Writing | Writes simple phrases about self, family and likes; fills in a form with personal details; spells their name and address |
| Interaction | Asks and answers simple questions about immediate needs, provided the other person speaks slowly, repeats and helps |
| Online interaction | Posts short greetings and simple statements about what they did and liked; reacts simply to others' posts; completes a very simple online purchase or form |
| Mediation | Passes on simple, predictable information from signs, notices and posters; passes on someone's personal details with help; invites others to contribute with short phrases |

**Concepts (52: 45 authored with 551 items, 7 new)**
- Grammar (21): `definite-articles`, `indefinite-articles`, `noun-gender`, `subject-pronouns`, `present-er-verbs`, `present-irregular`, `basic-prepositions`, `plurals`, `negation`, `questions`, `possessive-adjectives`, `c-est-il-y-a`, `avoir-expressions`, `adjective-agreement` (from A2), `partitive-articles` (from A2), `near-future` (from A2), `modal-verbs` (from A2), `on-pronoun` (from A2), `stressed-pronouns` (from A2), `contractions-au-du` (from A2), `countries-prepositions` (from A2).
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `guttural-r`, `nasal-vowels`, `silent-final-consonants`, `accent-marks`, `elision`, `liaison` (from A2), `alphabet-and-spelling-aloud` (new), `sound-spelling-patterns` (new), `question-intonation` (new).
- Phrasing (5): `everyday-transactions` (from A2), `introducing-yourself` (new), `likes-and-dislikes` (new), `simple-online-posts` (new), `relaying-simple-information` (new).
- Register (2): `greetings-politeness`, `tu-vs-vous`.

**New concepts at A1**

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `introducing-yourself` | phrasing | Name, age, nationality, where you live and the languages you speak: the central A1 exchange. | `present-irregular`, `avoir-expressions`, `countries-prepositions`, `greetings-politeness` | D3 |
| `likes-and-dislikes` | phrasing | Saying what you like, love or hate, with the definite article these verbs take. | `present-er-verbs`, `definite-articles` | D3 |
| `alphabet-and-spelling-aloud` | pronunciation | The letters, accents and symbols needed to spell a name or an email address aloud. | `accent-marks` | D3 |
| `sound-spelling-patterns` | pronunciation | How common letter groups are pronounced, and the silent third-person plural verb ending. | `silent-final-consonants`, `nasal-vowels` | D3 |
| `question-intonation` | pronunciation | The rising melody that turns a statement into a yes/no question. | `questions` | D2 split (M8) |
| `simple-online-posts` | phrasing | Posting a short message about what you did or liked, reacting to a post, and filling in an online form with personal details. | `introducing-yourself`, `likes-and-dislikes` | D9 online |
| `relaying-simple-information` | phrasing | Passing on a name, time, price or place taken from a sign, a notice or another person. | `numbers-time`, `c-est-il-y-a` | D9 mediation |

**Placement.** Ten concepts move here from A2 (M1–M7, M14–M16). `question-intonation` is
split off from B1 `intonation` (M8). See section 5. A1 is now the largest band; 9 of its 52
concepts are pronunciation, which stays outside the level-up rule for now (D8).

**Vocabulary.** The target is about 1,000 receptive lemmas, mostly from the top-1,000
frequency band. Domains:
- personal identification, nationalities, countries and languages (`introducing-yourself`);
- family, home, food and drink;
- numbers, prices, time and dates;
- weather, clothes and the body;
- places in town and directions;
- jobs (naming only), colours.

The CEFR A1 vocabulary range is a basic repertoire for concrete situations.

**Coverage.** Lessons: 45/52. Micro lessons are possible for 45. Concept-tagged recall
quick checks, Say-it lines and scene prompts: 0/52. Speaking prompts at A1: 0.
`ConverseScenario`s at A1: 4, none concept-tagged.

**Feed media.** Learner-directed French, ads, children's content and short vlogs with
strong visuals, in standard European French (D12). The CEFR A1 learner follows only very
slow, clear speech, and works out TV headlines and ads from the pictures. Use French and
English subtitles, 0.75× speed and key words taught first (the pass-3 proposal). Thresholds
are in section 10.

### A2: Waystage

| Skill | Can do |
|---|---|
| Listening | Understands phrases and common words about personal matters (family, shopping, local area, work) in slow, clear speech; gets the point of short, clear messages and announcements |
| Reading | Short, simple texts in high-frequency everyday language: ads, menus, timetables, short personal messages |
| Speaking | Describes family, living conditions, routine, past activities and personal experiences as a series of simple phrases |
| Writing | Short notes and messages; a series of sentences joined with simple connectors; a simple thank-you message |
| Interaction | Handles routine exchanges (shops, transport, ordering); makes and answers invitations, suggestions and apologies; rarely keeps a conversation going alone |
| Online interaction | Basic social exchanges online: how they feel, what they are doing or need, replying with thanks, apologies or answers; simple online transactions such as ordering goods; a simple shared task with a supportive partner |
| Mediation | Passes on the main point of short, simple texts on everyday subjects; works with others on a simple practical task, asking what they think and making suggestions; notices disagreement and uses simple phrases to seek agreement |

**Concepts (40: 32 authored with 385 items, 8 unauthored)**
- Grammar (20): `adjective-placement`, `reflexive-verbs`, `passe-compose-avoir`, `passe-compose-etre`, `prepositions-place-time`, `present-ir-re-verbs`, `imperative`, `il-faut-necessity`, `futur-simple`, `venir-de-recent-past`, `etre-en-train-de`, `de-after-negation`, `quantity-expressions`, `demonstrative-adjectives`, `comparatives-superlatives`, `adverb-formation`, `depuis-pendant-il-y-a`, `imparfait` (from B1), `object-pronouns` (from B1), `relative-qui-que` (from B1).
- Vocabulary (9): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `savoir-vs-connaitre` (from B1), `nature-and-animals-vocab` (new).
- Pronunciation (3): `e-muet`, `vowel-contrasts`, `rhythm-and-stress`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements` (new), `online-transactions` (new), `relaying-the-main-point` (new), `group-task-language` (new).
- Register (3): `polite-requests`, `informal-messages` (new), `dropped-ne-in-speech` (new).

**New concepts at A2**

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `invitations-and-arrangements` | phrasing | Suggesting, accepting, declining, fixing a time and place, and apologising. | `modal-verbs`, `near-future`, `days-months-seasons` | D3 |
| `informal-messages` | register | How informal messages open and close, and the common abbreviations of texting. | `greetings-politeness`, `tu-vs-vous` | D3 |
| `nature-and-animals-vocab` | vocabulary | Animals, the countryside and the natural world. | `weather-vocab` | D3 |
| `dropped-ne-in-speech` | register | Recognising that everyday speech often drops the ne of a negative, and knowing not to copy it in writing. | `negation` | D2 split (M12) |
| `online-transactions` | phrasing | Ordering goods, making a booking and following a website's simple instructions. | `everyday-transactions`, `shopping-money-vocab` | D9 online |
| `relaying-the-main-point` | phrasing | Telling someone the main point of a short, simple text, message or announcement. | `relaying-simple-information`, `everyday-connectors` | D9 mediation |
| `group-task-language` | phrasing | Asking what others think, making suggestions and finding agreement in a simple shared task. | `invitations-and-arrangements` | D9 mediation |

**Placement.** `imparfait`, `object-pronouns`, `relative-qui-que` and `savoir-vs-connaitre`
move here from B1 (M9–M11). Ten concepts leave for A1. `dropped-ne-in-speech` is split off
from B1 `spoken-vs-written-french` (M12). The draft's `past-description-chunks` is
withdrawn, since `imparfait` itself is now A2.

**Vocabulary.** The target is about 2,000 receptive lemmas, cumulative. Domains:
- daily routine, shopping and money;
- travel, transport and hotels;
- health and the doctor;
- free time and sport;
- describing people, feelings;
- school and work basics, holidays;
- phone, messages and online shopping;
- nature and animals (`nature-and-animals-vocab`).

CEFR A2 vocabulary covers routine transactions and basic needs.

**Coverage.** Lessons: 32/40. Micro lessons are possible for 32. Recall quick checks,
Say-it lines and scenes: 0/40. Six unauthored concepts need the schema extension. Speaking
prompts: 2 categories tagged A2, not concept-tagged. Scenarios at A2: 3.

**Feed media.** Slow, clear standard European French where the pictures help a lot:
recipes, travel vlogs, trailers. One speaker addressing the camera is easier than overheard
conversation, which the CEFR rates harder. French subtitles, with English on tap.

### B1: Threshold

| Skill | Can do |
|---|---|
| Listening | Main points of clear, standard speech on familiar matters (work, school, leisure); main points of TV and radio on familiar topics when delivery is fairly slow and clear; films where the action carries the story |
| Reading | Straightforward factual texts on own interests; personal letters describing events, feelings and wishes |
| Speaking | Tells a story or the plot of a film or book; describes experiences, hopes and plans; gives short reasons for opinions |
| Writing | Simple connected text on familiar topics; personal letters describing experiences and impressions |
| Interaction | Copes with most travel situations; joins unprepared conversations on familiar topics; checks and confirms information; explains a problem or complains |
| Online interaction | Exchanges about experiences, events, impressions and feelings, given time to prepare; asks for and gives simple clarifications; takes part in an online group project when visuals support the harder ideas |
| Mediation | Passes on the information in clear, well-structured texts on familiar subjects; helps define a task and asks others to contribute and explain; checks understanding by repeating back; passes on the main sense of what is said on familiar subjects |

**Concepts (47: 5 authored with 62 items, 42 unauthored)**
- Grammar (25): `imparfait-vs-pc`, `subjunctive-intro`, `en-y-pronouns`, `pronoun-order`, `imperative-with-pronouns`, `possessive-pronouns`, `demonstrative-pronouns`, `reversed-verbs-manquer-plaire`, `relative-dont-ou`, `interrogative-pronouns`, `plus-que-parfait`, `past-participle-agreement`, `conditionnel-present`, `si-clauses-present`, `si-clauses-imperfect`, `future-after-quand`, `subjunctive-after-emotion`, `gerund-en-participle`, `infinitive-complements`, `pronominal-verbs-uses`, `impersonal-expressions`, `negation-beyond-pas`, `irregular-comparatives`, `written-homophones`, `reported-speech-present` (new).
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `false-friends`, `leaving-verbs`, `bringing-taking-verbs`, `housing-vocab` (new), `everyday-admin-vocab` (new).
- Pronunciation (2): `liaison-rules`, `intonation`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence` (new), `complaints-and-problems` (new), `hopes-plans-ambitions` (new), `online-comments-and-replies` (new), `summarising-a-short-text` (new), `checking-understanding` (new), `informal-go-between` (new).
- Register (2): `formal-register`, `spoken-vs-written-french`.

**New concepts at B1**

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `cause-and-consequence` | phrasing | Giving reasons and results beyond the basic connectors. | `everyday-connectors` | D3 |
| `complaints-and-problems` | phrasing | Explaining what is wrong, complaining and asking for it to be put right. | `polite-requests`, `passe-compose-avoir` | D3 |
| `hopes-plans-ambitions` | phrasing | Talking about wishes, intentions and plans. | `conditionnel-present`, `futur-simple` | D3 |
| `reported-speech-present` | grammar | Reporting what someone says or asks with a present reporting verb, shifting pronouns but not tenses; relaying a message. | `questions`, `possessive-adjectives` | D3 |
| `housing-vocab` | vocabulary | Renting, moving and problems with a flat. | `home-vocab` | D3 |
| `everyday-admin-vocab` | vocabulary | Bank, post office, appointments and simple forms. | `numbers-time`, `polite-requests` | D3; D2 split (M13) |
| `online-comments-and-replies` | phrasing | Commenting on posts about experiences and opinions, replying in some detail, and asking for clarification in a thread. | `expressing-opinion`, `informal-messages` | D9 online |
| `summarising-a-short-text` | phrasing | Passing on the information in a clear, well-structured text on a familiar subject. | `relaying-the-main-point`, `reported-speech-present` | D9 mediation |
| `checking-understanding` | phrasing | Repeating back, asking for clarification and confirming that everyone has understood. | `questions`, `group-task-language` | D9 mediation |
| `informal-go-between` | phrasing | Passing on in French the main sense of what someone said, for a person who could not follow it. | `reported-speech-present` | D9 mediation |

**Placement.** Four concepts leave for A2 (M9–M11). `everyday-admin-vocab` takes the early
slice of C1 `administrative-french` (M13).

**Vocabulary.** The target is about 3,000 receptive lemmas, cumulative. Domains:
- work and study, technology;
- housing, services and basic admin;
- films, books and music (opinions);
- current events basics;
- relationships;
- travel problems.

These follow the CEFR B1 vocabulary range: family, hobbies, work, travel and current events.

**Coverage.** Lessons: 5/47. Micro lessons are possible for 5. Recall quick checks, Say-it
lines and scenes: 0/47. Ten unauthored concepts need the schema extension. Speaking
prompts: 3 categories tagged B1. Scenarios: 1.

**Feed media.** Standard European French at moderate speed on familiar topics: interviews,
short news items, vlogs, and series with a clear plot. French subtitles are optional.

### B2: Vantage

| Skill | Can do |
|---|---|
| Listening | Extended talk and lines of argument on reasonably familiar topics; most TV news and current affairs; documentaries, talk shows and most films in standard French |
| Reading | Articles and reports where the writer takes a stance; contemporary literary prose; reads largely independently, though rare idioms still cause trouble |
| Speaking | Clear, detailed descriptions on a wide range of subjects; explains a viewpoint, weighing the pros and cons of options |
| Writing | Clear, detailed texts; an essay or report arguing for or against; combines information from several sources |
| Interaction | Talks with fluency and spontaneity, so that regular contact with fluent speakers is easy for both sides; takes an active part in discussion and defends views |
| Online interaction | Interacts with several people, linking own contributions to theirs and handling misunderstandings and disagreements when the others are cooperative; justifies ideas and supports the group's work |
| Mediation | Passes on detailed information and arguments from complex texts in own fields; invites reactions, asks people to expand, and develops others' ideas into a coherent line; passes on the significance of statements and viewpoints |

**Concepts (45: none authored)**
- Grammar (22): `subjunctive-after-conjunctions`, `subjunctive-past`, `subjunctive-vs-indicative`, `conditionnel-passe`, `si-clauses-past`, `reported-speech`, `reported-questions`, `passive-voice`, `passive-alternatives`, `causative-faire`, `relative-lequel`, `futur-anterieur`, `participle-agreement-pronominal`, `infinitive-clauses`, `adjective-position-meaning`, `indefinite-pronouns`, `prepositions-nuance`, `stylistic-inversion`, `passe-simple` (from C1), `conditional-of-report` (from C1), `hypothesis-beyond-si` (new), `present-participle` (new).
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `nominalisation` (new).
- Pronunciation (2): `spoken-reductions`, `linking-and-enchainement`.
- Phrasing (12): `verb-noun-collocations`, `argument-connectors`, `structuring-an-argument`, `hedging-and-nuance`, `polite-disagreement`, `cleft-and-dislocation`, `reformulating`, `fixed-prepositional-phrases`, `concession-and-opposition` (new), `online-collaboration` (new), `relaying-detailed-arguments` (new), `facilitating-a-discussion` (new).
- Register (2): `soutenu-courant-familier`, `professional-writing-register`.

**New concepts at B2**

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `concession-and-opposition` | phrasing | Conceding a point and contrasting two ideas, beyond what argument-connectors covers. | `argument-connectors`, `subjunctive-after-conjunctions` | D3 |
| `hypothesis-beyond-si` | grammar | Conditions and hypotheses expressed with other conjunctions, the conditional or a gerund instead of si. | `si-clauses-past`, `subjunctive-after-conjunctions` | D3 |
| `present-participle` | grammar | The present participle, as distinct from the gerund and from the verbal adjective that agrees. | `gerund-en-participle` | D3 |
| `nominalisation` | vocabulary | Turning verbs and adjectives into nouns, as written argument does. | `word-building` | D3 |
| `online-collaboration` | phrasing | Coordinating a group task in a thread or shared document: linking to others' contributions and sorting out misunderstandings. | `online-comments-and-replies`, `polite-disagreement` | D9 online |
| `relaying-detailed-arguments` | phrasing | Passing on the detailed information and arguments of a complex text in your own field. | `summarising-a-short-text`, `reformulating`, `reported-speech` | D9 mediation |
| `facilitating-a-discussion` | phrasing | Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil. | `checking-understanding`, `polite-disagreement` | D9 mediation |

**Placement.** `passe-simple` (recognition) and `conditional-of-report` move here from C1
(M17, M18). B2 reading includes contemporary literary prose and B2 listening most TV news,
which is where the learner meets both.

**Vocabulary.** The target is about 5,000 receptive lemmas. Domains:
- news and media;
- society and politics;
- work and the economy;
- science and the environment;
- arts and culture;
- the learner's own professional field;
- the health and education systems.

CEFR B2 vocabulary range: own field and most general topics, varying wording to avoid
repetition, collocations.

**Coverage.** 0/45 on both paths. Fourteen concepts need the schema extension.

**Feed media.** Standard European French at normal speed: TV news, documentaries, talk
shows, most films, discussions with several speakers. Subtitles off by default.

### C1: Effective operational proficiency (Okiri's "fluent")

| Skill | Can do |
|---|---|
| Listening | Long speech even when it is loosely structured; TV and films without much effort, including a fair amount of slang; notices idioms and shifts of register |
| Reading | Long, complex factual and literary texts, appreciating style; specialised articles outside own field, with rereading and reference tools |
| Speaking | Clear, detailed treatment of complex subjects, developing points and rounding off with a conclusion |
| Writing | Well-structured texts that argue at length; chooses the style and register to suit the reader and genre |
| Interaction | Fluent and spontaneous, almost effortless; little visible searching for words; works around gaps with circumlocution |
| Online interaction | Understands the intentions and implications of contributions on complex, abstract issues; adapts language and register flexibly; deals with communication and cultural problems by clarifying and giving examples |
| Mediation | Passes on the significant ideas of long, complex texts, even outside own field; guides a group with open questions, summarising and weighing viewpoints, and steers it tactfully towards a conclusion; manages ambiguity and explains cultural references |

**Concepts (33: none authored)**
- Grammar (11): `literary-tenses`, `subjunctive-in-relative-clauses`, `subjunctive-after-superlative`, `sequence-of-tenses`, `ne-expletif`, `soutenu-negation`, `participle-agreement-edge-cases`, `perception-and-causative-verbs`, `aspectual-periphrases`, `impersonal-soutenu`, `absolute-participial-clauses` (new).
- Vocabulary (6): `academic-lexicon`, `administrative-french`, `proverbs-and-references`, `anglicisms-and-neologisms`, `french-varieties`, `synonym-precision`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `idiomatic-fluency`, `irony-and-understatement`, `written-cohesion`, `debate-and-persuasion`, `storytelling-and-anecdote`, `wordplay-and-humour` (new), `synthesis-of-sources` (new), `steering-a-discussion` (new), `explaining-cultural-references` (new).
- Register (6): `register-switching`, `argot-and-familiar-speech`, `verlan-and-youth-language`, `strong-language-awareness`, `literary-and-journalistic-register`, `online-tone-and-register` (new).

**New concepts at C1**

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `absolute-participial-clauses` | grammar | Participle clauses with their own subject, as in formal written narrative. | `present-participle`, `past-participle-agreement` | D3 |
| `wordplay-and-humour` | phrasing | Recognising and making puns and plays on words. | `idiomatic-fluency`, `written-homophones` | D3 |
| `synthesis-of-sources` | phrasing | Summarising and combining several documents into one coherent account. | `relaying-detailed-arguments`, `written-cohesion` | D3; D9 mediation |
| `online-tone-and-register` | register | Reading the intent and implication behind online messages, and matching register to the platform and the reader. | `online-collaboration`, `register-switching` | D9 online |
| `steering-a-discussion` | phrasing | Weighing up viewpoints, summarising what has been said and tactfully steering a group towards a conclusion. | `facilitating-a-discussion`, `debate-and-persuasion` | D9 mediation |
| `explaining-cultural-references` | phrasing | Explaining a cultural reference or an implicit meaning, and heading off a misunderstanding before it happens. | `proverbs-and-references`, `facilitating-a-discussion` | D9 mediation |

**Placement.** `passe-simple` and `conditional-of-report` leave for B2; `regional-accents`
leaves for C2 (M19). `administrative-french` keeps its C1 core; its everyday slice is now
B1 `everyday-admin-vocab` (M13).

**Vocabulary.** The target is about 8,000 receptive lemmas or more, plus domain vocabulary.
Domains:
- academic and formal;
- administrative and legal-institutional;
- cultural references and proverbs;
- familiar speech and argot;
- awareness of other varieties' vocabulary (`french-varieties`, taught through lessons);
- the learner's specialist field.

**Coverage.** 0/33 on both paths. Fifteen concepts need the schema extension.

**Feed media.** Anything in standard European French (D12): fast, overlapping talk, stand-up
comedy, debates, slang-heavy films and poor audio. Regional varieties are not served by the
feed, at this level or any other.

### C2: Mastery

**Can do at the end of C2**

| Skill | Can do |
|---|---|
| Listening | Has no difficulty with any kind of spoken language, live or broadcast, even at fast natural speed, given a little time to get used to an unfamiliar accent |
| Reading | Reads virtually every kind of written text with ease, including abstract, structurally complex or highly colloquial ones: manuals, specialised articles and literary works |
| Speaking | Gives a smoothly flowing description or argument in a style that fits the context, structured so that listeners notice and remember the key points |
| Writing | Writes smoothly flowing text in a fitting style; complex letters, reports or articles that make a case with an effective structure; summaries and reviews of professional or literary works |
| Interaction | Takes part effortlessly in any conversation or discussion; at home with idiom and colloquial language; conveys finer shades of meaning precisely; backtracks and restructures around a difficulty so smoothly that others hardly notice |
| Online interaction | Uses a fitting tone and style in virtually any kind of written interaction; anticipates and deals with misunderstandings, communication problems and emotional reactions, adjusting tone with sensitivity |
| Mediation | Explains how a text presents its facts and arguments, including its evaluative slant and most nuances, and points out sociocultural implications such as register, understatement, irony and sarcasm; guides discussion of complex, abstract topics, linking contributions towards agreement; mediates between people of different communities, allowing for sociocultural and sociolinguistic differences |

**What distinguishes C2 from C1**
- **Effort.** C1 follows films and television "without too much effort"; C2 has no
  difficulty with any kind of spoken language. C1 reads specialised texts with rereading;
  C2 reads virtually everything with ease, literary works included.
- **Precision over fluency.** C1 already speaks fluently and precisely. C2 adds finer
  shades of meaning and awareness of connotation, and its repairs are invisible to the
  listener.
- **Structure for the reader.** C2 speech and writing are organised so that the reader or
  listener notices and remembers the important points. C2 adds summaries and reviews of
  professional and literary works.
- **Mediation.** C1 passes on and steers. C2 explains *how* a text works (its slant,
  register, irony) and mediates between communities, not just between texts and people.
- **Control.** The Companion Volume's grammatical accuracy scale describes C2 control of
  complex language as consistent even while attention is on something else, such as
  planning ahead or watching the listener's reaction *(recalled from the linguistic scales,
  not re-read this session)*.
- **Not a native-speaker target.** The 2020 Companion Volume removed the native speaker as
  the yardstick for the top levels *(recalled; spot-check against the text)*. C2 is
  measured by the descriptors above, not by sounding native, and keeping a foreign accent
  does not stop a learner reaching it.

**Concepts (17, none authored)**
- Grammar (3): `written-narrative-tenses` (new), `literary-concession-and-hypothesis` (new), `nominal-style` (new).
- Vocabulary (2): `connotation-and-nuance` (new), `rare-and-literary-lexicon` (new).
- Pronunciation (2): `regional-accents` (from C1), `prosody-for-precision` (new).
- Phrasing (7): `fine-modification` (new), `genre-conventions` (new), `self-repair-and-restructuring` (new), `allusion-and-wordplay` (new), `explaining-how-a-text-works` (new), `building-consensus` (new), `managing-online-friction` (new).
- Register (3): `social-meaning-of-variation` (new), `institutional-and-diplomatic-register` (new), `cross-cultural-mediation` (new).

Grouped by kind: **grammar** is `written-narrative-tenses`,
`literary-concession-and-hypothesis` and `nominal-style`; **register** is
`social-meaning-of-variation`, `institutional-and-diplomatic-register` and
`cross-cultural-mediation`; **discourse** is `genre-conventions`, `fine-modification`,
`self-repair-and-restructuring` and `explaining-how-a-text-works`; **idiom** is
`allusion-and-wordplay` and `connotation-and-nuance`.

**New concepts at C2**

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `written-narrative-tenses` | grammar | Using the passé simple and passé antérieur actively and consistently in a written narrative. | `literary-tenses` | D1 |
| `literary-concession-and-hypothesis` | grammar | The rarer concessive patterns (quelque… que, quoi que and their kin) and the inverted hypotheticals of formal writing. | `concession-and-opposition`, `hypothesis-beyond-si`, `stylistic-inversion`, `literary-tenses` | D1 |
| `nominal-style` | grammar | The noun-heavy style of headlines, notes and formal reports, and the verbless sentence used for effect. | `nominalisation`, `literary-and-journalistic-register` | D1 |
| `connotation-and-nuance` | vocabulary | The social and emotional charge of near-synonyms: pejorative, appreciative, dated or ironic. | `synonym-precision` | D1 |
| `rare-and-literary-lexicon` | vocabulary | Low-frequency and literary vocabulary met in demanding reading, recognised rather than produced. | `academic-lexicon` | D1 |
| `prosody-for-precision` | pronunciation | Using stress, rhythm and intonation to make finer points of meaning clear. | `expressive-intonation` | D1 |
| `fine-modification` | phrasing | Degree adverbs, limiting clauses and modal nuance that pin a claim down exactly. | `hedging-and-nuance`, `synonym-precision` | D1 |
| `genre-conventions` | phrasing | How a review, critique, report, formal letter and essay are organised, and writing each to its conventions. | `written-cohesion`, `literary-and-journalistic-register` | D1 |
| `self-repair-and-restructuring` | phrasing | Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices. | `reformulating`, `spoken-fillers` | D1 |
| `allusion-and-wordplay` | phrasing | Catching and making allusions, twisted set phrases and jokes that rely on shared references. | `wordplay-and-humour`, `proverbs-and-references` | D1 |
| `social-meaning-of-variation` | register | What word choice, grammar and pronunciation signal about a speaker's age, background and attitude. | `register-switching`, `argot-and-familiar-speech` | D1 |
| `institutional-and-diplomatic-register` | register | The language of official speeches, institutional statements and diplomatic letters, euphemism included. | `administrative-french`, `impersonal-soutenu` | D1 |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents its facts and arguments: its evaluative slant, register, understatement and irony. | `synthesis-of-sources`, `irony-and-understatement` | D1; D9 mediation |
| `building-consensus` | phrasing | Guiding a discussion of complex, abstract topics: drawing out reasoning, then summarising, evaluating and linking contributions towards agreement. | `steering-a-discussion` | D1; D9 mediation |
| `cross-cultural-mediation` | register | Mediating between French speakers and people from another community, allowing for sociocultural and sociolinguistic differences. | `explaining-cultural-references`, `social-meaning-of-variation` | D1; D9 mediation |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings, friction and emotional reactions online, and guiding a group's redrafting. | `online-tone-and-register` | D1; D9 online |

**Why so few new forms.** The C2 descriptors describe range, precision, ease and control far
more than new grammar. Most of the C2 work is deeper command of concepts placed at B2 and C1,
which those concepts' items cannot fully test. So most C2 concepts are phrasing and register
(10 of 17 need the schema extension). The choice of these 16 new concepts is my judgement
from the descriptors, not a published C2 syllabus. Check it against a C2 référentiel or the
DALF C2 specification when available (D13).

**Placement.** `regional-accents` moves here from C1 (M19). Under D12 the feed carries no
regional audio, so its proving content would come from lesson audio only. Pronunciation
stays outside the level-up rule until phoneme scoring exists (D8), so it does not block C2
certification.

**Vocabulary.** The proposed target is about 12,000 receptive lemmas or more, cumulative.
**This is a proposal, not a research finding.** Reasoning: Nation (2006) puts unassisted
reading of written text at 8,000 to 9,000 word *families*, and a family groups several
lemmas, so 8,000 lemmas at C1 sits below that figure. C2 reads virtually everything,
including literary works, which justifies a step up *(judgement)*. X-Lex measures C2
learners at about 3,525 of the top 5,000 lemmas, which is only a floor because the test
stops at 5,000. Domains:
- rare and literary vocabulary (`rare-and-literary-lexicon`), mainly receptive;
- connotation and near-synonym nuance;
- institutional, diplomatic and legal language;
- allusion, humour and cultural reference;
- the learner's specialist fields in depth.

**Coverage.** 0/17 on both paths. Ten concepts need the schema extension; the four
mediation and online concepts also need the mediation task format.

**Feed media.** Anything in standard European French (D12): dense radio and television
debate, specialised lectures, literary readings and audiobooks, theatre, satire and comedy
built on wordplay and allusion, and films with fast, overlapping dialogue or poor audio.
Non-standard varieties stay out of the feed until D12 changes.

---

## 8. Proving-content checklist (template, one per concept)

The mastery rule needs correct answers on two different days, both recognition and recall,
and, for grammar, one productive use (a typed answer, Say it, or correct use in a scene).
Every concept needs enough material for **both** paths to meet that rule on their own.

```
Concept: <id>   Level: <A1..C2>   Category: <grammar|vocabulary|pronunciation|phrasing|register>

FULL LESSON PATH
[ ] teaching: rule (>=60 chars), >=2 examples, >=1 contrast pair, commonMistake
[ ] phrasing/register only: whenToUse, situation on examples, frame on items (schema extension)
[ ] mediation/online only: a source text, message or thread plus a response task (step 0g)
[ ] 3 probes
[ ] 10-12 items; enough of them usable as typed recall (blank + alts)
[ ] validate_foundation_content.py --full passes
[ ] pipeline: specialist author -> simulated student -> specialist re-review
[ ] B2-C2: the stricter specialist review for register, idiom and nuance

FEED PATH
[ ] micro lesson: >=3 usable items (Tuning.feedMicroLessonMinItems)   -> recognition
[ ] >=2 concept-tagged quick checks in a RECALL format (new)          -> recall, second day
[ ] >=3 Say-it lines tagged to the concept, with accepted variants (new) -> production
[ ] >=1 Talk or Text scene prompt naming the concept as a target, with a
    "correct use" check (new)                                          -> production
[ ] pronunciation concepts: Say-it lines that isolate the sound (see D8)

EVIDENCE CHECK (both paths)
[ ] recognition possible on day 1 and recall possible on a later day, without
    repeating the same item
[ ] grammar: at least two independent productive routes (typed, Say it, scene)
```

Rough volume, as a planning figure and not a commitment:

| Content | Size |
|---|---|
| Full lesson content for the 152 unauthored concepts | About 1,820 items, 456 probes and 152 teaching cards |
| Feed proving content for all 234 concepts (2 recall checks, 3 Say-it lines and 1 scene each) | About 1,400 pieces |
| Level-fit reviews of moved items (section 5) | 7 items |

## 9. Vocabulary: estimates, uncertainty, and where the word lists should come from

**Measured estimates.** Milton & Alexiou (2009), as reproduced in Milton & Alexiou's paper on
a Greek vocabulary test, Table 2, give typical French X-Lex scores of:

| Level | Lemmas known, of the top 5,000 |
|---|---|
| A1 | 1,160 |
| A2 | 1,650 |
| B1 | 2,422 |
| B2 | 2,630 |
| C1 | 3,212 |
| C2 | 3,525 |

The same source puts the English figures higher. It argues that the most frequent French
words cover more of a text, so French may need fewer words for the same level. Caveats:
- **The test stops at 5,000 words.** X-Lex only samples the top 5,000 lemmas, so the
  B2–C2 figures are floors, not totals.
- **The populations were classroom learners,** and the test is a self-report yes/no
  checklist corrected for guessing.
- **The figures describe what learners at a level typically know,** not what authentic
  media needs.

**Coverage research (on English, so indicative only).**
- Nation (2006): about 98% known words is needed for unassisted reading, which takes 8,000
  to 9,000 word families for written text and 6,000 to 7,000 for spoken.
- Van Zeeland & Schmitt (2012), as reported in Schmitt, Cobb & Horst's replication: 95% may
  be enough for listening, reachable with 2,000 to 3,000 families.

**Okiri targets (D5).** About 1,000, 2,000, 3,000, 5,000 and 8,000 or more receptive
lemmas, cumulative, for A1 to C1, as accepted by the owner, and about 12,000 or more for C2,
proposed in this revision (section 7, C2). These are planning numbers chosen to make
authentic feed media reachable by B2 and C1. **They are not research findings.** No
productive-vocabulary target is set: productive vocabulary is generally smaller than
receptive, but I found no verified per-level French figure.

**Implication.** The thematic vocabulary concepts cannot carry these numbers. Vocabulary
growth has to come from a frequency list, fed through tap-to-learn, reviews and the
micro-drills, with the most frequent words surfacing first (D4). The concept map's
vocabulary concepts stay the thematic spine.

**Candidate frequency resources.** The research on the resource and its licence, and the
frequency-first plan, belong in `docs/vocabulary-frequency-plan.md` (D4).

| Resource | What it gives | Licence and caveats |
|---|---|---|
| **Lexique** (lexique.org; New, Pallier et al.) | Frequencies for about 140k word forms, with lemma, part of speech, gender and number, phonemic form and syllabification. Version 4.00 frequencies come from film subtitles (about 316M words) | README states **CC BY-SA 4.0**. Share-alike probably applies to any word list derived from it and shipped. Syllable counts are useful for speech rate (section 10) |
| **FLELex** (François, Gala, Watrin & Fairon, LREC 2014; CENTAL, UCLouvain) | Frequencies of lemmas **per CEFR level**, from French-as-a-foreign-language textbooks and readers. 14,236 lemmas, or 17,871 with multiword expressions | **CC BY-NC-SA 4.0**. Commercial use needs the authors' permission. The best fit for level-tagging, if it can be licensed |
| **FrequencyWords** (hermitdave on GitHub) | Word-form lists from OpenSubtitles 2016 and 2018 | Content **CC BY-SA 4.0**, code MIT. The README did not confirm that a French list exists. Not lemmatised. The rights in the underlying subtitles are unclear |
| **Lonsdale & Le Bras, *A Frequency Dictionary of French*** (Routledge, 2009) | The top 5,000 lemmas, with an example and register notes for each | All rights reserved (a commercial book). Use for internal checking only; do not ship its list or examples. A second edition (Law & Le Bras) appears in a retailer listing for 2026; not verified |

## 10. Feed media difficulty per level (for clip tagging)

The pass-3 decision already rates every clip on speech rate, word frequency and sentence
length. Reference point: French read speech averages **about 7.2 syllables per second**
(Pellegrino, Coupé & Marsico 2011, read texts, pauses removed). Spontaneous speech varies
around this. The level bands below are **starting thresholds, accepted by the owner and
recalibrated from beta data** (D11). The CEFR does not publish speech rates.

**Every level serves standard European French only (D12).** Clips in other varieties are
not served, whatever their other tags.

| Level | Speech rate | Known-word coverage | Length and structure | Support | CEFR basis (paraphrased) |
|---|---|---|---|---|---|
| A1 | ≤ about 4.5 syll/s, or played at 0.75× | ≥ 90% of tokens in the learner's known words plus the top 1k | ≤ 60 s; short sentences; one speaker | French and English subtitles; key words taught first; visuals carry the meaning | Very slow, careful speech with pauses; works out headlines and ads from the pictures |
| A2 | ≤ about 5.5 syll/s | ≥ 92% (known plus top 2k) | ≤ 2 min; speaker addresses the camera | French subtitles, English on tap | Slow, clear speech; images a great help |
| B1 | ≤ about 6.5 syll/s | ≥ 95% (known plus top 3k) | Interviews, short news, series | French subtitles optional | Fairly slow, clear standard speech on familiar topics |
| B2 | Normal (about 7 syll/s or more) | ≥ 95–98% | Discussions with several speakers, news, films | None by default | Most TV news and standard-language films |
| C1 | Any, including fast and overlapping | Not limiting | Debates, comedy, familiar speech and slang, poor audio | None | Films with a lot of slang; demanding broadcasts |
| C2 | Any | Not limiting | Dense debate, lectures, literary readings, theatre, wordplay-heavy comedy | None | Any kind of spoken language, live or broadcast, at fast natural speed |

**Tags the clip backend should store,** so that these rules can be applied and later
retuned:
- speech rate, in syllables per second, from transcript timing and syllable counts (for
  example from Lexique);
- the share of tokens in each frequency band (1k, 2k, 3k, 5k, 8k, 12k);
- mean sentence length;
- number of speakers and how much they overlap;
- whether the speech is addressed to the viewer or overheard (the CEFR rates overheard
  conversation harder);
- strength of visual support;
- variety, so that the D12 filter (standard European French only) can be applied and
  later relaxed;
- register (familiar, standard, formal);
- subtitle availability, audio quality, and a profanity flag.

The learner-specific known-word coverage (the pass-3 proposal) is computed at ranking time,
not stored per clip.

---

## 11. Sources

The first group was checked in this session or the previous one.

- **Council of Europe (2020).** *Common European Framework of Reference for Languages:
  Learning, teaching, assessment – Companion volume.* Strasbourg.
  https://rm.coe.int/16809ea0d4. Its existence was confirmed, but coe.int blocked a direct
  fetch from this environment (again on 7 December 2026). Descriptor wording was read in the
  2018 provisional edition (*CEFR Companion Volume with New Descriptors*, the scale pages
  56–136, in a mirror at cefr.schools.ac.cy): oral comprehension subscales, reading,
  TV/film/video, written production, spoken interaction, vocabulary range, grammatical
  accuracy and phonological control. Spot-check against the 2020 text before quoting
  externally. All can-do statements above are paraphrases.
- **Council of Europe, Companion Volume Appendix 2, "CEFR Table 2: Self-assessment grid
  (with online interaction and mediation)".** Read on 7 December 2026 from a copy hosted by
  TU Dortmund (wb.zhb.tu-dortmund.de); its page headers carry the 2018 edition's title. It
  is the source for the online-interaction and mediation rows at every level and for the C2
  listening, reading, speaking, writing and interaction rows. The C2 points on grammatical
  control and on the native-speaker yardstick are recalled from the full scales and were
  not re-read; they are marked in the text.
- **Milton, J. & Alexiou, T.** "Developing a vocabulary size test in Greek as a foreign
  language" (GALA conference paper), Table 2, citing Milton & Alexiou (2009). Read
  directly. The 2009 original is believed to be the chapter "Vocabulary size and the
  Common European Framework of Reference for Languages" in Richards et al. (eds),
  *Vocabulary Studies in First and Second Language Acquisition* (Palgrave, 2009); that
  citation is from memory and not verified. Also Milton, J. (2009), *Measuring Second
  Language Vocabulary Acquisition*, Multilingual Matters (exists; its French table was not
  read).
- **Nation, I.S.P. (2006).** "How large a vocabulary is needed for reading and listening?"
  *Canadian Modern Language Review* 63(1), 59–82. Confirmed through search.
- **Schmitt, N., Cobb, T., Horst, M. et al.** Their replication of van Zeeland & Schmitt
  (2012), Nation (2006) and Cobb (2007), in *Language Teaching*. Used as the source for the
  95% listening figure; van Zeeland & Schmitt was not read directly.
- **Pellegrino, F., Coupé, C. & Marsico, E. (2011).** "A cross-language perspective on
  speech information rate." *Language* 87(3), 539–558. Read; Table 1 gives French as 7.18
  syllables per second.
- **Lexique.** lexique.org; README for Lexique 4.00 (licence and corpus). New, B., Pallier,
  C., Ferrand, L. & Matos, R. (2001), *L'Année Psychologique* 101(3), 447–462.
- **FLELex.** François, T., Gala, N., Watrin, P. & Fairon, C. (2014), LREC 2014. Licence
  from the CENTAL download page.
- **FrequencyWords.** github.com/hermitdave/FrequencyWords (README).
- **Lonsdale, D. & Le Bras, Y. (2009).** *A Frequency Dictionary of French: Core Vocabulary
  for Learners.* Routledge.
- **The content files themselves.** The counts of A1 strings using later forms (section 5)
  come from a pattern search over the `teaching`, `items` and `probes` text of
  `FoundationContent.json`. They are approximate (a word like *on* can match more than the
  pronoun), but each flagged pattern was checked by reading the matching strings.

**Beacco référentiels: existence partly verified, contents not consulted.** These books are
copyrighted and not openly available. All the "expected at this level" claims in this
document come from general knowledge of French-as-a-foreign-language syllabi and the CEFR
scales, **not** from these books (D13).

| Volume | What was verified |
|---|---|
| *Niveau A1 pour le français* | Didier 2007, ISBN 978-2-278-05642-5 (copyright page seen through search) |
| *Niveau A2 pour le français* | Didier 2008, cited by a coursebook guide; authors not verified |
| *Niveau B1 pour le français* | Didier 2011; Beacco, Blin, Houles, Lepage and Riba per one library record |
| *Niveau B2 pour le français* | Beacco, Bouquet and Porquier, Didier 2004; a *Un référentiel* volume and a *Textes et références* volume |
| C1/C2 | Riba's doctoral thesis on specifying C1/C2 for French (Paris 3, HAL tel-01395794) exists. I could not verify a published Didier C1/C2 volume |

---

## Appendix A: coverage per concept

Columns:
- **Items:** authored practice items.
- **Lesson:** full schema v2 content exists.
- **Micro lesson:** at least 3 authored items exist (the micro-lesson minimum).
- **Needs schema extension:** an unauthored phrasing or register concept.
- **Change:** a D2 move (with its flag) or a new concept (with its source decision).

Rows are in the taxonomy order the implementation list produces. **Not shown per row
because the answer is the same everywhere:** concept-tagged recall quick checks, Say-it
lines and scene prompts. These are 0/234.

### A1: 52 concepts, 45 authored, 551 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Change |
|---|---|---|---|---|---|---|---|
| `definite-articles` | Definite articles (le, la, les) | Grammar | 12 | Yes | Yes |  |  |
| `indefinite-articles` | Indefinite articles (un, une, des) | Grammar | 12 | Yes | Yes |  |  |
| `noun-gender` | Noun gender | Grammar | 12 | Yes | Yes |  |  |
| `subject-pronouns` | Subject pronouns | Grammar | 12 | Yes | Yes |  |  |
| `present-er-verbs` | Present tense: -er verbs | Grammar | 12 | Yes | Yes |  |  |
| `present-irregular` | Present tense: être, avoir, aller, faire | Grammar | 12 | Yes | Yes |  |  |
| `basic-prepositions` | Basic prepositions | Grammar | 12 | Yes | Yes |  |  |
| `plurals` | Noun plurals | Grammar | 12 | Yes | Yes |  |  |
| `negation` | Negation (ne… pas) | Grammar | 12 | Yes | Yes |  |  |
| `questions` | Questions (yes/no & information) | Grammar | 12 | Yes | Yes |  |  |
| `possessive-adjectives` | Possessive adjectives | Grammar | 14 | Yes | Yes |  |  |
| `c-est-il-y-a` | C'est / il y a | Grammar | 12 | Yes | Yes |  |  |
| `everyday-vocab` | Everyday vocabulary | Vocabulary | 12 | Yes | Yes |  |  |
| `numbers-time` | Numbers, time & dates | Vocabulary | 14 | Yes | Yes |  |  |
| `family-vocab` | Family | Vocabulary | 12 | Yes | Yes |  |  |
| `food-drink-vocab` | Food & drink | Vocabulary | 12 | Yes | Yes |  |  |
| `home-vocab` | The home | Vocabulary | 12 | Yes | Yes |  |  |
| `colors-vocab` | Colours | Vocabulary | 12 | Yes | Yes |  |  |
| `body-vocab` | The body | Vocabulary | 12 | Yes | Yes |  |  |
| `clothing-vocab` | Clothing | Vocabulary | 12 | Yes | Yes |  |  |
| `weather-vocab` | Weather | Vocabulary | 12 | Yes | Yes |  |  |
| `places-town-vocab` | Places around town | Vocabulary | 12 | Yes | Yes |  |  |
| `directions-vocab` | Directions | Vocabulary | 12 | Yes | Yes |  |  |
| `jobs-vocab` | Jobs | Vocabulary | 12 | Yes | Yes |  |  |
| `days-months-seasons` | Days, months & seasons | Vocabulary | 15 | Yes | Yes |  |  |
| `common-adjectives` | Common adjectives | Vocabulary | 12 | Yes | Yes |  |  |
| `common-verbs` | Common verbs | Vocabulary | 12 | Yes | Yes |  |  |
| `guttural-r` | The French guttural R | Pronunciation | 12 | Yes | Yes |  |  |
| `nasal-vowels` | Nasal vowels (on, an, in) | Pronunciation | 12 | Yes | Yes |  |  |
| `greetings-politeness` | Greetings & politeness | Register | 12 | Yes | Yes | Has content; extension optional |  |
| `silent-final-consonants` | Silent final consonants | Pronunciation | 12 | Yes | Yes |  |  |
| `accent-marks` | Accent marks | Pronunciation | 12 | Yes | Yes |  |  |
| `elision` | Elision (j', l', d') | Pronunciation | 12 | Yes | Yes |  |  |
| `avoir-expressions` | Expressions with avoir | Grammar | 12 | Yes | Yes |  |  |
| `tu-vs-vous` | Tu vs vous | Register | 12 | Yes | Yes | Has content; extension optional |  |
| `adjective-agreement` | Adjective agreement | Grammar | 12 | Yes | Yes |  | Moved from A2 (M5) |
| `partitive-articles` | Partitive articles (du, de la) | Grammar | 12 | Yes | Yes |  | Moved from A2 (M2) |
| `near-future` | Near future (aller + infinitive) | Grammar | 12 | Yes | Yes |  | Moved from A2 (M4) |
| `liaison` | Liaison in connected speech | Pronunciation | 12 | Yes | Yes |  | Moved from A2 (M7) |
| `modal-verbs` | Pouvoir, vouloir, devoir | Grammar | 12 | Yes | Yes |  | Moved from A2 (M14) |
| `on-pronoun` | On (we, people, someone) | Grammar | 12 | Yes | Yes |  | Moved from A2 (M16) |
| `stressed-pronouns` | Stressed pronouns (moi, toi, eux) | Grammar | 13 | Yes | Yes |  | Moved from A2 (M15) |
| `contractions-au-du` | Contractions (au, aux, du, des) | Grammar | 13 | Yes | Yes |  | Moved from A2 (M1) |
| `countries-prepositions` | Prepositions with countries & cities | Grammar | 13 | Yes | Yes |  | Moved from A2 (M3) |
| `everyday-transactions` | Getting served | Phrasing | 13 | Yes | Yes | Has content; extension optional | Moved from A2 (M6) |
| `introducing-yourself` | Introducing yourself | Phrasing | — | No | No | Yes | New (D3) |
| `likes-and-dislikes` | Likes & dislikes | Phrasing | — | No | No | Yes | New (D3) |
| `alphabet-and-spelling-aloud` | Spelling aloud | Pronunciation | — | No | No |  | New (D3) |
| `sound-spelling-patterns` | Reading letter groups aloud | Pronunciation | — | No | No |  | New (D3) |
| `question-intonation` | Question intonation | Pronunciation | — | No | No |  | New (D2 split (M8)) |
| `simple-online-posts` | Simple posts & online forms | Phrasing | — | No | No | Yes | New (D9 online) |
| `relaying-simple-information` | Passing on simple information | Phrasing | — | No | No | Yes | New (D9 mediation) |

### A2: 40 concepts, 32 authored, 385 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Change |
|---|---|---|---|---|---|---|---|
| `adjective-placement` | Adjective placement | Grammar | 12 | Yes | Yes |  |  |
| `reflexive-verbs` | Reflexive verbs | Grammar | 12 | Yes | Yes |  |  |
| `passe-compose-avoir` | Passé composé with avoir | Grammar | 12 | Yes | Yes |  |  |
| `passe-compose-etre` | Passé composé with être | Grammar | 12 | Yes | Yes |  |  |
| `prepositions-place-time` | Prepositions of place & time | Grammar | 13 | Yes | Yes |  |  |
| `everyday-connectors` | Everyday connectors | Phrasing | 12 | Yes | Yes | Has content; extension optional |  |
| `present-ir-re-verbs` | Present tense: -ir and -re verbs | Grammar | 13 | Yes | Yes |  |  |
| `imperative` | The imperative | Grammar | 13 | Yes | Yes |  |  |
| `il-faut-necessity` | Il faut (what has to happen) | Grammar | 11 | Yes | Yes |  |  |
| `futur-simple` | Simple future | Grammar | 11 | Yes | Yes |  |  |
| `venir-de-recent-past` | Venir de (having just done) | Grammar | 12 | Yes | Yes |  |  |
| `etre-en-train-de` | Ongoing action (être en train de) | Grammar | 11 | Yes | Yes |  |  |
| `de-after-negation` | De after a negative | Grammar | 12 | Yes | Yes |  |  |
| `quantity-expressions` | Expressions of quantity | Grammar | 12 | Yes | Yes |  |  |
| `demonstrative-adjectives` | Demonstratives (ce, cette, ces) | Grammar | 12 | Yes | Yes |  |  |
| `comparatives-superlatives` | Comparatives & superlatives | Grammar | 12 | Yes | Yes |  |  |
| `adverb-formation` | Adverbs in -ment | Grammar | 13 | Yes | Yes |  |  |
| `depuis-pendant-il-y-a` | Depuis, pendant, il y a | Grammar | 11 | Yes | Yes |  |  |
| `shopping-money-vocab` | Shopping & money | Vocabulary | 12 | Yes | Yes |  |  |
| `travel-transport-vocab` | Travel & transport | Vocabulary | 12 | Yes | Yes |  |  |
| `health-vocab` | Health & the doctor | Vocabulary | 12 | Yes | Yes |  |  |
| `daily-routine-vocab` | Daily routine | Vocabulary | 12 | Yes | Yes |  |  |
| `leisure-sports-vocab` | Free time & sport | Vocabulary | 12 | Yes | Yes |  |  |
| `describing-people` | Describing people | Vocabulary | 12 | Yes | Yes |  |  |
| `feelings-vocab` | Feelings & moods | Vocabulary | 13 | Yes | Yes |  |  |
| `e-muet` | The mute e | Pronunciation | 12 | Yes | Yes |  |  |
| `vowel-contrasts` | Vowel contrasts (u vs ou, é vs è) | Pronunciation | 12 | Yes | Yes |  |  |
| `rhythm-and-stress` | Rhythm & stress | Pronunciation | 12 | Yes | Yes |  |  |
| `polite-requests` | Polite requests | Register | 12 | Yes | Yes | Has content; extension optional |  |
| `imparfait` | Imparfait | Grammar | 12 | Yes | Yes |  | Moved from B1 (M9) |
| `object-pronouns` | Object pronouns (le, la, lui, leur) | Grammar | 12 | Yes | Yes |  | Moved from B1 (M10) |
| `savoir-vs-connaitre` | Savoir vs connaître | Vocabulary | 12 | Yes | Yes |  | Moved from B1 (M11) |
| `relative-qui-que` | Relative pronouns qui & que | Grammar | — | No | No |  | Moved from B1 (M11) |
| `invitations-and-arrangements` | Invitations & arrangements | Phrasing | — | No | No | Yes | New (D3) |
| `informal-messages` | Text messages & informal emails | Register | — | No | No | Yes | New (D3) |
| `nature-and-animals-vocab` | Nature & animals | Vocabulary | — | No | No |  | New (D3) |
| `dropped-ne-in-speech` | Negatives without ne in speech | Register | — | No | No | Yes | New (D2 split (M12)) |
| `online-transactions` | Ordering & booking online | Phrasing | — | No | No | Yes | New (D9 online) |
| `relaying-the-main-point` | Passing on the main point | Phrasing | — | No | No | Yes | New (D9 mediation) |
| `group-task-language` | Working on a task together | Phrasing | — | No | No | Yes | New (D9 mediation) |

### B1: 47 concepts, 5 authored, 62 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Change |
|---|---|---|---|---|---|---|---|
| `imparfait-vs-pc` | Imparfait vs passé composé | Grammar | 14 | Yes | Yes |  |  |
| `subjunctive-intro` | Subjunctive after il faut que | Grammar | 12 | Yes | Yes |  |  |
| `spoken-fillers` | Spoken fillers (du coup, quoi) | Phrasing | 12 | Yes | Yes | Has content; extension optional |  |
| `idioms` | Common idioms | Phrasing | 12 | Yes | Yes | Has content; extension optional |  |
| `formal-register` | Formal vs informal register | Register | 12 | Yes | Yes | Has content; extension optional |  |
| `en-y-pronouns` | The pronouns en and y | Grammar | — | No | No |  |  |
| `pronoun-order` | Two pronouns at once | Grammar | — | No | No |  |  |
| `imperative-with-pronouns` | Imperative with pronouns | Grammar | — | No | No |  |  |
| `possessive-pronouns` | Possessive pronouns (le mien) | Grammar | — | No | No |  |  |
| `demonstrative-pronouns` | Demonstrative pronouns (celui, ce que) | Grammar | — | No | No |  |  |
| `reversed-verbs-manquer-plaire` | Manquer, plaire and reversed subjects | Grammar | — | No | No |  |  |
| `relative-dont-ou` | Relative pronouns dont & où | Grammar | — | No | No |  |  |
| `interrogative-pronouns` | Question pronouns (qui, que, lequel) | Grammar | — | No | No |  |  |
| `plus-que-parfait` | Plus-que-parfait | Grammar | — | No | No |  |  |
| `past-participle-agreement` | Past participle agreement | Grammar | — | No | No |  |  |
| `conditionnel-present` | Conditional | Grammar | — | No | No |  |  |
| `si-clauses-present` | Si clauses: real conditions | Grammar | — | No | No |  |  |
| `si-clauses-imperfect` | Si clauses: unreal conditions | Grammar | — | No | No |  |  |
| `future-after-quand` | Future after quand and dès que | Grammar | — | No | No |  |  |
| `subjunctive-after-emotion` | Subjunctive after wanting, emotion & doubt | Grammar | — | No | No |  |  |
| `gerund-en-participle` | Gérondif (en + -ant) | Grammar | — | No | No |  |  |
| `infinitive-complements` | Verbs + à or de + infinitive | Grammar | — | No | No |  |  |
| `pronominal-verbs-uses` | Pronominal verbs beyond reflexive | Grammar | — | No | No |  |  |
| `impersonal-expressions` | Impersonal il | Grammar | — | No | No |  |  |
| `negation-beyond-pas` | Negation beyond ne… pas | Grammar | — | No | No |  |  |
| `irregular-comparatives` | Meilleur vs mieux | Grammar | — | No | No |  |  |
| `written-homophones` | Homophones in writing | Grammar | — | No | No |  |  |
| `work-and-study-vocab` | Talking about work | Vocabulary | — | No | No |  |  |
| `technology-internet-vocab` | Technology & the internet | Vocabulary | — | No | No |  |  |
| `false-friends` | False friends | Vocabulary | — | No | No |  |  |
| `leaving-verbs` | Partir, sortir, quitter, laisser | Vocabulary | — | No | No |  |  |
| `bringing-taking-verbs` | Apporter, amener, emporter, emmener | Vocabulary | — | No | No |  |  |
| `liaison-rules` | Liaison: compulsory, forbidden, optional | Pronunciation | — | No | No |  |  |
| `intonation` | Intonation | Pronunciation | — | No | No |  |  |
| `sequencing-a-story` | Telling something in order | Phrasing | — | No | No | Yes |  |
| `expressing-opinion` | Giving an opinion | Phrasing | — | No | No | Yes |  |
| `spoken-vs-written-french` | Spoken vs written French | Register | — | No | No | Yes |  |
| `cause-and-consequence` | Cause & consequence | Phrasing | — | No | No | Yes | New (D3) |
| `complaints-and-problems` | Complaints & problems | Phrasing | — | No | No | Yes | New (D3) |
| `hopes-plans-ambitions` | Hopes, plans & ambitions | Phrasing | — | No | No | Yes | New (D3) |
| `reported-speech-present` | Reporting without a tense change | Grammar | — | No | No |  | New (D3) |
| `housing-vocab` | Housing | Vocabulary | — | No | No |  | New (D3) |
| `everyday-admin-vocab` | Everyday admin | Vocabulary | — | No | No |  | New (D3; D2 split (M13)) |
| `online-comments-and-replies` | Comments & replies online | Phrasing | — | No | No | Yes | New (D9 online) |
| `summarising-a-short-text` | Summarising a short text | Phrasing | — | No | No | Yes | New (D9 mediation) |
| `checking-understanding` | Checking understanding | Phrasing | — | No | No | Yes | New (D9 mediation) |
| `informal-go-between` | Helping two people understand each other | Phrasing | — | No | No | Yes | New (D9 mediation) |

### B2: 45 concepts, 0 authored, 0 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Change |
|---|---|---|---|---|---|---|---|
| `subjunctive-after-conjunctions` | Subjunctive after conjunctions | Grammar | — | No | No |  |  |
| `subjunctive-past` | Past subjunctive | Grammar | — | No | No |  |  |
| `subjunctive-vs-indicative` | Subjunctive or indicative? | Grammar | — | No | No |  |  |
| `conditionnel-passe` | Past conditional | Grammar | — | No | No |  |  |
| `si-clauses-past` | Si clauses: the past you can't change | Grammar | — | No | No |  |  |
| `reported-speech` | Reported speech | Grammar | — | No | No |  |  |
| `reported-questions` | Reported questions & orders | Grammar | — | No | No |  |  |
| `passive-voice` | The passive | Grammar | — | No | No |  |  |
| `passive-alternatives` | What French uses instead of the passive | Grammar | — | No | No |  |  |
| `causative-faire` | Faire + infinitive | Grammar | — | No | No |  |  |
| `relative-lequel` | Relatives after a preposition (lequel) | Grammar | — | No | No |  |  |
| `futur-anterieur` | Future perfect | Grammar | — | No | No |  |  |
| `participle-agreement-pronominal` | Agreement with pronominal verbs | Grammar | — | No | No |  |  |
| `infinitive-clauses` | Avant de, après avoir + infinitive | Grammar | — | No | No |  |  |
| `adjective-position-meaning` | Adjectives that change meaning | Grammar | — | No | No |  |  |
| `indefinite-pronouns` | Tout, chacun, n'importe quel | Grammar | — | No | No |  |  |
| `prepositions-nuance` | Prepositions with a fine edge | Grammar | — | No | No |  |  |
| `stylistic-inversion` | Inversion in writing | Grammar | — | No | No |  |  |
| `news-and-media-vocab` | News & media | Vocabulary | — | No | No |  |  |
| `society-politics-vocab` | Society & politics | Vocabulary | — | No | No |  |  |
| `business-and-economy-vocab` | Work & the economy | Vocabulary | — | No | No |  |  |
| `science-environment-vocab` | Science & the environment | Vocabulary | — | No | No |  |  |
| `arts-culture-vocab` | Arts & culture | Vocabulary | — | No | No |  |  |
| `word-building` | Word families & suffixes | Vocabulary | — | No | No |  |  |
| `spoken-reductions` | Fast speech reductions | Pronunciation | — | No | No |  |  |
| `linking-and-enchainement` | Enchaînement | Pronunciation | — | No | No |  |  |
| `verb-noun-collocations` | Collocations (prendre une décision) | Phrasing | — | No | No | Yes |  |
| `argument-connectors` | Connectors for an argument | Phrasing | — | No | No | Yes |  |
| `structuring-an-argument` | Structuring an argument | Phrasing | — | No | No | Yes |  |
| `hedging-and-nuance` | Hedging | Phrasing | — | No | No | Yes |  |
| `polite-disagreement` | Disagreeing politely | Phrasing | — | No | No | Yes |  |
| `cleft-and-dislocation` | Emphasis (c'est… qui, moi, je…) | Phrasing | — | No | No | Yes |  |
| `reformulating` | Reformulating & summarising | Phrasing | — | No | No | Yes |  |
| `fixed-prepositional-phrases` | Set phrases built on prepositions | Phrasing | — | No | No | Yes |  |
| `soutenu-courant-familier` | The three registers | Register | — | No | No | Yes |  |
| `professional-writing-register` | Professional email & letters | Register | — | No | No | Yes |  |
| `passe-simple` | Passé simple | Grammar | — | No | No |  | Moved from C1 (M17) |
| `conditional-of-report` | Conditional for unverified news | Grammar | — | No | No |  | Moved from C1 (M18) |
| `concession-and-opposition` | Conceding & contrasting | Phrasing | — | No | No | Yes | New (D3) |
| `hypothesis-beyond-si` | Hypotheses without si | Grammar | — | No | No |  | New (D3) |
| `present-participle` | Present participle & verbal adjective | Grammar | — | No | No |  | New (D3) |
| `nominalisation` | Nominalisation | Vocabulary | — | No | No |  | New (D3) |
| `online-collaboration` | Collaborating online | Phrasing | — | No | No | Yes | New (D9 online) |
| `relaying-detailed-arguments` | Relaying a text's arguments | Phrasing | — | No | No | Yes | New (D9 mediation) |
| `facilitating-a-discussion` | Facilitating a discussion | Phrasing | — | No | No | Yes | New (D9 mediation) |

### C1: 33 concepts, 0 authored, 0 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Change |
|---|---|---|---|---|---|---|---|
| `literary-tenses` | The other literary tenses | Grammar | — | No | No |  |  |
| `subjunctive-in-relative-clauses` | Subjunctive in relative clauses | Grammar | — | No | No |  |  |
| `subjunctive-after-superlative` | Subjunctive after a superlative | Grammar | — | No | No |  |  |
| `sequence-of-tenses` | Concordance des temps | Grammar | — | No | No |  |  |
| `ne-expletif` | The expletive ne | Grammar | — | No | No |  |  |
| `soutenu-negation` | Ne on its own | Grammar | — | No | No |  |  |
| `participle-agreement-edge-cases` | Agreement: the hard cases | Grammar | — | No | No |  |  |
| `perception-and-causative-verbs` | Voir faire, entendre dire | Grammar | — | No | No |  |  |
| `aspectual-periphrases` | Aspect carried by verbs | Grammar | — | No | No |  |  |
| `impersonal-soutenu` | Formal impersonal constructions | Grammar | — | No | No |  |  |
| `academic-lexicon` | Academic & formal vocabulary | Vocabulary | — | No | No |  |  |
| `administrative-french` | Administrative French | Vocabulary | — | No | No |  |  |
| `proverbs-and-references` | Proverbs & cultural references | Vocabulary | — | No | No |  |  |
| `anglicisms-and-neologisms` | Anglicisms & new words | Vocabulary | — | No | No |  |  |
| `french-varieties` | Varieties of French | Vocabulary | — | No | No |  |  |
| `synonym-precision` | Choosing between near-synonyms | Vocabulary | — | No | No |  |  |
| `expressive-intonation` | Intonation for attitude | Pronunciation | — | No | No |  |  |
| `idiomatic-fluency` | Idiomatic phrasing | Phrasing | — | No | No | Yes |  |
| `irony-and-understatement` | Irony & understatement | Phrasing | — | No | No | Yes |  |
| `written-cohesion` | Cohesion in writing | Phrasing | — | No | No | Yes |  |
| `debate-and-persuasion` | Debating | Phrasing | — | No | No | Yes |  |
| `storytelling-and-anecdote` | Telling an anecdote | Phrasing | — | No | No | Yes |  |
| `register-switching` | Switching register mid-conversation | Register | — | No | No | Yes |  |
| `argot-and-familiar-speech` | Familiar speech & argot | Register | — | No | No | Yes |  |
| `verlan-and-youth-language` | Verlan & youth language | Register | — | No | No | Yes |  |
| `strong-language-awareness` | Strong language | Register | — | No | No | Yes |  |
| `literary-and-journalistic-register` | Literary & journalistic style | Register | — | No | No | Yes |  |
| `absolute-participial-clauses` | Absolute participle clauses | Grammar | — | No | No |  | New (D3) |
| `wordplay-and-humour` | Wordplay & humour | Phrasing | — | No | No | Yes | New (D3) |
| `synthesis-of-sources` | Synthesising sources | Phrasing | — | No | No | Yes | New (D3; D9 mediation) |
| `online-tone-and-register` | Tone & register online | Register | — | No | No | Yes | New (D9 online) |
| `steering-a-discussion` | Steering a discussion | Phrasing | — | No | No | Yes | New (D9 mediation) |
| `explaining-cultural-references` | Explaining cultural references | Phrasing | — | No | No | Yes | New (D9 mediation) |

### C2: 17 concepts, 0 authored, 0 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Change |
|---|---|---|---|---|---|---|---|
| `regional-accents` | Understanding accents | Pronunciation | — | No | No |  | Moved from C1 (M19) |
| `written-narrative-tenses` | Writing in the literary tenses | Grammar | — | No | No |  | New (D1) |
| `literary-concession-and-hypothesis` | Formal concession & hypothesis | Grammar | — | No | No |  | New (D1) |
| `nominal-style` | Nominal & verbless sentences | Grammar | — | No | No |  | New (D1) |
| `connotation-and-nuance` | Connotation | Vocabulary | — | No | No |  | New (D1) |
| `rare-and-literary-lexicon` | Rare & literary words | Vocabulary | — | No | No |  | New (D1) |
| `prosody-for-precision` | Prosody for precision | Pronunciation | — | No | No |  | New (D1) |
| `fine-modification` | Finer shades of meaning | Phrasing | — | No | No | Yes | New (D1) |
| `genre-conventions` | Genres & their structure | Phrasing | — | No | No | Yes | New (D1) |
| `self-repair-and-restructuring` | Restructuring mid-sentence | Phrasing | — | No | No | Yes | New (D1) |
| `allusion-and-wordplay` | Allusion & play with language | Phrasing | — | No | No | Yes | New (D1) |
| `social-meaning-of-variation` | What speech says about the speaker | Register | — | No | No | Yes | New (D1) |
| `institutional-and-diplomatic-register` | Institutional & diplomatic language | Register | — | No | No | Yes | New (D1) |
| `explaining-how-a-text-works` | Explaining how a text works | Phrasing | — | No | No | Yes | New (D1; D9 mediation) |
| `building-consensus` | Building consensus | Phrasing | — | No | No | Yes | New (D1; D9 mediation) |
| `cross-cultural-mediation` | Mediating between cultures | Register | — | No | No | Yes | New (D1; D9 mediation) |
| `managing-online-friction` | Handling friction online | Phrasing | — | No | No | Yes | New (D1; D9 online) |

---

## Implementation list

The change to apply to `ios/FluentFrenchIOS/Models/ConceptTaxonomy.swift`, in taxonomy
order, level by level. It is complete: 17 level changes and 53 new concepts. No id is
renamed or removed. The new lines are written in the file's own `c(id, name, category,
level, prerequisites, description)` form, ready to paste.

**Counts per level after the change**

| Level | Before | Moved out | Moved in | New | After |
|---|---|---|---|---|---|
| A1 | 35 | 0 | 10 | 7 | 52 |
| A2 | 39 | 10 | 4 | 7 | 40 |
| B1 | 41 | 4 | 0 | 10 | 47 |
| B2 | 36 | 0 | 2 | 7 | 45 |
| C1 | 30 | 3 | 0 | 6 | 33 |
| C2 | 0 | 0 | 1 | 16 | 17 |
| **Total** | **181** | **17** | **17** | **53** | **234** |

By category after the change: grammar 102, phrasing 49, vocabulary 46, pronunciation 19,
register 18.

### A1 (52 concepts after the change: 35 kept, 10 moved in, 7 new)

Level changes. Cut each line from its current place, change the level argument, and paste the lines, in this order, after `tu-vs-vous` under `// MARK: A1 — moved here (D2, owner decision 7 December 2026)`:

| Id | Change | Flag |
|---|---|---|
| `adjective-agreement` | `.A2` → `.A1` | M5 |
| `partitive-articles` | `.A2` → `.A1` | M2 |
| `near-future` | `.A2` → `.A1` | M4 |
| `liaison` | `.A2` → `.A1` | M7 |
| `modal-verbs` | `.A2` → `.A1` | M14 |
| `on-pronoun` | `.A2` → `.A1` | M16 |
| `stressed-pronouns` | `.A2` → `.A1` | M15 |
| `contractions-au-du` | `.A2` → `.A1` | M1 |
| `countries-prepositions` | `.A2` → `.A1` | M3 |
| `everyday-transactions` | `.A2` → `.A1` | M6 |

New concepts. Insert after `everyday-transactions`:

```swift
            // MARK: A1 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("introducing-yourself", "Introducing yourself", .phrasing, .A1, ["present-irregular", "avoir-expressions", "countries-prepositions", "greetings-politeness"],
              "Name, age, nationality, where you live and the languages you speak: the central A1 exchange."),
            c("likes-and-dislikes", "Likes & dislikes", .phrasing, .A1, ["present-er-verbs", "definite-articles"],
              "Saying what you like, love or hate, with the definite article these verbs take."),
            c("alphabet-and-spelling-aloud", "Spelling aloud", .pronunciation, .A1, ["accent-marks"],
              "The letters, accents and symbols needed to spell a name or an email address aloud."),
            c("sound-spelling-patterns", "Reading letter groups aloud", .pronunciation, .A1, ["silent-final-consonants", "nasal-vowels"],
              "How common letter groups are pronounced, and the silent third-person plural verb ending."),
            c("question-intonation", "Question intonation", .pronunciation, .A1, ["questions"],
              "The rising melody that turns a statement into a yes/no question."),
            c("simple-online-posts", "Simple posts & online forms", .phrasing, .A1, ["introducing-yourself", "likes-and-dislikes"],
              "Posting a short message about what you did or liked, reacting to a post, and filling in an online form with personal details."),
            c("relaying-simple-information", "Passing on simple information", .phrasing, .A1, ["numbers-time", "c-est-il-y-a"],
              "Passing on a name, time, price or place taken from a sign, a notice or another person."),
```

### A2 (40 concepts after the change: 29 kept, 4 moved in, 7 new)

Level changes. Cut each line from its current place, change the level argument, and paste the lines, in this order, after `polite-requests` under `// MARK: A2 — moved here (D2, owner decision 7 December 2026)`:

| Id | Change | Flag |
|---|---|---|
| `imparfait` | `.B1` → `.A2` | M9 |
| `object-pronouns` | `.B1` → `.A2` | M10 |
| `savoir-vs-connaitre` | `.B1` → `.A2` | M11 |
| `relative-qui-que` | `.B1` → `.A2` | M11 |

New concepts. Insert after `relative-qui-que`:

```swift
            // MARK: A2 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("invitations-and-arrangements", "Invitations & arrangements", .phrasing, .A2, ["modal-verbs", "near-future", "days-months-seasons"],
              "Suggesting, accepting, declining, fixing a time and place, and apologising."),
            c("informal-messages", "Text messages & informal emails", .register, .A2, ["greetings-politeness", "tu-vs-vous"],
              "How informal messages open and close, and the common abbreviations of texting."),
            c("nature-and-animals-vocab", "Nature & animals", .vocabulary, .A2, ["weather-vocab"],
              "Animals, the countryside and the natural world."),
            c("dropped-ne-in-speech", "Negatives without ne in speech", .register, .A2, ["negation"],
              "Recognising that everyday speech often drops the ne of a negative, and knowing not to copy it in writing."),
            c("online-transactions", "Ordering & booking online", .phrasing, .A2, ["everyday-transactions", "shopping-money-vocab"],
              "Ordering goods, making a booking and following a website's simple instructions."),
            c("relaying-the-main-point", "Passing on the main point", .phrasing, .A2, ["relaying-simple-information", "everyday-connectors"],
              "Telling someone the main point of a short, simple text, message or announcement."),
            c("group-task-language", "Working on a task together", .phrasing, .A2, ["invitations-and-arrangements"],
              "Asking what others think, making suggestions and finding agreement in a simple shared task."),
```

### B1 (47 concepts after the change: 37 kept, 0 moved in, 10 new)

New concepts. Insert after `spoken-vs-written-french`:

```swift
            // MARK: B1 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("cause-and-consequence", "Cause & consequence", .phrasing, .B1, ["everyday-connectors"],
              "Giving reasons and results beyond the basic connectors."),
            c("complaints-and-problems", "Complaints & problems", .phrasing, .B1, ["polite-requests", "passe-compose-avoir"],
              "Explaining what is wrong, complaining and asking for it to be put right."),
            c("hopes-plans-ambitions", "Hopes, plans & ambitions", .phrasing, .B1, ["conditionnel-present", "futur-simple"],
              "Talking about wishes, intentions and plans."),
            c("reported-speech-present", "Reporting without a tense change", .grammar, .B1, ["questions", "possessive-adjectives"],
              "Reporting what someone says or asks with a present reporting verb, shifting pronouns but not tenses; relaying a message."),
            c("housing-vocab", "Housing", .vocabulary, .B1, ["home-vocab"],
              "Renting, moving and problems with a flat."),
            c("everyday-admin-vocab", "Everyday admin", .vocabulary, .B1, ["numbers-time", "polite-requests"],
              "Bank, post office, appointments and simple forms."),
            c("online-comments-and-replies", "Comments & replies online", .phrasing, .B1, ["expressing-opinion", "informal-messages"],
              "Commenting on posts about experiences and opinions, replying in some detail, and asking for clarification in a thread."),
            c("summarising-a-short-text", "Summarising a short text", .phrasing, .B1, ["relaying-the-main-point", "reported-speech-present"],
              "Passing on the information in a clear, well-structured text on a familiar subject."),
            c("checking-understanding", "Checking understanding", .phrasing, .B1, ["questions", "group-task-language"],
              "Repeating back, asking for clarification and confirming that everyone has understood."),
            c("informal-go-between", "Helping two people understand each other", .phrasing, .B1, ["reported-speech-present"],
              "Passing on in French the main sense of what someone said, for a person who could not follow it."),
```

### B2 (45 concepts after the change: 36 kept, 2 moved in, 7 new)

Level changes. Cut each line from its current place, change the level argument, and paste the lines, in this order, after `professional-writing-register` under `// MARK: B2 — moved here (D2, owner decision 7 December 2026)`:

| Id | Change | Flag |
|---|---|---|
| `passe-simple` | `.C1` → `.B2` | M17 |
| `conditional-of-report` | `.C1` → `.B2` | M18 |

New concepts. Insert after `conditional-of-report`:

```swift
            // MARK: B2 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("concession-and-opposition", "Conceding & contrasting", .phrasing, .B2, ["argument-connectors", "subjunctive-after-conjunctions"],
              "Conceding a point and contrasting two ideas, beyond what argument-connectors covers."),
            c("hypothesis-beyond-si", "Hypotheses without si", .grammar, .B2, ["si-clauses-past", "subjunctive-after-conjunctions"],
              "Conditions and hypotheses expressed with other conjunctions, the conditional or a gerund instead of si."),
            c("present-participle", "Present participle & verbal adjective", .grammar, .B2, ["gerund-en-participle"],
              "The present participle, as distinct from the gerund and from the verbal adjective that agrees."),
            c("nominalisation", "Nominalisation", .vocabulary, .B2, ["word-building"],
              "Turning verbs and adjectives into nouns, as written argument does."),
            c("online-collaboration", "Collaborating online", .phrasing, .B2, ["online-comments-and-replies", "polite-disagreement"],
              "Coordinating a group task in a thread or shared document: linking to others' contributions and sorting out misunderstandings."),
            c("relaying-detailed-arguments", "Relaying a text's arguments", .phrasing, .B2, ["summarising-a-short-text", "reformulating", "reported-speech"],
              "Passing on the detailed information and arguments of a complex text in your own field."),
            c("facilitating-a-discussion", "Facilitating a discussion", .phrasing, .B2, ["checking-understanding", "polite-disagreement"],
              "Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil."),
```

### C1 (33 concepts after the change: 27 kept, 0 moved in, 6 new)

New concepts. Insert after `literary-and-journalistic-register`:

```swift
            // MARK: C1 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("absolute-participial-clauses", "Absolute participle clauses", .grammar, .C1, ["present-participle", "past-participle-agreement"],
              "Participle clauses with their own subject, as in formal written narrative."),
            c("wordplay-and-humour", "Wordplay & humour", .phrasing, .C1, ["idiomatic-fluency", "written-homophones"],
              "Recognising and making puns and plays on words."),
            c("synthesis-of-sources", "Synthesising sources", .phrasing, .C1, ["relaying-detailed-arguments", "written-cohesion"],
              "Summarising and combining several documents into one coherent account."),
            c("online-tone-and-register", "Tone & register online", .register, .C1, ["online-collaboration", "register-switching"],
              "Reading the intent and implication behind online messages, and matching register to the platform and the reader."),
            c("steering-a-discussion", "Steering a discussion", .phrasing, .C1, ["facilitating-a-discussion", "debate-and-persuasion"],
              "Weighing up viewpoints, summarising what has been said and tactfully steering a group towards a conclusion."),
            c("explaining-cultural-references", "Explaining cultural references", .phrasing, .C1, ["proverbs-and-references", "facilitating-a-discussion"],
              "Explaining a cultural reference or an implicit meaning, and heading off a misunderstanding before it happens."),
```

### C2 (17 concepts after the change: 0 kept, 1 moved in, 16 new)

Level changes. Cut each line from its current place, change the level argument, and paste the lines, in this order, after `explaining-cultural-references` under `// MARK: C2 — moved here (D2, owner decision 7 December 2026)`:

| Id | Change | Flag |
|---|---|---|
| `regional-accents` | `.C1` → `.C2` | M19 |

New concepts. Insert after `regional-accents`:

```swift
            // MARK: C2 — added for the A1–C2 map (curriculum-map.md, D1, D3, D9)
            c("written-narrative-tenses", "Writing in the literary tenses", .grammar, .C2, ["literary-tenses"],
              "Using the passé simple and passé antérieur actively and consistently in a written narrative."),
            c("literary-concession-and-hypothesis", "Formal concession & hypothesis", .grammar, .C2, ["concession-and-opposition", "hypothesis-beyond-si", "stylistic-inversion", "literary-tenses"],
              "The rarer concessive patterns (quelque… que, quoi que and their kin) and the inverted hypotheticals of formal writing."),
            c("nominal-style", "Nominal & verbless sentences", .grammar, .C2, ["nominalisation", "literary-and-journalistic-register"],
              "The noun-heavy style of headlines, notes and formal reports, and the verbless sentence used for effect."),
            c("connotation-and-nuance", "Connotation", .vocabulary, .C2, ["synonym-precision"],
              "The social and emotional charge of near-synonyms: pejorative, appreciative, dated or ironic."),
            c("rare-and-literary-lexicon", "Rare & literary words", .vocabulary, .C2, ["academic-lexicon"],
              "Low-frequency and literary vocabulary met in demanding reading, recognised rather than produced."),
            c("prosody-for-precision", "Prosody for precision", .pronunciation, .C2, ["expressive-intonation"],
              "Using stress, rhythm and intonation to make finer points of meaning clear."),
            c("fine-modification", "Finer shades of meaning", .phrasing, .C2, ["hedging-and-nuance", "synonym-precision"],
              "Degree adverbs, limiting clauses and modal nuance that pin a claim down exactly."),
            c("genre-conventions", "Genres & their structure", .phrasing, .C2, ["written-cohesion", "literary-and-journalistic-register"],
              "How a review, critique, report, formal letter and essay are organised, and writing each to its conventions."),
            c("self-repair-and-restructuring", "Restructuring mid-sentence", .phrasing, .C2, ["reformulating", "spoken-fillers"],
              "Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices."),
            c("allusion-and-wordplay", "Allusion & play with language", .phrasing, .C2, ["wordplay-and-humour", "proverbs-and-references"],
              "Catching and making allusions, twisted set phrases and jokes that rely on shared references."),
            c("social-meaning-of-variation", "What speech says about the speaker", .register, .C2, ["register-switching", "argot-and-familiar-speech"],
              "What word choice, grammar and pronunciation signal about a speaker's age, background and attitude."),
            c("institutional-and-diplomatic-register", "Institutional & diplomatic language", .register, .C2, ["administrative-french", "impersonal-soutenu"],
              "The language of official speeches, institutional statements and diplomatic letters, euphemism included."),
            c("explaining-how-a-text-works", "Explaining how a text works", .phrasing, .C2, ["synthesis-of-sources", "irony-and-understatement"],
              "Explaining how a text presents its facts and arguments: its evaluative slant, register, understatement and irony."),
            c("building-consensus", "Building consensus", .phrasing, .C2, ["steering-a-discussion"],
              "Guiding a discussion of complex, abstract topics: drawing out reasoning, then summarising, evaluating and linking contributions towards agreement."),
            c("cross-cultural-mediation", "Mediating between cultures", .register, .C2, ["explaining-cultural-references", "social-meaning-of-variation"],
              "Mediating between French speakers and people from another community, allowing for sociocultural and sociolinguistic differences."),
            c("managing-online-friction", "Handling friction online", .phrasing, .C2, ["online-tone-and-register"],
              "Anticipating and defusing misunderstandings, friction and emotional reactions online, and guiding a group's redrafting."),
```

**Recommended prerequisite additions** (optional; the graph is valid without them, and all
four keep it valid). Each ties a split-off or new early concept to the concept it prepares:

| Concept | Add prerequisite |
|---|---|
| `intonation` | `question-intonation` |
| `spoken-vs-written-french` | `dropped-ne-in-speech` |
| `administrative-french` | `everyday-admin-vocab` |
| `reported-speech` | `reported-speech-present` |

**Companion changes needed for the build and the data to stay correct**
1. **`ConceptTaxonomy.swift` header and doc comments.** The header says "never rename,
   remove or re-level one" and "A1–C1 map". Change them to say that a misplaced concept
   may be re-levelled with its id unchanged (owner decision, 7 December 2026) and that the
   map runs A1–C2. The `seed()` comment's "181 structs" becomes 234.
2. **`ConceptTaxonomyTests.swift`.** `shippedIds` and `frozenIds` record the old level of
   every moved concept, so both re-levelling tests will fail. Update the level of each moved
   id in both lists, with a comment citing this decision: ("adjective-agreement", .A1), ("partitive-articles", .A1), ("near-future", .A1), ("liaison", .A1), ("modal-verbs", .A1), ("on-pronoun", .A1), ("stressed-pronouns", .A1), ("contractions-au-du", .A1), ("countries-prepositions", .A1), ("everyday-transactions", .A1), ("imparfait", .A2), ("object-pronouns", .A2), ("savoir-vs-connaitre", .A2), ("relative-qui-que", .A2), ("passe-simple", .B2), ("conditional-of-report", .B2), ("regional-accents", .C2). Append the 53
   new ids, with their levels, to `frozenIds`. `shippedIds.count == 49` still holds.
3. **Persisted concepts keep their old level.** `AppStore.appendMissingSeedConcepts()` only
   appends ids that are missing; a device that already stored the 181 concepts keeps
   `cefrLevel` as it was. Add a load step that refreshes level, name, category,
   prerequisites and description from the taxonomy for every known id, leaving the
   learner's evidence untouched. There is no beta, but development and test devices have
   stored state.
4. **On-device concepts.** `ConceptTagger` can propose new kebab-case concepts. If one on a
   device already uses an id from this list, `appendMissingSeedConcepts()` skips the
   taxonomy's version. The refresh in item 3 should let the taxonomy win for any id it
   defines.
5. **`baseConceptIds`.** Leave it unchanged: it is the reading-unlock gate, and widening it
   to the ten concepts moved to A1 would delay reading for every learner. This is a
   recommendation, not a decision; see the open questions handed to the owner.
6. **Run** `ios/tools/linuxbuild/run.sh` (graph tests included) and the content validator.
   Moving levels does not touch `FoundationContent.json`, because the content carries no
   level; the loader takes levels from the taxonomy.
