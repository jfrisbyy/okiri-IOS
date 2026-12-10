# The language standard: curriculum template, completeness checklist, readiness gate

**Status:** shared standard for every target language, 9–10 December 2026 (24-hour push, session 7,
`claude/p24-langs-a`). Session 8 (`claude/p24-langs-b`) uses it unchanged for its languages. A
change to this file is announced in `docs/plan-24h-status.md` on both branches.

**What it is.** One definition of "this language is fully scoped, reviewed and ready", written so
that a script can check it. It has three parts:

1. **The per-language curriculum template** (§2): which files a language has, which sections each
   file has, and the machine-readable blocks inside them.
2. **The completeness checklist** (§3): every language-neutral domain of the A1–C2 taxonomy that a
   map must cover, with the shared communicative ids, plus how language-specific concepts are
   accounted for.
3. **The readiness gate and the acceptance suite** (§4–§5): the checks, their tiers, and the
   script that runs them for all 44 launch languages (`ios/tools/languages/acceptance.py`).

**What it builds on (not repeated here).** The can-do layer, the shared ids and the map format
(`docs/curriculum/can-do.md` §1–§4), the map validator (`docs/curriculum/validate.py`), the French
taxonomy and its decisions D1–D13 (`docs/curriculum-map.md`, `ConceptTaxonomy.swift`), the concept
map engine spec (`docs/spec-concept-map.md`), the frequency resource rules
(`docs/vocabulary-frequency-plan.md` §1, the licence analysis), the per-language readiness briefs
(`docs/languages/<code>.md`), the content surveys (`docs/content-sources/by-language/`) and the
device and server language configs (`TargetLanguageConfig.swift`, `CONFIG.languages` in
`backend/supabase/functions/_shared/config.ts`).

**Ground rules that apply to every file below.**
- **AI only.** No native speakers, no paid human reviewers. "Reviewed" means two independent AI
  reviewer passes (§2.6). Owner decisions are the only human step.
- **Never invent unverifiable facts.** Every claim about the language carries an evidence tag:
  - **[V]** verified today against a source named in the file (URL or full reference), with the date;
  - **[V-doc]** taken from another Okiri document (named);
  - **[V-att]** a form attested in a named corpus or text (the corpus is named);
  - **[I]** the author's knowledge, unverified, to be checked.

  An untagged factual claim is a review finding. A count or a licence is never [I] in a gate block.
- **Never invent target-language text.** Maps and notes name grammar points with labels and single
  forms (morphemes, function words, one-word examples), as the French taxonomy names *ne… pas*.
  No made-up example sentences. A longer target-language string appears only when it is quoted
  from a cited source (tag [V] or [V-att]), and then only as a short quotation.
- **Ids are permanent.** A concept id, once content uses it, is never renamed or removed. A
  misplaced concept is re-levelled with its id unchanged (curriculum-map D2).
- **The French map is the reference, not the template to translate.** Maps are written backwards
  from the can-dos for each language (`can-do.md`).

---

## 1. The 44 launch languages and who owns them

| Group | Codes | Owner session |
|---|---|---|
| Romance | `fr`, `es`, `pt-BR`, `it`, `ca`, `gl`, `ro` | 7 |
| Germanic, Nordic and Hungarian, plus English | `de`, `nl`, `en`, `sv`, `nb`, `da`, `fi`, `af`, `hu` | 7 |
| Slavic, Greek, Turkish | `pl`, `cs`, `sk`, `hr`, `ru`, `el`, `tr` | 8 |
| Asian | `ja`, `ko`, `zh`, `hi`, `ar`, `id`, `ms`, `vi`, `tl`, `ceb` | 8 |
| African and Creole | `sw`, `ln`, `ht`, `jam`, `pcm`, `so`, `tw`, `kea`, `ha`, `am`, `zu` | 8 |

The list is the `LAUNCH_LANGUAGES` constant of the acceptance suite. The round-4 maps that are not
on the launch list (`yo`, `ti`, `om`, `ff`, `kg`) may be checked with `--lang`, but are not in the
table.

---

## 2. The per-language curriculum template

A language is five files, all under `docs/curriculum/`, plus its readiness brief in
`docs/languages/<code>.md` (which already exists for most languages and is not gated). `<code>` is
the code in §1 (`pt-BR` keeps its case).

| # | File | What it holds | Gate check |
|---|---|---|---|
| 1 | `docs/curriculum/<code>.md` | The concept map A1–C2, with the completeness checklist (§3) | C1, C2 |
| 2 | `docs/curriculum/notes/<code>.md` | Grammar and usage notes, one entry per concept | C3 |
| 3 | `docs/curriculum/phonology/<code>.md` | Pronunciation and phoneme notes | C4 |
| 4 | `docs/curriculum/frequency/<code>.md` | The frequency vocabulary plan, with a named, licence-checked source | C5 |
| 5 | `docs/curriculum/reviews/<code>.md` | Two independent AI reviews and the disagreement log | C6 |

Every file except the map starts with a fenced **`gate` block**: `key: value` lines, one per line,
read by the suite. Keys not listed below are allowed and ignored.

### 2.1 The concept map (`docs/curriculum/<code>.md`)

The structure of `can-do.md` §3, unchanged, plus **one new section** before the implementation
list:

1. Header: status, variety taught and accepted, native languages served, reference descriptions
   used (what was verified, what was not), evidence tags.
2. Summary across levels.
3. Level by level, A1 to C2, with the `- Category (N): ...` bullets `validate.py` checks.
4. Vocabulary targets per level.
5. Pronunciation inventory notes (a short summary; the full notes are file 3).
6. Contrast notes per native language.
7. Judgement calls to verify.
8. Sources.
9. **`## Completeness checklist`** (new): one fenced ```` ```coverage ```` block (§3.4).
10. `## Implementation list` (the ```` ```concepts ```` blocks, `can-do.md` §4).

**French.** French has no `docs/curriculum/fr.md` today: its map is `ConceptTaxonomy.swift` plus
`docs/curriculum-map.md`. For the gate, `fr.md` is generated from the Swift taxonomy with every id,
name, category, level and prerequisite **identical** (ids and levels are owned by the Swift file;
the markdown adds can-do ids, the coverage block and the sections). The suite checks the two agree
(check C1-fr). `python3 ios/tools/languages/fr_map.py` checks the implementation list against the
Swift file and `--write` regenerates it (the can-do ids are kept per concept); the Swift file is
never written.

**Recognition-only concepts** keep the `ln.md` §12 convention: the description ends with
"recognition only". They count for level-up only after the owner's FE-21 exemption.

### 2.2 Grammar and usage notes (`docs/curriculum/notes/<code>.md`)

The notes are what a lesson writer (the production prompt, or Claude as writer) needs to teach and
check each concept correctly without inventing facts. One entry per concept id of the map, in map
order, grouped under `## A1` … `## C2`.

```gate
language: <code>
concepts: <number of entries; must equal the map's concept count>
written_by: <agent label and date>
```

Each entry:

```
### `concept-id`
- **Form:** the forms, endings, particles or structures involved, as labels and single forms.
- **Use:** when and why a speaker uses it; the meaning contrast it carries; register limits.
- **Pitfalls:** the errors learners typically make, and which native languages make them.
- **Teach and prove:** how a lesson presents it (item types: choose-the-form, typed fill-blank,
  transform, translate, Say-it, scene target) and what counts as one productive use for mastery
  (or "recognition only").
- **Sources:** the reference description and section, with evidence tags.
```

Rules:
- All five fields are present and non-empty for every concept (vocabulary, phrasing and register
  concepts too: for a vocabulary concept, **Form** is the scope of the word field and its frequency
  band, **Use** the situations, **Pitfalls** false friends and gender or class traps).
- **Sources** has at least one evidence tag.
- No invented example sentences (ground rules). Single forms are fine.
- A note may correct the map. If it does, the map is fixed in the same change and the fix is logged
  in the review file.

### 2.3 Pronunciation and phoneme notes (`docs/curriculum/phonology/<code>.md`)

```gate
language: <code>
variety: <the variety taught, as in the map header>
inventory_source: <the reference for the inventory, e.g. the JIPA "Illustrations of the IPA" article, with evidence tag>
pronunciation_concepts: <number of pronunciation concepts in the map; each has an entry below>
```

Required sections (`##` headings, in this order):

1. `## Inventory`: vowel and consonant tables in IPA (phonemes, with the main allophones), plus
   tones or pitch accent where they exist. Each table cites its source.
2. `## Sound and spelling`: grapheme-to-phoneme rules a learner needs, irregular spellings,
   diacritics and what they mark.
3. `## Prosody`: word stress, rhythm, tone, intonation of statements and questions.
4. `## Connected speech`: linking, elision, assimilation, reductions heard in the feed.
5. `## Varieties`: the taught variety against the accepted ones, as far as the learner hears them.
6. `## Concept notes`: one `### \`concept-id\`` entry per pronunciation concept of the map, with
   the fields **Target**, **Common errors** (by native language), **Minimal pairs** (labels or
   single words; from a cited dictionary or [I]), **Scoring** (what transcript matching can and
   cannot catch today, owner decision D8), **Sources**.
7. `## Speech technology notes`: what TTS and speech recognition are known to get wrong for the
   language (numbers, abbreviations, loanwords, variety), and how content should avoid it. Each
   claim tagged; "not measured" is an acceptable answer.

### 2.4 The frequency vocabulary plan (`docs/curriculum/frequency/<code>.md`)

The plan applies `vocabulary-frequency-plan.md` (French) to the language: the most-used words
surface first, in lessons and in the feed (owner decision D4).

```gate
language: <code>
primary_source: <name and version, e.g. "FrequencyWords 2018 (OpenSubtitles 2018), xx_full.txt">
primary_url: <download or landing URL>
primary_licence: <SPDX-like: CC0-1.0, CC-BY-4.0, CC-BY-3.0, CC-BY-2.5-ZA, CC-BY-SA-4.0, CC-BY-SA-3.0, ODbL-1.0, ODC-By-1.0, PDDL-1.0, KOGL-1, MIT, Apache-2.0, public-domain, okiri-own>
licence_url: <the URL of the licence text that was read>
licence_checked: <YYYY-MM-DD [V]>
commercial_use: <yes | no>
share_alike: <yes | no>
lemmatised: <yes | no>
lemmatiser: <tool and licence, or "n/a" when the source is lemmatised>
version_pin: <release, commit, file date or checksum>
```

**Licence rule (checked by the suite).** The primary source's licence must allow commercial use
and must not be NoDerivatives: allowed values are the ones listed in the `primary_licence` line.
NonCommercial, NoDerivatives, "research only", "free with a signed licence" and "unknown" fail.
Such sources may still appear in the source table as **cross-checks used internally**, marked as
such, never as the primary.
Added on 9 December 2026 at session 8's request, after the licence texts were read that day:
**ODC-By 1.0** (opendatacommons.org/licenses/by/1-0/, §3.1 "These rights explicitly include
commercial use", attribution notice for a publicly used Produced Work, no share-alike) [V];
**KOGL type 1** (kogl.or.kr/info/licenseTypeInfo.do: 출처표시, 상업적·비상업적 이용 가능, 2차적
저작물 작성 가능: attribution, commercial use and derivatives allowed) [V]; **CC BY 2.5 ZA**
(creativecommons.org/licenses/by/2.5/za/: "even commercially", attribution, no share-alike) [V].
**`licence_checked` must carry [V] and a date**: the licence text was read at `licence_url` in the
session that wrote the file.

Required sections:
1. `## Sources`: a table of candidates (name, what it gives, corpus, size, licence, status [V]/[I],
   use: primary, companion, cross-check internal, rejected), with the reason for the choice.
2. `## Licence obligations`: what share-alike or attribution means for Okiri, following
   `vocabulary-frequency-plan.md` §1.2 (server-side ranking vs a bundled rank file, the separate
   glosses file, the credits entry).
3. `## Build`: lemmatisation, tokenisation rules specific to the language (compounds, clitics,
   separable verbs, contractions, apostrophes, diacritic normalisation), proper-noun and artefact
   filtering, the hand-pinned lists (numbers, pronouns, function words, greetings), and the version
   pin.
4. `## Targets and bands`: the cumulative lemma targets per level (default 1k / 2k / 3k / 5k / 8k /
   12k, curriculum-map D5, or a justified language value), and the band edges for
   `TargetLanguageConfig.bandEdges` and `CONFIG.languages[code].bandEdges`.
5. `## Lessons and feed`: how the ranks feed the vocabulary concepts of the map (which bands each
   vocabulary concept draws from) and the feed (pre-teaching, clip ranking).
6. `## Checks`: cross-checks against other lists, coverage figures if computed (tag [V computed]),
   known data problems.

### 2.5 The concept map's completeness checklist

See §3. It lives in the map, in the ```` ```coverage ```` block.

### 2.6 Reviews and the disagreement log (`docs/curriculum/reviews/<code>.md`)

Two **independent** AI reviewer passes over files 1–4, then a resolution pass.

- **Independent** means: two separate agents (separate runs, no shared context), each given only
  the language's files, this standard and the cited references, never the other's findings. They
  are told their lens:
  - **Reviewer A, linguistic accuracy:** are the forms, rules, levels, phoneme inventory and
    frequency claims right; are the evidence tags honest; is anything invented.
  - **Reviewer B, pedagogy and completeness:** sequencing and prerequisites, level placement
    against the reference description and the CEFR can-dos, gaps against the completeness
    checklist, whether each note is teachable and provable, learner pitfalls missing.
- **Resolution:** a third pass (the language's author agent or a resolver) applies every finding it
  accepts, and logs every finding it rejects and every case where A and B disagree, with the
  reason.

```gate
language: <code>
reviewer_a: <agent label, run id or date>
reviewer_b: <agent label, run id or date>
independent: yes
findings_a: <count>
findings_b: <count>
applied: <count>
rejected: <count>
open: <count of log rows with status open; must be 0>
```

Required sections:
1. `## Reviewer A (linguistic accuracy)`: a table `# | file | concept or section | severity |
   finding | outcome`. Severity: `blocker`, `major`, `minor`. Outcome: `applied`, `rejected
   (see log)`, `owner`.
2. `## Reviewer B (pedagogy and completeness)`: the same table.
3. `## Disagreement log`: a table `# | topic | reviewer A | reviewer B | resolution | reason |
   status`. It holds every rejected finding and every point where the two reviewers disagree.
   Status: `resolved` or `owner` (an owner decision is needed; it is also added to the map's
   "Judgement calls to verify"). `open` fails the gate.

A **blocker** finding can never end as `rejected` without a log row, and can never end as `owner`
unless the map marks the affected concept as pending (the gate then reports it).

**The evidence pass (added 9 December 2026).** A pass by two reviewers who read nothing is
agreement, not evidence (roadmap §10.2 item 5). After the reviews, an **evidence pass** fetches the
sources the four content files cite, reads them, and turns `[I]` tags into `[V <source>, <URL or
host>, read <date>]` or `[V-att ...]` only where the fetched text supports the claim; a claim the
source contradicts is corrected and logged; a source that cannot be reached is recorded as such and
its tags stay `[I]`. The pass adds to the reviews gate block:

```
evidence_pass: <YYYY-MM-DD>
evidence_sources_fetched: <count>
evidence_sources_unreachable: <count>
evidence_tags_upgraded: <count>
evidence_claims_corrected: <count>
```

and a section `## Evidence pass (sources fetched)` with a table per source (`# | source | URL |
result | claims checked | upgraded | corrected`) and a table of corrections (`# | file | concept or
section | before | after | source`). The suite reports the result as the **evidence grade** (§4.1).

---

## 3. The completeness checklist

### 3.1 What "complete" means

A map is complete when:
1. it serves every can-do id (`validate.py` check 6, already enforced);
2. it carries every **shared communicative id** of `can-do.md` §2 (103 ids), or a row in the
   coverage block that says why the id does not apply (`n/a: <reason>`), as `vi` and `yo` do for
   `question-intonation`;
3. it maps every **universal domain** in §3.3 to one or more of its concepts, or marks it `n/a`
   with a reason that is true of the language (a language with no articles marks the article
   domain `n/a`);
4. every domain's concepts start **no later than the domain's latest level**, or the row carries a
   `late:` reason (for example, the case system of a language may start later than the domain
   default because it is taught as chunks first);
5. every concept of the map is **accounted for**: it is a shared id, or it is named in a domain
   row, or it is listed in a `specific` row (the language-specific concepts, §3.5). No concept is
   left out.

### 3.2 How the checklist relates to the French taxonomy

The domains below are the French taxonomy (`ConceptTaxonomy.swift`, 234 concepts) abstracted to
what any language must decide on, checked against the CEFR Companion Volume scales and the shared
can-do layer. French concept ids are listed in each row as the reference realisation, so a reviewer
can see what the domain means. A domain is a **question the map must answer**, not a concept to
copy.

### 3.3 The universal domains

The suite reads this block. Fields: `domain id | latest level | category | what the map must
cover | French reference ids`.

```domains
g-nominal-classification | A1 | grammar | How nouns are classified (grammatical gender, noun class, animacy) or that they are not | noun-gender
g-determiners-definiteness | A1 | grammar | Articles or other marking of definiteness and specificity, or how the language does without | definite-articles, indefinite-articles, partitive-articles
g-number | A1 | grammar | Plural or number marking on nouns, and with numerals | plurals
g-personal-reference | A1 | grammar | Personal pronouns and person marking (including pro-drop, clitics, stressed forms) | subject-pronouns, stressed-pronouns, on-pronoun
g-present-nonpast | A1 | grammar | The present or non-past of regular verbs | present-er-verbs
g-core-irregular-verbs | A1 | grammar | The high-frequency irregular or suppletive verbs (be, have, go, do) | present-irregular
g-copula-existential | A1 | grammar | Identity, description, location and existence (be, there is) | c-est-il-y-a
g-possession | A1 | grammar | Possessive marking and how to say have | possessive-adjectives, avoir-expressions
g-negation-basic | A1 | grammar | Sentence negation and short negative answers | negation
g-questions-basic | A1 | grammar | Yes/no and question-word questions | questions
g-modification-basic | A1 | grammar | Adjectives: agreement, position, attributive and predicative use | adjective-agreement
g-space-basic | A1 | grammar | Basic location and direction (prepositions, postpositions, cases) | basic-prepositions, contractions-au-du, countries-prepositions
g-modality-basic | A1 | grammar | Want, can, must followed by an action | modal-verbs
g-future-near | A1 | grammar | Talking about plans and the near future | near-future
g-past-core | A2 | grammar | The main past tense or tenses for completed events | passe-compose-avoir, passe-compose-etre
g-past-aspect | B1 | grammar | Aspect in the past (habitual and background vs completed), or how the language marks it | imparfait, imparfait-vs-pc
g-future-simple | A2 | grammar | The future proper, if distinct from the near future | futur-simple
g-object-reference | A2 | grammar | Object pronouns, object marking or object agreement | object-pronouns
g-reflexive-middle | A2 | grammar | Reflexive and middle forms | reflexive-verbs
g-imperative | A2 | grammar | Commands and requests in verb form | imperative
g-comparison | A2 | grammar | Comparatives and superlatives | comparatives-superlatives
g-adverbs | A2 | grammar | Adverb formation and placement | adverb-formation
g-time-relations | A2 | grammar | Since, for, ago, just, in progress | depuis-pendant-il-y-a, venir-de-recent-past, etre-en-train-de
g-deixis | A2 | grammar | Demonstratives | demonstrative-adjectives
g-quantity | A2 | grammar | Quantifiers and quantity expressions | quantity-expressions, de-after-negation
g-relative-basic | A2 | grammar | The first relative clauses | relative-qui-que
g-necessity-obligation | A2 | grammar | Necessity and obligation beyond the modal verbs | il-faut-necessity
g-word-order-clauses | B1 | grammar | Main and subordinate clause word order (V2, verb-final, verb-initial, topic-comment) | pronoun-order
g-case-system | B1 | grammar | Core case or relational morphology, where the language has it | -
g-conditional-hypothesis | B1 | grammar | The conditional and real and unreal conditions in the present | conditionnel-present, si-clauses-present, si-clauses-imperfect
g-mood-intro | B1 | grammar | The subjunctive or other irrealis mood, its first triggers | subjunctive-intro, subjunctive-after-emotion
g-anteriority-past | B1 | grammar | The past before the past | plus-que-parfait
g-pronoun-system-extended | B1 | grammar | Possessive, demonstrative, interrogative and adverbial pronouns | possessive-pronouns, demonstrative-pronouns, interrogative-pronouns, en-y-pronouns
g-relative-extended | B1 | grammar | Relatives with prepositions and the full relative system | relative-dont-ou
g-nonfinite-basic | B1 | grammar | Infinitive and gerund complements; verb + verb patterns | infinitive-complements, gerund-en-participle
g-reported-speech-basic | B1 | grammar | Reporting what someone says | reported-speech-present
g-negation-extended | B1 | grammar | Negative words and scope beyond simple negation | negation-beyond-pas
g-passive | B2 | grammar | The passive and its alternatives | passive-voice, passive-alternatives
g-counterfactual-past | B2 | grammar | Unreal conditions in the past | conditionnel-passe, si-clauses-past
g-mood-full | B2 | grammar | The mood system in full: conjunctions, past forms, mood choice | subjunctive-after-conjunctions, subjunctive-past, subjunctive-vs-indicative
g-reported-speech-full | B2 | grammar | Reported questions, tense shift and reporting verbs | reported-speech, reported-questions
g-future-anteriority | B2 | grammar | The future perfect or anteriority in the future | futur-anterieur, future-after-quand
g-causative | B2 | grammar | Causative constructions | causative-faire
g-information-structure | B2 | grammar | Clefts, dislocation, topicalisation, focus | cleft-and-dislocation
g-nonfinite-advanced | B2 | grammar | Participles and non-finite clauses | present-participle, infinitive-clauses
g-indefinites | B2 | grammar | Indefinite pronouns and determiners | indefinite-pronouns
g-literary-forms | C1 | grammar | Literary tenses or forms met in reading (usually recognition only) | passe-simple, literary-tenses
g-sequence-of-tenses | C1 | grammar | Tense and mood agreement across clauses | sequence-of-tenses
g-formal-syntax | C1 | grammar | Formal and written syntax (inversion, absolute constructions, formal negation) | stylistic-inversion, absolute-participial-clauses, soutenu-negation
g-aspectual-periphrases | C1 | grammar | Aspect and phase marked by auxiliaries or periphrases | aspectual-periphrases
g-nominal-style | C2 | grammar | Nominal and condensed written style | nominal-style, nominalisation
p-segmental-inventory | A1 | pronunciation | The vowels and consonants that differ from learners' languages | guttural-r, nasal-vowels, vowel-contrasts
p-sound-spelling | A1 | pronunciation | Reading aloud from spelling and spelling from sound | sound-spelling-patterns, accent-marks, silent-final-consonants
p-alphabet-script | A1 | pronunciation | The alphabet or script, and spelling aloud | alphabet-and-spelling-aloud
p-prosody-word | A2 | pronunciation | Word stress, tone, pitch accent or quantity | rhythm-and-stress
p-intonation | B1 | pronunciation | Intonation of statements, questions and emphasis | question-intonation, intonation
p-connected-speech | B2 | pronunciation | Linking, elision, assimilation and reductions in normal speech | elision, liaison, liaison-rules, spoken-reductions, linking-and-enchainement
p-varieties | C2 | pronunciation | Recognising regional accents and their social meaning | regional-accents
r-address-system | A1 | register | Forms of address (T/V, honorifics, titles) | tu-vs-vous
r-spoken-vs-written | B1 | register | How speech differs from writing in grammar and words | dropped-ne-in-speech, spoken-vs-written-french
r-register-levels | B2 | register | The register scale from formal to familiar | soutenu-courant-familier
r-informal-and-youth | C1 | register | Familiar speech, slang and youth language | argot-and-familiar-speech, verlan-and-youth-language
v-variety-and-borrowing | C1 | vocabulary | Regional vocabulary, loanwords and neologisms | french-varieties, anglicisms-and-neologisms
v-confusable-verbs | B1 | vocabulary | Verb pairs learners confuse (know/know, bring/take, leave) | savoir-vs-connaitre, leaving-verbs, bringing-taking-verbs
v-institutional-lexicon | C1 | vocabulary | Administrative and institutional language | administrative-french
```

**Applies-when notes.**
- `g-case-system` is `n/a` for a language with no case morphology on nouns (pronoun case alone
  belongs to `g-personal-reference`). Its latest level is B1, but a language with an obligatory
  case system will usually start it at A1.
- `g-mood-intro` and `g-mood-full` are `n/a` where the language has no mood category, with the
  reason stated (for example: "irrealis is marked only by the conditional, see
  `g-conditional-hypothesis`").
- `g-literary-forms` may be `n/a` where the written language has no separate literary forms.
- `g-word-order-clauses` is never `n/a`: every language has to say what its order is.
- For non-Latin scripts, `p-alphabet-script` maps to the script track (`script-*` concepts).

### 3.4 The coverage block

The map's `## Completeness checklist` section holds one ```` ```coverage ```` block. Each line has
three fields separated by `|`:

```
key | concept ids (comma-separated), or n/a | note
```

- `key` is a domain id from §3.3, a shared id from `can-do.md` §2 (prefixed `shared:`), or the word
  `specific` (§3.5).
- Domain rows: the concepts of the map that realise the domain. The note may start `late:` to
  justify a first concept above the domain's latest level, or explain an `n/a`.
- Shared rows are needed **only** for a shared id the map leaves out (`shared:question-intonation |
  n/a | Questions are marked by particles`). A shared id present in the map needs no row.
- `specific` rows list the language-specific concepts (§3.5), several per row if wanted.

Example (the format, not real content):

```
g-nominal-classification | noun-gender | Two genders; -o/-a tendency
g-case-system | n/a | No case on nouns; pronoun case is in g-personal-reference
shared:question-intonation | n/a | Questions are marked by final particles
specific | personal-a, se-impersonal | Concepts with no domain: see the notes
```

### 3.5 Language-specific concepts

A language-specific concept is one that no universal domain and no shared id covers: Spanish
`personal-a`, German separable verbs, Finnish consonant gradation, Danish stød. They are the reason
the maps were written per language. Rules:
- every such concept appears in a `specific` row, so nothing is unaccounted for;
- it has a full notes entry like any other concept;
- reviewer B checks that the language's well-known difficulties each have a concept: a difficulty
  described in the language's reference grammar, the readiness brief or the contrast notes, with
  no concept, is a completeness finding.

### 3.6 Quantity floors

These floors catch a map that is thin, not a map that is wrong. A map below a floor needs a note in
its header explaining why (the suite reports a warning, not a failure):
- at least 40 concepts at A1 and 12 at C2;
- every level has at least one concept in each of the five categories, except pronunciation at B2
  and C1, which may be empty.

---

## 4. The readiness gate

A language passes the **curriculum gate** when C1–C6 pass. It may be **wired behind the gate**
(configured on device and server, not learnable) once the curriculum gate passes. It becomes
**learnable** (`TargetLanguageConfig.shipped`, `CONFIG.languages`) only when the **runtime gate**
R1–R7 also passes and the owner turns it on. Nothing in this push makes a new language learnable.

### 4.1 Curriculum gate (documents; this push)

| Check | Name | Passes when |
|---|---|---|
| C1 | Map valid | `docs/curriculum/<code>.md` exists and passes `validate.py`. For `fr`, the map also matches `ConceptTaxonomy.swift` id for id (name, category, level, prerequisites) |
| C2 | Map complete | The coverage block exists; every §3.3 domain has a row with concepts or `n/a` + reason; every referenced id exists; no domain starts above its latest level without `late:`; every shared id is present or `n/a` + reason; every concept is accounted for |
| C3 | Notes complete | `notes/<code>.md` exists, its gate block's `concepts` equals the map count, every concept id has an entry with the five fields non-empty, every Sources field has an evidence tag, and there are no entries for ids not in the map |
| C4 | Phonology complete | `phonology/<code>.md` exists with the gate keys, the seven sections, and a concept entry with the five fields for every pronunciation concept of the map |
| C5 | Frequency plan licensed | `frequency/<code>.md` exists with every gate key; the primary licence is in the allowed set; `commercial_use: yes`; `licence_checked` has a date and [V]; the six sections are present |
| C6 | Reviewed | `reviews/<code>.md` exists with two distinct reviewers, `independent: yes`, the three sections, no log row with status `open`, and the gate's `open: 0` |
| E | Evidence grade (informative, not gating) | Reported next to C6. The share of the external evidence tags of the four content files that are `[V]` or `[V-att]` rather than `[I]` (`[V-doc]` and `[V computed]` are not counted), plus whether an evidence pass (§2.6) is recorded: **A** pass recorded and ≥ 50 %; **B** pass recorded and ≥ 25 %; **C** pass recorded, or ≥ 25 % without one; **D** neither (the reviewers read nothing). The report prints the grade and the share |

### 4.2 Runtime gate (wiring; this push reports, later pushes fix)

| Check | Name | Passes when |
|---|---|---|
| R1 | Device config | A `TargetLanguageConfig` for the code exists (shipped or gated) |
| R2 | Server config | A `LanguageConfig` for the code exists in `CONFIG.languages` or `CONFIG.gatedLanguages`, and its code, tokenizer id, region and band edges agree with the device config |
| R3 | Lexicon | `lexiconVersion` is set (a licensed lexicon is loaded: session 4 runs `seed_lexicon.sh`) |
| R4 | Speech synthesis | The language is in the suite's TTS table (ElevenLabs model language list, with source and date) |
| R5 | Speech recognition | The language has a route in `CONFIG.speak.routing` (an Agents language or a speech-worker route) |
| R6 | Content seeds | `backend/seed/content_seeds/channels.json` has at least 3 channels and `news.json` at least 2 outlets for the code (the seeds are candidates; per-item checks still run) |
| R7 | Proving content | The language has authored concept content or a starter set (the `conceptMap` or `starterSet` capability in its config) |

**Wired behind the gate** means: the device config is in `TargetLanguageConfig.gated` (not
`shipped`, so `LanguagePair.availableTarget` never offers it), and the server config is in
`CONFIG.gatedLanguages` (not `CONFIG.languages`, so no ingest, discover or news job runs for it and
no request is accepted). Promotion to learnable is a one-line move in each file, by the owner's
decision, when the suite shows R1–R7 green.

### 4.3 What the gate does not claim

- It does not claim native-level correctness. No native speaker has checked any of this (AI only).
  The two reviewer passes and the evidence tags make the uncertainty visible; they do not remove it.
- It does not check lesson content. Session 6 owns lesson generation and its golden sets; the
  notes (C3) are their input.
- R4 and R5 say a service exists for the language, not that its quality is measured.

---

## 5. The acceptance suite

**Code:** `ios/tools/languages/acceptance.py` (Python 3, standard library only), with tests in
`ios/tools/languages/test_acceptance.py`.

```
python3 ios/tools/languages/acceptance.py                 # all 44, table to stdout
python3 ios/tools/languages/acceptance.py --lang es de    # some languages
python3 ios/tools/languages/acceptance.py --write         # also writes docs/languages/acceptance-report.md and .json
python3 ios/tools/languages/acceptance.py --lang es -v    # every failure message
python3 -m unittest ios/tools/languages/test_acceptance.py
```

- It reads this file (the domains block), `can-do.md`, the five files per language, the Swift and
  TypeScript configs and the content seeds. It imports `docs/curriculum/validate.py` for C1.
- Output: one row per language with C1–C6, R1–R7, and the two verdicts (curriculum gate, runtime
  gate). `--write` commits the table as `docs/languages/acceptance-report.md` (and `.json` for the
  owner dashboard).
- Exit code: 0 always in report mode; with `--require-curriculum <codes>` it exits non-zero when one
  of those languages fails the curriculum gate (CI use), and with `--require-wired` when a gated
  config exists for a language whose curriculum gate fails (a language may not be wired before it
  passes).
- The suite is the only judge: a session claims "language X passes" only by pasting its row.

**How sessions use it.**
1. Write the five files per §2.
2. Run the suite with `-v` for the language and fix until C1–C5 pass.
3. Run the two reviews and the resolution (§2.6); C6 then passes.
4. Run the full suite with `--write` and commit the report.
5. Wire the passing languages behind the gate (§4.2) and run with `--require-wired`.

---

## 6. Change log

| Date | Change |
|---|---|
| 2026-12-09 | First version (session 7). |
| 2026-12-09 | Session 7, later: licence set gains ODC-By-1.0, KOGL-1, CC-BY-2.5-ZA (§2.4); the evidence pass and its gate keys (§2.6); the evidence grade column E (§4.1); `ios/tools/languages/fr_map.py` generates and checks `fr.md` from the Swift taxonomy (§2.1). |
