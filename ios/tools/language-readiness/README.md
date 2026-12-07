# Language readiness measurements

These are the scripts and raw results behind `docs/language-expansion.md`.

- `run_whisper.py` and `run_mms.py` run speech recognition on a FLEURS sample. The model names
  and paths are arguments.
- `fleurs_table.py` scores word and character error rates.
- `select_sample.py` picks the sentence sample.
- `yt_search.py` and `yt_sample.py` sample YouTube search pages.
- `score_languages.py` builds the readiness tiers.

`results/` holds the per-utterance outputs from the 7 December 2026 run (Lingala and French).

Datasets and model weights are not committed. Download them into a scratch folder, treat them
as untrusted data, and run with `python3 -I`. MMS is CC-BY-NC: use it only for measurement,
never in the product.
