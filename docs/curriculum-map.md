# Okiri curriculum map: beginner to fluent (A1 to C1)

**Status:** draft for owner review, 7 December 2026. First deliverable of the decision
"Curriculum from beginner to fluency, worked backwards" (`redesign-pass3-notes.md`, "Decided
(7 December 2026, latest)").

**What this is.** For each CEFR level it sets out what a learner can do at the end of it,
the concepts that level needs (as `ConceptTaxonomy` ids), the vocabulary target, what is
authored today, what each concept needs so that *both* paths (full lessons and the feed) can
prove mastery, and what feed media a learner at that level can follow. C1 is the "fluent"
end point; C2 is a later stretch.

**What this is not.** It contains no French content and no word lists. Where it names French
forms (*au*, *je voudrais*), they are labels for a grammar point, as in the taxonomy. All new
French goes through the authoring pipeline in `workplan.md`.

**How to read it.** Sections 1 to 4 (summary, gaps, authoring order, decisions) take about
ten minutes. Section 5 covers the levels one by one. Sections 6 to 9 give the shared
templates and the sources. The appendices hold the per-concept tables.

**Counts were computed from the files** (`ConceptTaxonomy.swift` and
`FoundationContent.json`, 7 December 2026). They match the figures quoted in the brief: 181
concepts, of which 82 are authored, with 998 items.

---

## 1. Summary across levels

| | A1 | A2 | B1 | B2 | C1 |
|---|---|---|---|---|---|
| **In one line** | Gets through simple, predictable exchanges when the other person slows down and helps | Handles routine daily tasks; talks about the past and about plans in simple sentences | Independent: travel, work, opinions and stories on familiar topics | Talks with native speakers on most topics without strain; follows and builds an argument | Practical fluency: implicit meaning, register, slang, and long complex texts |
| **Taxonomy concepts** | 35 | 39 | 41 | 36 | 30 |
| **Authored (full v2 content)** | 35 | 39 | **8** | **0** | **0** |
| **Authored items** | 427 | 473 | 98 | 0 | 0 |
| **Unauthored phrasing/register concepts (need schema extension)** | 0 | 0 | 3 | 10 | 10 |
| **Proposed new concepts** (section 5) | 4 | 4 | 6 | 4 | 3 |
| **Placement flags** (section 5) | 8 point down into A1 | 4 point down into A2 | 1 points down into B1 | — | — |
| **Measured French vocabulary, X-Lex, of the top 5,000 lemmas** (Milton & Alexiou 2009) | ~1,160 | ~1,650 | ~2,420 | ~2,630 | ~3,210 |
| **Proposed Okiri receptive target, cumulative lemmas** (a proposal, decision D5) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ |
| **Feed media the learner can follow** | Learner-directed, very slow, with visuals, French and English subtitles | Slow and clear, images help, French subtitles | Standard speech at moderate speed on familiar topics | Standard French at normal speed: news, most films | Fast, overlapping, slang, regional varieties |
| **Proving content on the feed path** (Say-it lines, scene prompts and recall quick checks tagged to a concept) | 0 | 0 | 0 | 0 | 0 |

**Total:** 181 concepts, 82 authored, 998 items. That leaves 99 concepts unauthored: 33 at B1,
36 at B2 and 30 at C1.

## 2. Main gaps, ranked by impact on a beta

1. **B1 is 80% unauthored: 33 of 41 concepts.** A learner who completes A2 reaches a level
   where only 8 concepts can be taught. Levelling up needs every concept in the band
   mastered, so **nobody can certify B1 today on either path**. Learners who already did
   French at school are likely to place around A2 or B1, so this is the first wall a beta
   meets. About 400 items, 99 probes and 33 teaching cards are needed.
2. **The feed path cannot prove mastery of any concept today, at any level.** The mastery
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
   181 concepts.
3. **Vocabulary is barely modelled.** The vocabulary concepts hold 185 items at A1, 85 at A2
   and 12 at B1, while about 1,000 to 2,000 words are expected by the end of A2. A learner
   can master every A1 concept while knowing a few hundred words. Concept mastery alone does
   not show that a level's vocabulary is in place (decision D5).
4. **The situational schema extension has not landed.** 23 of the 99 unauthored concepts
   are phrasing or register concepts (B1: 3, B2: 10, C1: 10). They need the optional
   `whenToUse`, `situation` and `frame` fields (`spec-concept-map.md` §9.2). Neither the
   loader nor the validator has them yet.
5. **Placement problems in A1 and A2.** Some forms are placed at A2 or B1 but are needed
   earlier. For example, A1 content already uses *au/du* in 33 example sentences and
   *je voudrais* in 5, while `contractions-au-du`, `partitive-articles` and
   `polite-requests` sit at A2. Ids cannot be re-levelled (`workplan.md`), so this needs a
   decision (D2).
6. **Concepts the references expect but the taxonomy lacks:** 21 proposed (section 5,
   appendix B). Adding concepts to A1 or A2 raises the bar for learners who have already
   certified those bands (D3).
7. **Pronunciation cannot really be proven.** Say-it is graded from a transcript only
   (`roadmap.md`), so it cannot judge articulation. Fifteen pronunciation concepts across
   A1 to C1 depend on it (D8).
8. **B2 and C1 need native review** before they can carry anyone's level. They ship as
   "preview" until then (`workplan.md`).
9. **The clip-difficulty thresholds are guesses until they are calibrated.** No published
   speech-rate threshold per CEFR level exists that I could verify. Section 8 proposes
   starting values.

## 3. Recommended authoring order

0. **Engine prerequisites, in parallel with step 1. These are code, not content.**
   - (a) Concept-tagged quick checks with a recall format, typed or choose-the-form.
   - (b) Concept-tagged Say-it lines, with accepted variants for transcript grading.
   - (c) Scene prompts with target concepts and a "correct use" check.
   - (d) The situational schema extension.
   - (e) Band reach and the placement cap, which `spec-concept-map.md` §7 says must land
     before any B2 or C1 content.
1. **B1, wave a: the forms most used in conversation, which unlock scenes.**
   `conditionnel-present`, `en-y-pronouns`, `relative-qui-que`, `negation-beyond-pas`,
   `plus-que-parfait`, `past-participle-agreement`, `si-clauses-present`,
   `infinitive-complements`, `leaving-verbs`, `work-and-study-vocab`, `expressing-opinion`*
   and `sequencing-a-story`*. (* needs the schema extension.)
2. **Feed proving content for A1 and A2 (74 concepts).** Write Say-it lines, scene prompts
   and recall quick checks, so that most beta learners can level up from the feed. The
   authored items can be reused as the source wherever the pipeline allows.
3. **B1, wave b:** `pronoun-order`, `imperative-with-pronouns`, `relative-dont-ou`,
   `interrogative-pronouns`, `si-clauses-imperfect`, `future-after-quand`,
   `subjunctive-after-emotion`, `gerund-en-participle`, `reversed-verbs-manquer-plaire`,
   `demonstrative-pronouns`, `possessive-pronouns`, `irregular-comparatives`,
   `impersonal-expressions`, `pronominal-verbs-uses`, `technology-internet-vocab`,
   `false-friends`, `bringing-taking-verbs` and `spoken-vs-written-french`*.
4. **B1, wave c:** `written-homophones`, `liaison-rules` and `intonation`, plus any proposed
   B1 additions that are approved (D3). Then write the feed proving content for B1.
5. **A1 and A2 fixes** decided under D2 and D3: chunk notes, any new concepts, and their
   proving content.
6. **B2,** in prerequisite order, labelled "preview" until native review.
7. **C1,** the same way. C2 is not planned.

## 4. Decisions the owner must make

| # | Decision | Options | Recommendation |
|---|---|---|---|
| D1 | End point | Confirm C1 as "fluent", with C2 as a later stretch | Confirm, as already decided |
| D2 | Misplaced concepts (section 5 and appendix A flags M1–M13). Ids are immutable and "never re-level" is a workplan rule | (a) Leave the level and teach the early slice as a fixed chunk inside a lower concept's content. (b) Add a new lower-level "basic" concept and keep the full one where it is. (c) Re-level, which breaks the rule and needs a migration of persisted state | (a) for most flags. (b) for `imparfait` (M9) and `object-pronouns` (M10). Never (c) |
| D3 | New concepts (appendix B), and whether they apply to learners who have already certified the band | Add all, some or none. For bands already certified: grandfather existing certificates, or reopen the band | Add those marked High. Grandfather existing certificates, and show new concepts as "new in A1" |
| D4 | Frequency resource for word lists (section 7) | Lexique (CC BY-SA 4.0), FLELex (CC BY-NC-SA 4.0, so commercial use needs permission), OpenSubtitles lists (CC BY-SA 4.0, with subtitle provenance unclear), Lonsdale & Le Bras (copyright book: internal reference only) | Lexique as the primary source, which also gives syllable counts for speech rate. Ask the FLELex authors (CENTAL, UCLouvain) for a commercial licence. Get a legal view on share-alike |
| D5 | Vocabulary targets, and whether a level-up also needs a vocabulary check | Use Milton's measured figures or the proposed targets. The level check either does or does not sample the level's frequency band | Use the proposed targets for planning. The level check samples the band, but this is not a gate on concept mastery |
| D6 | Feed path proving | Approve the engine work in step 0, or accept that the feed path cannot level anyone up | Approve. The two-path decision depends on it |
| D7 | How "correct use in a scene" is judged, and its evidence weight | An LLM judge, a pattern match on target forms, or both | Pattern match first, with an LLM check on top. Keep the weight at or above `masteryReachableWeightFloor`, and spend trust on counting, not on weight |
| D8 | Proof for pronunciation concepts | (a) Accept a transcript match. (b) Add phoneme-level scoring. (c) Leave pronunciation out of the level-up requirement until (b) exists | (c) for the beta. Plan (b) |
| D9 | Mediation and online interaction (new scales in the 2020 Companion Volume) | Add concepts or leave them out of scope | Out of scope for now, except `informal-messages` (A2) and `synthesis-of-sources` (C1) |
| D10 | Native review | B2 and C1 only (the current rule), or also a sample of B1 for the beta | Add a B1 sample review, since the beta depends on B1 |
| D11 | Clip-difficulty thresholds (section 8) | Accept them as starting values, or set your own | Accept them, then recalibrate from beta signals after about 4 weeks |
| D12 | French varieties in the feed at A1–B1 | Standard European French only, or include tagged Québec, Belgian, Swiss and African French | Mostly standard at A1–A2, with tagged varieties from B1 |
| D13 | Buy the Beacco *Niveau … pour le français* référentiels | Buy them so the specialist can check the concept list against them, or rely on general syllabus knowledge | Buy them. This draft could not consult them |

---

## 5. Level by level

Can-do statements are paraphrased in my own words from the CEFR Companion Volume scales:
overall oral comprehension, reading, oral production, written production and spoken
interaction, plus vocabulary range, grammatical accuracy and phonological control (sources
in section 9). They are not quotations.

### A1: Breakthrough

**Can do at the end of A1**

| Skill | Can do |
|---|---|
| Listening | Follows very slow, carefully spoken French with pauses about concrete, familiar things: greetings, numbers, prices, times, simple instructions |
| Reading | Understands very short, simple texts one phrase at a time (signs, menus, short messages), rereading as needed |
| Speaking | Describes self, home and what they do in simple, separate phrases |
| Writing | Writes simple phrases about self, family and likes; fills in a form with personal details; spells their name and address |
| Interaction | Asks and answers simple questions about immediate needs, provided the other person speaks slowly, repeats and helps |

**Concepts (35, all authored)**
- Grammar core: `definite-articles`, `indefinite-articles`, `noun-gender`,
  `subject-pronouns`, `present-er-verbs`, `present-irregular`, `basic-prepositions`,
  `plurals`, `negation`, `questions`, `possessive-adjectives`, `c-est-il-y-a`,
  `avoir-expressions`.
- Vocabulary themes: `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`,
  `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`,
  `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`,
  `common-adjectives`, `common-verbs`.
- Sound and register: `guttural-r`, `nasal-vowels`, `silent-final-consonants`,
  `accent-marks`, `elision`, `greetings-politeness`, `tu-vs-vous`.

**Missing: proposed new concepts.** These are expected by common A1 syllabi and by CEFR A1
tasks. They have not been checked against the Beacco A1 référentiel.
- `introducing-yourself` (phrasing). Name, age, nationality, where you live, languages you
  speak. This is the central A1 interaction task. **High.**
- `likes-and-dislikes` (phrasing). Saying what you like, love or hate, with the definite
  article after these verbs, which is a classic error. **High.**
- `alphabet-and-spelling-aloud` (pronunciation). Spelling a name or an email address. The
  CEFR orthographic control scale includes this at A1. **Medium.**
- `sound-spelling-patterns` (pronunciation). How common letter groups are read aloud, and
  the silent verb ending in the third-person plural. Nothing in the taxonomy covers digraphs
  today. **High** for reading aloud and for Say-it.

**Placement flags: concepts placed later but needed in A1**
- M1 `contractions-au-du` (A2): A1 places and directions need it; already used in A1
  content.
- M2 `partitive-articles` (A2): A1 food needs it.
- M3 `countries-prepositions` (A2): needed for A1 self-introduction.
- M4 `near-future` (A2): often taught at A1.
- M5 `adjective-agreement` (A2): `colors-vocab` (A1) already says it teaches "how they
  agree".
- M6 `everyday-transactions` and `polite-requests` (A2): CEFR A1 already includes asking for
  things.
- M7 `liaison` (A2): the compulsory liaisons appear in A1 phrases.
- M8 `intonation` (B1): question intonation is needed at A1.

Recommendation under D2: teach the A1 slice as chunks, and leave the concepts where they are.

**Vocabulary.** The target is about 1,000 receptive lemmas, mostly from the top-1,000
frequency band. Domains:
- personal identification;
- family, home, food and drink;
- numbers, prices, time and dates;
- weather, clothes and the body;
- places in town and directions;
- jobs (naming only), colours.

Gap: nationalities, countries and languages, under `introducing-yourself`. The CEFR A1
vocabulary range is a basic repertoire for concrete situations.

**Coverage.** Lessons: 35/35. Micro lessons are possible for all 35. Concept-tagged recall
quick checks, Say-it lines and scene prompts: 0/35. Speaking prompts at A1: 0.
`ConverseScenario`s at A1: 4, none concept-tagged.

**Feed media.** Learner-directed French, ads, children's content and short vlogs with
strong visuals. The CEFR A1 learner follows only very slow, clear speech, and works out TV
headlines and ads from the pictures. Use French and English subtitles, 0.75× speed and key
words taught first (the pass-3 proposal). Thresholds are in section 8.

### A2: Waystage

| Skill | Can do |
|---|---|
| Listening | Understands phrases and common words about personal matters (family, shopping, local area, work) in slow, clear speech; gets the point of short, clear messages and announcements |
| Reading | Short, simple texts in high-frequency everyday language: ads, menus, timetables, short personal messages |
| Speaking | Describes family, living conditions, routine, past activities and personal experiences as a series of simple phrases |
| Writing | Short notes and messages; a series of sentences joined with simple connectors; a simple thank-you message |
| Interaction | Handles routine exchanges (shops, transport, ordering); makes and answers invitations, suggestions and apologies; rarely keeps a conversation going alone |

**Concepts (39, all authored)**
- Verbs and time: `present-ir-re-verbs`, `imperative`, `modal-verbs`, `il-faut-necessity`,
  `near-future`, `futur-simple`, `venir-de-recent-past`, `etre-en-train-de`,
  `reflexive-verbs`, `passe-compose-avoir`, `passe-compose-etre`, `depuis-pendant-il-y-a`.
- Determiners and description: `adjective-agreement`, `adjective-placement`,
  `partitive-articles`, `contractions-au-du`, `de-after-negation`, `quantity-expressions`,
  `demonstrative-adjectives`, `comparatives-superlatives`, `adverb-formation`.
- Pronouns: `on-pronoun`, `stressed-pronouns`.
- Place: `prepositions-place-time`, `countries-prepositions`.
- Vocabulary: `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`,
  `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`.
- Sound: `liaison`, `e-muet`, `vowel-contrasts`, `rhythm-and-stress`.
- Functions: `everyday-connectors`, `everyday-transactions`, `polite-requests`.

**Missing: proposed new concepts**
- `invitations-and-arrangements` (phrasing). Suggest, accept, decline, set a time and place,
  apologise. This is an explicit CEFR A2 interaction task. **High.**
- `informal-messages` (register). Text messages and short informal emails: openings,
  closings and common abbreviations. CEFR A2 writing covers short notes and messages, and
  Text scenes depend on it. **High.**
- `nature-and-animals-vocab` (vocabulary). Absent at every level today. **Medium.**
- `past-description-chunks` (grammar, optional). This depends on D2 for M9: the fixed
  imperfect forms used to describe the past, if `imparfait` stays at B1.

**Placement flags: concepts placed at B1 but often taught at A2**
- M9 `imparfait`: CEFR A2 already describes past experiences.
- M10 `object-pronouns`: the direct-object forms.
- M11 `relative-qui-que` and `savoir-vs-connaitre`.
- M12 `spoken-vs-written-french`: the dropped *ne* is heard in A2-level media.

**Vocabulary.** The target is about 2,000 receptive lemmas, cumulative. Domains:
- daily routine, shopping and money;
- travel, transport and hotels;
- health and the doctor;
- free time and sport;
- describing people, feelings;
- school and work basics, holidays;
- phone and messages;
- nature (missing).

CEFR A2 vocabulary covers routine transactions and basic needs.

**Coverage.** Lessons: 39/39. Micro lessons are possible for all 39. Recall quick checks,
Say-it lines and scenes: 0/39. Speaking prompts: 2 categories tagged A2, not
concept-tagged. Scenarios at A2: 3.

**Feed media.** Slow, clear speech where the pictures help a lot: recipes, travel vlogs,
trailers. One speaker addressing the camera is easier than overheard conversation, which
the CEFR rates harder. French subtitles, with English on tap.

### B1: Threshold

| Skill | Can do |
|---|---|
| Listening | Main points of clear, standard speech on familiar matters (work, school, leisure); main points of TV and radio on familiar topics when delivery is fairly slow and clear; films where the action carries the story |
| Reading | Straightforward factual texts on own interests; personal letters describing events, feelings and wishes |
| Speaking | Tells a story or the plot of a film or book; describes experiences, hopes and plans; gives short reasons for opinions |
| Writing | Simple connected text on familiar topics; personal letters describing experiences and impressions |
| Interaction | Copes with most travel situations; joins unprepared conversations on familiar topics; checks and confirms information; explains a problem or complains |

**Concepts (41, of which 8 are authored).** Authored: `imparfait`, `imparfait-vs-pc`,
`object-pronouns`, `subjunctive-intro`, `savoir-vs-connaitre`, `spoken-fillers`, `idioms`,
`formal-register`. Unauthored (33):
- Pronouns: `en-y-pronouns`, `pronoun-order`, `imperative-with-pronouns`,
  `possessive-pronouns`, `demonstrative-pronouns`, `reversed-verbs-manquer-plaire`.
- Clauses: `relative-qui-que`, `relative-dont-ou`, `interrogative-pronouns`.
- Tense and mood: `plus-que-parfait`, `past-participle-agreement`,
  `conditionnel-present`, `si-clauses-present`, `si-clauses-imperfect`,
  `future-after-quand`, `subjunctive-after-emotion`, `gerund-en-participle`,
  `infinitive-complements`, `pronominal-verbs-uses`, `impersonal-expressions`,
  `negation-beyond-pas`, `irregular-comparatives`, `written-homophones`.
- Vocabulary: `work-and-study-vocab`, `technology-internet-vocab`, `false-friends`,
  `leaving-verbs`, `bringing-taking-verbs`.
- Sound: `liaison-rules`, `intonation`.
- Functions: `sequencing-a-story`, `expressing-opinion`, `spoken-vs-written-french`.

**Missing: proposed new concepts**
- `cause-and-consequence` (phrasing). Giving reasons and results beyond the basic
  connectors. CEFR B1 production includes giving reasons. **High.**
- `complaints-and-problems` (phrasing). Explaining what is wrong and asking for a fix. This
  is an explicit CEFR B1 interaction task. **High.**
- `hopes-plans-ambitions` (phrasing). Wishes, intentions and plans. CEFR B1 production
  includes describing hopes and ambitions. **Medium.**
- `reported-speech-present` (grammar). Reporting what someone says or asks without changing
  the tense; relaying a message. Many B1 syllabi include it. **Medium.**
- `housing-vocab` (vocabulary). Renting, moving, problems with a flat. **Medium.**
- `everyday-admin-vocab` (vocabulary). Bank, post office, appointments, simple forms.
  `administrative-french` sits at C1 (flag M13). **Medium.**

**Vocabulary.** The target is about 3,000 receptive lemmas, cumulative. Domains:
- work and study, technology;
- housing, services and basic admin;
- films, books and music (opinions);
- current events basics;
- relationships;
- travel problems.

These follow the CEFR B1 vocabulary range: family, hobbies, work, travel and current events.

**Coverage.** Lessons: 8/41. Micro lessons are possible for 8. Recall quick checks, Say-it
lines and scenes: 0/41. Three unauthored concepts need the schema extension. Speaking
prompts: 3 categories tagged B1. Scenarios: 1.

**Feed media.** Standard French at moderate speed on familiar topics: interviews, short
news items, vlogs, and series with a clear plot. French subtitles are optional.

### B2: Vantage

| Skill | Can do |
|---|---|
| Listening | Extended talk and lines of argument on reasonably familiar topics; most TV news and current affairs; documentaries, talk shows and most films in standard French |
| Reading | Articles and reports where the writer takes a stance; contemporary prose; reads largely independently, though rare idioms still cause trouble |
| Speaking | Clear, detailed descriptions on a wide range of subjects; explains a viewpoint, weighing the pros and cons of options |
| Writing | Clear, detailed texts; an essay or report arguing for or against; combines information from several sources |
| Interaction | Talks with fluency and spontaneity, so that regular contact with native speakers is easy for both sides; takes an active part in discussion and defends views |

**Concepts (36, none authored)**
- Subjunctive: `subjunctive-after-conjunctions`, `subjunctive-past`,
  `subjunctive-vs-indicative`.
- Hypotheticals, reporting and the passive: `conditionnel-passe`, `si-clauses-past`,
  `reported-speech`, `reported-questions`, `passive-voice`, `passive-alternatives`,
  `causative-faire`.
- Precision in the sentence: `relative-lequel`, `futur-anterieur`,
  `participle-agreement-pronominal`, `infinitive-clauses`, `adjective-position-meaning`,
  `indefinite-pronouns`, `prepositions-nuance`, `stylistic-inversion`.
- Vocabulary: `news-and-media-vocab`, `society-politics-vocab`,
  `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`,
  `word-building`.
- Sound: `spoken-reductions`, `linking-and-enchainement`.
- Phrasing: `verb-noun-collocations`, `argument-connectors`, `structuring-an-argument`,
  `hedging-and-nuance`, `polite-disagreement`, `cleft-and-dislocation`, `reformulating`,
  `fixed-prepositional-phrases`.
- Register: `soutenu-courant-familier`, `professional-writing-register`.

**Missing: proposed new concepts**
- `concession-and-opposition` (phrasing). Conceding and contrasting beyond what
  `argument-connectors` covers. **Medium**; it may merge into `argument-connectors`.
- `hypothesis-beyond-si` (grammar). Conditions and hypotheses expressed without *si*.
  **Medium.**
- `present-participle` (grammar). The present participle, as distinct from the gérondif
  and the verbal adjective. **Medium.**
- `nominalisation` (vocabulary). Turning verbs and adjectives into nouns, as written
  argument does. **Medium.**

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

**Coverage.** 0/36 on both paths. Ten concepts need the schema extension. Content ships
labelled "preview" until native review.

**Feed media.** Standard French at normal native speed: TV news, documentaries, talk shows,
most films, discussions with several speakers. Subtitles off by default.

### C1: Effective operational proficiency (Okiri's "fluent")

| Skill | Can do |
|---|---|
| Listening | Long speech even when it is loosely structured; TV and films without much effort, including a fair amount of slang; notices idioms and shifts of register |
| Reading | Long, complex factual and literary texts, appreciating style; specialised articles outside own field, with rereading and reference tools |
| Speaking | Clear, detailed treatment of complex subjects, developing points and rounding off with a conclusion |
| Writing | Well-structured texts that argue at length; chooses the style and register to suit the reader and genre |
| Interaction | Fluent and spontaneous, almost effortless; little visible searching for words; works around gaps with circumlocution |

**Concepts (30, none authored)**
- Literary and formal grammar: `passe-simple`, `literary-tenses`,
  `subjunctive-in-relative-clauses`, `subjunctive-after-superlative`, `sequence-of-tenses`,
  `conditional-of-report`, `ne-expletif`, `soutenu-negation`,
  `participle-agreement-edge-cases`, `perception-and-causative-verbs`,
  `aspectual-periphrases`, `impersonal-soutenu`.
- Vocabulary: `academic-lexicon`, `administrative-french`, `proverbs-and-references`,
  `anglicisms-and-neologisms`, `french-varieties`, `synonym-precision`.
- Sound: `regional-accents`, `expressive-intonation`.
- Phrasing: `idiomatic-fluency`, `irony-and-understatement`, `written-cohesion`,
  `debate-and-persuasion`, `storytelling-and-anecdote`.
- Register: `register-switching`, `argot-and-familiar-speech`, `verlan-and-youth-language`,
  `strong-language-awareness`, `literary-and-journalistic-register`.

**Missing: proposed new concepts**
- `absolute-participial-clauses` (grammar). Participle clauses with their own subject, as
  in formal written narrative. **Medium.**
- `wordplay-and-humour` (phrasing). CEFR C1 vocabulary range mentions playing with words.
  **Low.**
- `synthesis-of-sources` (phrasing). Summarising and combining several documents. This
  covers CEFR mediation, and the DALF C1 is commonly described as including a synthesis
  task (not verified here). **Medium.**

**Vocabulary.** The target is about 8,000 receptive lemmas or more, plus domain vocabulary.
Domains:
- academic and formal;
- administrative and legal-institutional;
- cultural references and proverbs;
- familiar speech and argot;
- regional varieties;
- the learner's specialist field.

**Coverage.** 0/30 on both paths. Ten concepts need the schema extension. Preview label,
native review required.

**Feed media.** Anything in familiar varieties: fast, overlapping talk, stand-up comedy,
debates, slang-heavy films, regional accents and poor audio.

### C2: later stretch (not planned)

Understands virtually everything heard or read; summarises and reconstructs arguments from
many sources; conveys fine shades of meaning and connotation. Nothing in the taxonomy is
placed at C2, and the Companion Volume's C2 descriptors would be the starting point when it
is planned.

---

## 6. Proving-content checklist (template, one per concept)

The mastery rule needs correct answers on two different days, both recognition and recall,
and, for grammar, one productive use (a typed answer, Say it, or correct use in a scene).
Every concept needs enough material for **both** paths to meet that rule on their own.

```
Concept: <id>   Level: <A1..C1>   Category: <grammar|vocabulary|pronunciation|phrasing|register>

FULL LESSON PATH
[ ] teaching: rule (>=60 chars), >=2 examples, >=1 contrast pair, commonMistake
[ ] phrasing/register only: whenToUse, situation on examples, frame on items (schema extension)
[ ] 3 probes
[ ] 10-12 items; enough of them usable as typed recall (blank + alts)
[ ] validate_foundation_content.py --full passes
[ ] pipeline: specialist author -> simulated student -> specialist re-review
[ ] B2/C1: native review done (else "preview")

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
| Full lesson content for the 99 unauthored concepts | About 1,200 items, 297 probes and 99 teaching cards |
| Feed proving content for all 181 concepts (2 recall checks, 3 Say-it lines and 1 scene each) | About 1,090 pieces |

## 7. Vocabulary: estimates, uncertainty, and where the word lists should come from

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

**Proposed Okiri targets (decision D5).** About 1,000, 2,000, 3,000, 5,000 and 8,000 or more
receptive lemmas, cumulative, for A1 to C1. These are planning numbers chosen to make
authentic feed media reachable by B2 and C1. **They are not research findings.** No
productive-vocabulary target is set: productive vocabulary is generally smaller than
receptive, but I found no verified per-level French figure.

**Implication.** The thematic vocabulary concepts cannot carry these numbers. Vocabulary
growth has to come from a frequency list, fed through tap-to-learn, reviews and the
micro-drills. The concept map's vocabulary concepts stay the thematic spine.

**Candidate frequency resources.** The owner picks (D4).

| Resource | What it gives | Licence and caveats |
|---|---|---|
| **Lexique** (lexique.org; New, Pallier et al.) | Frequencies for about 140k word forms, with lemma, part of speech, gender and number, phonemic form and syllabification. Version 4.00 frequencies come from film subtitles (about 316M words) | README states **CC BY-SA 4.0**. Share-alike probably applies to any word list derived from it and shipped. Syllable counts are useful for speech rate (section 8) |
| **FLELex** (François, Gala, Watrin & Fairon, LREC 2014; CENTAL, UCLouvain) | Frequencies of lemmas **per CEFR level**, from French-as-a-foreign-language textbooks and readers. 14,236 lemmas, or 17,871 with multiword expressions | **CC BY-NC-SA 4.0**. Commercial use needs the authors' permission. The best fit for level-tagging, if it can be licensed |
| **FrequencyWords** (hermitdave on GitHub) | Word-form lists from OpenSubtitles 2016 and 2018 | Content **CC BY-SA 4.0**, code MIT. The README did not confirm that a French list exists. Not lemmatised. The rights in the underlying subtitles are unclear |
| **Lonsdale & Le Bras, *A Frequency Dictionary of French*** (Routledge, 2009) | The top 5,000 lemmas, with an example and register notes for each | All rights reserved (a commercial book). Use for internal checking only; do not ship its list or examples. A second edition (Law & Le Bras) appears in a retailer listing for 2026; not verified |

## 8. Feed media difficulty per level (for clip tagging)

The pass-3 decision already rates every clip on speech rate, word frequency and sentence
length. Reference point: French read speech averages **about 7.2 syllables per second**
(Pellegrino, Coupé & Marsico 2011, read texts, pauses removed). Spontaneous speech varies
around this. The level bands below are **proposed starting thresholds to calibrate with
beta data** (D11). The CEFR does not publish speech rates.

| Level | Speech rate (proposed) | Known-word coverage (proposed) | Length and structure | Support | CEFR basis (paraphrased) |
|---|---|---|---|---|---|
| A1 | ≤ about 4.5 syll/s, or played at 0.75× | ≥ 90% of tokens in the learner's known words plus the top 1k | ≤ 60 s; short sentences; one speaker | French and English subtitles; key words taught first; visuals carry the meaning | Very slow, careful speech with pauses; works out headlines and ads from the pictures |
| A2 | ≤ about 5.5 syll/s | ≥ 92% (known plus top 2k) | ≤ 2 min; speaker addresses the camera | French subtitles, English on tap | Slow, clear speech; images a great help |
| B1 | ≤ about 6.5 syll/s | ≥ 95% (known plus top 3k) | Interviews, short news, series | French subtitles optional | Fairly slow, clear standard speech on familiar topics |
| B2 | Native normal (about 7 syll/s or more) | ≥ 95–98% | Discussions with several speakers, news, films | None by default | Most TV news and standard-language films |
| C1 | Any, including fast and overlapping | Not limiting | Debates, comedy, slang, poor audio | None | Films with a lot of slang; demanding broadcasts |

**Tags the clip backend should store,** so that these rules can be applied and later
retuned:
- speech rate, in syllables per second, from transcript timing and syllable counts (for
  example from Lexique);
- the share of tokens in each frequency band (1k, 2k, 3k, 5k, 8k);
- mean sentence length;
- number of speakers and how much they overlap;
- whether the speech is addressed to the viewer or overheard (the CEFR rates overheard
  conversation harder);
- strength of visual support;
- variety (France, Québec, Belgium, Switzerland, Africa);
- register (familiar, standard, formal);
- subtitle availability, audio quality, and a profanity flag.

The learner-specific known-word coverage (the pass-3 proposal) is computed at ranking time,
not stored per clip.

---

## 9. Sources

The first group was checked in this session.

- **Council of Europe (2020).** *Common European Framework of Reference for Languages:
  Learning, teaching, assessment – Companion volume.* Strasbourg.
  https://rm.coe.int/16809ea0d4. Its existence was confirmed, but coe.int blocked a direct
  fetch from this environment. Descriptor wording was read in the 2018 provisional edition
  (*CEFR Companion Volume with New Descriptors*, the scale pages 56–136, in a mirror at
  cefr.schools.ac.cy): oral comprehension subscales, reading, TV/film/video, written
  production, spoken interaction, vocabulary range, grammatical accuracy and phonological
  control. Spot-check against the 2020 text before quoting externally. All can-do
  statements above are paraphrases.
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

**Beacco référentiels: existence partly verified, contents not consulted.** These books are
copyrighted and not openly available. All the "expected at this level" claims in this
document come from general knowledge of French-as-a-foreign-language syllabi and the CEFR
scales, **not** from these books (decision D13).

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
- **Placement flag:** see D2.

**Not shown per row because the answer is the same everywhere:** concept-tagged recall quick
checks, Say-it lines and scene prompts. These are 0/181.

### A1: 35 of 35 authored, 427 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Placement flag |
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
| `everyday-vocab` | Everyday vocabulary | Vocab | 12 | Yes | Yes |  |  |
| `numbers-time` | Numbers, time & dates | Vocab | 14 | Yes | Yes |  |  |
| `family-vocab` | Family | Vocab | 12 | Yes | Yes |  |  |
| `food-drink-vocab` | Food & drink | Vocab | 12 | Yes | Yes |  |  |
| `home-vocab` | The home | Vocab | 12 | Yes | Yes |  |  |
| `colors-vocab` | Colours | Vocab | 12 | Yes | Yes |  |  |
| `body-vocab` | The body | Vocab | 12 | Yes | Yes |  |  |
| `clothing-vocab` | Clothing | Vocab | 12 | Yes | Yes |  |  |
| `weather-vocab` | Weather | Vocab | 12 | Yes | Yes |  |  |
| `places-town-vocab` | Places around town | Vocab | 12 | Yes | Yes |  |  |
| `directions-vocab` | Directions | Vocab | 12 | Yes | Yes |  |  |
| `jobs-vocab` | Jobs | Vocab | 12 | Yes | Yes |  |  |
| `days-months-seasons` | Days, months & seasons | Vocab | 15 | Yes | Yes |  |  |
| `common-adjectives` | Common adjectives | Vocab | 12 | Yes | Yes |  |  |
| `common-verbs` | Common verbs | Vocab | 12 | Yes | Yes |  |  |
| `guttural-r` | The French guttural R | Pron. | 12 | Yes | Yes |  |  |
| `nasal-vowels` | Nasal vowels (on, an, in) | Pron. | 12 | Yes | Yes |  |  |
| `greetings-politeness` | Greetings & politeness | Register | 12 | Yes | Yes | Has content; extension optional |  |
| `silent-final-consonants` | Silent final consonants | Pron. | 12 | Yes | Yes |  |  |
| `accent-marks` | Accent marks | Pron. | 12 | Yes | Yes |  |  |
| `elision` | Elision (j', l', d') | Pron. | 12 | Yes | Yes |  |  |
| `avoir-expressions` | Expressions with avoir | Grammar | 12 | Yes | Yes |  |  |
| `tu-vs-vous` | Tu vs vous | Register | 12 | Yes | Yes | Has content; extension optional |  |

### A2: 39 of 39 authored, 473 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Placement flag |
|---|---|---|---|---|---|---|---|
| `adjective-agreement` | Adjective agreement | Grammar | 12 | Yes | Yes |  | Placed A2; A1 colours/adjectives already need it (M5) |
| `adjective-placement` | Adjective placement | Grammar | 12 | Yes | Yes |  |  |
| `partitive-articles` | Partitive articles (du, de la) | Grammar | 12 | Yes | Yes |  | Placed A2; needed by A1 food (M2) |
| `near-future` | Near future (aller + infinitive) | Grammar | 12 | Yes | Yes |  | Placed A2; often taught at A1 (M4) |
| `reflexive-verbs` | Reflexive verbs | Grammar | 12 | Yes | Yes |  |  |
| `passe-compose-avoir` | Passé composé with avoir | Grammar | 12 | Yes | Yes |  |  |
| `passe-compose-etre` | Passé composé with être | Grammar | 12 | Yes | Yes |  |  |
| `prepositions-place-time` | Prepositions of place & time | Grammar | 13 | Yes | Yes |  |  |
| `liaison` | Liaison in connected speech | Pron. | 12 | Yes | Yes |  | Placed A2; compulsory liaisons occur in A1 phrases (M7) |
| `everyday-connectors` | Everyday connectors | Phrasing | 12 | Yes | Yes | Has content; extension optional |  |
| `present-ir-re-verbs` | Present tense: -ir and -re verbs | Grammar | 13 | Yes | Yes |  |  |
| `imperative` | The imperative | Grammar | 13 | Yes | Yes |  |  |
| `modal-verbs` | Pouvoir, vouloir, devoir | Grammar | 12 | Yes | Yes |  |  |
| `il-faut-necessity` | Il faut (what has to happen) | Grammar | 11 | Yes | Yes |  |  |
| `futur-simple` | Simple future | Grammar | 11 | Yes | Yes |  |  |
| `venir-de-recent-past` | Venir de (having just done) | Grammar | 12 | Yes | Yes |  |  |
| `etre-en-train-de` | Ongoing action (être en train de) | Grammar | 11 | Yes | Yes |  |  |
| `on-pronoun` | On (we, people, someone) | Grammar | 12 | Yes | Yes |  |  |
| `stressed-pronouns` | Stressed pronouns (moi, toi, eux) | Grammar | 13 | Yes | Yes |  |  |
| `contractions-au-du` | Contractions (au, aux, du, des) | Grammar | 13 | Yes | Yes |  | Placed A2; needed at A1 (M1) |
| `de-after-negation` | De after a negative | Grammar | 12 | Yes | Yes |  |  |
| `quantity-expressions` | Expressions of quantity | Grammar | 12 | Yes | Yes |  |  |
| `demonstrative-adjectives` | Demonstratives (ce, cette, ces) | Grammar | 12 | Yes | Yes |  |  |
| `comparatives-superlatives` | Comparatives & superlatives | Grammar | 12 | Yes | Yes |  |  |
| `adverb-formation` | Adverbs in -ment | Grammar | 13 | Yes | Yes |  |  |
| `countries-prepositions` | Prepositions with countries & cities | Grammar | 13 | Yes | Yes |  | Placed A2; needed for A1 self-introduction (M3) |
| `depuis-pendant-il-y-a` | Depuis, pendant, il y a | Grammar | 11 | Yes | Yes |  |  |
| `shopping-money-vocab` | Shopping & money | Vocab | 12 | Yes | Yes |  |  |
| `travel-transport-vocab` | Travel & transport | Vocab | 12 | Yes | Yes |  |  |
| `health-vocab` | Health & the doctor | Vocab | 12 | Yes | Yes |  |  |
| `daily-routine-vocab` | Daily routine | Vocab | 12 | Yes | Yes |  |  |
| `leisure-sports-vocab` | Free time & sport | Vocab | 12 | Yes | Yes |  |  |
| `describing-people` | Describing people | Vocab | 12 | Yes | Yes |  |  |
| `feelings-vocab` | Feelings & moods | Vocab | 13 | Yes | Yes |  |  |
| `e-muet` | The mute e | Pron. | 12 | Yes | Yes |  |  |
| `vowel-contrasts` | Vowel contrasts (u vs ou, é vs è) | Pron. | 12 | Yes | Yes |  |  |
| `rhythm-and-stress` | Rhythm & stress | Pron. | 12 | Yes | Yes |  |  |
| `everyday-transactions` | Getting served | Phrasing | 13 | Yes | Yes | Has content; extension optional | Placed A2; CEFR A1 already asks for things (M6) |
| `polite-requests` | Polite requests | Register | 12 | Yes | Yes | Has content; extension optional | Placed A2; "je voudrais" needed at A1 (M6) |

### B1: 8 of 41 authored, 98 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Placement flag |
|---|---|---|---|---|---|---|---|
| `imparfait` | Imparfait | Grammar | 12 | Yes | Yes |  | Placed B1; past description often taught at A2 (M9) |
| `imparfait-vs-pc` | Imparfait vs passé composé | Grammar | 14 | Yes | Yes |  |  |
| `object-pronouns` | Object pronouns (le, la, lui, leur) | Grammar | 12 | Yes | Yes |  | Placed B1; le/la/les often taught at A2 (M10) |
| `subjunctive-intro` | Subjunctive after il faut que | Grammar | 12 | Yes | Yes |  |  |
| `savoir-vs-connaitre` | Savoir vs connaître | Vocab | 12 | Yes | Yes |  | Placed B1; often taught at A2 (M11) |
| `spoken-fillers` | Spoken fillers (du coup, quoi) | Phrasing | 12 | Yes | Yes | Has content; extension optional |  |
| `idioms` | Common idioms | Phrasing | 12 | Yes | Yes | Has content; extension optional |  |
| `formal-register` | Formal vs informal register | Register | 12 | Yes | Yes | Has content; extension optional |  |
| `en-y-pronouns` | The pronouns en and y | Grammar | — | No | No |  |  |
| `pronoun-order` | Two pronouns at once | Grammar | — | No | No |  |  |
| `imperative-with-pronouns` | Imperative with pronouns | Grammar | — | No | No |  |  |
| `possessive-pronouns` | Possessive pronouns (le mien) | Grammar | — | No | No |  |  |
| `demonstrative-pronouns` | Demonstrative pronouns (celui, ce que) | Grammar | — | No | No |  |  |
| `reversed-verbs-manquer-plaire` | Manquer, plaire and reversed subjects | Grammar | — | No | No |  |  |
| `relative-qui-que` | Relative pronouns qui & que | Grammar | — | No | No |  | Placed B1; often taught at A2 (M11) |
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
| `work-and-study-vocab` | Talking about work | Vocab | — | No | No |  |  |
| `technology-internet-vocab` | Technology & the internet | Vocab | — | No | No |  |  |
| `false-friends` | False friends | Vocab | — | No | No |  |  |
| `leaving-verbs` | Partir, sortir, quitter, laisser | Vocab | — | No | No |  |  |
| `bringing-taking-verbs` | Apporter, amener, emporter, emmener | Vocab | — | No | No |  |  |
| `liaison-rules` | Liaison: compulsory, forbidden, optional | Pron. | — | No | No |  |  |
| `intonation` | Intonation | Pron. | — | No | No |  | Placed B1; question intonation needed at A1 (M8) |
| `sequencing-a-story` | Telling something in order | Phrasing | — | No | No | Yes |  |
| `expressing-opinion` | Giving an opinion | Phrasing | — | No | No | Yes |  |
| `spoken-vs-written-french` | Spoken vs written French | Register | — | No | No | Yes | Placed B1; dropped ne is heard in A2 media (M12) |

### B2: 0 of 36 authored, 0 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Placement flag |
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
| `news-and-media-vocab` | News & media | Vocab | — | No | No |  |  |
| `society-politics-vocab` | Society & politics | Vocab | — | No | No |  |  |
| `business-and-economy-vocab` | Work & the economy | Vocab | — | No | No |  |  |
| `science-environment-vocab` | Science & the environment | Vocab | — | No | No |  |  |
| `arts-culture-vocab` | Arts & culture | Vocab | — | No | No |  |  |
| `word-building` | Word families & suffixes | Vocab | — | No | No |  |  |
| `spoken-reductions` | Fast speech reductions | Pron. | — | No | No |  |  |
| `linking-and-enchainement` | Enchaînement | Pron. | — | No | No |  |  |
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

### C1: 0 of 30 authored, 0 items

| Concept id | Name | Category | Items | Lesson | Micro lesson | Needs schema extension | Placement flag |
|---|---|---|---|---|---|---|---|
| `passe-simple` | Passé simple | Grammar | — | No | No |  |  |
| `literary-tenses` | The other literary tenses | Grammar | — | No | No |  |  |
| `subjunctive-in-relative-clauses` | Subjunctive in relative clauses | Grammar | — | No | No |  |  |
| `subjunctive-after-superlative` | Subjunctive after a superlative | Grammar | — | No | No |  |  |
| `sequence-of-tenses` | Concordance des temps | Grammar | — | No | No |  |  |
| `conditional-of-report` | Conditional for unverified news | Grammar | — | No | No |  |  |
| `ne-expletif` | The expletive ne | Grammar | — | No | No |  |  |
| `soutenu-negation` | Ne on its own | Grammar | — | No | No |  |  |
| `participle-agreement-edge-cases` | Agreement: the hard cases | Grammar | — | No | No |  |  |
| `perception-and-causative-verbs` | Voir faire, entendre dire | Grammar | — | No | No |  |  |
| `aspectual-periphrases` | Aspect carried by verbs | Grammar | — | No | No |  |  |
| `impersonal-soutenu` | Formal impersonal constructions | Grammar | — | No | No |  |  |
| `academic-lexicon` | Academic & formal vocabulary | Vocab | — | No | No |  |  |
| `administrative-french` | Administrative French | Vocab | — | No | No |  | Placed C1; basic admin needed by B1 (M13) |
| `proverbs-and-references` | Proverbs & cultural references | Vocab | — | No | No |  |  |
| `anglicisms-and-neologisms` | Anglicisms & new words | Vocab | — | No | No |  |  |
| `french-varieties` | Varieties of French | Vocab | — | No | No |  |  |
| `synonym-precision` | Choosing between near-synonyms | Vocab | — | No | No |  |  |
| `regional-accents` | Understanding accents | Pron. | — | No | No |  |  |
| `expressive-intonation` | Intonation for attitude | Pron. | — | No | No |  |  |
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

## Appendix B: proposed new concepts

None of these exist yet. Ids are proposals; levels respect the rule that a prerequisite
never sits above its dependent. Priority is for a beta.

| Proposed id | Level | Category | Covers | Why | Priority |
|---|---|---|---|---|---|
| `introducing-yourself` | A1 | phrasing | Name, age, nationality, where you live, languages | Central CEFR A1 interaction task | High |
| `likes-and-dislikes` | A1 | phrasing | Liking, loving and hating, and the article after these verbs | Common A1 function; classic article error | High |
| `alphabet-and-spelling-aloud` | A1 | pronunciation | Letters, spelling names and emails | CEFR A1 orthographic control | Medium |
| `sound-spelling-patterns` | A1 | pronunciation | Reading common letter groups aloud; silent verb endings | No digraph concept today; needed for Say-it and reading aloud | High |
| `invitations-and-arrangements` | A2 | phrasing | Suggest, accept, decline, arrange, apologise | Explicit CEFR A2 interaction task | High |
| `informal-messages` | A2 | register | Text messages and informal email conventions | CEFR A2 notes and messages; Text scenes | High |
| `nature-and-animals-vocab` | A2 | vocabulary | Animals, countryside, nature | Domain absent at all levels | Medium |
| `past-description-chunks` | A2 | grammar | Fixed imperfect forms for describing the past | Only if `imparfait` stays at B1 (D2, M9) | Depends on D2 |
| `cause-and-consequence` | B1 | phrasing | Reasons and results beyond the basic connectors | CEFR B1 gives reasons and explanations | High |
| `complaints-and-problems` | B1 | phrasing | Explaining a problem, complaining, asking for a fix | Explicit CEFR B1 interaction task | High |
| `hopes-plans-ambitions` | B1 | phrasing | Wishes, intentions, plans | CEFR B1 production | Medium |
| `reported-speech-present` | B1 | grammar | Reporting without a tense shift; relaying messages | Common B1 syllabus item; B2 `reported-speech` covers the tense shift | Medium |
| `housing-vocab` | B1 | vocabulary | Renting, moving, flat problems | Everyday domain missing | Medium |
| `everyday-admin-vocab` | B1 | vocabulary | Bank, post office, appointments, simple forms | `administrative-french` is at C1 (M13) | Medium |
| `concession-and-opposition` | B2 | phrasing | Conceding and contrasting | Partly in `argument-connectors`; may merge | Medium |
| `hypothesis-beyond-si` | B2 | grammar | Conditions without *si* | Common B2 syllabus item | Medium |
| `present-participle` | B2 | grammar | Present participle vs gérondif vs verbal adjective | Not covered by `gerund-en-participle` | Medium |
| `nominalisation` | B2 | vocabulary | Verb or adjective into noun, for written argument | Common in B2/C1 writing | Medium |
| `absolute-participial-clauses` | C1 | grammar | Participle clauses with their own subject | Formal written French | Medium |
| `wordplay-and-humour` | C1 | phrasing | Puns and wordplay | CEFR C1 vocabulary range | Low |
| `synthesis-of-sources` | C1 | phrasing | Summarising and combining several documents | CEFR mediation; DALF C1 (not verified) | Medium |
