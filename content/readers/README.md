# Graded readers

A file at `<language>/<level>-<slug>.json` holds one newly written Okiri retelling. Each target has eight distinct works at each of three levels. Every answer, question and discussion prompt uses the learner’s target language. Only the contextual glossary meanings use English.

| Field | Meaning |
|---|---|
| `id` | Stable `<language>:<level>:<slug>` matching the path. |
| `language`, `level`, `title` | One of the ten commissioned targets, `A1`, `A2` or `B1`, and an original title in that language. |
| `source` | `work` identifies the specific story in the edition, `author` gives the credited writer or traditional attribution, `edition` names the printed volume, `year` is its publication year, `url` locates the edition, `rights_url` locates its rights record, and `rights` explains why its narrative may be adapted. The source ledger records where the individual story begins and its rights evidence. |
| `paragraphs` | An ordered sequence of original prose paragraphs. Count only the story. A1 uses 120–200 words and short, present-tense sentences, A2 uses 200–350 words, and B1 uses 350–550 words. Apostrophized and hyphenated words count as one, following the Foundation frequency tokenizer. |
| `glossary` | Zero to eight objects. Each has the actual `term` from the narrative and its `meaning_en` in that sentence. |
| `questions` | Four objects with a `prompt`, four distinct target-language `options`, and `answer`, the zero-based index of the sole supported answer. |
| `discussion` | An open question that invites a personal response or interpretation. |

The writer checks the original edition and age/date eligibility of the relevant author, collector or translator and writes a new narrative. An independent source and language reader checks the retelling against the original and idiomatic usage. A second reader checks difficulty, distractors and the discussion prompt. Each level is validated and screened against the privately built C1 lexicon. Aggregate evidence and any resolved findings belong under `docs/codex/C8-reviews/`. The repository contains no private frequency tables.

[V-doc] The full Read specification distinguishes newly authored levels from an author’s verbatim text. These files provide published authoring inputs. Native registration and editorial release remain separate. [Read specification](../../docs/read-and-library-spec.md)

## In the app (Codex integration, C8)

`python3 content/readers/tools/bundle_readers.py` validates every file here and writes
`ios/Okiri/Resources/GradedReaders.json`; `--check` fails when that file is stale. Only the sets named in the
script's `VERIFIED` table are bundled (French and Indonesian, A1 and A2), and a file of any other language or
level is refused. The Read library shows a language's readers only while that language is the learner's active
language (`ReadingLibrary.pieces(for:)`), under the curated pieces, and the reader's footer prints the source
credit and links the source edition. The glossary, the four questions and the discussion prompt are in the
bundle; no screen shows them yet.
