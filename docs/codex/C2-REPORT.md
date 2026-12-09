# Foundation content package

Working candidate on codex/p24-content. Counts identify authored skill blocks in this checkout. Structural completeness and two independent content reviews are separate decisions. No candidate has been loaded into a production store by this package.

| Target | A1 | A2 | Practice items | Probes |
|---|---:|---:|---:|---:|
| es | 55/55 | 48/48 | 1030 | 309 |
| de | 55/55 | 47/47 | 1020 | 306 |
| it | 52/52 | 45/45 | 970 | 291 |
| pt-BR | 40/51 | 0/49 | 400 | 120 |
| nl | 56/56 | 44/47 | 1000 | 300 |
| sv | 0/58 | 0/47 | 0 | 0 |
| pl | 61/61 | 39/46 | 1000 | 300 |
| tr | 50/65 | 0/47 | 500 | 150 |
| id | 0/55 | 0/46 | 0 | 0 |

There are 592/930 mapped A1/A2 skills with draft material. Each present skill must pass the shared structural validator. Use the language-specific review receipts and resolution documents in this directory for the reviewed scope, open findings and immutable source identifiers. The vocabulary-band supplement at a0355c9 identifies unresolved items that structural tests cannot settle. The written pronunciation material has no acoustic observation; hearing and speech judgments remain separate.

Rerun a complete level with `python ios/tools/validate_language_content.py content/foundation/<code>.json --lang <code> --level A1 --full`, substituting the real code. Repeat with A2. A nonzero result names the missing or malformed concepts. Shared validator regressions run with `python -m unittest discover -s content/foundation/tests`.
