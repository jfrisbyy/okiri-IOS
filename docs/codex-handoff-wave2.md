# Codex wave 2 (9 Dec 2026, evening)

Paste each `docs/codex/prompts/C5.txt` … `C8.txt` into its own Codex orchestrator task; all four can run at once. `RESUME.txt` works as before: name the package. Replace `<BEST_CODEX_MODEL>` if you know the exact model name.

| Package | Branch (base) | Produces | Why it doesn't collide |
|---|---|---|---|
| C5 · A1–A2 lessons, 9 more languages | `codex/p24-content-wave2` (from `codex/p24-content`) | ca, ro, nb, da, fi, hu, cs, hr, sw: the same format, validator and frequency screen as wave 1 | New files only; never edits the 9 wave-1 packs, which Claude is correcting |
| C6 · B1 lessons | `codex/p24-content-b1` (from `codex/p24-content`) | es, de, it, pt-BR B1 skills in separate `<code>-b1.json` files, plus validator B1 support | Separate files from the A1–A2 packs |
| C7 · Script primers | `codex/p24-scripts` (from main) | Reading primers for ja, ko, ru, el, ar, hi, zh, am, with a validator | `content/scripts/` only |
| C8 · Graded readers | `codex/p24-readers` (from main) | 240 readers (8 each at A1/A2/B1 × fr + the 9 wave-1 languages), public-domain retellings with questions | `content/readers/` only |

**Lessons from wave 1 are built in:**
- Every prompt reads the wave-1 resolution files.
- Every prompt reads Claude's Q3 quality findings as soon as they land, to avoid the same mistakes.
- Every content package runs the C1 frequency screen inside its writing loop, not afterwards.

**Afterwards:** a Claude session wires each package into the app, behind the language readiness gate, and runs a Q-check like Q3 on it.
