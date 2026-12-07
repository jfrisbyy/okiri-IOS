# Reviewed flag lists for the server lexicon

`ios/tools/build_frequency_resource.py --flags-dir ios/tools/frequency-flags` reads
`<language>/<flag>.txt` here: one lemma per line, `#` starts a comment. The flags are
(vocabulary plan §2.6 and §3.6; migration 0010 `lemmas.flags`):

| File | Meaning |
|---|---|
| `vulgar.txt` | Never taught proactively. Still resolves for tap-to-learn. |
| `name.txt` | A proper name the source lists as a common word. Never taught. |
| `artefact.txt` | A tokeniser artefact. Never taught. (Single letters are flagged automatically for languages that ask for it.) |
| `teaching_hold.txt` | A genre-skewed word: moved down `CONFIG.lexicon.teachingHoldBands` bands in teaching order. |

These are **classification** files: a reviewer marks existing lemmas from the source,
nothing is written from scratch (workplan: no authored target-language text). No list is
committed yet; each language's lists arrive with its review (owner decision pending).
An unknown file name fails the build, so a typo cannot silently drop a review.
