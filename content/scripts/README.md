# Script primers

The primer prepares a learner to decode writing before sentence lessons. Each unit introduces four to eight symbols, asks learners to recognise them in both directions, and ends with a reading made from the accumulated inventory. The units run in array order. The same symbol can recur in examples; new symbols can appear in examples as preview material. Only the reading drill is evidence that the learner has seen every constituent. An audio prompt in this file describes a future recording. The data alone cannot establish pronunciation, hearing, or handwriting mastery.

## Data and review

Each language has `primer.json` and a source note. The root declares its ISO language, schema `version: 1`, direction (`ltr` or `rtl`), transliteration system, `source_refs` and units. Each reference has id, URL, checked date and claim tag. Original pedagogical judgments are [I] unless a source note explicitly labels the fact [V] or [V-doc]. A source note links the exact writing system, authoring and frequency evidence and records the reuse terms for any optional stroke-order reference. Only links are stored for strokes.

| Field | Meaning |
|---|---|
| Unit id, title, symbols | Stable unit key, learner-facing description and ordered inventory. A symbol id is unique within the primer. |
| Symbol forms, name | NFC display spellings or valid component forms, and the writing-system name or syllable label. A letter can include upper/lower forms. |
| Symbol romanisation, system, ipa, hint | Transliteration or indexed sound reading, named convention, broad IPA and teaching guidance. Silent/variable signs name their function explicitly; a romanisation string is not an audio transcript. |
| Symbol examples | Two or three independently useful word records with `word`, English `meaning`, `reading` and `evidence`. The intended script symbol should occur in the word/reading in the specified context. Particles with one attested standalone headword may have examples with distinct contexts; strict qualification still reports the shortfall in distinct words. |
| Example evidence | `source` is `c1-lemma`, `c1-form` or `a1-map`. `entry` is the exact source spelling. C1 examples carry their rank and may additionally name the observed lemma; they must match a private lemma/form-to-rank join. A1 exceptions identify the exact checked frequency-plan section. |
| Unit drills | `symbol-to-sound` and `sound-to-symbol` for each symbol. Each drill declares a target symbol id, prompt and answer. Give enough context to distinguish a homophone, indicate register/position, and distinguish script phases where appropriate. |
| Unit reading | `text`, a phonetic `reading`, English `meaning`, and ordered `tokens`, each carrying an earlier or current `id` and one exact `form` declared for that symbol. Concatenation normalized to NFC must match the displayed reading (spaces are permitted between words). For Hangul this permits conjoining jamo to compose into syllable blocks. |
| Script fields | Arabic declares RTL plus joining behaviour for each letter and its isolated/final/initial/medial display forms where available. Devanagari names dependent vowel signs (matras) and conjunct mechanics. Chinese indicates tone behaviour on each symbol and separates Hanyu Pinyin units from character units. |

## Eligibility

[V-doc] Use the C1 private top-band build or vocabulary explicitly present in the pinned A1 frequency plan; keep original examples small. Our default maximum C1 rank of 2,000 covers the first two Foundation level cutoffs, subject to any lower language-specific constraints identified in the source note. Source aggregates measure dictionary frequencies and do not guarantee age suitability or comprehension. The build inputs and any source corpora stay outside Git. A primer can preserve an individually documented missing or inapplicable case in an explicitly incomplete draft. Such a case does not pass the strict release audit.

## Replay

Run `python3 -m unittest discover -s content/scripts/tools/tests -v` first. To check a primer against a private source tree, run `python3 content/scripts/tools/validate_primer.py content/scripts/<code>/primer.json --lexicon /path/to/<code> --frequency-plan /path/to/frequency/<code>.md`. Pass `--strict` to require distinct qualifying words for every symbol and reject reported content holds. Read each language's source note before using the material with learners.
