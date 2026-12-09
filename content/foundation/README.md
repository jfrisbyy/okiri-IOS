# FoundationContent v2 for additional targets

A pack is `<code>.json` with integer version 2, an explicit language code, and an array of skill blocks. The curriculum map snapshot in `_maps/<code>.md` records the authoritative language-branch commit. Its source bytes start at line two. Read the grammar and vocabulary guidance from `docs/curriculum/notes/<code>.md` and `docs/curriculum/frequency/<code>.md` at the same commit.

The existing Foundation decoder names the target-text field `fr`, regardless of the pack's language. Preserve this key in examples, items and probes. A skill has an English teaching rule, worked examples, a contrast, a common mistake, and at least ten distinct practice items. Each item carries its English meaning, a note, a contextual example and translation, and the exact blank span. A probe has a prompt, correct answer, a contextual example with its translation and three distinct incorrect options. Keep its ID stable throughout corrections. A skill `example` has item IDs `example.1`, `example.2` and probe IDs `example.p1`, `example.p2`, `example.p3`. Scope these IDs by language and edition when consuming packs.

## Validate

Run a batch check with `python3 ios/tools/validate_language_content.py content/foundation/es.json --lang es`. For complete coverage add `--level A1 --full` or `--level A2 --full`. Level selection controls the completeness denominator. All supplied skills still receive structural checks. Without a level, full coverage requires both A1 and A2. Existing files in this directory are authoring artifacts until independent reviews and the appropriate full-level checks pass. Validate the validators with `python3 -m unittest discover -s content/foundation/tests`.

Recognition-only skills use `testable: false` on every practice item. Their three probes ask about meaning or recognition, carry `mode: "recognition"` and request no target-language production. The runtime owner must preserve the same distinction on import.

## Review

The writer uses the specified target variety, notes, prerequisites and vocabulary plan. The linguistic and pedagogical reviewers inspect the same frozen material independently before seeing one another's findings. Each finding receives a stable skill/item reference, proposed correction, severity and disposition. Check notes and sources at the pinned versions. Distinguish documentary evidence from checked original generation and mark unresolved claims in the authored batch report. Structural validation alone establishes neither idiomatic correctness nor vocabulary-band membership. Keep unavailable audio, regional alternatives, unreviewed batches and unresolved findings explicit. Production registration and data loading are performed by their owners after approval.

The native placement view shows a custom probe's `ask` verbatim. Include any target-language sentence, notice, or cloze the learner needs to answer in that visible field, and avoid including the keyed answer in an instruction. The validator checks that a custom cloze question displays a blank. A reviewer still needs to inspect meaning-based questions for missing context or multiple defensible answers.

## Reproduce the frequency screen

Run `python3 -B content/foundation/tools/audit_frequency.py content/foundation/es.json /private/es` with the exact C1 lemma and form tables from the receipt. Use the report's per-language SHA-256 values to identify the inputs. `--cases /private/es-cases.tsv` locates unresolved examples in an owner's workspace. No corpus or bundled third-party word list is required in Git. The screen counts a normalized alphabetic surface once per skill across worked target examples, contrasts, practice text and context, and probe example text. Mixed-language questions and distractors need textual review. Multiple plausible readings are preserved. “Possible in band” means at least one attested analysis meets the level cutoff. It does not establish that this occurrence has that reading. “Unmatched” is missing evidence. The result does not automatically remove an unfamiliar term being explicitly taught or a proper name.

## Provenance of learner-facing text

[V-doc] A skill's ID, target variety and level refer to that language's pinned Okiri concept map, grammar and usage notes, frequency plan and phonology notes. [I] Every original example, translation, distractor, English explanation and usage judgment in the pack inherits this tag unless an individual review receipt documents a stronger word-specific source. The wire format preserves the actual text the learner should see. [V] A claim in a receipt uses this stronger tag only when the receipt identifies the checked external evidence. Recorded machine counts and hashes describe the checked inputs.

## Native handoff

[V-doc] At the source base, FoundationContentLoader's qualified path reads a nested target code and variety and checks a target-qualified resource name. A bare pack in this authoring directory does not automatically register with the iOS bundle. When assembling an admitted edition, import the original stable IDs alongside the pinned map’s name, category, level, description and prerequisites. Those fields are needed by the native concept builder. Retain each item’s testable flag, accepted alternatives, source language and review status. Assign the actual approved variety and runtime resource identity at import. An importer can then exercise a qualified non-French read and verify that an incorrect target identity is rejected. [Native loader at source base](https://github.com/jfrisbyy/okiri-IOS/blob/efee6dba8c60aa9cf6b05e11511801ed14cb69db/ios/Okiri/Services/FoundationContentLoader.swift)
