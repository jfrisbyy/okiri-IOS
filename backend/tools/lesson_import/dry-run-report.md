# Lesson import: offline dry run (no database)

Plan `plan-fr-en.json`: 280 needs. Import files: 222. Would insert: 222. Skipped: 0. Refused: 0.

| Item type | Needs in the plan | Import files | Would insert | Needs with no item |
|---|---|---|---|---|
| word_pack | 200 | 156 | 156 | 44 |
| micro_lesson | 80 | 66 | 66 | 14 |

Band 1: 91 of 100 packs; the track is unbroken up to pack 49 (0-based ordinal of the first gap).
Band 2: 65 of 100 packs; the track is unbroken up to pack 3 (0-based ordinal of the first gap).

Judge scores of the items to insert (lowest of each item's judges): min 0.8, mean 0.857. Second attempts: 41.

Needs with no item (left to the funded writer): pack-b1-049, pack-b1-057, pack-b1-060, pack-b1-061, pack-b1-065, pack-b1-073, pack-b1-075, pack-b1-076, pack-b1-089, pack-b2-003, pack-b2-010, pack-b2-011, pack-b2-012, pack-b2-014, pack-b2-015, pack-b2-017, pack-b2-024, pack-b2-026, pack-b2-027, pack-b2-029, pack-b2-030, pack-b2-032, pack-b2-038, pack-b2-044, pack-b2-047, pack-b2-049, pack-b2-051, pack-b2-056, pack-b2-059, pack-b2-060, pack-b2-062, pack-b2-067, pack-b2-070, pack-b2-071, pack-b2-079, pack-b2-081, pack-b2-082, pack-b2-086, pack-b2-089, pack-b2-091, pack-b2-092, pack-b2-094, pack-b2-095, pack-b2-096, ml-adjective-placement, ml-adverb-formation, ml-basic-prepositions, ml-dropped-ne-in-speech, ml-everyday-connectors, ml-leisure-sports-vocab, ml-noun-gender, ml-on-pronoun, ml-polite-requests, ml-prepositions-place-time, ml-relative-qui-que, ml-relaying-the-main-point, ml-subject-pronouns, ml-tu-vs-vous.

Q1 judge check (session Q1, 9 Dec): 46 of the 222 items (32 packs, 14 lessons; seed 20261209) re-judged by the session itself with the production judge prompt: 46 pass, false-pass rate 0% per type, both types stand, set unchanged. Details: `backend/tools/lesson_eval/results/q1-judge-check/report.md`.
