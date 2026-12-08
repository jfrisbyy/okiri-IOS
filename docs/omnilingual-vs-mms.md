# Omnilingual ASR vs MMS: what Meta's Apache-2.0 model unlocks for Okiri

**Status:** measurement for owner review, 8 December 2026. Nothing in the app or the backend
changes. Scripts and per-utterance results: `ios/tools/language-readiness/omnilingual/`.

**It answers:** `language-opportunity-research.md` found that Meta's **Omnilingual ASR** is
Apache-2.0 and covers almost every candidate language, and asked for it to be re-measured on
Okiri's own fixed samples before anyone relies on Meta's published numbers. This is that
re-measurement, against **MMS-1b-all**, which Okiri uses today under the pre-commercial
exception (CC-BY-NC).

**It builds on:**
- `african-languages.md` and `ios/tools/language-readiness/` (MMS WER on 40 fixed FLEURS
  utterances per language: Lingala 11.6%, Swahili 13.9%, Hausa 24.7%, Zulu 33.3%, Yoruba 53.8%);
- `language-expansion.md` §3.2 (the 40-utterance French sample of the Lingala study, MMS 10.8%);
- `pronunciation-cadence-mms.md` and `pronunciation-lab/` (GOP-SF scoring on MMS posteriors);
- `speech-worker.md` (how MMS is served: batch captions, chunked live recognition, alignment);
- `language-opportunity-research.md` (the new launch candidates).

**Evidence tags.**
- **[M]** measured here; the numbers come from `results/scores.json`, `paired.json`,
  `gop_yo.json`, `bench.json` and `codeswitch.json` in the tools folder.
- **[V]** read on a primary page today; the key in brackets (for example **[V S2]**) points to §10.
- **[V-doc]** measured or verified in an earlier Okiri study (the file is named); not re-read today.
- **[I]** inferred: judgement or an estimate.

---

## 0. Summary

**1. Omnilingual's CTC 1B model is as accurate as MMS on clean read speech, more accurate where
MMS is weak, and it is commercially usable. It can replace MMS for captions and for
pronunciation scoring, language by language, after Okiri's own real-speech check.** [M, V]

- **Licence.** Code and weights are Apache-2.0 on GitHub, PyPI and every Hugging Face model card
  [V S1, S2, S3, S4]. MMS-1b-all is CC-BY-NC-4.0 [V S9]. Nothing in Omnilingual's licence stops
  Okiri charging for a product built on it.
- **Accuracy, same audio, same scoring** (40 utterances per test set; WER, lower is better)
  [M]:
  - **On a par with MMS** (paired difference within ±1.5 points, interval spans zero):
    Swahili 12.7 vs 13.9, Hausa 24.2 vs 24.7, French 10.1 vs 10.8, Kabuverdianu 16.7 vs 16.6,
    Cebuano 14.6 vs 13.2, Filipino 11.4 vs 12.4, Catalan 10.1 vs 9.6.
  - **Better than MMS:** Zulu 28.4 vs 33.3, Somali 36.3 vs 42.4, Yoruba 48.6 vs 53.8,
    Nigerian Pidgin 39.3 vs 52.3 and 38.1 vs 49.9 (two test sets), Twi 44.8 vs 49.1,
    spontaneous Akan (Fante) 50.2 vs 57.1, and Jamaican Patwa broadcast speech 26.6 vs 42.2
    (only 2 clips).
  - **Worse than MMS:** Lingala 15.9 vs 11.6 (+4.3, interval +1.8 to +7.0). Lingala is the one
    language where MMS's dedicated adapter still wins clearly.
- **The 300M model is not good enough.** It is 2–9 WER points worse than MMS on every FLEURS
  set (French 19.1 vs 10.8, Catalan 18.7 vs 9.6) and only draws level on the hardest sets
  (Akan, Pidgin read by WAXAL) [M]. It is not a cheap substitute.
- **One model, no language id.** The CTC models take no language code: one 1B model transcribes
  every language here, and the language-specific MMS adapters disappear [V S1; M].
- **Pronunciation.** Omnilingual's CTC head gives frame-level character posteriors (20 ms
  frames, NFC letters, tone marks as separate symbols), so `pronunciation-lab`'s GOP-SF scorer
  runs on it unchanged after a case-folding step. On Yoruba it catches wrong letters (AUC 0.96),
  wrong vowels (0.97) and wrong tone marks (0.81) as well as MMS does (0.96, 0.97, 0.79), with
  fewer false alarms on native words (11% vs 19%); word boundaries agree with MMS's within 20 ms
  (median) [M].
- **Speed on CPU.** The 1B model runs at the same speed as MMS (both are 1B-parameter
  wav2vec 2.0 models): real-time factor 0.28 in bf16 and 0.60 in fp32 with 2 threads, against
  MMS 0.24 and 0.53. The 300M model is twice as fast (0.13 in bf16). bf16 gave the same
  transcripts as fp32 and was about 2× faster on this CPU [M].

**2. What it unlocks** (§6) [I unless tagged]:
- **Commercial captions and chunked learner transcription** for every language Okiri now runs on
  MMS (Lingala, Haitian Creole, Swahili alignment), without the CC-BY-NC exception, on one model.
- **Pronunciation scoring that can ship:** the GOP-SF pipeline, the "native says it" forced
  alignment and the tone check can move to a licence that allows sale.
- **Fine-tuning on Okiri's own data is allowed**, and so is shipping the result. That is the
  lasting asset the MMS plan wanted, now with a commercial base [V S1].
- **Coverage with measured numbers** for the launch candidates with no vendor: Nigerian Pidgin
  (`pcm`), Akan/Twi (`aka`), Jamaican Patwa (`jam`), and better numbers than MMS for Somali,
  Zulu and Yoruba.

**3. Recommendations** (§7) [I]:
- **Adopt `omniASR_CTC_1B_v2` as the base model of the speech worker** for every language that
  has no vendor route. Keep MMS only for Lingala captions until an Omnilingual fine-tune on
  Okiri's Lingala data beats it, and only while Okiri is pre-commercial.
- **Use vendors where they exist** (Swahili, Tagalog/Filipino, Catalan, Somali: ElevenLabs
  Scribe and others [V-doc launch-languages, language-opportunity-research]); keep Omnilingual
  as the self-hosted fallback and for forced alignment and GOP in every language. Vendor
  accuracy was not measured here; compare on the same samples before committing.
- **Do not use the 300M model** for accuracy-sensitive work; consider it only for an on-device
  experiment.
- **Budget a GPU** for live chunked recognition; batch captioning works on CPU.
- **Real-speech checks are still required** before launch for Patwa, Pidgin and Akan: the test
  sets here are mostly read speech, and Patwa has only 2 clips.

---

## 1. What was compared

| | MMS-1b-all | Omnilingual CTC 300M v2 | Omnilingual CTC 1B v2 |
|---|---|---|---|
| Release | 2023 | December 2025 update [V S1] | December 2025 update [V S1] |
| Identifier used | `facebook/mms-1b-all` (Hub sha `3d33597`) + `adapter.<iso3>` | `omniASR_CTC_300M_v2` | `omniASR_CTC_1B_v2` |
| Download | Hugging Face [V S9] | `dl.fbaipublicfiles.com/mms/omniASR-CTC-300M-v2.pt` [V S1] | `dl.fbaipublicfiles.com/mms/omniASR-CTC-1B-v2.pt` [V S1] |
| Parameters | about 1B | 325,494,996 [V S1] | 975,065,300 [V S1] |
| Checkpoint | 3.9 GB + about 9 MB per language adapter [M] | 1.30 GB (fp32) [M] | 3.90 GB (fp32) [M] |
| Language input | one adapter per language, chosen in advance | none (one model for all) | none |
| Output | lower-case letters of the adapter's vocabulary | lower-case, no punctuation (observed) [M]; 10,288-symbol character vocabulary, all scripts [M] | same |
| Licence | **CC-BY-NC-4.0** [V S9] | **Apache-2.0** [V S2, S3, S4] | **Apache-2.0** |
| Framework | transformers | fairseq2 0.6 (MIT) [V S3] | same |

The repository was at commit `81f51e2` (8 December 2026); the package was `omnilingual-asr`
0.2.0 from PyPI [V S3]. The Hugging Face model cards for the v1 checkpoints
(`facebook/omniASR-CTC-1B` and the others) also state `license: apache-2.0` [V S4]. The v2
checkpoints are on Meta's download server only; the GitHub README and LICENSE cover them [V S1, S2].

**Not measured:**
- **The LLM-ASR variant** (`omniASR_LLM_300M_v2`: 1.63B parameters, 6.5 GB checkpoint, beam
  search, optional language id). Loading it on this shared 16 GB machine was killed for lack of
  memory, while other agents' jobs were running [M]. Meta's own table puts it about 90× slower
  than the CTC 300M on a GPU [V S1], so it is a GPU-only option [I]. Its accuracy is the main
  open question (§9): Meta reports the LLM-ASR models are clearly better than CTC at the same
  size (for example FLEURS-81 CER 6.6 for LLM 1B vs 8.6 for CTC 1B) [V S5].
- **The 3B and 7B CTC models**: 12 GB and 25 GB checkpoints; GPU only [V S1; I].

### 1.1 Install on CPU (the steps that worked)

```
python3 -m venv venv
venv/bin/pip install omnilingual-asr==0.2.0 --extra-index-url https://download.pytorch.org/whl/cpu
venv/bin/pip install --force-reinstall --no-deps "fairseq2n==0.6" \
    --extra-index-url https://fair.pkg.atmeta.com/fairseq2/whl/pt2.8.0/cpu
venv/bin/pip install "torchaudio==2.8.0" "pyarrow==21.0.0" "pandas<3" soundfile jiwer \
    --extra-index-url https://download.pytorch.org/whl/cpu
```

Three things broke the plain `pip install` [M]:
1. PyPI's `fairseq2n` is the CUDA build; it refuses to import with a CPU torch. The CPU wheel
   comes from fairseq2's own index, pinned to torch 2.8.0 [V S8].
2. pip picked a `torchaudio` (2.11) that does not match torch 2.8.
3. pip picked a `pyarrow` that needs NumPy 2, while fairseq2 pins NumPy 1.26.

The models are referenced through fairseq2 "asset cards". To use files already downloaded, a
small YAML card with `file://` paths is placed in a folder named by `FAIRSEQ2_USER_ASSET_DIR`
(tools README). Loading with `mmap=True` was needed: without it, loading the 1B checkpoint was
killed for lack of memory on this machine [M].

---

## 2. Method

- **Same audio, same scoring as before.** The eight fixed samples of the earlier studies are
  reproduced exactly: `fetch_fleurs.py --sids-from <earlier result>` puts the earlier sentence
  ids first, and `import_old_mms.py` checks that ids and reference texts match before reusing
  the earlier MMS hypotheses (all 8 matched) [M]. Normalisation is the earlier one (NFC, lower
  case, punctuation removed, apostrophes split), WER and CER with jiwer [M].
- **Fixed samples (40 utterances each, FLEURS test):** Lingala, Swahili, Hausa, Zulu, Yoruba,
  French (the Lingala study's sample), Somali and Kabuverdianu (from the African study).
- **New launch languages:**
  - FLEURS test, 60 sampled by the same rule: Cebuano, Filipino, Catalan.
  - **Nigerian Pidgin:** `asr-nigerian-pidgin/nigerian-pidgin-1.0` test split (CC-BY-4.0; read
    sentences, 10 speakers, phone app) [V S11], and the WAXAL Nigerian Pidgin TTS test split
    (Media Trust, CC-BY-SA-4.0, read) [V S12].
  - **Akan:** WAXAL `aka_asr` test (University of Ghana, CC-BY-4.0): **spontaneous** image
    descriptions, mostly Fante spelling [V S12; M]; and WAXAL `twi_tts` test (Twi, read,
    CC-BY-4.0) [V S12].
  - **Jamaican Patwa:** no public test set exists (§3.3). Two broadcast clips with JLU-spelling
    transcripts were the only usable audio [V S13].
  - Twi/Akan is not in FLEURS; Common Voice was not used (its downloads now need an account).
- **Sample size.** All three models are scored on the **same first 40 utterances** of each set
  (2 for Patwa). MMS and the 300M model were also run on 60 for the new sets; those numbers are
  in `scores_all.json` and agree within about 1 WER point [M].
- **Intervals.** 95% bootstrap over utterances (2,000 draws) for each WER and CER. Because every
  model hears the same audio, the **paired** bootstrap of the difference (Omnilingual 1B − MMS)
  is much tighter than the two separate intervals; it is the column to read [M].
- **Decoding.** Greedy CTC for all three models, CPU, no language model. MMS with the
  language's adapter (`tgl` for Filipino, `aka` for both Akan sets). Omnilingual CTC with no
  language input, the package's own audio normalisation [V S1].
- **Precision.** MMS and the 300M model in fp32. The 1B model in bf16 (the package's default
  inference type [V S1]), after a check: fp32 and bf16 gave identical transcripts on 10 Swahili
  utterances [M].
- **Untrusted data.** Every download sat in its own scratch folder; every script ran with
  `python3 -I`. No audio or weights are in the repository.
- **Machine.** 4 vCPU (Intel Xeon, AVX-512 and AMX), 16 GB, no GPU, shared with other agents
  running Swift tests and video renders (load average 7–19 during the runs). Real-time factors
  from the runs are therefore noisy; §4 has a separate bench.

---

## 3. Results

All numbers [M]. 40 utterances per set, the same audio for every model (2 clips for Patwa,
where intervals are not meaningful and are omitted). "1B − MMS" is the paired difference:
negative means Omnilingual 1B makes fewer errors.

#### WER % (95% bootstrap interval)

| Language (test set) | n | MMS-1b-all | Omni CTC 300M v2 | Omni CTC 1B v2 | 1B − MMS (paired 95% CI) |
|---|---|---|---|---|---|
| Lingala (FLEURS) | 40 | 11.6 (9.1–14.3) | 20.6 (17.3–24.0) | 15.9 (12.8–19.3) | +4.3 (+1.8, +7.0) |
| Swahili (FLEURS) | 40 | 13.9 (10.0–18.4) | 19.2 (15.6–22.8) | 12.7 (9.1–16.8) | -1.2 (-3.0, +0.6) |
| Hausa (FLEURS) | 40 | 24.7 (20.4–29.8) | 30.8 (26.4–35.7) | 24.2 (19.0–30.9) | -0.5 (-2.9, +2.4) |
| Zulu (FLEURS) | 40 | 33.3 (28.3–38.2) | 38.0 (32.8–43.2) | 28.4 (24.1–32.7) | -4.8 (-8.9, -1.4) |
| Yoruba (FLEURS) | 40 | 53.8 (47.3–61.4) | 56.2 (50.7–62.4) | 48.6 (43.1–54.7) | -5.2 (-11.7, -0.2) |
| French (FLEURS) | 40 | 10.8 (8.2–13.5) | 19.1 (16.0–22.2) | 10.1 (7.5–12.8) | -0.7 (-2.9, +1.4) |
| Somali (FLEURS) | 40 | 42.4 (37.7–46.7) | 46.7 (42.1–50.7) | 36.3 (31.7–40.7) | -6.1 (-8.8, -3.4) |
| Kabuverdianu (FLEURS) | 40 | 16.6 (14.2–19.2) | 23.7 (20.6–26.7) | 16.7 (14.0–19.5) | +0.1 (-1.9, +2.0) |
| Cebuano (FLEURS) | 40 | 13.2 (10.0–16.5) | 19.9 (17.3–22.5) | 14.6 (12.1–17.3) | +1.4 (-0.7, +3.7) |
| Filipino (FLEURS) | 40 | 12.4 (9.6–15.3) | 18.8 (15.4–22.2) | 11.4 (8.6–14.4) | -1.0 (-2.4, +0.5) |
| Catalan (FLEURS) | 40 | 9.6 (7.6–11.7) | 18.7 (15.4–22.1) | 10.1 (8.3–11.9) | +0.5 (-1.0, +2.1) |
| Nigerian Pidgin (NP-ASR 1.0, read) | 40 | 52.3 (47.3–57.2) | 56.8 (50.4–62.9) | 39.3 (33.9–44.6) | -13.0 (-17.9, -8.1) |
| Nigerian Pidgin (WAXAL TTS, read) | 40 | 49.9 (43.1–57.3) | 49.9 (41.4–59.1) | 38.1 (30.2–47.7) | -11.8 (-15.8, -7.7) |
| Twi (WAXAL TTS, read) | 40 | 49.1 (44.4–54.3) | 52.7 (48.5–57.3) | 44.8 (39.8–49.7) | -4.3 (-9.0, -0.1) |
| Akan/Fante (WAXAL ASR, spontaneous) | 40 | 57.1 (53.4–61.0) | 56.2 (52.3–60.3) | 50.2 (45.9–54.7) | -6.8 (-10.6, -3.4) |
| Jamaican Patwa (2 broadcast clips) | 2 | 42.2 | 40.6 | 26.6 | -15.6 |

#### CER % (95% bootstrap interval)

| Language (test set) | MMS-1b-all | Omni CTC 300M v2 | Omni CTC 1B v2 | 1B − MMS (paired 95% CI) | Meta's published CER (7B LLM-ASR, Meta's test sets; not comparable) |
|---|---|---|---|---|---|
| Lingala (FLEURS) | 3.4 (2.7–4.2) | 6.3 (5.1–7.7) | 4.6 (3.6–5.7) | +1.1 (+0.3, +2.0) | lin_Latn 3.9 |
| Swahili (FLEURS) | 3.7 (2.5–5.2) | 4.9 (3.7–6.2) | 3.4 (2.1–4.9) | -0.3 (-0.8, +0.1) | swh_Latn 2.8 |
| Hausa (FLEURS) | 7.9 (5.1–11.7) | 9.5 (6.8–12.7) | 7.8 (4.6–12.1) | -0.1 (-0.9, +0.8) | hau_Latn 3.5 |
| Zulu (FLEURS) | 6.7 (5.4–7.9) | 7.0 (5.8–8.2) | 5.5 (4.4–6.6) | -1.2 (-2.0, -0.4) | zul_Latn 17.9 |
| Yoruba (FLEURS) | 17.8 (14.7–21.4) | 16.7 (14.6–19.2) | 15.1 (13.0–17.6) | -2.7 (-5.4, -0.6) | yor_Latn 9.0 |
| French (FLEURS) | 3.4 (2.4–4.6) | 5.8 (4.9–6.7) | 2.9 (2.0–3.8) | -0.6 (-1.4, +0.1) | fra_Latn 2.2 |
| Somali (FLEURS) | 12.3 (10.5–14.1) | 13.3 (11.2–15.4) | 10.2 (8.6–11.8) | -2.1 (-3.0, -1.3) | som_Latn 6.1 |
| Kabuverdianu (FLEURS) | 4.5 (3.6–5.4) | 6.3 (5.2–7.5) | 4.8 (3.8–5.9) | +0.3 (-0.3, +1.0) | kea_Latn 3.6 |
| Cebuano (FLEURS) | 4.2 (2.7–5.8) | 5.4 (4.3–6.6) | 4.2 (3.0–5.4) | +0.0 (-0.7, +0.6) | ceb_Latn 2.0 |
| Filipino (FLEURS) | 3.0 (2.2–3.9) | 4.4 (3.5–5.5) | 2.9 (2.1–3.7) | -0.2 (-0.8, +0.4) | fil_Latn 1.6 |
| Catalan (FLEURS) | 2.6 (2.0–3.4) | 5.1 (4.0–6.5) | 3.2 (2.3–4.3) | +0.6 (-0.1, +1.6) | cat_Latn 1.4 |
| Nigerian Pidgin (NP-ASR 1.0, read) | 19.8 (17.7–21.9) | 22.5 (19.8–25.5) | 14.9 (12.7–17.0) | -4.9 (-6.7, -3.1) | pcm_Latn 4.6 |
| Nigerian Pidgin (WAXAL TTS, read) | 25.6 (18.8–33.8) | 25.1 (17.9–34.2) | 20.0 (12.6–29.3) | -5.6 (-7.9, -2.8) | pcm_Latn 4.6 |
| Twi (WAXAL TTS, read) | 15.3 (13.1–17.6) | 15.2 (13.5–17.0) | 13.1 (11.2–15.1) | -2.2 (-3.6, -0.9) | twi_Latn 11.9 / aka_Latn 2.5 |
| Akan/Fante (WAXAL ASR, spontaneous) | 20.0 (17.5–23.3) | 18.8 (16.5–22.2) | 17.1 (14.4–20.8) | -2.8 (-3.9, -1.8) | aka_Latn 2.5 / fat_Latn 22.4 |
| Jamaican Patwa (2 broadcast clips) | 14.7 | 14.7 | 11.8 | -2.9 | jam_Latn 0.7 |

#### Real-time factor during the runs (shared, overloaded 4-vCPU machine; see the controlled bench)

MMS rows for the eight fixed samples come from the earlier run on a quieter machine. The 1B model
ran in bf16, MMS and the 300M model in fp32. These columns are not comparable with each other;
§4 has the controlled comparison.

| Language (test set) | audio s | MMS-1b-all | Omni CTC 300M v2 | Omni CTC 1B v2 |
|---|---|---|---|---|
| Lingala (FLEURS) | 753 | 0.34 | 0.26 | 0.76 |
| Swahili (FLEURS) | 572 | 0.37 | 0.36 | 0.80 |
| Hausa (FLEURS) | 845 | 0.37 | 0.46 | 0.37 |
| Zulu (FLEURS) | 672 | 0.39 | 0.50 | 0.52 |
| Yoruba (FLEURS) | 705 | 0.35 | 0.45 | 0.68 |
| French (FLEURS) | 385 | 0.35 | 0.39 | 0.50 |
| Somali (FLEURS) | 596 | 0.35 | 0.46 | 0.41 |
| Kabuverdianu (FLEURS) | 555 | 0.37 | 0.58 | 0.59 |
| Cebuano (FLEURS) | 599 | 1.05 | 0.59 | 0.70 |
| Filipino (FLEURS) | 759 | 1.11 | 0.41 | 0.38 |
| Catalan (FLEURS) | 511 | 1.03 | 0.42 | 0.37 |
| Nigerian Pidgin (NP-ASR 1.0, read) | 300 | 1.52 | 0.68 | 0.47 |
| Nigerian Pidgin (WAXAL TTS, read) | 433 | 1.54 | 0.70 | 0.32 |
| Twi (WAXAL TTS, read) | 541 | 1.87 | 0.54 | 0.67 |
| Akan/Fante (WAXAL ASR, spontaneous) | 817 | 1.15 | 0.69 | 0.70 |
| Jamaican Patwa (2 broadcast clips) | 21 | 0.52 | 0.70 | 1.17 |

### 3.1 Reading the results

- **On clean read speech in well-resourced languages the two are equivalent.** Swahili, Hausa,
  French, Kabuverdianu, Cebuano, Filipino and Catalan all sit within about 1.5 WER points, with
  paired intervals spanning zero [M].
- **Where MMS struggles, Omnilingual 1B is better, consistently.** Zulu −4.8, Somali −6.1,
  Yoruba −5.2, Pidgin −13.0 and −11.8, Twi −4.3, Akan −6.8 WER points; every paired interval
  excludes zero [M]. These are the agglutinative, tonal, creole and spontaneous sets.
- **Lingala is the exception**: +4.3 WER (+1.1 CER) worse than MMS, interval clear of zero.
  MMS was trained on FLEURS train data [V-doc african-languages] and, for Lingala, Bible
  readings [I]; Omnilingual reports 168 training hours for Lingala [V S6].
- **Yoruba keeps its tone marks** in both models' output (for example *ọkọ̀*, *àwọn*), so the
  Yoruba numbers are for full orthography, not stripped text [M].
- **Patwa output is already in JLU spelling.** On the broadcast clip "Piipl waa gwaan. Dis a
  Kadeyne Marshall an mi a go gi yu di Nyuuz Ron Dong ina Jamiekan", the 1B model wrote
  "piipl waa gwaan dis a kadiin maashal an me-go gi yu di nyuuz ron dong iina jamiekan" [M].
  Two clips are not a measurement; they show the model handles real broadcast Patwa in the
  orthography the research doc expected (JLU, from Bible training) [I].
- **Pidgin errors are mostly spelling.** Neither reference set follows one orthography
  ("dey"/"they", "di"/"the", "pipo"/"people"), and both models write their own variants, so WER
  overstates the problem. CER (14.9% for Omni 1B) is the better guide [M, I]. One WAXAL
  reference does not match its audio (a reading about a flower against audio about the moon);
  it costs every model equally [M].
- **Published Omnilingual CERs are optimistic for Okiri's use.** Meta's per-language table is
  for the 7B LLM-ASR model on Meta's own test splits [V S6]. Our 1B CTC CERs are 1.5–3× higher
  for most languages (Hausa 7.8 vs 3.5, Pidgin 14.9 vs 4.6, Akan 17.1 vs 2.5), and lower for
  Zulu (5.5 vs 17.9) [M, V S6]. The 2.5 for Akan and 0.7 for Patwa should not be planned on.
- **FLEURS is in Omnilingual's training data, as it is in MMS's** [V S5; V-doc african-languages].
  The test split is held out, but read Wikipedia sentences flatter both models. Meta also
  trained on "publicly available speech recordings paired with transcriptions" without listing
  them [V S5], so the Pidgin and WAXAL sets may overlap its training data [I].

### 3.2 Per-language summary

| Language | Best on our data | Omni 1B vs MMS (WER) | Usable for captions? [I] |
|---|---|---|---|
| Lingala | MMS | worse (+4.3) | MMS now; Omnilingual after a fine-tune on Okiri data |
| Swahili | tie | −1.2 (n.s.) | yes (vendors also cover it) |
| Hausa | tie | −0.5 (n.s.) | yes, with correction |
| Zulu | Omnilingual | −4.8 | yes, with correction |
| Yoruba | Omnilingual | −5.2 | not yet (48.6% WER) |
| French | tie | −0.7 (n.s.) | vendors |
| Somali | Omnilingual | −6.1 | weak (36%); vendors first |
| Kabuverdianu | tie | +0.1 (n.s.) | yes |
| Cebuano | tie | +1.4 (n.s.) | yes |
| Filipino | tie | −1.0 (n.s.) | vendors first |
| Catalan | tie | +0.5 (n.s.) | vendors first |
| Nigerian Pidgin | Omnilingual | −13.0 / −11.8 | with a spelling normaliser; CER 15% |
| Twi (read) | Omnilingual | −4.3 | weak (45%) |
| Akan/Fante (spontaneous) | Omnilingual | −6.8 | weak (50%) |
| Jamaican Patwa | Omnilingual (2 clips) | −15.6 | unknown: no test set |

n.s.: the paired 95% interval includes zero.

### 3.3 Public test audio for the new languages

| Language | What exists | Used? |
|---|---|---|
| Cebuano, Filipino, Catalan, Somali, Kabuverdianu | FLEURS test [V S10] | yes |
| Twi / Akan | Not in FLEURS. WAXAL `aka_asr` (spontaneous, 1,522 test rows) and `twi_tts` / `fat_tts` (read) [V S12]. UGSpeechData, Farmerline and other Akan sets on Hugging Face are gated (sign-in) [V] | WAXAL `aka_asr`, `twi_tts` |
| Nigerian Pidgin | `asr-nigerian-pidgin/nigerian-pidgin-1.0` (CC-BY-4.0, 892 test) [V S11]; WAXAL `pcm_tts` (204 test) [V S12]; NaijaVoices is CC-BY-NC-SA and in Omnilingual's training data [V S5] | first two |
| **Jamaican Patwa** | **No public transcribed speech test set.** Found: (1) `g0d/BroadcastingCommission_Patois_Dataset`, 2 clips of Jamaican Patwa news with JLU transcripts, licence "other" [V S13]; (2) `neddamj/patois-sr`, 1,022 test clips of **song lyrics** (dancehall and reggae, many English songs, truncated transcripts, music under the voice; "MIT" for recordings it cannot own) [V S14]; (3) `shaun3141/jamaican-patwa-whisper`, phone recordings whose file names are phone numbers [V S15]. Only (1) was used; (2) does not measure speech recognition, and (3) was not downloaded | 2 clips only |

---

## 4. Speed, memory and hosting measurements

Controlled bench [M]: the first 10 Swahili utterances (133 s of audio), one model at a time,
2 threads, other agents' jobs still running (load average 4–6 on 4 vCPU). Real-time factor
(RTF) is processing time divided by audio time; lower is faster.

| Model | Precision | RTF (2 threads) | Peak memory (RSS) |
|---|---|---|---|
| MMS-1b-all + `swh` | fp32 | 0.53 | 4.6 GB |
| MMS-1b-all + `swh` | bf16 | 0.24 (9 of 10 transcripts identical to fp32) | – |
| Omnilingual CTC 1B v2 | fp32 | 0.60 | 7.7 GB* |
| Omnilingual CTC 1B v2 | bf16 | **0.28** (10 of 10 identical to fp32) | 6.0 GB* |
| Omnilingual CTC 300M v2 | fp32 | 0.25 | 2.9 GB |
| Omnilingual CTC 300M v2 | bf16 | 0.13 | 2.3 GB |

\* Peak RSS includes pages of the memory-mapped fp32 checkpoint (3.9 GB); the bf16 weights
themselves are about 2 GB [I].

- **Same speed class as MMS.** Both are 1B-parameter wav2vec 2.0 models; switching costs no
  compute [M].
- **bf16 halves the time** on this CPU (it has AVX-512 BF16 and AMX) with no change in output
  [M]. Older CPUs without bf16 support will not see this gain [I].
- **Thread oversubscription is costly.** With 4 threads on the busy machine the 300M model ran at
  RTF 6.9 instead of 0.25 [M]. Pin inference threads to cores that are actually free.
- Meta's GPU figures: CTC 1B about 3 GiB of GPU memory and RTF 0.002 on an A100 (bf16, batch 1,
  30 s); CTC 300M about 2 GiB and 0.001 [V S1].
- Input length: the CTC and LLM models accept at most 40 s per call [V S1]. The speech worker
  already cuts audio into windows of 30 s or less [V-doc speech-worker].

**Code-switching probe** [M]: five synthetic clips (Lingala sentence, French sentence, next
Lingala sentence). Both models wrote most of the French span: MMS because its Lingala alphabet
covers French letters, Omnilingual because it has no language input. Full-clip CER was 11.6% for
MMS (`lin`) and 22.0% for Omnilingual 1B; Omnilingual dropped most of the French in 1 of 5 clips
and wrote French accents better in the others. No code-switching advantage either way on this
small probe; the speech worker's text-evidence span detector is still needed [I].

---

## 5. Pronunciation: can Omnilingual replace MMS under the GOP scorer?

**Yes, on the evidence of one language.** On 30 Yoruba sentences, `pronunciation-lab`'s GOP-SF
scorer, unchanged, separates correct from changed words as well on Omnilingual 1B posteriors as
on MMS posteriors, with fewer false alarms on native speech [M].

What was checked [M]:
- **Frame-level posteriors exist.** The CTC head returns logits per 20 ms frame over a
  10,288-symbol character vocabulary (blank is index 0, the word separator is a space). A 5 s
  clip gives 249 frames, the same frame rate as MMS [M].
- **Characters, not sub-words.** Tokens are single characters; NFC precomposed letters (*é*,
  *ọ*) are single symbols and a tone mark without a precomposed form is a separate symbol
  (Yoruba *ọ̀* = *ọ* + U+0300), exactly as `pronunciation-lab` expects from MMS [M].
- **Case and punctuation are in the vocabulary.** Upper- and lower-case letters are separate
  symbols. `dump_posteriors.py` folds each letter's two cases together (log-sum-exp) and maps the
  space to `|`, which leaves `okiri_pron` unchanged [M].
- **Forced alignment and word timing.** CTC Viterbi alignment of the reference text works on
  Omnilingual posteriors. Word boundaries agree with MMS's: median difference 20 ms (one frame),
  90th percentile 40 ms, 99.6% within 100 ms over 1,484 boundaries [M]. (This is agreement
  between two models, not accuracy against hand-marked times.)
- **Vocabulary size matters for speed.** With all 10,018 folded symbols the scorer did not finish
  in 30 minutes, because it loops over the vocabulary for each scored letter; restricted to the
  482 Latin-script symbols (`dump_posteriors.py --latin`) it took a few minutes [M]. A
  production backend should hand the scorer the target script's symbols only [I].

Method: the same simulated text-side errors as `pronunciation-lab/experiments/run_eval.py`
(wrong letter, wrong vowel, wrong tone mark, wrong word; per-sentence seeds) on 30 Yoruba
FLEURS test sentences without digits, scored with `okiri_pron.gop` unchanged, for MMS (`yor`
adapter) and Omnilingual CTC 1B (fp32). AUC is P(good word scores higher than the changed
word). The MMS line reproduces `pronunciation-cadence-mms.md` (letter 0.95, tone 0.84, native
false alarms 23% on FLEURS dev) closely [M, V-doc].

| Simulated error (Yoruba, 30 sentences) | MMS-1b-all `yor` | Omnilingual CTC 1B v2 | pairs |
|---|---|---|---|
| Wrong letter | 0.96 (0.93–0.99) | 0.96 (0.91–0.99) | 60 |
| Wrong vowel | 0.97 (0.93–1.00) | 0.97 (0.93–1.00) | 30 |
| Wrong tone mark | 0.79 (0.71–0.87) | 0.81 (0.73–0.88) | 60 |
| Wrong word | 1.00 | 1.00 | 30 |
| Native words flagged (GOP-SF < −3) | 19.0% of 742 | **10.8%** of 742 | – |

AUC with 95% bootstrap intervals [M]. Lower false alarms matter most: in
`pronunciation-cadence-mms.md`, Yoruba's 23% native false-alarm rate was the main weakness, and it
was blamed on inconsistent FLEURS diacritics; Omnilingual roughly halves it on the same kind of
data [M, V-doc].

Not checked: the audio-side tests (pitch flattening, compressed range, rhythm) and the French
phone path. The pitch and rhythm measures use pYIN and a native reference, not the recogniser;
only their GOP part would change [I].

---

## 6. What Omnilingual unlocks

1. **A commercial path for everything the speech worker does today** [I, on M].
   `speech-worker.md` builds captions, chunked recognition, forced alignment and code-switch
   spans on MMS under the pre-commercial exception. The same pipeline (CTC log-posteriors at
   20 ms, greedy decoding, Viterbi alignment) runs on Omnilingual's CTC output. Accuracy is equal
   or better in 15 of the 16 measured sets (Lingala is the exception). The switch is a backend
   change, as `pronunciation-cadence-mms.md` §1 planned.
2. **Pronunciation scoring that can be sold.** GOP-SF, tone checks and "native says it"
   alignment move to an Apache-2.0 model with the same detection power as MMS on Yoruba
   (letter AUC 0.96, tone 0.81) and fewer native false alarms (11% vs 19%) [M].
3. **Fine-tuning on Okiri's own data, and shipping it.** Apache-2.0 allows derivative weights
   for commercial use [V S2]; Meta publishes fine-tuning recipes [V S1]. This is the "own-model
   path" of `african-languages.md` §5.1 with a commercial base. Lingala (where MMS still wins)
   is the first candidate: the correction flywheel in `speech-worker.md` produces exactly the
   data a fine-tune needs [I].
4. **New launch languages with a measured recogniser:**
   - **Nigerian Pidgin** (`pcm`): CER 14.9% on read speech, 5 points better than MMS [M]; no
     vendor lists it [V-doc language-opportunity-research]. Needs a spelling normaliser
     (Naija ↔ English spellings) for display and grading [I].
   - **Akan/Twi** (`aka`): CER 13.1% (Twi read) and 17.1% (Fante spontaneous) [M]. Weak for
     captions without correction, adequate for alignment and pronunciation references [I].
   - **Jamaican Patwa** (`jam`): handles broadcast Patwa in JLU spelling on 2 clips [M]. MMS
     has a `jam` adapter too, but CC-BY-NC [V S9]. A JLU → informal-spelling converter is needed
     for display, as the research doc predicted [I].
   - Better than MMS for **Somali, Zulu and Yoruba**, three languages that `african-languages.md`
     marked down for weak ASR [M].
5. **One model for every language.** No adapter to load or swap per request, and memory does not
   grow with the language count: one loaded model serves a multilingual feed [M, I]. It does
   not, on its own, solve code-switching (§4) [M].
6. **1,600+ languages** in the same model family, so the next long-tail language costs a
   measurement, not a new vendor [V S1].

What it does **not** unlock:
- **Speech synthesis.** Omnilingual is recognition only. TTS still needs ElevenLabs, Azure or an
  own voice (MMS-TTS is also CC-BY-NC) [V-doc african-languages].
- **Punctuation and casing.** The CTC output is lower-case without punctuation [M]; captions
  still need the LLM correction pass the speech worker already has [I].
- **Live recognition on CPU** (§4).

---

## 7. Per-language recommendations

"Vendor" means the commercial routes already chosen in `launch-languages.md` and
`language-opportunity-research.md` [V-doc]. All Omnilingual roles assume `omniASR_CTC_1B_v2`
unless stated. [I] unless tagged.

| Language | Captions (feed, batch) | Chunked learner transcription | Pronunciation (GOP, alignment) | Note |
|---|---|---|---|---|
| **Lingala** | MMS while pre-commercial; then Omnilingual fine-tuned on Okiri data | Omnilingual (GPU) | Omnilingual | Only language where MMS wins (+4.3 WER) |
| **Haitian Creole** (not measured here) | Measure Omnilingual on the CMU sample before switching | same | Omnilingual | MMS 13.1% on CMU [V-doc launch-languages] |
| **Swahili** | Vendor (YouTube, Scribe) | Vendor; Omnilingual fallback | Omnilingual (replaces MMS `swh`) | Tie with MMS |
| **French** | Vendor | Vendor | Phone path (`pronunciation-cadence-mms.md` §5.4); Omnilingual for alignment | Tie with MMS |
| **Hausa, Zulu** | Omnilingual + LLM correction | Omnilingual (GPU) | Omnilingual | Zulu clearly better than MMS |
| **Yoruba** | Not yet (48.6% WER); vendor if any, else Omnilingual + correction + human review | Omnilingual | Omnilingual, with authored tone-marked lines | Better than MMS but still weak |
| **Somali** | Vendor (Scribe "Moderate" [V-doc]); Omnilingual as check | Vendor | Omnilingual | 36% WER: needs correction; better than MMS |
| **Kabuverdianu** | Omnilingual | Omnilingual | Omnilingual | Tie with MMS; Scribe lists it [V-doc] |
| **Tagalog/Filipino, Cebuano, Catalan** | Vendor (Scribe; Cebuano with Omnilingual as check) | Vendor | Omnilingual for alignment and GOP | Ties with MMS |
| **Nigerian Pidgin** | Omnilingual + spelling normaliser + LLM correction | Omnilingual | Omnilingual on authored lines | No vendor; best measured model |
| **Akan / Twi** | Omnilingual + correction, reviewed | Omnilingual | Omnilingual | Real speech is hard (50% WER, 17% CER) |
| **Jamaican Patwa** | Omnilingual + JLU → informal converter, after a real-speech test | Omnilingual, plus English ASR for code-switching | Omnilingual on JLU-spelled lines | 2 clips only |

---

## 8. Hosting implications

- **CPU is enough for batch captions** [M, I]. At RTF about 0.28 (1B, bf16, 2 threads), one
  4-vCPU machine running two workers transcribes roughly 24 h × 2 / 0.28 ≈ 170 hours of audio a
  day, before silence trimming. The feed's caption volume fits on one or two such machines [I].
- **Live chunked recognition needs a GPU**, as it does with MMS [I]. `speech-worker.md` measured
  1.4 s of compute per 0.5 s chunk for MMS (fp32, 4 threads) [V-doc]. Omnilingual 1B is the same
  size; bf16 halves that, which is still not real-time. A GPU with 16–24 GB (T4/L4 class) holds the
  1B model (about 3 GiB) with room for batching [V S1; I].
- **The 300M model could run live on CPU** (RTF 0.13 in bf16) [M], but it costs 2–9 WER points
  [M]. Only worth it as a fallback when the GPU is unavailable, or after per-language fine-tuning [I].
- **Simpler serving.** One checkpoint (3.9 GB fp32, about 2 GB in bf16 [I]) replaces the MMS base
  plus one adapter per language and the adapter-switching lock [I].
- **A separate runtime image.** fairseq2 0.6 pins torch 2.8.0 and a matching native `fairseq2n`
  build (CPU or CUDA variant from fairseq2's own index); it needs `libsndfile` [V S1, S8; M]. It
  should not share a Python environment with the transformers-based MMS stack [M]. Converting the
  CTC weights to transformers' `Wav2Vec2ForCTC` would remove the fairseq2 dependency; untested [I].
- **Memory-map the checkpoint** (`load_model(..., mmap=True)`): loading the 1B model without it
  was killed for lack of memory on this 16 GB machine while other jobs ran [M].
- **Post-processing.** Output is lower-case without punctuation [M]: captions need the speech
  worker's LLM correction pass for punctuation and casing; Patwa needs JLU → informal spelling;
  Pidgin needs a spelling normaliser [I].
- **Cost against vendors.** ElevenLabs Scribe is USD 0.20 per audio hour [V-doc launch-languages].
  Self-hosting pays for languages no vendor covers (Lingala, Haitian Creole, Pidgin, Akan, Patwa)
  and for pronunciation scoring, which no vendor offers for these languages; for Tier 1 languages
  vendors stay cheaper to run [I].

---

## 9. Open questions

1. **LLM-ASR accuracy on Okiri's samples.** Meta reports LLM-ASR 1B beats CTC 1B by a wide
   margin (FLEURS-81 CER 6.6 vs 8.6) and accepts a language id [V S5]. It is about 90× slower
   [V S1] and needs a GPU to measure [I]. Worth one GPU hour before choosing the production model.
2. **3B and 7B CTC.** CER improves further with size (FLEURS-81: 7.8 at 3B, 7.3 at 7B) [V S5].
   On a GPU the 3B model may be the better trade [I].
3. **Lingala.** Does a short fine-tune of Omnilingual 1B on Lingala (Okiri's corrections, WAXAL
   `lin_asr` [V S12]) beat MMS's 11.6%? This decides whether MMS can be dropped entirely.
4. **Real learner and real-world speech.** Every set here except WAXAL Akan is read speech. The
   decision for Patwa, Pidgin and Akan needs Okiri's own clips (interviews, vox pops, learner
   recordings) with transcripts, as `language-opportunity-research.md` §2.6 proposed.
5. **Haitian Creole** was not re-measured (the CMU sample lives with the launch study); it should
   be, before Haitian Creole moves off MMS.
6. **Training-data overlap.** Meta does not list its "publicly available" recordings [V S5].
   Whether the Pidgin and WAXAL test sets were seen in training is unknown [I].
7. **GOP on more languages and on real learner errors.** One language and simulated errors are a
   feasibility result, not a calibration (D8 in `pronunciation-cadence-mms.md` still applies).
8. **Dependencies.** fairseq2 is MIT and pins torch 2.8 [V S3, S8]; the package also lists
   `kenlm` (LGPL [I]), which the inference code does not import [M]. Before shipping, either pin the
   fairseq2 stack in its own container or convert the CTC weights to a transformers
   `Wav2Vec2ForCTC` (the architecture is wav2vec 2.0 [V S5]; the conversion is untested) [I].
9. **On-device.** A 300M model would fit on a phone, but its accuracy here (2–9 WER points
   behind MMS) argues against it unless fine-tuned per language [I].

---

## 10. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | Omnilingual ASR README (models, sizes, RTF table, 40 s input limit, December 2025 v2 update, Apache-2.0), commit `81f51e2`: https://github.com/facebookresearch/omnilingual-asr |
| S2 | Omnilingual ASR LICENSE (Apache License 2.0): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/LICENSE |
| S3 | PyPI `omnilingual-asr` 0.2.0 metadata (Apache-2.0; `fairseq2[arrow]>=0.5.2,<=0.6.0`; Python 3.10–3.12): https://pypi.org/pypi/omnilingual-asr/json; fairseq2 0.6 package metadata (MIT) |
| S4 | Hugging Face model cards, `license: apache-2.0`: https://huggingface.co/facebook/omniASR-CTC-1B (and `-CTC-300M`, `-LLM-*`, `-W2V-*` via https://huggingface.co/api/models?author=facebook&search=omniASR) |
| S5 | Omnilingual ASR paper, arXiv 2511.09690 (training sources incl. FLEURS, CV22, NaijaVoices, "publicly available speech recordings paired with transcriptions"; Table 5 CTC/LLM CER by size; Table 7 vs MMS): https://arxiv.org/html/2511.09690 |
| S6 | Per-language CER and training hours, 7B LLM-ASR: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S7 | Supported language ids (1,672 in 0.2.0; `jam_Latn`, `pcm_Latn`, `aka_Latn`, `fat_Latn` present, `twi_Latn` absent): `omnilingual_asr/models/wav2vec2_llama/lang_ids.py` |
| S8 | fairseq2 README, variants and CPU wheel index: https://github.com/facebookresearch/fairseq2 |
| S9 | MMS-1b-all (CC-BY-NC-4.0; adapters incl. `jam`, `pcm`, `aka`, `kea`, `ceb`, `tgl`, `cat`): https://huggingface.co/facebook/mms-1b-all |
| S10 | FLEURS: https://huggingface.co/datasets/google/fleurs |
| S11 | Nigerian Pidgin ASR 1.0 (CC-BY-4.0; 10 native speakers, LIG-Aikuma app; 2,708/677/892 split): https://huggingface.co/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0 |
| S12 | WAXAL (licences per provider: University of Ghana Akan CC-BY-4.0; Media Trust Nigerian Pidgin CC-BY-SA-4.0): https://huggingface.co/datasets/google/WaxalNLP |
| S13 | Broadcasting Commission Patois dataset (2 clips, licence "other"): https://huggingface.co/datasets/g0d/BroadcastingCommission_Patois_Dataset |
| S14 | Patois song-lyrics set: https://huggingface.co/datasets/neddamj/patois-sr |
| S15 | Patwa phone recordings: https://huggingface.co/datasets/shaun3141/jamaican-patwa-whisper |
