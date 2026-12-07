# Per-language concept maps (launch target languages)

**Status:** proposal for owner review, 7 December 2026. Documents only.

- `can-do.md`: the shared, language-neutral CEFR can-do layer (60 ids), the shared
  communicative ids, the structure every map follows and the implementation-list format.
- One A1–C2 concept map per launch target language: `es.md`, `en.md`, `sw.md`, `pt-BR.md`,
  `de.md`, `it.md`, `ht.md`. Each map was written backwards from the can-dos for that
  language, not translated from the French map (`../curriculum-map.md`).
- `validate.py`: checks a map's graph and coverage. Run
  `python3 docs/curriculum/validate.py docs/curriculum/*.md` (skip `can-do.md` and this file).

## Concepts per level

| Map | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| es (Latin American, Spain accepted) | 55 | 42 | 46 | 41 | 31 | 18 | 233 |
| en (target; GA taught, British accepted) | 53 | 41 | 48 | 42 | 32 | 17 | 233 |
| sw (standard, Kenyan accepted) | 51 | 40 | 39 | 36 | 28 | 17 | 211 |
| pt-BR | 50 | 43 | 45 | 40 | 31 | 18 | 227 |
| de (German Standard, AT/CH accepted) | 55 | 42 | 48 | 42 | 31 | 17 | 235 |
| it (neo-standard) | 51 | 41 | 45 | 39 | 32 | 17 | 225 |
| ht (Port-au-Prince, 1979 spelling) | 45 | 36 | 34 | 29 | 24 | 15 | 183 |

All seven pass `validate.py`: ids are unique and kebab-case, every prerequisite resolves
and sits at or below its dependent's level, there are no cycles, every concept cites a
can-do id, all 60 can-dos are served, and the level bullets match the implementation list.

## How far the sources were checked

Every map cites its language's own reference description, but **none of them was read at
the inventory level in this pass**. Level placements attributed to the Plan curricular del
Instituto Cervantes, the English Grammar/Vocabulary Profile, Profile deutsch, the Profilo
della lingua italiana, QuaREPE/Celpe-Bras and the KICD/TIE Swahili syllabi are from the
author's knowledge, tagged [I]. Web checks confirmed only existence and bibliographic details,
plus a few figures, each tagged [V] in its file. Haitian Creole has no CEFR reference
description at all. Each map's "judgement calls to verify" section lists what to check first.
