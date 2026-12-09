# Foundation teaching content

- [x] 1. Establish scoped progress record.
- [x] 2. Implement and exercise multilingual Foundation validator.
- [x] 3. Document content, language scoping, validation and independent reviews.
- [x] 4. Spanish (es). All 103 skills authored, reviewed and validated. The example register and separate quiz-vocabulary report resolve flagged incidental words in the written learner material against the pinned tables.
- [BLOCKED] 5. German (de). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 6. Italian (it). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 7. Brazilian Portuguese (pt-BR). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 8. Dutch (nl). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 9. Swedish (sv). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 10. Polish (pl). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 11. Turkish (tr). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [BLOCKED] 12. Indonesian (id). All concepts authored and reviewed; strict incidental-word band eligibility remains open. See the corresponding language row in C2-final-verification.md.
- [x] 13. Produce per-language counts and findings.
- [x] 14. Reconcile and publish.

## Decisions made

- Pin the active curriculum snapshot for each language. A partial batch can pass structural validation. Full level validation fails for every missing concept.
- Use FoundationContent v2 wire keys with an explicit top-level language. Keep linguistic, pedagogy and resolution records in separately named files inside the authorized docs/codex/C2-*.md scope.

- Authoring concurrency temporarily exceeded three when volatile writer assignments overlapped. Subsequent authoring is allocated at most three active languages, while prior candidates remain frozen.

## Next step

Use the per-language private frequency replay in C2-final-verification.md to qualify residual word senses, or replace incidental vocabulary before import.



## Checklist reconciliation

Items 1–4, 13 and 14 are done. Items 5–12 have complete authored material, resolved independent review findings and passing full A1/A2 validators. The remaining vocabulary-band acceptance substep includes actionable editorial edits as well as missing contextual rank evidence. C2-REPORT.md links the completed positive-example adjudication for the Spanish revision, the 177 Indonesian residuals and specific cases for each other language. The exact audit invocation for each row is `python3 -B content/foundation/tools/audit_frequency.py content/foundation/<code>.json <private-table-directory> --cases <private-code-cases.tsv>`. The final verification receipt gives each directory version, input hashes, unresolved above-threshold and unmatched counts, and data limitations. These are semantic admission blockers; the audit itself ran successfully. Nothing is unchecked. This is a candidate branch; runtime registration was outside this package. The terminal commit itself can be included by running `git log --oneline origin/main..HEAD`.

## Commit log

- 412d5de Start Foundation content package and its acceptance ledger
- b29ba5c Validate multilingual Foundation packs against pinned nine-language maps
- dc83095 Author first ten Spanish A1 Foundation concepts for review
- 810a41c Add independently authored Spanish, German and Italian review batches
- 3541cbc Expand Spanish and German A1 Foundation practice
- a0355c9 Address independent probe reviews and expand three Foundation drafts
- da9bb7b Complete Spanish A1 structural inventory and preserve scoped review resolutions
- f061f1d Add Spanish past-time and pronoun work; extend verified draft coverage
- 231bf1e Complete full structural German A1/A2 inventory and add Spanish A2 forms
- 91cf538 Add Polish and Dutch Foundation batches with additional Spanish A2 practice
- b70a76e Cover Spanish A2 health, routines and script-aware pronunciation contrasts
- 64abb87 Complete Spanish 103-skill A1/A2 draft with recognition-only regional coverage
- 7a871bb Start Brazilian Portuguese Foundation content and record independent review evidence
- 416f17f Extend five Foundation packs and record independent Polish accuracy findings
- 58c4b94 Expand six Foundation packs and repair rendered assessment prompts
- 8c48b7c Freeze complete Italian and expand Dutch, Polish, Turkish and Portuguese content
- ccb8b1c Resolve full Spanish linguistic review and record independent Dutch and Turkish findings
- 4ce809a Refresh nine curriculum snapshots and validate custom assessment clozes
- 26abdc6 Extend Dutch, Turkish and Polish, record Dutch pedagogy review, and simplify Italian examples
- 96d15f1 Freeze Dutch Foundation, align German pronunciation and extend independent review evidence
- d51b08e Freeze full Polish, resolve Dutch follow-up and extend Italian accuracy review
- 7c70e88 Complete Portuguese A1, confirm Indonesian subform policy and publish eight-language evidence
- 099db45 Extend Portuguese and Indonesian; integrate Turkish, Dutch, and reviewer updates
- d164b58 Expand active Foundation packs and attribute independent review of the new concept groups
- 62d9429 Extend Portuguese, Turkish and Indonesian and reconcile reviewed fixes
- 753cd0d Complete both Portuguese levels, expand Indonesian and Turkish, and publish independent review results
- 9ec502e Start Swedish Foundation, simplify Spanish grammar vocabulary and update Portuguese and Turkish checks
- 484dd70 Complete Turkish Foundation and integrate final Portuguese accuracy corrections
- d4d0c83 Advance Swedish and Indonesian batches and publish final Turkish and Portuguese review evidence
- 9842b65 Extend Indonesian and attach independent Swedish A and B assessments
- 97c6ae4 Publish final Turkish review fixes, advance Swedish and reconcile severity counts
- 2f0ad3c Record Swedish level-fit findings and independent Indonesian A1 accuracy coverage
- 7ed064f Checkpoint Indonesian 85 and add its separate accuracy assessment
- 24f4ddc Checkpoint complete Indonesian and Swedish A1 with reviewed language revisions
- 75196e0 Add final independent Indonesian reviews and Swedish introductory A2
- 47d6c9b Simplify Spanish and Brazilian contexts with corpus evidence and close Indonesian review dispositions
- bde2933 Make the private frequency review reproducible and simplify Polish practice contexts
- b39fe3d Simplify Indonesian contexts and incorporate final comparative vocabulary feedback
- 3691b01 Complete the full Swedish A2 inventory and record nine-language candidate coverage
- 0f3d162 Honor curriculum scoring exclusions in Spanish and Turkish and refine Polish contexts
- fd98b86 Enforce modality-specific written credit and freeze all independently reviewed Foundation packs
- ec3930a Close nine-language Foundation checklist with exact coverage and independently reproduced lexical evidence
- 0b37d9d Resolve targeted vocabulary triage across all nine Foundation packs and pin exact residual cases

## Current structural inventory

| Target | A1 | A2 | Practice items | Probes |
|---|---:|---:|---:|---:|
| es | 55/55 | 48/48 | 1030 | 309 |
| de | 55/55 | 47/47 | 1020 | 306 |
| it | 52/52 | 45/45 | 970 | 291 |
| pt-BR | 51/51 | 49/49 | 1000 | 300 |
| nl | 56/56 | 47/47 | 1030 | 309 |
| sv | 58/58 | 47/47 | 1050 | 315 |
| pl | 61/61 | 46/46 | 1070 | 321 |
| tr | 65/65 | 47/47 | 1120 | 336 |
| id | 55/55 | 46/46 | 1010 | 303 |

The report and individual review files identify the exact stage reached.
