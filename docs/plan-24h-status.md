# 24-hour push: status (session 7, languages A, `claude/p24-langs-a`)

| Time (UTC) | Session | Status |
|---|---|---|
| 2026-12-09 | 7 | **STANDARD posted:** `docs/languages/STANDARD.md` (curriculum template, completeness checklist, readiness gate and acceptance suite). Suite: `python3 ios/tools/languages/acceptance.py` (tests: `python3 -m unittest ios/tools/languages/test_acceptance.py`). Session 8: pull `docs/languages/STANDARD.md` and `ios/tools/languages/` from this branch. Baseline report: `docs/languages/acceptance-report.md` (0 of 44 pass the curriculum gate; C1 passes for 43, fr needs `docs/curriculum/fr.md`). |
| 2026-12-09 | 7 | **All 16 languages pass the curriculum gate** (fr, es, pt-BR, it, ca, gl, ro, de, nl, en, sv, nb, da, fi, af, hu). 15 wired behind the gate (fr already shipped). Handover below. |

## Handover: session 7 (languages A), `claude/p24-langs-a`

### What is done
1. **The standard** `docs/languages/STANDARD.md` (template, completeness checklist of 66 universal domains + 103 shared
   ids + language-specific concepts, curriculum gate C1–C6, runtime gate R1–R7, acceptance suite). Session 8 uses it.
2. **The acceptance suite** `ios/tools/languages/acceptance.py` (+ `test_acceptance.py`, 12 tests, green). Report:
   `docs/languages/acceptance-report.md` / `.json` (`--write` regenerates it). Today: **16 of 44 pass the curriculum
   gate; 0 of 44 pass the runtime gate** (R3 lexicon and R7 proving content fail everywhere except fr R7).
3. **Sixteen languages, each with:** a completed map (completeness checklist; 8–14 concepts added per language where a
   domain or a well-known difficulty had none; no id renamed or removed; some re-levelled with ids kept), notes for
   every concept, phonology notes, a frequency plan with a commercially usable licence read today, two independent AI
   reviews and a resolution with a disagreement log (0 open). French got `docs/curriculum/fr.md`, identical to
   `ConceptTaxonomy.swift` in ids, categories, levels and prerequisites (the suite checks it). Totals per language:
   `docs/curriculum/README.md`, last section.
4. **Wired behind the gate:** `TargetLanguageConfig.gated` (Swift) and `CONFIG.gatedLanguages` (config.ts) for es, pt
   (pt-BR), it, ca, gl, ro, de, nl, en, sv, nb, da, fi, af, hu. Never learnable or served: `config(code:)`, pickers and
   `languages.ts` read only `shipped` / `languages`; no job iterates `gatedLanguages`. No sources, speech locales or
   capabilities. Tests: `ios/OkiriTests/GatedLanguagesTests.swift`, a parity test in
   `backend/supabase/functions/tests/cross_platform_constants_test.ts`.

### For session 1 (landing)
- **Not run here:** the iOS harness and `deno test` (no Swift or Deno in this container). The Deno parity regexes and
  `config.ts` were checked by loading it in Node. Please run the harness and `deno test --no-check` before landing.
- Files outside `docs/`: `ios/Okiri/Models/TargetLanguageConfig.swift` (generated block between "Gated languages
  (BEGIN/END generated)" marks), `backend/supabase/functions/_shared/config.ts` (same marks, new `gatedLanguages` key),
  `ios/OkiriTests/GatedLanguagesTests.swift`, one test added to `cross_platform_constants_test.ts`, `ios/tools/languages/`,
  `.gitignore` (`__pycache__/`). No hot files touched. Nothing in `expo/`.
- Possible clash: session 3's s05 line reconciles config.ts structure (`TargetAdmissionProfile`); the gated block sits
  just before `// MARK: YouTube quota` and is self-contained.

### Owner decisions raised (full lists in each `reviews/<code>.md` log, status `owner`, and each map's judgement calls)
- **FE-21 recognition-only exemption, every language:** 5–13 recognition-only concepts per language count for level-up
  only with the exemption (e.g. es 12, ca and fr's C2 grammar). Without it some C2 bands cannot be completed.
- **French taxonomy changes** (need a Swift edit): add `h-aspire` and `consonant-contrasts`; move `vowel-contrasts` to
  A1; fix prerequisites (subjunctive-intro, conditionnel-present, plus-que-parfait and four others);
  `rare-and-literary-lexicon` recognition-only or not; one model vowel for *un*.
- **Licence questions for a lawyer:** spaCy de model trained on TIGER (research-only corpus); Morph-it CC BY-SA 2.0
  inside a CC BY-SA 4.0 rank file (it); simplemma ODbL data (pt-BR); COR1 CC0 status (da). Interim defaults are safe
  (ship lemma, rank and band only; exclude the doubtful data).
- **Placement checks against reference inventories** the agents could not read today (English Grammar Profile, Profile
  deutsch, NT2Lex/Staatsexamen); es placements that depart from the PCIC on purpose (stem-changing verbs and yo-forms at
  A1, futuro at A2).
- Smaller per-language calls (af *pers*/*pêrs*; ca *o sigui*, *deure*; nb West/North intonation; nl NL–BE variant file;
  en Indian English grading list; hu *-ba* in speech; fi A1 load; pt-BR unreal conditions at B1).

### Runtime gate: what blocks promotion (per language, see the report)
- **R3 lexicon** (all 16): load each frequency plan's licensed list through `seed_lexicon.sh` (session 4; needs the
  build scripts the plans describe, not yet written).
- **R7 proving content** (all but fr): concept content or a starter set (session 6's lesson pipeline).
- **R5 speech recognition:** gl, af have no route in `CONFIG.speak.routing`.
- **R6 seeds:** da has 2 channels (needs 3).
- **R4 TTS:** passes for all 16 (ElevenLabs Eleven v4 list, read 2026-12-09); fails for ht, pcm, tw, kea (session 8).

### Known caveats
- Everything is AI-written and AI-reviewed; [V] tags mark what an agent read on 9 December 2026, [I] the rest. The
  reviewers caught and fixed several false [V] tags; others may remain.
- The readiness briefs (`docs/languages/<code>.md`) now carry a pointer to the new files; their older counts and
  source choices are superseded where they disagree.
