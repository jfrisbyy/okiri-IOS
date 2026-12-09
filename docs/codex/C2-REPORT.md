# Foundation content package

Final authoring candidate on codex/p24-content. Counts identify authored skill blocks in this checkout. Structural completeness and two independent content reviews are separate decisions. No candidate has been loaded into a production store by this package.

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

All 930 mapped A1/A2 skills have teaching material, 9,300 practice items and 2,790 probes. Both full validation commands passed for each language. Use the language-specific review receipts and resolution documents in this directory for the reviewed scope, open findings and immutable source identifiers. The final verification receipt identifies the exact packs, private frequency inputs and remaining band evidence. The written pronunciation material has no acoustic observation; hearing and speech judgments remain separate.

Rerun a complete level with `python ios/tools/validate_language_content.py content/foundation/<code>.json --lang <code> --level A1 --full`, substituting the real code. Repeat with A2. A nonzero result names the missing or malformed concepts. Shared validator regressions run with `python -m unittest discover -s content/foundation/tests`.

## Review findings

Counts are reviewer observations by recorded severity, including repaired observations. The unrated column retains content findings from narrative reviews that did not assign a severity. Major, moderate and minor are normalized to high, medium and low. Notes, scope limitations, and repeat confirmations are counted separately. Individual receipts pin the reviewed ranges, and each resolution file records the author’s dispositions.

| Target | Critical | High | Medium | Low | Unrated | Notes and scope | Receipts | Disposition |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| es | 0 | 5 | 8 | 9 | 6 | 7 | 10 | [C2-es-resolution.md](C2-es-resolution.md) |
| de | 0 | 7 | 14 | 5 | 9 | 2 | 7 | [C2-de-resolution.md](C2-de-resolution.md) |
| it | 0 | 2 | 10 | 4 | 10 | 5 | 9 | [C2-it-resolution.md](C2-it-resolution.md) |
| pt-BR | 0 | 1 | 13 | 25 | 5 | 6 | 16 | [C2-pt-BR-resolution.md](C2-pt-BR-resolution.md) |
| nl | 0 | 1 | 9 | 10 | 0 | 4 | 5 | [C2-nl-resolution.md](C2-nl-resolution.md) |
| sv | 0 | 3 | 14 | 21 | 3 | 12 | 18 | [C2-sv-resolution.md](C2-sv-resolution.md) |
| pl | 0 | 0 | 6 | 10 | 8 | 2 | 10 | [C2-pl-resolution.md](C2-pl-resolution.md) |
| tr | 0 | 0 | 11 | 14 | 7 | 6 | 12 | [C2-tr-resolution.md](C2-tr-resolution.md) |
| id | 0 | 1 | 13 | 25 | 12 | 3 | 14 | [C2-id-resolution.md](C2-id-resolution.md) |

## Complete content coverage

Every A1 and A2 concept in the nine committed snapshots has its own block. No concept was omitted. The final verification receipt records all 18 full-level gates, the eight validator/frequency regressions and the input SHA-256 values for replays. [Final verification](C2-final-verification.md)

## Independent AI review assignments

These assignments identify separate workers. Each primary A and B assessment was made independently on its assigned frozen material. Supplemental rereads examined the targeted corrections and reported their own findings. The receipts disclose the extent of each check. Linguistic A checked wording, usage and agreement with the pinned notes; B inspected objectives and rendered assessments and used the frequency screen to find surrounding vocabulary worth reviewing. Neither is a native-speaker or real-learner trial.

| Language | Writer | Linguistic accuracy A | Pedagogy B |
|---|---|---|---|
| es | Foundation coordinator | Package orchestrator | Corpus-package reviewer |
| de | Curriculum review worker | Package orchestrator | Corpus-package reviewer |
| it | Package orchestrator | Curriculum review worker | Corpus-package reviewer |
| pt-BR | Foundation coordinator | Curriculum review worker | Corpus-package reviewer |
| nl | Curriculum review worker | Package orchestrator | Foundation coordinator |
| sv | Curriculum review worker | Corpus-package reviewer | Foundation coordinator |
| pl | Corpus-package reviewer | Package orchestrator | Curriculum review worker |
| tr | Lexicon-package reviewer | Foundation coordinator | Corpus-package reviewer |
| id | Package orchestrator | Lexicon-package reviewer | Corpus-package reviewer |

## Open acceptance item

The strict lexical-band audit is unresolved in all nine packs. An independent implementation reproduced the per-language coverage at fd98b86. Across 36,599 distinct skill/spelling pairs, 27,824 have only in-band readings in the supplied tables, 2,259 have both in-band and above-band readings, 4,011 have only above-band readings, and 2,505 had no recorded reading. These raw counts include proper names and explicitly taught words. [Independent frequency replay](C2-independent-frequency-fd98b86.md)

 It requires every incidental target word to be in bands 1–2 at A1 or 1–3 at A2. The expanded Italian and Polish morphology review documents how 1,590 previously missing skill/spelling pairs acquired in-band evidence. [Expanded morphology study](C2-pl-it-lexical-adjudication.md)

The Indonesian author also examined all 743 flagged contextual pairs, documenting 190 that still need evidence after resolving taught terms, personal names and morphological readings. [Indonesian contextual review](C2-id-lexical-evidence.md)

The private C1 tables leave missing and ambiguous readings; their coverage and source admission vary across languages. Some observed above-threshold words are the very words being taught. Others are incidental and still need an in-band rewrite or a justified contextual analysis. Read the per-language resolution and the final table for precise counts. The exact counts, commands and C1 table digests are in the final verification receipt. Each language’s structural validation and the two reviews were completed independently of this unresolved gate. This candidate is ready for continued editorial work; it has not been imported, released or tested on learners.
