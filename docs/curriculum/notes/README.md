# Teaching notes, reviews and the completeness check (languages B draft standard)

**Superseded (9 Dec 2026, ~17:40 UTC):** session 7 posted `docs/languages/STANDARD.md`, which is now the standard for all 44 languages. The per-language files written in the format below are being migrated to it (five files per language, gate blocks, the coverage block in the map). This file stays as the record of the interim format.

**Former status:** working standard for session 8 of the 24-hour push (languages B: Slavic, Greek,
Turkish, Asian, African and Creole), 9 December 2026. Session 7 owns the shared standard at
`docs/languages/STANDARD.md` (branch `claude/p24-langs-a`). When that file is posted, this one
is reconciled with it and the per-language files are migrated to its names and gate. Until
then this is the format.

**Languages in scope (28):** pl, cs, sk, hr, ru, el, tr (Slavic/Greek/Turkish); ja, ko, zh, hi,
ar, id, ms, vi, tl, ceb (Asian and Arabic); sw, ln, ht, jam, pcm, so, tw, kea, ha, am, zu
(African and Creole). The round-4 candidates yo, ti, om, kg, ff are not among the 44 and are
out of scope for this pass.

## 1. The three files per language

| File | What it holds | Who writes it |
|---|---|---|
| `docs/curriculum/<code>.md` | The A1–C2 concept map (unchanged format, `can-do.md` §3–4). Completeness fixes go in here, and it must still pass `validate.py`. A dated "Revision" note in the header lists what changed. | Author, then resolver |
| `docs/curriculum/notes/<code>.md` | The teaching notes: completeness check, grammar and usage notes for **every** concept id, pronunciation/tone/phoneme notes, the frequency vocabulary plan with a licence-checked source, open questions. | Author, then resolver |
| `docs/curriculum/reviews/<code>.md` | Two independent AI reviewer passes, every finding with its resolution, the disagreement log, and the final verdict. | Resolver |

## 2. Rules every file follows

- **No invented target-language sentences** (`can-do.md` §3; launch-handoff §2). Morphemes,
  particles, affixes, function words, tone/diacritic labels and single citation forms may
  appear as labels, as the French taxonomy names *ne… pas*. No example sentences.
- **Evidence tags:** [V] read today at a named source (URL in the sources list); [V computed]
  computed today from a named file; [V-doc] taken from another Okiri document (named); [I] the
  writer's knowledge, unchecked. *(judgement)* marks a placement or policy choice. Never tag
  [V] what was not actually opened.
- **AI only.** No native-speaker review is assumed or promised. Two independent AI reviewers
  stand in; what they could not settle is logged as an open item, not hidden.
- Concept ids are permanent once content uses them: **rename nothing**; add, re-level (with a
  note), re-describe or add prerequisites only.

## 3. `notes/<code>.md` structure

1. **Header**: status, date, variety taught (from the map), what was verified.
2. **§1 Completeness check.** One table row per checklist item in §5 below: item, the concept
   ids that cover it, or "added: `new-id`", or "N/A: reason". Then the list of
   language-specific concepts the language needs beyond the checklist, each with its id.
3. **§2 Grammar and usage notes, per concept.** One block per concept id in the map, grouped
   by level then category, in map order. Every id appears exactly once. Block format:

   ```
   #### `concept-id` · A1 · grammar
   - **Form:** the forms/morphemes/paradigm as labels (no sentences).
   - **Meaning and use:** what it does, when natives use it, register/variety limits.
   - **Typical errors:** by native language where it matters (en, es, zh-Hans, hi, pt-BR, fr).
   - **Teach and test:** sequence (chunk first? contrast with?), item types that prove it
     (recognition, recall, productive use), what counts as mastery evidence.
   ```

   Vocabulary concepts: scope, size target, frequency band, gender/class/tone/stress data each
   entry must carry. Pronunciation concepts: the contrast, how it is scored (transcript-only
   today, phoneme scoring later), minimal-pair families described by label. Phrasing and
   register concepts: the situation, the frame by label, and the register boundary.
   Recognition-only concepts say so. Keep each block 3–8 lines.
4. **§3 Pronunciation, tone and phoneme notes.** Inventory (consonants, vowels, length, tones
   or pitch accent or stress), the hard contrasts per native language, connected speech,
   intonation, script–sound mapping, what ASR/TTS can and cannot do for this language, and
   what the pronunciation card must show.
5. **§4 Frequency vocabulary plan.** A **named primary source with its licence checked at the
   source today** (URL, the licence name, quoted licence wording or file name, date), a
   fallback, the lemmatiser/segmenter and its licence, normalisation (spelling variants, tone
   marks, script variants), rank bands per level (cumulative lemma targets from the map), and
   the share-alike consequence (`vocabulary-frequency-plan.md` §1.2). If no source can be
   cleared, say so plainly and name what would clear it.
6. **§5 Open questions and owner decisions.**
7. **§6 Sources.**

## 4. `reviews/<code>.md` structure

1. **Reviewer A, linguistic accuracy:** descriptions, forms, level placements against the
   language's reference inventory, missing language-specific concepts, pronunciation and tone
   claims.
2. **Reviewer B, learning design and evidence:** completeness against §5 and the can-dos,
   prerequisite order, teachability and mastery evidence, the invented-text rule, evidence-tag
   honesty, and the frequency source's licence (re-checked independently at the source).
3. Each reviewer worked without seeing the other's findings. Findings are numbered (A1, A2…,
   B1, B2…) with severity: **blocker** (wrong or missing in a way that would teach something
   false or leave a can-do untaught), **major**, **minor**.
4. **Resolution table:** finding, decision (accepted / partly / rejected), what changed, why.
5. **Disagreement log:** where A and B disagree with each other, or the resolver rejects a
   finding: both positions and the outcome, or "open" with what would settle it.
6. **Verdict:** PASS (no open blocker or major), PASS WITH OPEN ITEMS (open majors listed),
   or FAIL.

## 5. The completeness checklist

Every map must cover each item with at least one concept, or state why it does not apply.
Levels are where most references place the item; a map may differ with a note.

**Grammar (G)**
| # | Area | Typical level |
|---|---|---|
| G1 | Identity, description, existence, location ("be", "there is", zero copula) | A1 |
| G2 | Nominal marking: gender, noun class, case, number, classifiers, definiteness, articles | A1–B1 |
| G3 | Personal, possessive, demonstrative and reflexive pronouns; pro-drop | A1–A2 |
| G4 | Verb agreement and person marking | A1 |
| G5 | Present / non-past | A1 |
| G6 | Past / perfective | A1–A2 |
| G7 | Future / prospective / intention | A1–A2 |
| G8 | Aspect: progressive, habitual, perfect/anterior, completive | A2–B1 |
| G9 | Negation, including negative pronouns and scope | A1 |
| G10 | Yes/no questions, question words, tag questions | A1 |
| G11 | Imperatives, requests, prohibitions, hortatives | A1–A2 |
| G12 | Modality: ability, permission, obligation, necessity, possibility, desire | A1–B1 |
| G13 | Comparison, superlative, equality | A2 |
| G14 | Quantity: numerals, counting, measure words, quantifiers | A1–A2 |
| G15 | Spatial relations, motion and direction | A1–A2 |
| G16 | Time expressions, sequence, duration, frequency | A1–A2 |
| G17 | Coordination and basic connectors | A1–A2 |
| G18 | Adverbial subordination: cause, time, purpose, concession, result | A2–B2 |
| G19 | Relative clauses | A2–B1 |
| G20 | Complement clauses, reported speech, indirect questions | B1–B2 |
| G21 | Conditionals: real, hypothetical, counterfactual | B1–B2 |
| G22 | Voice and valency: passive, causative, applicative, reciprocal, middle | B1–B2 |
| G23 | Mood: subjunctive, optative, evidential, where the language has them | B1–C1 |
| G24 | Non-finite forms: infinitives, participles, converbs, verbal nouns, serial verbs | B1–C1 |
| G25 | Information structure: word order, topic and focus marking, clefts | B1–C1 |
| G26 | Word formation: derivation, compounding, reduplication, nominalisation | B1–C1 |
| G27 | Discourse particles and sentence-final particles | A2–C1 |
| G28 | Ellipsis, cohesion and reference across sentences | B2–C1 |
| G29 | Honorific and politeness morphology (where grammaticalised) | A1–B2 |
| G30 | Literary, archaic and formal-written grammar (recognition) | C1–C2 |

**Pronunciation (P):** P1 segment inventory and the hard contrasts; P2 stress, length, tone or
pitch accent; P3 connected speech (assimilation, elision, sandhi, liaison); P4 intonation
(questions, focus, emotion); P5 script–sound mapping and reading aloud; P6 regional accents
(recognition).

**Vocabulary (V):** V1 the shared vocabulary ids of `can-do.md` §2 (or a stated reason for
leaving one out); V2 a cumulative lemma target per level; V3 word formation and collocation;
V4 culture-bound vocabulary (kinship, food, religion, address terms) where the language needs
its own concept.

**Register (R):** R1 address and politeness (T/V, honorifics, kinship terms of address); R2
spoken versus written and informal online writing; R3 varieties and code-switching (accepted
and recognised forms); R4 strong language and taboo awareness.

**Script and orthography (S):** S1 script track or orthography concept (non-Latin scripts:
`script-` track and reading gate; Latin: diacritics, tone marks, spelling conventions); S2
typing and input; S3 reading aids and their fading (stress marks, furigana, pinyin, vowel
marks, tone marks).
