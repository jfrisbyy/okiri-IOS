# Staged B1 and A1 content (merged into the app, December 2026)

The nine group files here contain lessons for 35 concepts that had none. That is 32 B1 concepts
and the 3 new A1 pronunciation concepts. Each concept has a teaching card, 3 probes and 12–15
items, 428 items in all. Every group went through the pipeline in `docs/workplan.md`:

1. A French specialist agent wrote the group.
2. A simulated English-speaking learner worked through it.
   - A1 groups were tried by a true beginner; B1 groups by a learner who had finished A2.
   - The learner answered the multiple choice, the fill-blank from the caption, and Say-it
     from the English.
3. A second specialist re-reviewed it, acting on or rejecting each learner finding.
   - This reviewer also rejected any unnatural or incorrect French.

All 35 concepts were signed off as final. None was dropped.

| Group | Concepts (items) | Learner findings acted on | Learner findings rejected | French rejected or rewritten by the reviewer |
|---|---|---|---|---|
| 1 | `en-y-pronouns` (12), `pronoun-order` (12), `imperative-with-pronouns` (12), `reversed-verbs-manquer-plaire` (12) | 10 | 2 | 15 |
| 2 | `possessive-pronouns` (12), `demonstrative-pronouns` (12), `relative-dont-ou` (12), `interrogative-pronouns` (12) | 20 | 0 | 24 |
| 3 | `plus-que-parfait` (12), `past-participle-agreement` (12), `conditionnel-present` (12), `si-clauses-present` (12), `si-clauses-imperfect` (12) | 10 | 3 | 11 |
| 4 | `future-after-quand` (12), `subjunctive-after-emotion` (12), `gerund-en-participle` (12), `infinitive-complements` (12) | 17 | 1 | 17 |
| 5 | `pronominal-verbs-uses` (12), `impersonal-expressions` (12), `negation-beyond-pas` (12), `irregular-comparatives` (12), `reported-speech-present` (12) | 23 | 3 | 18 |
| 6 | `written-homophones` (15), `liaison-rules` (14), `intonation` (13) | 13 | 7 | 9 |
| 7 (A1) | `alphabet-and-spelling-aloud` (13), `sound-spelling-patterns` (12), `question-intonation` (12) | 16 | 3 | 18 |
| 8 | `work-and-study-vocab` (12), `technology-internet-vocab` (12), `housing-vocab` (12), `everyday-admin-vocab` (12) | 10 | 2 | 15 |
| 9 | `false-friends` (12), `leaving-verbs` (13), `bringing-taking-verbs` (12) | 18 | 2 | 15 |

`review-log.json` records each rejection with what it was, why it was rejected and what
replaced it. `flagged-for-human.json` lists the grading-policy and engine questions the
reviewers raised. They are not content defects.

## Skipped: needs the situational schema extension

These 14 concepts are left unauthored. `curriculum-map.md` marks them as needing the
`whenToUse`, `situation` and `frame` fields (§2 gap 4, §8). Neither the loader nor the
validator has those fields yet. The mediation and online-interaction concepts also need the
mediation task format (§3 step 0g).

- **B1:**
  - `sequencing-a-story`, `expressing-opinion`, `spoken-vs-written-french`
  - `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`
  - `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`
  - `informal-go-between`
- **A1:** `introducing-yourself`, `likes-and-dislikes`, `simple-online-posts`,
  `relaying-simple-information`

## Tools

- `check_group.py group-N.json` merges one group with the shipped file in memory. It then
  runs the validator, plus engine checks the validator does not make:
  - the caption must not leak the blank (lesson-10-4);
  - headwords are at most 10 words;
  - ids are numbered from 1;
  - alts include the blank.
- `merge_groups.py group-*.json` merges reviewed groups into `FoundationContent.json` in
  taxonomy order. It skips blocks that are already present.

One mechanical fix was made after merge, to both the group file and the shipped file:
- **Item:** `interrogative-pronouns.2`.
- **Change:** its blank became `est-ce qui`, and the alt `Qui` was removed.
- **Reason:** that headword-fragment alt filled no blank (`shippedHeadwordFragmentsAreNeverTranslations`).
- **French:** unchanged.
