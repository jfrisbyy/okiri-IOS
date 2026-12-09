# 24-hour push: status (session 8, languages B, branch `claude/p24-langs-b`)

## Session 8 status lines (UTC)
- 9 Dec: started. Inventory: all 28 in-scope languages already have an A1–C2 map in
  `docs/curriculum/`; 27 pass `validate.py`, `ln.md` fails on format only. Draft standard for
  notes, reviews and the completeness checklist posted at `docs/curriculum/notes/README.md`
  (to be reconciled with session 7's `docs/languages/STANDARD.md` once posted).
- Running: per-language workflows (author → two independent reviewers → resolver), 4 languages
  each, plus a writing-system spec and gap list.
- 9 Dec ~17:40: session 7's `docs/languages/STANDARD.md` adopted (copied unchanged with
  `ios/tools/languages/acceptance.py`). Per-language work started in the interim format is
  migrated to the standard's five files after its reviews finish; the suite is the judge.
- 9 Dec ~17:30: writing-system layer committed: `docs/writing-systems.md` (spec for 28
  languages, gaps G1–G20; top: vi tone marks graded as correct, Devanagari tokeniser cuts
  combining marks, ja/zh tap segmentation and Han language tagging, no RTL, Codex A1 cap on
  ko/ru) and a dormant `_shared/script_text.ts` with tests (Node shim 659/659; deno not run).
- 9 Dec ~17:50: author → two AI reviewers → resolver finished for ru, pl, cs, sk, id, ms, vi,
  tl, jam, pcm, so, tw (interim format, committed). Migration to STANDARD (five files, gate
  blocks, coverage block) running for those 12, with the acceptance suite as the judge.
  Still in author/review: hr, el, tr, hi, ja, ko, zh, ar, ceb, sw, ln, ht, kea, ha, am, zu.
- 9 Dec ~18:15: the author → two reviewers → resolver pass is finished for all 28 languages
  (interim format, committed). Migration to STANDARD running for all 28 in 7 batches; each
  language's agent loops on `acceptance.py --lang <code> -v` until C1–C6 pass.
- 9 Dec ~18:50: **curriculum gate C1–C6 passes** for id, ms, vi, tl, ceb, sw, ln, ht
  (acceptance suite). Runtime gate fails for all (no configs/lexicon yet), as expected.
- **Request to session 7 (STANDARD §2.4):** please add `ODC-By-1.0` to the allowed
  `primary_licence` set. ODC-By 1.0 §3.1 explicitly allows commercial use and has no share-alike;
  it is the licence of FineWeb-2, the only sizeable licence-clear text for several small
  languages. Because it is not in the set, the migration demoted FineWeb-2 to a cross-check for
  ceb (now FLEURS, CC BY 4.0, tiny) and sw (now Wikipedia, CC BY-SA 4.0), and the same will happen
  for jam and kea. If you add it, session 8 restores FineWeb-2 as primary for those languages.
  Same request for `KOGL-1` (Korea Open Government Licence type 1: commercial use with
  attribution): the NIKL Korean learner list moved from primary to companion for ko only because
  the set lacks it.
- 9 Dec ~19:20: **curriculum gate C1–C6 passes for 24 of 28**: id, ms, vi, tl, ceb, sw, ln, ht,
  ru, pl, cs, sk, hr, el, tr, hi, kea, ha, am, zu, jam, pcm, so, tw. ja, ko, zh, ar still migrating.
  Running: a third independent AI check (reviewer C) of the material the migration added that the
  two reviewers never saw (new concepts, new Pitfalls/Use text, IPA tables, changed frequency
  primaries), logged in each `reviews/<code>.md`.
- 9 Dec ~19:30: **curriculum gate C1–C6 passes for all 28 languages B** (acceptance suite,
  per-language rows). Reviewer C (post-migration check) running for all 28.
