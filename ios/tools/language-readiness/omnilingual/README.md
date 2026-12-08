# Omnilingual ASR vs MMS bake-off

Scripts behind `docs/omnilingual-vs-mms.md`. They compare Meta's Omnilingual ASR CTC models
(Apache-2.0) with MMS-1b-all (CC-BY-NC) on the fixed samples of the earlier studies and on the
new launch languages, on CPU, and test whether Omnilingual's CTC posteriors work with
`pronunciation-lab`'s GOP scorer.

| Script | What it does |
|---|---|
| `fetch_fleurs.py` | Deterministic FLEURS test sample (sha1 order of sentence ids, first recording per id). `--sids-from <old result>` puts the earlier fixed sample first, so it is an exact prefix. |
| `fetch_hf_parquet.py` | The same layout from one Hugging Face parquet file (Nigerian Pidgin, WAXAL Akan/Twi/Pidgin). |
| `import_old_mms.py` | Reuses the earlier MMS hypotheses for the fixed samples, after checking ids and reference texts match exactly. |
| `run_omni_ctc.py` | Omnilingual CTC (fairseq2), greedy decoding, per-utterance timing. |
| `run_mms.py` | MMS-1b-all with a language adapter, same decoding as `../run_mms_multi.py`. |
| `score.py` | WER/CER with the earlier normalisation, 95% bootstrap intervals, real-time factor. |
| `paired_diff.py` | Paired bootstrap of the WER/CER difference between two models on the same utterances. |
| `tables.py` | Markdown tables for the doc from the scored JSON. |
| `dump_posteriors.py` | Saves CTC log-posteriors (Omnilingual folded to a case-free character vocabulary, or MMS). |
| `gop_feasibility.py` | Runs `pronunciation-lab`'s GOP-SF scorer on both models' posteriors with simulated text errors; AUC and word-boundary agreement. |
| `codeswitch_probe.py` | Lingala + French + Lingala synthetic clips: does the recogniser keep the French span? |

`results/`:
- `scores.json`: every model on the same first 40 utterances per set (2 for Patwa);
  `scores_all.json`: every file in full (60 for MMS and the 300M model on the new sets);
- `paired.json`: paired bootstrap of Omnilingual − MMS; `tables.md`: the doc's tables;
- `gop_yo.json`: GOP feasibility on Yoruba; `bench.json`: speed and memory; `codeswitch.json`;
- `raw/`: per-utterance references and hypotheses. Model names starting `okiri_` are local asset
  cards pointing at the official checkpoints (below). References keep their datasets' licences
  (FLEURS CC-BY-4.0; Nigerian Pidgin ASR CC-BY-4.0; WAXAL Akan/Twi CC-BY-4.0 and Pidgin
  CC-BY-SA-4.0; the two Patwa broadcast lines come from a set marked "other").

No audio, no weights, no bytecode.

## Install (CPU, Linux, Python 3.10–3.12)

Keep downloads in their own directories and run every script with `python3 -I`.

```
python3 -m venv venv
venv/bin/pip install omnilingual-asr==0.2.0 --extra-index-url https://download.pytorch.org/whl/cpu
# PyPI's fairseq2n is the CUDA build; the CPU build must match torch 2.8.0:
venv/bin/pip install --force-reinstall --no-deps "fairseq2n==0.6" \
    --extra-index-url https://fair.pkg.atmeta.com/fairseq2/whl/pt2.8.0/cpu
venv/bin/pip install "torchaudio==2.8.0" "pyarrow==21.0.0" "pandas<3" soundfile jiwer \
    --extra-index-url https://download.pytorch.org/whl/cpu
```

Pitfalls met on 8 December 2026: the default install pulls a CUDA `fairseq2n` (import fails on
a CPU torch), a `torchaudio` newer than torch 2.8, and a `pyarrow` that needs NumPy 2 while
fairseq2 pins NumPy 1.26. `run_mms.py` needs a separate venv with `transformers` (MMS was run in
the earlier studies' venv: torch 2.15, transformers 5.27).

## Models

| Model | Download | Size |
|---|---|---|
| `omniASR_CTC_300M_v2` | https://dl.fbaipublicfiles.com/mms/omniASR-CTC-300M-v2.pt | 1.3 GB |
| `omniASR_CTC_1B_v2` | https://dl.fbaipublicfiles.com/mms/omniASR-CTC-1B-v2.pt | 3.9 GB |
| tokenizer (v2) | https://dl.fbaipublicfiles.com/mms/omniASR_tokenizer_written_v2.model | 91 KB |
| `facebook/mms-1b-all` | Hugging Face, plus `adapter.<iso3>.safetensors` per language and `adapter.eng` | 3.9 GB |

### Local asset cards

fairseq2 downloads models named on its built-in cards into `~/.cache/fairseq2/assets`. To use
files already downloaded into a scratch folder, put a card in a directory and point
`FAIRSEQ2_USER_ASSET_DIR` at it:

```yaml
name: okiri_tokenizer_written_v2
tokenizer_family: char_tokenizer
tokenizer: file:///ABS/PATH/omniASR_tokenizer_written_v2.model
---
name: okiri_omniASR_CTC_1B_v2
model_family: wav2vec2_asr
model_arch: 1b_v2
checkpoint: file:///ABS/PATH/omniASR-CTC-1B-v2.pt
tokenizer_ref: okiri_tokenizer_written_v2
```

(`300m_v2` for the 300M model.) The official card names (`omniASR_CTC_1B_v2`) also work and
download on first use.

## Reproduce

```
W=scratch/data; R=results/raw
python3 -I fetch_fleurs.py sw_ke 60 $W/fleurs --sids-from ../results/african/mms_swh.json   # likewise ln_cd, ha_ng, zu_za, yo_ng, so_so, kea_cv
python3 -I fetch_fleurs.py fr_fr 60 $W/fleurs --sids-from ../results/mms_fr.json
python3 -I fetch_fleurs.py ceb_ph 60 $W/fleurs                                              # likewise fil_ph, ca_es
python3 -I fetch_hf_parquet.py https://huggingface.co/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0/resolve/main/data/test-00000-of-00001-16c049b6814bb7ff.parquet \
    scratch/dl_pcm $W/hf pcm_nigpidgin 60 --text sentence --id filename
python3 -I fetch_hf_parquet.py https://huggingface.co/datasets/google/WaxalNLP/resolve/main/data/ASR/aka/aka-test-00000.parquet \
    scratch/dl_aka $W/hf aka_waxal 60 --text transcription --id id
#   (WAXAL twi_tts and pcm_tts test files likewise, with --text text --id id)
python3 -I import_old_mms.py ../results/african/mms_swh.json $W/fleurs/sw_ke $R             # each fixed sample
FAIRSEQ2_USER_ASSET_DIR=cards python3 -I run_omni_ctc.py okiri_omniASR_CTC_1B_v2 $R $W/fleurs/sw_ke ... --limit 40 --tag omni1b --dtype bf16
python3 -I run_mms.py models/mms $R $W/fleurs/ceb_ph:ceb $W/fleurs/fil_ph:tgl ...
python3 -I score.py results/scores.json $R/*.json --limit 40
python3 -I paired_diff.py results/paired.json $R
python3 -I tables.py results/scores.json results/paired.json > results/tables.md
# GOP feasibility (Yoruba)
FAIRSEQ2_USER_ASSET_DIR=cards python3 -I dump_posteriors.py omni okiri_omniASR_CTC_1B_v2 $W/fleurs/yo_ng post/omni1b_yo --n 30 --latin
python3 -I dump_posteriors.py mms models/mms:yor $W/fleurs/yo_ng post/mms_yo --n 30
python3 -I -B gop_feasibility.py ../../../../pronunciation-lab yo post/mms_yo post/omni1b_yo --out results/gop_yo.json
```

Precision: the 1B runs used `--dtype bf16` (the package's default inference type); fp32 and
bf16 gave identical transcripts on 10 Swahili utterances.

Threads: `--threads 2` by default. On a shared 4-core machine, 4 OpenMP threads competing with
other processes ran many times slower than 2.

## Licences

Omnilingual ASR code and models: Apache-2.0. MMS-1b-all: CC-BY-NC-4.0, measurement only.
Test data: FLEURS CC-BY-4.0; Nigerian Pidgin ASR 1.0 CC-BY-4.0; WAXAL Akan CC-BY-4.0, WAXAL
Nigerian Pidgin TTS CC-BY-SA-4.0. No audio is committed; only reference transcripts in `results/raw/`.
