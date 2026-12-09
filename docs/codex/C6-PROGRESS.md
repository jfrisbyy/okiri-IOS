# C6 B1 Foundation lessons

| Item | Acceptance | State |
|---|---|---|
| 1 | Create this tracker from the Wave 1 content branch | [x] |
| 2 | B1 filename, sibling prerequisites, completeness, tests and unchanged Spanish A1/A2 | [x] |
| 3 | Spanish, 49 pinned B1 concepts, both independent reviews and lexical screen | [x] |
| 4 | German, 52 pinned B1 concepts, both independent reviews and lexical screen | [ ] |
| 5 | Italian, 47 pinned B1 concepts, both independent reviews and lexical screen | [ ] |
| 6 | Brazilian Portuguese, 46 pinned B1 concepts, both independent reviews and lexical screen | [ ] |
| 7 | Report evidence and remaining acceptance gates | [x] Stopping-point report |
| 8 | Recheck every item and verify the published branch | [ ] Full-package signoff pending; requested stopping point published |

## Decisions made

[V-doc] The C6 package-specific base is `codex/p24-content` at `9a6aa9d084cbdcb0cb11f39da160857107e31ce6`. The package-specific paths allow this C6 tracker. Historical changes inherited from its base are excluded from scope checks. A1–A2 packs and map snapshots remain with their owners. Validate each finite B1 pack against its pinned sibling map. The snapshot contains internal B1-to-B1 prerequisites as well as prior-level prerequisites. Preserve those map relationships and verify their prior-level foundations against the authored sibling pack. Keep the skills with no mapped prerequisite distinct.

[V-doc] Read the published Q3 reports at `cea382e7af5c6b763d6970787d2b917ba79dd586`. A productive skill's probes omit `mode`. A fully receptive skill's probes specify `recognition`. Learner-visible prompts and answer language must agree; retain the actual target cue and ensure the example illustrates the probed feature.

## Next step

Work paused by owner request. At resumption start German skill 41, Italian skill 11 and the first Brazilian Portuguese batch. The report records the outstanding independent reviews and lexical disposition work.

## Commit log

- `6cd22f0` established the pinned base and checklist.
- B1 validation passed all eleven combined regressions. The Spanish A1 and A2 full outputs were byte-identical before and after, at 55/55 and 48/48.

- `8f08f6c` added B1 validation. Spanish batch 1 contains 10 skills, 100 practice items and 30 probes. The private B1 screen found 861 wholly in-band, 77 mixed, 72 unobserved and 5 above-limit skill/surface pairs. These flags require sentence-level interpretation.

- Spanish 20/49 at pack `5a077c19`. Structural validation passed. The 3,000-rank screen had 1,746 in-band, 146 mixed, 115 unobserved and 13 above-limit pairs. Independent A and B have returned on skills 1–10. Three initial B refinements are incorporated; the remaining A refinements are due in the next freeze.
- German 10/52 at pack `468ed705`. All 100 practice items, 30 visible probes and sibling prerequisite closure passed the validator. The private 3,000-rank screen found 943 in-band, 56 mixed, 99 unmatched and 33 above-limit target surface/skill pairs. The two independent readers have the frozen file.
- Spanish 30/49 at `8ee9f7ef`. The private screen found 2,669 in-band, 219 mixed, 167 unmapped and 48 above-limit pairs. The second independent review pair identified seven changes in concepts 11–20. Earlier A edits are included in this freeze.
- German 20/52 at `621fc03c` has 1,771 wholly in-band, 95 mixed, 177 unmapped and 58 above-limit private lexical pairs. The first German pedagogical review adds precise variant-answer, inversion, transfer and incidental-lexicon fixes for the resolution pass.
- Spanish 40/49 at `eac00f13`. The private screen counts 3,650 in-band, 305 mixed, 233 unmapped and 71 above-limit pairs. All seven reviews on skills 11–20 have been incorporated. The next A/B review pair has addressed skills 21–30.
- Spanish has all 49 mapped concepts at `4471d096`, with 490 original practice items and 147 probes. Its independent linguistic and pedagogical reads now cover every concept. Awaiting final author resolutions and precise limits of the lexical claims. German has both reads for skills 1–10 and B for 11–20.
- German 30/52, freeze `0518459d`. The initial A/B findings have been applied, including accepted genitive variants, contrastive word-order blanks and the four sampled collateral lexical changes. The private German audit records 2,555 in-band, 147 mixed, 279 unmatched and 99 above-limit pairs. More German reviews are underway. The Spanish author has produced a resolved complete draft at `8bfbfa13`.

- Final Spanish pack `b49a6e3c`: all 49 concepts passed `--full`, both readers’ findings are dispositioned, and the lexical review identifies each of 727 flagged occurrence groups. A final blind spot-check of changed material remains separately identified.
- German 40/52 at `f9ea2815`. The 3,000-rank screen classified 3,324 in-band, 194 mixed, 359 unmatched and 142 above-limit pairs. Spoken reduction and prosody scenes distinguish reading a described exchange from an audio performance.

- `2907dc42` published the first 40 German concepts. The requested stopping checkpoint also records the first 10 Italian concepts and the German A 21–30 findings. Items without complete review are pending, not marked blocked.
