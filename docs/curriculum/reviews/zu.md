# isiZulu (zu): reviews and disagreement log

```gate
language: zu
reviewer_a: workflow reviewA:zu 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:zu 2026-12-09 (learning design, evidence and frequency-source licence)
resolver: workflow resolver:zu 2026-12-09; migration to STANDARD.md by session 8 on 2026-12-09
independent: yes
findings_a: 19
findings_b: 12
applied: 30
rejected: 0
owner_findings: 1
owner_rows: 16
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 18
evidence_sources_unreachable: 2
evidence_tags_upgraded: 25
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

**What was reviewed.** `docs/curriculum/zu.md` (the map, 215 concepts after the author's 18
additions) and `docs/curriculum/notes/zu.md` (the interim notes: 215 per-concept blocks, the
completeness check, the pronunciation notes and the frequency plan), as the author left them on
9 December 2026, in the interim format of `docs/curriculum/notes/README.md` §4. The same day the
files were migrated to `docs/languages/STANDARD.md` (session 7's standard): the completeness
check became the map's coverage block, the pronunciation notes became `phonology/zu.md` and the
frequency plan `frequency/zu.md`. **The reviewers did not see the migrated files;** what changed
in substance is in "Post-review changes (migration)" below.

**Independence.** Reviewer A (linguistic accuracy) and Reviewer B (learning design, evidence
tags and the frequency-source licence) were separate workflow agents with no shared context;
neither saw the other's findings. A resolver then judged each finding on its merits.

**AI only.** Both reviewers and the resolver are AI. **No native isiZulu speaker and no isiZulu
linguist checked the map, the notes or this review, and none is promised.** Reviewer A opened no
external source and tagged every claim [I] (Doke, Poulos and Msimang 1998, Doke and Vilakazi,
*Complete Zulu*, all from memory); the forms the resolver applied on A's word therefore stay [I]
and are marked (verify) in the notes. Reviewer B re-read the SADiLaR licence field, the NCHLT
README and file header, CC BY 2.5 ZA §3/§4, the FLEURS and FineWeb-2 cards and ZulMorph on PyPI,
and recounted the NCHLT clean corpus (1,471,594 tokens against the claimed 1,471,565).

**What the resolver checked itself** (kept from the interim file): `validate.py` after every map
edit (OK, 215 concepts, 53/48/44/30/23/17) [V computed]; 215 notes blocks for 215 ids in map order
[V computed]; `MasteryRule.swift`, `Tuning.masteryRequiresProductiveUse` and
`ConceptTaxonomy.recognitionOnlyIds` [V-doc code]; `african-creole.md` §0 and §12.1 for African
Storybook [V-doc]; `docs/curriculum/README.md` line 251 (stale 197) [V-doc]. The PulaImvula count
(190 of 926 files) is Reviewer B's [V computed], not recounted.

**Severity and verdict.** One **blocker** (A1, the demonstrative and augment rule) was raised and
**applied** before the interim verdict, which was **PASS WITH OPEN ITEMS** (kept verbatim below).
No blocker remains, so none had to be resolved in the migration and no concept is marked pending.
Every former open item is an `owner` row in the log and a judgement call in the map (calls
13–28).

**Result after resolution and migration:** `docs/curriculum/zu.md` has **216 concepts**
(53/48/45/30/23/17; 198 counted for level-up) after the migration added `confusable-verbs-zu`;
`validate.py` reports OK [V computed, 9 Dec 2026]; the notes have 216 entries in map order; no id
was renamed or deleted; one concept was re-levelled in review (`exclusive-ka-not-yet` B2 → B1).

---

## Reviewer A (linguistic accuracy)

Reviewer A's overall judgement: the noun classes, concord sets, extensions, locatives, click
inventory and most placements are sound; the A1 demonstrative rule was false and several core
forms were missing or mis-described. Recommended verdict: FAIL until A1 is fixed, then PASS WITH
OPEN ITEMS. Every claim is [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `demonstratives-zu`, `augment-and-vocative-zu` | blocker | `demonstratives-zu` said the noun keeps its initial vowel after a first-position demonstrative. The reverse is true: a preposed demonstrative takes the noun without its augment, and the augment stays only when the demonstrative follows the noun. This contradicted `augment-and-vocative-zu`, whose notes hedged "in some uses". | applied |
| A2 | map, notes | `conditional-uma-ngabe` | major | The counterfactual was built on ngabe + potential. The standard form has ukube in the if-clause and ngabe + a compound form in the main clause, and ngabe alone means 'perhaps'. ukube was absent, so G21 was half covered. | applied |
| A3 | map, notes | `exclusive-ka-not-yet`, `negative-past-and-future`, `auxiliary-deficient-verbs-zu` | major | `exclusive-ka-not-yet` was placed at B2 although 'not yet' is an A2-level function. The 'never (before)' form -kaze and the emphatic past negative -zange were missing; a stray "-ke (ever)" stood in `auxiliary-deficient-verbs-zu`. | applied |
| A4 | map, notes | `possessive-pronouns-zu`, `family-vocab`, `strong-language-awareness` | major | The kin possessives were misdescribed: "umama wami" was called a short form. The special forms umame, ubaba, unyoko, uyihlo, unina and uyise were missing, and unyoko also underlies a common insult. | applied |
| A5 | map, notes | `imperative-zu`, `object-concord-chunks` | major | The example *yiza* should be woza/wozani; vowel-initial stems take y-, not yi-; the -e ending with an object concord was not stated. | applied (in part; remainder logged, see log D4) |
| A6 | notes | `subject-concords-zu`, `participial-mood-zu` | minor | Participial concords were wrong in the notes. Class 1 is e- in the participial and a- in the subjunctive; class 3 keeps u-. | applied |
| A7 | map, notes | `copulative-ngu-yi` | minor | The copulative is ng- (not ngu-) before a- and o- nouns, and the pronoun copulatives (yimi, nguwe, nguye…) were missing. | applied |
| A8 | map, notes | `headline-syntax-zu` | minor | "Recent past without its -ile" was wrong: the attested headlines show the conjoint -we after impersonal ku-, and the disjoint -iwe with a dislocated subject. | applied |
| A9 | notes | `numbers-with-nouns-zu`, `quantifiers-onke-nye` | minor | 'One' was conflated with -nye 'other'. 'One' with a noun is -dwa or bare prefix + -nye, and counting 'one' is kunye. | applied |
| A10 | notes | `recent-past-ile`, `feelings-vocab` | minor | The contraction example -fikile/-fike is the conjoint/disjoint alternation, not a contraction. The real contracted forms are -hlezi, -lele, -khathele and -mi, and they express present states. | applied |
| A11 | map, notes | `locative-e-ini` | minor | "o- for u-nouns" was overgeneralised. um(u)- and ubu- nouns take e-; o- is mainly for class 11. | applied |
| A12 | map, notes §3 (now `phonology/zu.md`) | `implosive-b-vs-bh` | minor | The map called bh "plain, as English b"; the notes called it a depressor. bh is a depressor (breathy or slack), so the Hindi warning was unclear or backwards. | applied |
| A13 | map | `click-variants-zu` | minor | The click-variant list omitted the voiced nasal series ngc, ngq, ngx, although its own example *-ngcono* uses it. | applied |
| A14 | notes | `object-concords-zu`, `causative-is` | minor | The notes said an object concord forces the long present; the usual conjoint/disjoint rule applies. -sebenzisa and -fundisa were called "irregular"; they are lexicalised. | applied |
| A15 | map | `present-tense-ya-long-form`, `recent-past-ile`, `passive-agent-ngu`, `superlative-zu`, `verb-noun-collocations` | major | Example cells contained self-composed multi-word clauses tagged [I], breaking the no-invented-sentences rule. | applied (in part; remainder logged, see log D1) |
| A16 | map, notes | `regional-accents` | minor | Zimbabwean Ndebele was called a separate language in the header but listed as an isiZulu accent in `regional-accents`. | applied |
| A17 | notes §3 (now `phonology/zu.md`), map | `tone-pairs-recognition`, `question-intonation` | minor | High-tone shift and depressor interaction were missing from the tone notes, and there was no working hypothesis for the question contour. | applied |
| A18 | map, notes | `locative-adverbs-kwa-zu`, `kin-and-respect-address-zu`, `diminutive-and-feminine-suffixes-zu`, `traditional-authority-register`, `discourse-particles-zu` | minor | Four small points: (a) locative adverbs + pronoun take the possessive pronoun, not ki-; (b) intombazana and intombazane used inconsistently; (c) -khothama is not only for the king; (d) "-ze for emphasis" is doubtful. | applied |
| A19 | map, notes | `relative-clauses-zu` | minor | The relative + na- ('who has') was missing from the relatives. | applied |

## Reviewer B (pedagogy and completeness)

Reviewer B's overall judgement: the validator passes, there are 215 ids and 215 blocks, the
completeness table is honest, and the evidence tags hold up on re-fetch. The licence verdict is
correct. The weaknesses are in learning design. No blockers, seven majors, five minors.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes, map §5.3 | `present-tense-ya-long-form` | major | An A1 bottleneck: 85% free conjoint/disjoint choice is asked for a contrast graded only as a soft error; through the prerequisite gate it blocks negation, questions, the past, `common-verbs` and most of A2. | applied (in part; remainder logged, see log D5) |
| B2 | notes | `time-clauses-uma-lapho` | major | It hangs off `subjunctive-zu`, although uma + subjunctive is its listed error, and its A2 mastery test needs the B1 participial paradigm. | applied (in part; remainder logged, see log D5) |
| B3 | notes §1 | feed path, all concepts | major | No block said how a concept earns feed-path evidence; for isiZulu, grammar evidence from the feed needs the ZulMorph segmenter, which is not built, and the notes did not say so. | applied (in part; remainder logged, see log D10) |
| B4 | map, notes | `stative-ek`, `extension-stacking`, `headline-syntax-zu`, `reversive-and-other-extensions-zu`, `fine-mood-and-aspect-choice-zu`, `everyday-vocab`, `colors-vocab`, `loanword-adaptation-zu`, `ideophones-zu`, `academic-lexicon`, `news-and-media-vocab`, `weather-vocab`, `technology-internet-vocab`, `rare-and-literary-lexicon` | major | About 14 productive-flagged concepts stated recognition-only mastery, which `MasteryRule` will not accept. | applied |
| B5 | notes §4.6 (now `frequency/zu.md`) | rank bands | major | No concept owned most of each rank band above A1 (themed sizes ~310 of 1,000 at A2, ~370 of 1,000 at B1, ~490 of 2,000 at B2). | applied (in part; remainder logged, see log D6) |
| B6 | map, notes | `word-division-and-spelling-zu` | major | It sat at A2 behind a loanword concept, and its mastery ("formal items written conjunctively from B1") could not be met at A2; the fading of the S3 aid was tied to no concept. | applied (in part; remainder logged, see log D6) |
| B7 | notes §4 (now `frequency/zu.md`) | sources | major | The primary source (NCHLT) is government-skewed, the spoken sources do not exist yet, and the cleared African Storybook isiZulu (163 CC BY approved, P1 for A1–B1) was left out. | applied |
| B8 | notes §4.7 (now `frequency/zu.md`) | licence obligations | minor | The credit string lacked what CC BY 2.5 ZA §4(b) asks for (title, URI, derivative-work credit, prominence); about 20% of the source files (190 of 926) are the PulaImvula farming magazine, not government documents. | applied |
| B9 | notes | B2–C2 entries | minor | B2–C2 mastery lines were not measurable, and many C1/C2 blocks were thin. | applied (in part; remainder logged, see log D11) |
| B10 | notes | `penultimate-stress-zu`, `prosody-for-precision`, `clicks-c-q-x`, `syllabic-nasals-and-prenasalised-zu` | minor | Pronunciation mastery was set as evidence the app cannot record (self-comparison, self-assessment, click production judged by an ASR with ~28% WER). | applied |
| B11 | notes | `descriptive-copulative-zu` | minor | The A1 Form line included relative stems, which are A2. | applied |
| B12 | `docs/curriculum/README.md` | index row for zu | minor | The index row is stale (197); no owner or replacement row was named. | owner |

**Counts:** 31 findings (A: 1 blocker, 6 major, 12 minor; B: 7 major, 5 minor). Outcomes: **30
applied** (22 in full; A5, A15, B1, B2, B3, B5, B6 and B9 in part, the remainder resolved in log
rows D1, D4, D5, D6, D10 and D11), **0 rejected**, **1 owner** (B12, outside this session's files;
log row O3).

---

## Disagreement log

Every point where the reviewers, the author or the resolver disagreed (D1–D11), every open item of
the interim review and verdict (O1–O15, now owner rows) and the migration's owner question (M1).
Each `owner` row is also a judgement call in the map (`docs/curriculum/zu.md`, "Judgement calls to
verify", calls 13–28).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented sentences (A15 against B) | Five self-composed multi-word clauses in example cells | "No invented isiZulu sentences, only labels and single forms" | Sided with A: the five cells replaced by morpheme labels; the open frame *Igama lami ngu-…* and the cited proverb kept | Two-word predications tagged [I] with no attestation are not allowed by `can-do.md` §3; a frame label and a cited saying are; the lookup of remaining [I] single forms is O11 | resolved |
| D2 | Where 'not yet' belongs (A3 against the author) | A2 or B1 | (no finding) | `exclusive-ka-not-yet` moved B2 → B1; A2 gets a recognised chunk in `negative-past-and-future` | A2 would put the B1 prerequisite `aspect-sa-se` above its dependent; productive A2 use is O12 | resolved |
| D3 | A1 load (A3, A5, A7 against B1) | Adds forms at A1–A2 (pronoun copulatives, kin possessives, imperative variants, -zange/-kaze chunks) | A1 is already gated by a hard concept | No conflict in substance: A's additions sit inside existing concepts as labels or chunks; B1's fix lowers the A1 bar; A1 grammar stays at 23 | Both applied | resolved |
| D4 | *yiza* (A5a, partly rejected) | *yiza* is the isiXhosa form or marginal; teach woza | (no finding) | woza/wozani taught; *yiza* kept as a recognised variant, not taught | The resolver's [I] is that *yiza* is heard in isiZulu speech; FLEURS today has *woza* 2, *yiza* 0, but it is read written prose [V computed, migration]; the caption-corpus count is O13 | resolved |
| D5 | Prerequisite edges (B1, B2 against the editing rules) | (no finding) | `common-verbs` ← `subject-concords-zu`; drop or annotate `time-clauses-uma-lapho` ← `subjunctive-zu` | Mastery evidence re-described (form-level A1 mastery; participial chunks at A2); edges unchanged | The session rules allow adding prerequisites, not removing them; removing edges is O8 | resolved |
| D6 | New residual concepts (B5) and an A1 reading concept (B6) | (no finding) | New concepts offered as one option | The documented alternatives B also offered: the residual rule (`frequency/zu.md`) and aid fading on mastery | New concepts would make level-up depend on thousands of lemmas with no content yet; adding them later is O9 | resolved |
| D7 | Recognition-only list against productive evidence (B4) | (no finding) | Either route per concept | Only `rare-and-literary-lexicon` became recognition-only; `headline-syntax-zu` and `reversive-and-other-extensions-zu` kept productive | Avoids widening the FE-21 grammar exemption; whether a tile-order item is a productive use is O14 | resolved |
| D8 | NCHLT provenance (B8 against the author) | (no finding) | 190 of 926 files are PulaImvula magazine | Wording corrected on B's count; not recounted by the resolver | Stated in `frequency/zu.md` Sources | resolved |
| D9 | bh and the Hindi note (A12) | bh is a depressor | (no finding) | The map now follows the notes and A; the Hindi note says "closer start, not identical, verify" | The map contradicted the notes; the exact phonation is O15 | resolved |
| D10 | Feed path per entry (B3) | (no finding) | A feed-path clause in each block | One feed-path table in `notes/zu.md` ("Feed path and mastery evidence") states the rule for all categories; grammar earns lesson-path evidence only until ZulMorph exists | Repeating the rule 216 times adds no information; ZulMorph is O2 | resolved |
| D11 | Thin C1–C2 entries (B9) | (no finding) | Measurable mastery and fuller C1–C2 blocks | Measurable lines written for the named blocks; a level-wide rule at the head of C1 in `notes/zu.md` gives every C1–C2 phrasing and register entry its evidence | The rule makes each mastery line measurable; fuller text is content authoring, O10 | resolved |
| O1 | Grammar and tone corrections rest on AI memory [I] | Demonstrative and augment rule, ukube … ngabe, -zange and -kaze, kin possessives, imperative forms, question contour | (agrees these are [I]) | Read Poulos and Msimang or Doke at the page, or the one paid linguist review proposed in `docs/languages/zu.md` §7, before content is written on them. High-tone shift direction now rests on a secondary source read in the migration, in a section Wikipedia marks as uncited, as do the IPA consonant table, the *umfundisi* tone pair and the *umpetshisi*/*impoko* contrast (reviewer C, C10) | No source grammar was opened; AI only | owner |
| O2 | ZulMorph wrapper | — | Needed for feed grammar evidence (B3) | Owner: `docs/languages/zu.md` §2.2; until then grammar earns evidence on the lesson path only | Engineering dependency | owner |
| O3 | Curriculum index row (B12) | — | Stale 197 | `docs/curriculum/README.md` should read zu **53 \| 48 \| 45 \| 30 \| 23 \| 17 \| 216** (after the migration's `confusable-verbs-zu`) | File owned by another session | owner |
| O4 | FE-21 recognition-only exemption | — | — | `izibongo-and-poetic-language` and `archaic-and-literary-forms-zu` need the grammar exemption (map grading note 1) | Owner's FE-21 decision | owner |
| O5 | Licence follow-ups | — | Lawyer check on CC BY 2.5 ZA over government and PulaImvula text | Also: the foma licence before bundling ZulMorph; Leipzig and FrequencyWords read by a human; hand-check of 73 African Storybook books with no licence string | Legal reading needs counsel; pages blocked for automated reads | owner |
| O6 | Domain weighting and band freeze | — | Government skew (B7) | No A1–A2 band frozen on one source (`frequency/zu.md` freeze criterion); weights of NCHLT against speech to set | Owner choice | owner |
| O7 | Tone source for pronunciation cards | — | — | Doke and Vilakazi is all rights reserved (consult, do not copy), or derive tone from reference audio | Licence and quality choice | owner |
| O8 | Removing the two prerequisite edges (D5) | — | Asked for it | Edges kept; the owner may remove them (the never-delete rule strictly covers ids, not edges) | Owner decision | owner |
| O9 | Residual-lemma concepts or an A1 reading concept (D6) | — | Offered | Not added; ids such as `core-lemmas-a2-zu` may be added later | Owner decision | owner |
| O10 | Fuller C1–C2 entries (D11) | — | Wanted | The level-wide rule applies until entries are expanded by hand | Content-authoring scope | owner |
| O11 | Attestation of the remaining [I] single forms (D1) | — | — | Look up in the caption corpus or a cited dictionary before content (map judgement call 2) | No dictionary opened | owner |
| O12 | 'Not yet' produced at A2? (D2) | — | — | CAPS FAL/SAL content or caption-corpus counts of -ka- negatives decide | Evidence not available | owner |
| O13 | *yiza* in content (D4) | — | — | Count *yiza* and *woza* in the caption corpus (FLEURS read prose: 0 and 2) | Spoken evidence not available | owner |
| O14 | What counts as a productive use for grammar (D7) | — | — | FE-21 owner defines whether a tile-order headline item is productive | Owner definition | owner |
| O15 | bh phonation and Hindi bh (D9) | — | — | Check with the isiZulu Second Language Learner Speech Corpus audio | Not measured | owner |
| M1 | Frequency primary licence under the standard (migration) | — | — | NCHLT's CC BY 2.5 ZA allows commercial use with attribution and has no ND term but is not in `STANDARD.md` §2.4's allowed set; FLEURS `zu_za` (CC BY 4.0, re-read 9 Dec 2026) is now the primary for the core and NCHLT a companion, pending the owner: add `cc-by-2.5` (ported) to the allowed set, accept NCHLT as a companion, or wait for the pool | The suite's licence rule; no source was dropped | owner |
| E1 | Which Wikipedia phonology paragraphs carry citations (reviewer C, M5) | (n/a) | Reviewer C: "only the vowel paragraph [18] and the depressor paragraph carry citations" | Corrected to: only the vowel paragraph carries a citation (PHOIBLE 2.0, inventory 147); the Depressor consonants paragraph, under Prosody, has none. `phonology/zu.md` gate block fixed. | The raw wikitext of https://en.wikipedia.org/wiki/Zulu_language read 2026-12-09 has exactly one `<ref>` between the Phonology heading and Phonological processes, in the Vowels paragraph; the Depressor paragraph sits under the uncited Prosody banner. Nothing taught depends on it. | resolved |

---

## Post-review changes (migration)

Substantive changes made on 9 December 2026 while migrating to `STANDARD.md`, which neither
reviewer saw. `validate.py` reports OK with 216 concepts; no id was renamed, re-levelled or
removed.
1. **M1. Map coverage block.** `## Completeness checklist` added to `docs/curriculum/zu.md` with a
   row for each of the 65 domains of `STANDARD.md` §3.3 and four `specific` rows, built from the
   interim §1 table. One domain is `n/a` (`g-case-system`: no case morphology on nouns); none needs
   `late:`; all 103 shared ids are in the map, so there is no `shared:` row. Domains the interim
   checklist did not name (for example `g-adverbs`, `g-future-anteriority`,
   `g-sequence-of-tenses`, `g-nominal-style`) were mapped to existing concepts with an [I] note.
2. **M2. New concept `confusable-verbs-zu`** (B1 vocabulary, prerequisites `common-verbs`,
   `verb-extension-families`, can-do `cando.b1.vocabulary`), because `v-confusable-verbs` had no
   concept. Forms are stems as labels [I]. Counts: B1 45, total 216, level-up 198. A full notes
   entry was written; it has had no review.
3. **M3. Frequency primary changed** from the NCHLT isiZulu Text Corpora (CC BY 2.5 ZA) to FLEURS
   `zu_za` (CC BY 4.0) to meet the standard's licence rule; NCHLT is kept as a companion pending
   the owner (log M1). Re-read today [V]: the CC BY 4.0 legal code, the FLEURS card and Hub API
   (commit pinned), the CC BY 2.5 ZA legal code and the SADiLaR licence fields (NCHLT text CC BY
   2.5 ZA; POS and lemma corpus CC BY 4.0; speech corpus CC BY 3.0). FLEURS `zu_za` was counted
   today (30,205 tokens, 14,843 types). Proposed band edges `[500, 1_000, 2_000, 3_000, 5_000,
   7_000, 10_000]` are new *(judgement)*.
4. **M4. Notes restructured** to the five fields (mapping in the notes header). **New text:** the
   **Use** of the vocabulary and pronunciation entries (from the map row's description), the
   **Pitfalls** of 39 vocabulary and all 18 pronunciation entries ([I], from the map's contrast
   notes where one exists), and the **Sources** field of every entry (the map row's sources and
   attested forms). The interim completeness table is kept as an appendix of the notes.
5. **M5. Phonology file.** IPA vowel and consonant tables transcribed today from Wikipedia "Zulu
   language" (vowel chart credited to Wade 1996; the consonant section is uncited on the page) [V,
   secondary]. **Correction:** the interim notes said high-tone shift moves a high tone "to the
   left"; the page says high tones "tend to surface rightward", so `phonology/zu.md` (Prosody) and
   the `tone-pairs-recognition` entries now say "to the right" [V, secondary; antepenult detail
   still I]. Added from the same page: the attested tone pair *umfundisi* priest / teacher, the
   syllabic-nasal contrast *umpetshisi* / *impoko*, ɠ as the medial value of ‹k›, slack-voiced
   nasals and glides among the depressors. The **Common errors** line of each pronunciation entry
   and the **Speech technology notes** layout ("not measured" where so) are new.
6. **M6. Map:** a migration paragraph in the header and judgement calls 13–28 for the owner rows.
7. **M7. Counts used in the log** (FLEURS, read prose): *woza* 2, *yiza* 0, *yini* 17, *angithi* 0,
   *phakathi* 108 [V computed, 9 Dec 2026]. No map cell was changed on them.

---

Section numbers in the kept text refer to the interim layout: notes §1 is now the map's coverage block and the notes appendix, §2 the notes entries, §3 `phonology/zu.md`, §4 `frequency/zu.md`, §5 the owner rows above.

## Interim resolution table (9 Dec 2026, kept verbatim)

The resolver's checks are [I] where the claim is linguistic: no reference grammar was opened
today, so A's corrections are adopted as the better-supported reading and marked (verify).

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | **accepted** | Map, in the level table and the implementation row: preposed demonstratives take the noun without its augment, postposed ones keep it. Notes: `demonstratives-zu` was rewritten and a typical error added for all six native languages; "in some uses" was removed from `augment-and-vocative-zu`. | The augment concept already said the augment drops after demonstratives, so the map contradicted itself. A's rule is the standard description [I: Doke; PM98]. |
| A2 | **accepted** | `conditional-uma-ngabe` was re-described in the map and notes (uma or uma ngabe + participial; ukube … ngabe + compound; ngabe = perhaps). G21 row in §1 updated. The example cell gained ukube and ngabe. | ukube was absent everywhere, so G21 was half covered. |
| A3 | **accepted** | `exclusive-ka-not-yet` **re-levelled B2 → B1**, with a dated note in the map header, table and row and the can-do changed to `cando.b1.grammar`. The notes block moved to B1. `negative-past-and-future` gained -zange, -kaze and a recognised 'not yet' chunk at A2. The '-ke (ever)' in `auxiliary-deficient-verbs-zu` was corrected to -kaze in the map and notes. §1 G8/G9 rows updated. Counts: B1 44, B2 30; level-up 46/44/42/28/22/15. | B1 rather than A2 because the prerequisite `aspect-sa-se` is B1, so A2 would put a prerequisite above its dependent. The A2 chunk covers the A2 function. |
| A4 | **accepted** | `possessive-pronouns-zu` and `family-vocab` (map and notes) now carry umame/ubaba, unyoko/uyihlo and unina/uyise as citation-form labels. `strong-language-awareness` notes that unyoko-based insults are recognition only. | These are culturally central, and the insult link matters for R4. |
| A5 | **partly** | woza/wozani taught at A1; yi- before monosyllabic stems and y- before vowel stems; OC + stem + -e stated in `imperative-zu` and cross-referenced in `object-concord-chunks`. *yiza* was **kept as a recognised variant**, not removed. | (b) and (c) are accepted in full. For (a), the resolver's own [I] is that yiza is also heard in isiZulu speech, so it is labelled a recognised variant, not "the isiXhosa form". See the disagreement log. |
| A6 | **accepted** | Notes for `subject-concords-zu` (a- subjunctive, e- participial, aka- negative) and `participial-mood-zu` (class 1 e-, class 2 be-, class 6 e-; class 3 keeps u-) corrected. | A is right; the notes contradicted the map's own description of the participial. |
| A7 | **accepted** | `copulative-ngu-yi` (map and notes): ngu- before u- nouns, ng- before a- and o- nouns, yi- before i- nouns; the pronoun copulatives added as labels. | They are the natural A1 answer to ngubani. |
| A8 | **accepted** | `headline-syntax-zu` re-described in the map and notes (conjoint -e/-we after ku-; disjoint -ile/-iwe with a dislocated subject). **Prerequisite added:** `subject-inversion-and-topic-zu`. | The attested forms in the map contradicted its own description. |
| A9 | **accepted** | Notes for `numbers-with-nouns-zu`: 'one' = -dwa or bare prefix + -nye, counting kunye; typical error "omunye for one" added. | It conflicted with `quantifiers-onke-nye`. |
| A10 | **accepted** | Notes for `recent-past-ile`: real contracted perfects (-hlezi, -lele, -khathele, -mi) and the present-state reading; `feelings-vocab` cross-referenced. | |
| A11 | **accepted** | `locative-e-ini` (map and notes): e- for most nouns including um(u)- and ubu- nouns; o- for class 11 and a few others. | |
| A12 | **accepted** | Map row, the inventory note and the hi contrast note: bh is a depressor (slack or breathy-voiced) stop. The hi note now says "closer starting point, not identical, verify". Notes and §3.2 aligned. | The map and notes contradicted each other. |
| A13 | **accepted** | Voiced nasal series ngc, ngq, ngx added to the map's `click-variants-zu` row and to the inventory note. | The notes already had it. |
| A14 | **accepted** | `object-concords-zu` notes: the OC does not trigger -ya-; the usual rule applies. `causative-is`: "irregular" changed to "lexicalised". | |
| A15 | **partly** | Five example cells replaced by morpheme labels (`present-tense-ya-long-form`, `recent-past-ile`, `passive-agent-ngu`, `superlative-zu`, `verb-noun-collocations`); the descriptions of `superlative-zu` and `verb-noun-collocations` re-worded to labels. **Kept:** the open-slot frame *Igama lami ngu-…* in `introducing-yourself` and the proverb *umuntu ngumuntu ngabantu* (already marked "widely cited; verify source"). Single inflected verbs (*ngizohamba*) are kept as paradigm labels, as A allows. | The open frame is a frame label, which the README allows. The proverb is a cited saying, not an invented sentence, and is held to the attested-only rule for proverbs. See the disagreement log (B found no invented sentences). |
| A16 | **accepted** | Map header, `regional-accents` (map and notes) and the notes header: Zimbabwean (Northern) Ndebele is recognised as a closely related, largely mutually intelligible separate language. | |
| A17 | **accepted** | §3.1 gained high-tone shift and depressor blocking and shifting [I, verify]. §3.3 and the map's `question-intonation` gained the working hypothesis (less penultimate lengthening, higher register) [I, verify]. `tone-pairs-recognition` updated in the map and notes. | |
| A18 | **accepted** | (a) `locative-adverbs-kwa-zu`: kwa- + noun or the possessive pronoun. (b) intombazane is the citation form and intombazana a variant (map `diminutive-and-feminine-suffixes-zu`; notes in three places). (c) -khothama is for the king and royal or senior traditional leaders, never for ordinary people (map and notes). (d) -ze removed from `discourse-particles-zu` (map and notes) with a pointer to the deficient verb. | |
| A19 | **accepted** | `relative-clauses-zu` (map and notes): relative concord + coalesced na- ('who/which has'). §1 G19 row updated. | |
| B1 | **partly** | A1 mastery of `present-tense-ya-long-form` re-described as form-level: recognition and recall of the taught chunks on two days plus one productive use. The 85% free-choice bar moved to the mastery evidence of B1 `subject-inversion-and-topic-zu`. Map §5.3 states this. **Not changed:** the prerequisite edges, so `common-verbs` still depends on the -ya- concept. | Lowering the bar removes the bottleneck without touching the graph. The rules allow adding prerequisites, not removing them, and adding `subject-concords-zu` would leave the gate in place. |
| B2 | **partly** | `time-clauses-uma-lapho` A2 mastery is now uma/lapho with the participial taught as chunks for 1sg, 2sg and class 1. The notes state that the subjunctive prerequisite is ordering only and that the full participial set is B1 evidence. **Prerequisite unchanged.** | Same constraint as B1: an edge cannot be dropped. The harm (teaching the wrong mood) is handled in the block. |
| B3 | **partly** | A "Feed path and mastery evidence" section was added at the end of notes §1. It has a per-category table of the feed evidence that counts (recognition or recall), the three `MasteryRule` evidence kinds, and the explicit dependency: until the ZulMorph wrapper (owner `languages/zu.md` §2.2) segments captions, grammar earns evidence on the lesson path only. §5 item 10 records this. **Not done:** a "Feed path:" clause in each of the 215 blocks. | One table states the rule once; repeating it 215 times adds length without information. |
| B4 | **accepted** | Each of the 14 was handled. `rare-and-literary-lexicon` was added to the map's recognition-only list (vocabulary, so no exemption is needed). The 13 others got recall evidence, and grammar ones also one productive use: `stative-ek` (form -ek- in a gap fill), `extension-stacking` (build a two-extension stem), `headline-syntax-zu` (tile order + Text-scene rewrite), `reversive-and-other-extensions-zu` (form 3 reversives), `fine-mood-and-aspect-choice-zu` (transform + Text-scene use), `everyday-vocab` (recall 80%), `colors-vocab`, `loanword-adaptation-zu`, `ideophones-zu`, `academic-lexicon`, `news-and-media-vocab`, `weather-vocab`, `technology-internet-vocab`. | Keeping the grammar concepts productive avoids widening the owner exemption request beyond the two C2 grammar concepts already pending. |
| B5 | **partly** | §4.6 gained an "owned by" table (band size, themed share, residual, carrier) and a **residual rule**: residual lemmas are feed pre-teaching tracked per lemma by `VocabularyModel` with the same evidence kinds, and they do not gate concept mastery. A1's residual goes to `everyday-vocab`. **No new concepts** (`core-lemmas-*`) were added. | New concepts would make level-up depend on thousands of lemmas with no content yet. The residual rule makes ownership explicit. Owner may still add them. |
| B6 | **partly** | Mastery of `word-division-and-spelling-zu` re-described as achievable at A2: segment-the-word at 80% on unseen words, recall of joined concord + stem, and one productive use. "Formal items conjunctive from B1" stays a grading rule. The S3 aid now fades per learner when this concept is mastered (map description, notes §1 S3, §3.6 and the block). **Not done:** a new A1 `reading-long-words-zu`. | The block now says why `alphabet-and-spelling-aloud` plus the always-on segmentation aid carries A1 reading. The A2 placement stands. |
| B7 | **accepted** | §4.2 gained an African Storybook isiZulu row (CC BY 4.0 items only; the 73 without a licence string excluded until hand-checked) as the A1–B2 low-band companion. §4.7's shipped-table rule now includes it. §4.6 gained a **freeze criterion**: no A1–A2 band is frozen on NCHLT alone; it needs NCHLT + FLEURS + ASb, re-ranked once the pool transcripts reach 1.5–2M words. §5 item 11 covers the hand-check of the 73. | Confirmed against `african-creole.md` §12.1 [V-doc]. |
| B8 | **accepted** | §4.7 now has the full credit string: title "NCHLT Clean isiZulu Text Corpus v2.0", licensors, handle URI, the licence URI, and equal prominence. §4.1 and §5 item 3 now read "mostly government documents plus about 20% PulaImvula farming-magazine files", and the lawyer question was extended to third-party content. | The provenance count is Reviewer B's, not recounted by the resolver (stated in §4.1). |
| B9 | **partly** | Measurable mastery lines (item type, threshold, evidence kind) were written for the B2 vocabulary blocks named, `academic-lexicon`, `ceremony-and-custom-vocab-zu`, the three C2 grammar blocks and the two C2 vocabulary or pronunciation blocks. `fine-mood-and-aspect-choice-zu` gained a real "Meaning and use" line and native-language errors, and `izibongo-and-poetic-language` an error line. A **level-wide rule** at the head of C1 gives every C1–C2 phrasing and register block its evidence: recognition 80% + recall of frame labels + one rubric-judged productive use. **Not done:** every C1–C2 block expanded to 3–8 lines. | The level rule makes every C1–C2 mastery line measurable at once. Thin blocks stay an open quality item for the STANDARD.md migration. |
| B10 | **accepted** | `penultimate-stress-zu`: 'which syllable is long' discrimination at 80%. `prosody-for-precision`: contour matching at 80%. `clicks-c-q-x`: three-way discrimination at 80%, with production reported but not required. The same rule was applied to `syllabic-nasals-and-prenasalised-zu`, the only other self-assessed block found. Imitation is labelled practice. | |
| B11 | **accepted** | The Form line of `descriptive-copulative-zu` now covers only the eight adjective stems and se-; relative-stem predicates are whole chunks, analysed at A2. | |
| B12 | **accepted (still open)** | Notes §5 item 2 names the replacement row **53 \| 48 \| 44 \| 30 \| 23 \| 17 \| 215** (after the A3 re-level) and the owner, the session that owns `docs/curriculum/README.md`. Not edited here. | The file is outside this session's files. |

**Tally:** 31 findings. 23 accepted, 8 partly, 0 rejected.

---

## Interim log of disagreements (9 Dec 2026, kept verbatim; superseded by the table above)

1. **Invented sentences: A15 against B.** Reviewer B wrote "I found no invented isiZulu
   sentences, only labels and single forms." Reviewer A found five self-composed multi-word
   clauses in the example cells.
   *Outcome:* the resolver sides with A. The five cells are two-word predications or phrases tagged
   [I] with no attestation, which `can-do.md` §3 does not allow, so they were replaced by morpheme
   labels. The open frame *Igama lami ngu-…* and the cited proverb were kept (A did not list them
   either).
   *Open:* a corpus or dictionary lookup of the remaining [I] single forms (map judgement call 2)
   would settle whether any of them is itself unattested.
2. **Where 'not yet' belongs: A3 against the author.** The author placed `exclusive-ka-not-yet` at
   B2; A asked for A2 or B1.
   *Outcome:* the concept moves to B1, and A2 gets a recognised chunk inside
   `negative-past-and-future`. A2 is impossible without dropping the B1 prerequisite `aspect-sa-se`,
   which the rules do not allow.
   *Open:* whether learners need 'not yet' productively at A2. CAPS FAL/SAL content or the
   caption-corpus frequency of -ka- negatives would settle it.
3. **A1 load: A3/A5/A7 against B1.** A adds forms at A1–A2: pronoun copulatives, kin possessives,
   imperative variants and the -zange/-kaze chunks. B warns that A1 is already gated by a hard
   concept.
   *Outcome:* no conflict in substance. A's additions sit inside existing concepts as labels or
   chunks, and B1's fix lowers the A1 bar. A1 grammar stays at 23 concepts.
4. ***yiza* (A5a): partly rejected.** A says *yiza* is the isiXhosa form, or marginal in isiZulu,
   and should give way to woza. The resolver agrees woza/wozani is the form to teach. From its own
   [I], the resolver does not accept that yiza is wrong in isiZulu speech, so it stays as a
   recognised variant.
   *Open:* attestation counts of *yiza* and *woza* in the FLEURS `zu_za` transcripts and the
   caption corpus would settle whether the variant appears in content at all.
5. **Prerequisite edges: B1 and B2 against the editing rules.** B suggested making `common-verbs`
   depend on `subject-concords-zu` and dropping or annotating the `time-clauses-uma-lapho` ←
   `subjunctive-zu` edge. The session rules allow adding prerequisites but not removing them.
   *Outcome:* both are handled by re-describing the mastery evidence; the edges are unchanged.
   *Open:* whether the owner wants the two edges removed. That is an owner decision under the
   "never rename or delete" rule, which strictly covers ids, not edges.
6. **New residual concepts (B5) and a new A1 reading concept (B6): not added.** B offered
   new-concept options for both.
   *Outcome:* the resolver chose the documented alternatives B also offered (the residual rule; the
   aid fading on mastery).
   *Open:* if the owner wants level-up to require residual lemmas, add `core-lemmas-a2-zu` to
   `core-lemmas-b2-zu` later. Adding ids is allowed.
7. **Recognition-only list against productive evidence (B4).** B allowed either route per concept.
   *Outcome:* only `rare-and-literary-lexicon` became recognition-only. `headline-syntax-zu` and
   `reversive-and-other-extensions-zu`, which B called plausible for recognition-only, were kept
   productive so that no new grammar exemption is needed.
   *Open:* whether a tile-order headline item really is a productive use in the app's sense. The
   FE-21 owner's definition of a productive use for grammar would settle it.
8. **Provenance (B8) against the author.** The author wrote "South African government
   publications"; B counted 190 PulaImvula magazine files.
   *Outcome:* the wording was corrected on B's count. The resolver did not recount; this is stated
   in §4.1.
9. **bh and the Hindi note (A12).** The map said "plain bh"; the notes and §3 said "depressor".
   *Outcome:* the map now follows the notes and A.
   *Open:* the exact phonation of bh and whether Hindi bh helps. The isiZulu Second Language
   Learner Speech Corpus audio would settle it.

---

## Interim verdict (9 Dec 2026, kept verbatim)

**PASS WITH OPEN ITEMS.**

The blocker (A1) is fixed. Every major is applied, either in full or through a documented
alternative, and no finding was rejected outright. The validator passes: 215 concepts,
53/48/44/30/23/17. The notes have 215 blocks in map order.

**Open items:**
1. **No native-speaker or linguist check.** Every isiZulu form and rule added or corrected today
   is [I], marked (verify) where it matters most: the demonstrative and augment rule, ukube …
   ngabe, -zange and -kaze, the kin possessives, the imperative forms, high-tone shift, and the
   question contour. The paid one-off linguist review proposed in `docs/languages/zu.md` §7 is an
   owner decision. It is not assumed.
2. **ZulMorph wrapper** (owner: `docs/languages/zu.md` §2.2). Until it exists, grammar concepts
   earn evidence on the lesson path only (B3).
3. **`docs/curriculum/README.md` zu row** must become 53 \| 48 \| 44 \| 30 \| 23 \| 17 \| 215. The
   owner is the session that owns the index (B12).
4. **Recognition-only grammar exemption** for `izibongo-and-poetic-language` and
   `archaic-and-literary-forms-zu` (FE-21 owner).
5. **Licence follow-ups:**
   - a lawyer check on CC BY 2.5 ZA over government and PulaImvula documents;
   - the foma licence, before bundling ZulMorph;
   - the Leipzig and FrequencyWords licences, read by a human at the source;
   - a hand-check of the 73 African Storybook isiZulu books with no licence string.
6. **Domain weighting and band freeze:** no A1–A2 band is frozen on NCHLT alone (§4.6 freeze
   criterion).
7. **A source for citation-form tone** on pronunciation cards, or derivation from reference audio.
8. **Owner choices left open:** removing the two prerequisite edges (B1, B2); adding
   residual-lemma concepts (B5) or an A1 reading concept (B6).
9. **Thin C1–C2 blocks.** They are covered by the level-wide mastery rule but should be expanded
   in the `docs/languages/STANDARD.md` migration (B9).

---

## Post-migration check (reviewer C)

**Who and what.** A third independent AI checker (workflow reviewer C, 9 Dec 2026; lens:
linguistic accuracy and evidence honesty), given `docs/languages/STANDARD.md` §2 and the material
listed under "Post-review changes (migration)" above (M1–M7); it did not re-open the findings of
reviewers A and B. AI only: no native speaker or isiZulu linguist took part, and the checker's
own knowledge is [I].

**What was checked.**
- **M2, `confusable-verbs-zu`:** map row, implementation line, coverage row, level (B1),
  prerequisites (`common-verbs` A1, `verb-extension-families` B1) and the notes entry. The glosses
  (-azi/-qonda, -zwa/-lalela, -bona/-buka, -letha/-thatha/-yisa, -hamba/-suka/-shiya,
  -funda/-fundisa) agree with the checker's [I] knowledge; the stems stay [I] under map call 2.
  No change (C1).
- **M1, coverage block:** all 69 rows read; one note corrected (C2), no other false claim
  (for example `g-case-system` n/a with its reason, no tense backshift, the deficient verbs).
- **M4, notes text written at the migration:** the Use and Pitfalls lines of all 40 vocabulary
  entries (39 plus `confusable-verbs-zu`) and all 18 pronunciation entries were read, and about
  30 grammar Sources lines spot-checked for honest tags (the grammar Form, Use and Pitfalls were
  moved, not rewritten). Eight lines corrected or completed (C3–C9, C12). No invented isiZulu
  sentence found; forms are stems, affixes and single words.
- **M5, phonology:** the vowel and consonant tables, the tone and stress statements, *ithambo*,
  *umfundisi*, *umpetshisi*/*impoko*, *igremu*, *ikhompiyutha*, the medial ɠ and the [ŋ]
  reduction were re-read on https://en.wikipedia.org/wiki/Zulu_language (HTTP 200, 9 Dec 2026)
  [V, secondary] and match the page. But the page marks its Consonants, Phonotactics and Prosody
  (Stress, Tone) sections as uncited; only the vowel paragraph [18] and the depressor paragraph
  carry citations (C10). The direction of high-tone shift (rightward, towards the antepenult)
  agrees with the checker's [I] knowledge.
- **M3, frequency:** the primary did change (NCHLT, CC BY 2.5 ZA → FLEURS `zu_za`, CC BY 4.0).
  Re-checked with curl on 9 Dec 2026 [V]: https://creativecommons.org/licenses/by/4.0/legalcode.en
  (HTTP 200; "reproduce and Share the Licensed Material, in whole or in part; and produce,
  reproduce, and Share Adapted Material" and the §3(a)(1) retention text present; no
  NonCommercial or ShareAlike term); the Hub API for `google/fleurs` (sha
  70bb2e84b976b7e960aa89f1c648e09c59f894dd, lastModified 2026-05-15, tag `license:cc-by-4.0`);
  the CC BY 2.5 ZA legal code (HTTP 200; the Derivative Works grant quoted in the file present,
  no "commercial" restriction). The three TSVs re-downloaded at that commit match the pinned
  sha256 prefixes; 4,066 rows and 1,970 unique ids; 30,201 tokens and 14,842 types with the
  checker's tokeniser (the file's 30,205 and 14,843 differ by tokeniser only); the top ten forms,
  *woza* 2, *yiza* 0, *yini* 17, *angithi* 0, *phakathi* 108, *namuhla* 27, *namhlanje* 1 and the
  map's [V-att: FLEURS] forms sampled (*umuntu*, *isikhathi*, *edolobheni*, *itekisi*, *ukuze*,
  *ngenxa*, *wathi*, *ukusebenzisa*) all reproduce [V computed]. `commercial_use: yes` and
  `share_alike: no` are accurate for CC BY 4.0 (C14).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | map, notes | `confusable-verbs-zu` (new concept, M2) | — | Pairs, glosses, B1 level and prerequisites are sensible; the notes entry is honest ([I], stems to be checked under map call 2). | applied (no change needed) |
| C2 | map | coverage row `g-quantity` | minor | The note listed *-phi* ('which') as a quantity word. | applied: *-ngaki* (how many) instead |
| C3 | notes | `daily-routine-vocab` Pitfalls | major | "washing and dressing verbs take the reflexive -zi-" is false [I]: -geza and -gqoka are normally used without -zi-; the real trap is es, fr, pt-BR carrying their reflexive over. | applied: line rewritten, tagged [I] |
| C4 | notes | `body-vocab` Pitfalls | minor | "'it hurts' is not built with a verb" overstated: *kubuhlungu* is a descriptive copulative, but other complaints use verbs (-qaqamba, -phethwe) [I]. | applied |
| C5 | notes | `weather-vocab` Pitfalls | minor | "rain is a verb (-na) with a class 5 subject concord" omitted *imvula* as subject; stated as a rule. | applied: "usually", with *imvula* named, [I] |
| C6 | notes | `directions-vocab` Pitfalls | minor | "eduze and kude need a complement": both also stand alone. | applied: complement when the reference point is named |
| C7 | notes | `common-verbs` Pitfalls | minor | Said monosyllabic roots change in the infinitive; *ukudla*, *ukuza* are regular; only vowel-initial roots contract (ukw-). | applied: split by root type, [I] |
| C8 | notes, phonology | `question-intonation` Pitfalls / Common errors | minor | "es, pt-BR: expecting inversion" is a wrong native-language claim (Spanish and Portuguese yes/no questions do not invert). | applied: inversion for en, fr only |
| C9 | notes, phonology | `five-vowels-zu` Pitfalls / Common errors | minor | "fr: final vowels weakened or dropped" is not a typical French transfer. | applied: nasalising a vowel before n or m [I] |
| C10 | phonology | gate `inventory_source`, Evidence tags, Prosody, tone pair, syllable contrast | major | Evidence honesty: the file said only the consonant table was uncited, but the Phonotactics and Prosody (Stress, Tone) sections are uncited too, so the *umfundisi* pair, *umpetshisi*/*impoko* and the high-tone shift correction rest on uncited text. | applied: gate line, tag note and Prosody bullet say so; owner row O1 and map call 13 extended (no new owner row) |
| C11 | phonology | `syllabic-nasals-and-prenasalised-zu` Minimal pairs | minor | *umpetshisi* / *impoko* is a syllable-count contrast, not a minimal pair. | applied: labelled "not a minimal pair" |
| C12 | notes | `family-vocab` Pitfalls | minor | Missing the main trap: *umfowethu*, *udadewethu* are built on -ethu 'our' and serve as 'my brother/sister' [I]. | applied: added, [I] |
| C13 | phonology | Speech technology notes (Lwazi) | minor | "[V-doc]" did not name the document. | applied: `docs/languages/zu.md` §4 |
| C14 | frequency | gate block, Sources, Checks | — | Primary changed (M3); licence, commercial-use and share-alike claims, commit, hashes and counts reproduce today; band edges are marked *(judgement)*. | applied (no change needed) |
| C15 | phonology | Inventory tables | — | IPA vowel and consonant cells match the page, including kxʼ ‹kl›, ɠ, slack-voiced m, n, j, w and (ŋʱ). | applied (no change needed) |

**Result.** 15 rows: 12 corrections applied, 3 checks with no change, no new `owner` row (C10's
residue is folded into the existing O1 and map call 13). No blocker, no concept added, renamed,
re-levelled or deleted, no open item. The gate counts above are those of reviewers A and B and
the resolver and are unchanged; open stays 0. No owner row of the disagreement log asked for this
check (M2's "it has had no review" is now answered by C1), so none was removed.

## Lead note (9 Dec 2026): FLEURS licence made consistent

FLEURS transcripts are FLORES-200 sentences; the FLORES README says "FLORES-200: CC-BY-SA 4.0" (re-read with curl by the lead today [V]). `frequency/zu.md` now declares `CC-BY-SA-4.0` with `share_alike: yes`, as for ha, ceb and am. Commercial use is unaffected. Counsel decides (owner item).

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (STANDARD §2.6). Pages were fetched with WebFetch and with `curl` through the session proxy (raw wikitext for Wikipedia, raw files for the licence pages, the Hub API and the SADiLaR search API) and read; a source counts as fetched only if its text was read for a claim. Wikipedia is a secondary source: its phonology tags are written `[V Wikipedia ...]` and the page's own "uncited" banners (Consonants, Phonotactics, Prosody) still apply, so these tags raise the claim above `[I]` but do not make it primary. The grammar facts of `notes/zu.md` rest on Doke and on Poulos and Msimang (1998), neither of which was opened, so no grammar tag was upgraded.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, "Zulu language" (raw wikitext) | https://en.wikipedia.org/wiki/Zulu_language | fetched 2026-12-09 | vowel chart and allophones, the consonant table (every row and spelling), phonotactics, stress, tone, depressors, orthography table, Standard vs Urban Zulu, Northern Ndebele, which sections carry citations | 24 (9 map rows, 8 notes Sources, 7 phonology) | 2, plus 1 downgrade |
| 2 | PHOIBLE 2.0, Zulu (SPA 147) | https://phoible.org/inventories/view/147 | unreachable: the page's segment table did not render and the text returned was not usable; nothing was tagged from it | 0 | 0 | 0 |
| 3 | FLEURS dataset card (README) | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | fetched 2026-12-09 | YAML `license: cc-by-4.0`; "licensed under the Creative Commons license (CC-BY)"; `zu_za` listed; the card says FLEURS is built on FLoRes dev and devtest sentences (the gate says FLORES-200; same licence reading, noted not changed) | 0 (already [V]) | 0 |
| 4 | Hugging Face Hub API, google/fleurs | https://huggingface.co/api/datasets/google/fleurs | fetched 2026-12-09 | sha 70bb2e84b976b7e960aa89f1c648e09c59f894dd, lastModified 2026-05-15, tag `license:cc-by-4.0` | 0 (already [V]) | 0 |
| 5 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched 2026-12-09 | §2(a)(1) grant wording, §3(a)(1) retention wording, no NonCommercial or ShareAlike term | 0 (already [V]) | 0 |
| 6 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | page is Attribution-ShareAlike 4.0 International; the gate's `licence_checked` stands | 0 (already [V]) | 0 |
| 7 | CC BY 2.5 ZA legal code | https://creativecommons.org/licenses/by/2.5/za/legalcode | fetched 2026-12-09 | the Derivative Works and distribution grant wording quoted in `frequency/zu.md`; no "commercial" or "Non" term | 0 (already [V]) | 0 |
| 8 | SADiLaR search API (NCHLT isiZulu) | https://repo.sadilar.org/server/api/discover/search/objects?query=NCHLT%20isiZulu | fetched 2026-12-09 | licence fields of 20.500.12185/321, 315, 317 (CC BY 2.5 ZA), 275 (CC BY 3.0), 712 (CC BY 4.0, 45921 tokens, issued 2026-03-31), 678 (CC BY 4.0, 45,933 tokens); the record page of 321 | 0 (already [V]) | 0 |
| 9 | SADiLaR, isiZulu Second Language Learner Speech Corpus | https://repo.sadilar.org/handle/20.500.12185/685 | fetched 2026-12-09 | licence CC-BY-SA; 2,493 teacher and 9,639 learner recordings annotated for phonemic and tonal errors | 0 (the map tag is [V-doc]) | 0 |
| 10 | FLORES README | https://raw.githubusercontent.com/facebookresearch/flores/main/README.md | fetched 2026-12-09 | "FLORES-200: CC-BY-SA 4.0" | 0 (already [V]) | 0 |
| 11 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | no Zulu in the README | 0 (already [V]) | 0 |
| 12 | FineWeb-2 card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | fetched 2026-12-09 | `license: odc-by`, ODC-By 1.0 wording, `zul_Latn` config present | 0 (already [V]) | 0 |
| 13 | ZulMorph on PyPI | https://pypi.org/pypi/zulmorph/json | fetched 2026-12-09 | version 1.0.5; Apache License 2.0 text and classifier | 0 (already [V]) | 0 |
| 14 | Leipzig Corpora Collection, Zulu | https://wortschatz.uni-leipzig.de/en/download/Zulu | fetched 2026-12-09: a bot-check page again, no licence readable | the "not cleared, challenge page" status | 0 (already [V]) | 0 |
| 15 | FrequencyWords, `zu_50k.txt` | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/zu/zu_50k.txt | unreachable: HTTP 404 (the file says HTTP 429 earlier the same day) | whether a Zulu list exists | 0 | 1 |
| 16 | Azure Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09; `zu-ZA` appears in the speech-to-text, text-to-speech and other tables; the pronunciation assessment tab is not in the returned page, so "33 locales, no zu-ZA" could not be re-checked | 1 (not checkable) | 0 | 0 |
| 17 | Isolezwe and Ilanga home pages | https://www.isolezwe.co.za/ and https://www.ilanganews.co.za/ | fetched 2026-12-09: HTTP 200; Isolezwe title matches the file ("Isolezwe - Amaphephandaba esiZulu Ansukuzonke") | titles only; the headline forms are tagged [V-att] from the 8 December reading and were not re-read | 0 | 0 |
| 18 | PanSALB Board Notice 464 of 2023 (Government Gazette 49028, 28 July 2023) | https://www.gov.za/sites/default/files/gcis_document/202307/49028bn464.pdf | fetched 2026-12-09 (PDF text) | the notice names isiZulu among eight languages with revised spelling and orthography rules and points to pansalb.org; the rules were not read | 1 (map, July 2023 notice) | 0 |

The DBE CAPS isiZulu Second Additional Language PDF (https://www.education.gov.za/Portals/0/CD/National%20Curriculum%20Statements%20and%20Vocational/CAPS%20FET%20_%20SAL%20_%20ISIZULU%20GR%2010-12%20_%20WEB_1F13.pdf) was also fetched (HTTP 200; first pages read: title and disclaimer only). It supports no claim; the map keeps "existence only" in substance.

**Count for the gate block.** Fetched 18 = 16 table rows with a fetched result (rows 1, 3 to 14, 16, 17, 18), plus the second site in row 17 (Ilanga), plus the CAPS PDF. Unreachable 2 = rows 2 (PHOIBLE, content unusable) and 15 (FrequencyWords, 404). Upgraded 25 = 24 from Wikipedia plus 1 from the Gazette notice; corrected 3 = correction rows 1 to 3 (the downgrade D1 is listed separately and not counted in `evidence_claims_corrected`).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `zu.md`, `notes/zu.md`, `phonology/zu.md` | `clicks-c-q-x`; map click paragraph; phonology click entry | "alveolar q" (map and notes Use), "(post)alveolar q" (notes Form, phonology Target) | "postalveolar q" everywhere; phonology note on the difference updated | Wikipedia "Zulu language": "Postalveolar /!/" in the text, "(-alveolar)" under the Palatal column of the table; concept id unchanged |
| 2 | `phonology/zu.md` | gate block `inventory_source` | "only the vowel and depressor paragraphs carry citations" | only the vowel paragraph carries a citation (PHOIBLE 2.0); the Depressor paragraph is uncited (log row E1) | raw wikitext of the page, Phonology section: one `<ref>` in the Vowels paragraph |
| 3 | `frequency/zu.md` | Sources table, FrequencyWords row | "`zu_50k.txt` HTTP 429 on 9 Dec 2026" | adds that the same raw URL returned HTTP 404 when fetched again in the evidence pass, so whether a Zulu list exists is unresolved | raw.githubusercontent.com fetch, 2026-12-09 |
| D1 (downgrade) | `phonology/zu.md` | Inventory, Vowels | "Five vowels, no reduction [V, secondary]" | "Five vowels [V, secondary]; no vowel reduction [I, not stated on the page]" | the page's Vowels section says five vowels and the /ɛ/ /ɔ/ raising rule, nothing about reduction |

Other observations, not edited: the Wikipedia page says each click articulation covers five consonants "for a total of 18", but its table lists 15 clicks; the files never use the 18. The Tone paragraph on the page cites no source and carries "clarification needed" tags; the tags on it stay `[V, secondary]`, as the phonology Status paragraph already says.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (27 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-zu-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `zu.md:280` | [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_lan… | hold | Zulu language raw: stress on the penultimate syllable with allophonic lengthening; lengthening only phrase-final |
| 8 | `zu.md:352` | [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_lan… | hold | raw: syllabic m̩ acts as a true syllable; Prenasalisation section |
| 15 | `notes/zu.md:721` | [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_lan… | hold | raw orthography table |
| 16 | `notes/zu.md:728` | [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_lan… | hold | raw: depressor consonants lower tone |
| 23 | `phonology/zu.md:161` | [V Wikipedia "Zulu language", en.wikipedia.org/wiki/Zulu_lan… | hold | raw Standard vs Urban Zulu: urban speakers use loanwords abundantly; the tag already notes the page names no city |
