# C6 B1 lessons · owner-requested stopping point

[V-doc] This checkpoint is based on `codex/p24-content` at `9a6aa9d084cbdcb0cb11f39da160857107e31ce6`. At the owner's request authoring and further reviews stopped on December 9, 2026. Of 194 mapped B1 concepts, 99 now have authored lessons: 990 practice items and 297 probes. All three existing packs pass the B1 file and prerequisite checks. None of the four A1–A2 packs or maps were edited.

| Language | Mapped B1 coverage | Review and frequency evidence | Next unfinished work |
|---|---:|---|---|
| Spanish | 49/49 · 490 items, 147 probes | Full validation passed. Independent linguistic A and pedagogy B covered all 49, followed by the writer's item-level resolutions. The 3,000-rank positive-example screen covered 5,293 skill/surface pairs: 4,566 directly in band and 727 individually dispositioned. [Resolutions](C6-reviews/es-resolution.md) · [Lexical record](C6-reviews/es-lexical.md) | Optional independent reread of the final edited lines, editorial and runtime acceptance. |
| German | 40/52 · 400 items, 120 probes | Draft passed structural checks. A read concepts 1–10 and 21–30. B read 1–30. The A/B findings for 1–10 and B findings for 11–30 are dispositioned in the pack. A 21–30 was received at the stop and is archived for resolution. Its 3,000-rank screen on 40 concepts recorded 3,324 in-band, 194 mixed, 359 unmapped and 142 above-limit pairs. [Dispositions](C6-reviews/de-resolution.md) · [Pending A findings](C6-reviews/de-A-0518459.md) | Author 41–52. Finish review A 11–20 and 31 onward, B 31 onward, remaining resolutions, frequency adjudication and full validation. |
| Italian | 10/47 · 100 items, 30 probes | Draft through `congiuntivo-imperfetto` passed structural and actual sibling prerequisite checks. The private Italian v3 screen at 3,000 recorded 1,022 in-band, 20 mixed, 18 unmapped and 30 above-limit pairs. | Independent A and B, adjudication and resolutions for the first ten. Author 11–47 and run full checks. |
| Brazilian Portuguese | 0/46 | No B1 content or review published at this checkpoint. | Begin the first ten concepts. |

[V-doc] Final published pack SHA-256 readings are Spanish `b49a6e3ccea1a8d2f94095d8d56930b31c71837d34235ba4d6bd7e1e39c7c23c`, German `f9ea28154cd09af60b11f5a451aed33217eb2583df59e1eb5c53d2b07d5d6cce` and Italian `65e3a3f554b26292088462c093d15cc5313cbdb8fcc3c8041103fb6297f5b21f`. The Git blobs hold their source of record. Ephemeral authoring helpers, intermediate snapshots and licensed private rank tables are excluded from the published branch; the packs, map snapshots, receipts and C1 builder are sufficient to continue in a new environment. Corpus ranking measures the selected register. No real-learner, audio or native acceptance is implied.

## Reproduction

```sh
python3 -B -m unittest discover content/foundation/tests
python3 -B ios/tools/validate_language_content.py content/foundation/es.json --lang es --level A1 --full
python3 -B ios/tools/validate_language_content.py content/foundation/es.json --lang es --level A2 --full
python3 -B ios/tools/validate_language_content.py content/foundation/es-b1.json --level B1 --full
python3 -B ios/tools/validate_language_content.py content/foundation/de-b1.json
python3 -B ios/tools/validate_language_content.py content/foundation/it-b1.json
```

[V-doc] The eleven validator/frequency regression tests passed. Pre/post Spanish A1 and A2 output compared byte for byte at 55/55 and 48/48. Skills without prior requirements in the source remain distinct; recursive B1 map dependencies resolve to known A1/A2 sibling IDs. The digest pins and scope of Q3 review are recorded in [the progress log](C6-PROGRESS.md). Completing the full-language checklist and native integration remain pending.
