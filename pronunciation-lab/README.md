# pronunciation-lab (`okiri_pron`)

Language-independent pronunciation, tone and rhythm scoring built on CTC speech models (Meta
MMS-1b-all with language adapters), plus the evaluation harness that measures it. Findings,
measured AUCs and the card designs are in [`docs/pronunciation-cadence-mms.md`](../docs/pronunciation-cadence-mms.md).

```
okiri_pron/
  ctc.py        forced alignment (Viterbi) and CTC forward likelihood, pure numpy
  gop.py        goodness of pronunciation: AvgPost, LPR and windowed substitution/deletion GOP-SF
  text.py       normalisation, letter units, syllables, tone marks
  languages.py  per-language orthography facts (tone marks, vowels, confusion classes)
  prosody.py    pitch normalisation, DTW, syllable pitch, tone-target check, nPVI, rhythm
  feedback.py   confidence levels and learner wording
  acoustic.py   MMS backend (torch/transformers) and pYIN F0 (librosa)   [model extra]
  simulate.py   simulated errors for measurement (WORLD vocoder via pyworld) [sim extra]
  api.py        PronunciationScorer: what the speech worker imports
experiments/
  run_eval.py   FLEURS good-vs-simulated-bad evaluation (writes results/eval_<lang>.json)
  analyse.py    AUC tables from the result files
tests/          pytest, pure parts only (no model download)
```

## Use from the speech worker

```python
from okiri_pron.acoustic import MMSBackend
from okiri_pron.api import PronunciationScorer
backend = MMSBackend(model=worker_model, processor=worker_processor)  # share the loaded MMS
scorer = PronunciationScorer(backend)
result = scorer.score(audio_16k_float32, "Ọkọ̀ mi dé", "yo", reference_audio=native_clip)
payload = result.to_dict()   # words, bands, messages, pitch lines, tone check, melody, rhythm
```

`counts_toward_level` is always `False` until a language/contrast passes calibration.

## Tests

```
pip install numpy pytest && python3 -m pytest -q
```

## Licences

MMS-1b-all and MMS-TTS weights are CC-BY-NC 4.0: development and measurement only until Okiri
has a licence or swaps to a commercially usable base. This package's code depends on numpy;
the optional extras are torch (BSD), transformers (Apache-2.0), librosa (ISC) and pyworld
(MIT; WORLD is BSD-3). No GPL code is imported.
