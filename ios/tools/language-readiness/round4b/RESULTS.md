# Round 4b measurements: Zulu, Kikongo, Fula

Measured on 8 December 2026 on a shared 4-CPU Linux box (no GPU), by the measurement agent of
the round-4b language study. Tags: [M] measured here, [V] verified today on the cited page,
[V-doc] from another Okiri doc or earlier Okiri run, [I] inferred or unverified.

No reference text from FLORES, FLEURS or WAXAL is stored here (only scores and the models'
own ASR output): references stayed in scratch and were read only by the scorers. The English sources, the translations and all audio were deleted
after scoring (the translations are derivatives of CC-BY-SA source text).

## Headline

| | Zulu | Kikongo | Fula |
|---|---|---|---|
| LLM translation, chrF++ (40 FLORES sentences, 95% CI) | **52.5** (49.3–56.0) / 55.5 (52.3–59.0) on a second sample | **47.6** (44.1–51.5) when asked for Kituba; 28.7 (27.0–30.6) when written as Kongo proper | **23.1** (20.3–26.1) asked for Nigerian Fulfulde; 19.1 (17.6–20.7) unprompted |
| NLLB-200-distilled-600M (NC, reference only) | 49.2 / 52.6 | 44.8 / 44.9 | 15.6 / 19.0 |
| ASR, 40 utt., WER / CER % (CIs in §2) | **Omnilingual 1B 28.4 / 5.5** (MMS 33.3 / 6.7), FLEURS; clicks c/q/x kept 50–92% | **not measured**: no evaluation-permitted test set, and no ASR model checked (MMS, Omnilingual, ElevenLabs Scribe, Azure) lists Kongo or Kituba | FLEURS (Nigerian text): **MMS 46.4 / 13.6**, Omni 53.3 / 15.1; WAXAL spontaneous: MMS 56.2 / 16.5, Omni 58.6 / 15.0. MMS drops the hooks (ɓ/ɗ kept 1–11%), Omni keeps them (62–78% on WAXAL) |
| Commercial TTS today | Azure (2 neural voices), ElevenLabs v4 | Gemini API TTS lists "Kongo" only | ElevenLabs v4 "Fula (Pulaar)", Gemini API TTS "Nigerian Fulfulde" |
| Open TTS | none found | none found | MMS-TTS `ful` (CC-BY-NC); WAXAL TTS data (CC-BY-SA) |

## 1. Text quality (LLM tier and MT)

### Method

- **Sample.** FLORES-200 devtest (CC-BY-SA-4.0, `facebook/flores` tarball), line indices
  ordered by `sha1("devtest:<line>")` (`flores_sample.py`). **Sample A** = positions 0–39,
  the same 40 sentences as round 4 (am, yo, ti, ha, om), so the numbers are comparable across
  rounds. **Sample B** = positions 40–79, used for the variety-matched second pass (below).
- **LLM.** The agent (Claude Opus 5.5, the model family Okiri's LLM tier uses) translated the
  English source sentence by sentence, without access to the references, in one pass, no
  post-editing. This is roughly what Okiri's generation tier can write unaided in each language.
- **NLLB.** `facebook/nllb-200-distilled-600M` (CC-BY-NC-4.0: evaluation only), community
  CTranslate2 int8 conversion `JustFrederik/nllb-200-distilled-600M-ct2-int8` (623 MB; made
  with `ct2-transformers-converter --quantization int8`), beam 4, 2 threads
  (`run_nllb_ct2.py`). int8 typically costs a few tenths of a chrF point against fp32 [I]. The
  full fp32 model (2.5 GB) did not fit: free disk on the shared box was 2.8–4.5 GB.
  Runtime 30–83 s per language per 40 sentences.
- **Scoring.** sacrebleu 2.4.3, chrF++ = `CHRF(word_order=2)` corpus score, 95% interval from
  1000 bootstrap resamples of sentences (`score_mt.py`); paired bootstrap of Claude − NLLB on
  the same sentences (`paired_mt.py`). chrF and BLEU are in `results/mt_sample*.json`.

### Which variety the FLORES references are (important)

- **`kon_Latn` is Kituba, not Kongo proper.** FLORES+ v5 (the maintained successor, OLDI)
  no longer has a `kon` file: its language table lists **`ktu_Latn`, glottocode `kitu1246`,
  "Kituba (DRC)"**, and its devtest folder has `ktu_Latn.jsonl` and no `kon_Latn` [V:
  huggingface.co/datasets/openlanguagedata/flores_plus README and file tree]. Reading the
  references after scoring agrees: they use Kituba forms (*ke* as copula/progressive, *me* +
  verb perfect, *mpi* "and", *yina*) [M, the agent's reading; I for the linguistic labels].
  So FLORES measures **Kikongo ya Leta / Kituba (DRC)**, and NLLB's and Gemini's "Kongo"
  support is most likely Kituba too [I].
- **`fuv_Latn` is Nigerian Fulfulde** (FLORES+ table: `fuv`, `nige1253`) [V]. There is no
  FLORES set for Pulaar (Senegal, `fuc`) or Pular (Guinea, `fuf`) [V: FLORES+ devtest file
  list has only `fuv_Latn` for Fula]. The references use the hooked letters far less often than
  standard orthography: 101 ɓ/ɗ/ƴ/ŋ/ñ in the 40 sample-A references against 324 in the
  LLM output and 328 in NLLB's [M], and they carry many Hausa loans (*gomnati*, *matakai*,
  *dubu*) [M, the agent's reading].
- **`zul_Latn`** is standard written Zulu [V-doc].

### Results

| Language (FLORES code) | System | Sample | chrF++ (95% CI) | chrF | BLEU |
|---|---|---|---|---|---|
| Zulu (`zul_Latn`) | Claude | A | **52.5** (49.3–56.0) | 58.4 | 15.7 |
| | NLLB-600M int8 | A | 49.2 (45.2–53.0) | 55.0 | 13.2 |
| | Claude | B | **55.5** (52.3–59.0) | 61.3 | 21.4 |
| | NLLB-600M int8 | B | 52.6 (49.3–56.2) | 58.3 | 15.8 |
| Kituba (`kon_Latn`) | Claude, unprompted variety (wrote Kongo proper / Kisikongo-like forms) | A | 28.7 (27.0–30.6) | 33.2 | 2.6 |
| | NLLB-600M int8 | A | 44.8 (41.9–47.9) | 47.5 | 15.8 |
| | **Claude, asked for Kituba (DRC)** | B | **47.6** (44.1–51.5) | 49.8 | 20.3 |
| | NLLB-600M int8 | B | 44.9 (41.1–48.9) | 47.0 | 18.1 |
| Nigerian Fulfulde (`fuv_Latn`) | Claude, unprompted variety (mixed Pulaar/Adamawa forms) | A | 19.1 (17.6–20.7) | 22.6 | 1.4 |
| | NLLB-600M int8 | A | 15.6 (13.2–18.1) | 18.3 | 0.8 |
| | **Claude, asked for Nigerian Fulfulde** | B | **23.1** (20.3–26.1) | 26.6 | 3.9 |
| | NLLB-600M int8 | B | 19.0 (15.9–22.1) | 22.1 | 2.8 |

Paired differences, Claude − NLLB (same sentences, 1000 draws) [M]:

| Language | Sample | Δ chrF++ (95% CI) | share of draws Claude ahead |
|---|---|---|---|
| Zulu | A | +3.3 (+1.1, +5.7) | 99.8% |
| Zulu | B | +2.9 (−0.4, +6.8) | 96.2% |
| Kituba, Claude writing Kongo proper | A | −16.2 (−19.3, −13.0) | 0% |
| Kituba, Claude asked for Kituba | B | +2.7 (+0.5, +5.2) | 99.3% |
| Fulfulde | A | +3.5 (+0.8, +6.4) | 99.7% |
| Fulfulde, asked for Nigerian | B | +4.1 (+1.6, +6.6) | 100% |

Fula with the hooked letters folded on both sides (ɓ→b, ɗ→d, ƴ→y, ŋ→ng, ñ→ny, apostrophes
dropped; `fula_folded_mt.py`): Claude A 21.3 (19.9–22.8), NLLB A 17.3; Claude B 25.5
(22.7–28.4), NLLB B 20.7 [M]. The spelling convention explains about 2 points, not the gap.

NLLB-600M degenerates on some Fula sentences (e.g. one output is a single word repeated five
times) [M].

### Reading

- **Zulu: usable for generated text with checks.** 52–56 chrF++ is in the band of the
  published NLLB-200 54.5B score for English→Zulu (53.3 [V-doc: docs/african-languages.md])
  and of Hausa in round 4. Generated Zulu needs the usual checks, not a rewrite.
- **Kikongo: the variety decides the number.** The same model scored 28.7 writing Kongo
  proper and 47.6 writing Kituba, against Kituba references. Okiri must pick the variety
  explicitly in every prompt. In Kituba the LLM is as good as or slightly better than NLLB-600M.
  **No benchmark exists for Kongo proper (Kisikongo, Kimanyanga, Kintandu…)**, so the
  LLM's Kongo-proper quality is unmeasured: the 28.7 is a variety mismatch, not a quality score.
  The LLM's Kituba text also borrowed French freely (*ba-touristes*, *courant*) [M, agent's
  reading of its own output]; whether that matches real usage needs checking [I].
- **Fula: weak.** 19–23 chrF++ even when the variety is named, below Yoruba's level in round 4.
  Part is the reference style (sparse hooks, Hausa loans; one FLORES Nigerian register), but
  folding the hooks adds only ~2 points. NLLB-600M is worse still. For Pulaar or Pular, the
  varieties most diaspora learners want [I], there is no benchmark at all.
- **Caveats.** 40 sentences per cell; one translation pass; chrF++ against a single
  reference undervalues valid paraphrases in agglutinative languages. Before writing sample B
  the agent had seen four sample-A references in each of Kituba and Fulfulde (to identify the
  variety); sample B shares no sentence with them, but the agent's Kituba choices could have
  been nudged (*mpi*, *me*). Treat Δ < 3 points as noise.

## 2. ASR

### Method

- **Test sets.**
  - **Zulu:** FLEURS `zu_za` test (CC-BY-4.0), the fixed 40-utterance sample of the African
    study. Both models had already been run on exactly this audio on 8 December 2026
    (`../omnilingual/results/raw/{omni1b,mms}_zu_za.json`); they were re-scored and
    letter-checked here, not re-run [V-doc, re-scored M].
  - **Fula, set 1:** FLEURS `ff_sn` test, the same 40 utterances as the earlier MMS run
    (`../omnilingual/fetch_fleurs.py ff_sn 40 --sids-from ../results/african/mms_ful.json`;
    592 s). **Despite the `sn` (Senegal) label, the FLEURS Fula text is the FLORES
    `fuv_Latn` Nigerian Fulfulde translation read aloud**: the first sampled reference is
    word-for-word a FLORES devtest `fuv_Latn` line [M]. So FLEURS measures Nigerian Fulfulde
    text, read by FLEURS speakers whose dialect is not documented [I].
  - **Fula, set 2:** WAXAL `ful_asr` test (google/WaxalNLP, Digital Umuganda, **CC-BY-SA-4.0**),
    shard `ful-test-00000.parquet` (1,749 rows), first 40 by sha1(id) with 1–30 s of audio
    (`../omnilingual/fetch_hf_parquet.py`; 716 s). Spontaneous descriptions of images, Nigerian
    or Cameroonian Fulfulde by the vocabulary (Hausa loans such as *lantarki*, *sarƙa*) [M,
    agent's reading; I for the region]. Transcripts are inconsistent (*bedo* / *ɓeɗo* in the
    same set) [M]. The v1 test split can share speakers with train; that does not matter for
    off-the-shelf models.
  - **Kikongo: no evaluation-permitted test set found, nothing measured.** Checked
    [V, 8 Dec 2026]: FLEURS (no Kongo or Kituba split); Common Voice API (no `kg`, `kon`,
    `kng`, `ktu`, `mkw`); WAXAL (no Kongo); Hugging Face dataset search for kituba, kikongo,
    kongo, munukutuba, ktu, kng. Found only:
    - `labari-voice/kituba-speech-dr-congo`: proprietary, "request access", commercial
      licence; would be a proper paid test set (Kituba, DR Congo, studio/phone/field audio,
      triple-annotated) — price unknown.
    - `Svngoku/kikongo-bible-asr`: card tagged MIT but empty of provenance; the visible text is
      Kituba Bible text with *Yehowa* (Jehovah's Witnesses' New World Translation style) [M];
      the underlying Bible text and any recordings are very likely copyrighted [I]. Not used.
    - CMU Wilderness (Bible.is recordings, includes Kongo and Kituba readings) needs scraping
      a site whose terms restrict it [I]. Not used.
  - **No model supports Kongo or Kituba by name either:** MMS-1b-all has no `kon`, `kng`,
    `ktu`, `mkw`, `kwy`, `ldi` or `yom` adapter (HTTP 404 on each
    `adapter.<code>.safetensors`) [V], and the Omnilingual 0.2.0 language list (1,668
    language-script codes in `omnilingual_asr/models/wav2vec2_llama/lang_ids.py`) has none of
    them [M]. ElevenLabs Scribe and Azure STT list none either [V]; Google Cloud STT was not checked [I]. Lingala (`lin`) is
    covered everywhere, and many Kituba speakers are bilingual in Lingala or French [I].
- **Models.** `omniASR_CTC_1B_v2` (Apache-2.0): bf16, greedy CTC, no language id, 2 threads
  (`../omnilingual/run_omni_ctc.py`). MMS-1b-all (CC-BY-NC-4.0, measurement only) with the
  `zul` / `ful` adapter (`../omnilingual/run_mms.py`; FLEURS Fula imported from the earlier
  run after an id and text check, `../omnilingual/import_old_mms.py`). MMS has a `ful` adapter
  only, no `fuv`/`fuc`/`fuf`/`fub` [V].
- **Scoring.** `../omnilingual/score.py` (NFC, lowercase, punctuation removed; corpus WER/CER;
  95% bootstrap over utterances, 2000 draws), `../omnilingual/paired_diff.py` (paired
  bootstrap, Omni − MMS), `letter_check.py` (special-letter survival: aligned recall of
  each letter), `fold_raw.py` (Fula with ɓ ɗ ƴ ŋ ñ folded to b d y ng ny in both reference and
  hypothesis, a "content" score that ignores the hooks).

### Results [M]

| Set | n | audio s | MMS-1b-all WER | MMS CER | Omni 1B WER | Omni CER | Omni − MMS WER (paired 95% CI) | Omni − MMS CER |
|---|---|---|---|---|---|---|---|---|
| Zulu, FLEURS `zu_za` | 40 | 672 | 33.3 (28.3–38.2) | 6.7 (5.4–7.9) | **28.4** (24.1–32.7) | **5.5** (4.4–6.6) | **−4.8** (−8.9, −1.4) | −1.2 (−2.0, −0.4) |
| Fula, FLEURS `ff_sn` (Nigerian text) | 40 | 592 | **46.4** (40.7–52.4) | **13.6** (11.4–16.0) | 53.3 (46.3–60.9) | 15.1 (12.5–17.7) | **+6.9** (+2.8, +10.7) | +1.5 (+0.1, +2.7) |
| Fula, WAXAL `ful_asr` (spontaneous) | 40 | 716 | 56.2 (51.3–60.9) | 16.5 (14.3–19.7) | 58.6 (53.7–63.3) | **15.0** (13.3–16.9) | +2.4 (−3.5, +8.3) | −1.6 (−4.6, +1.1) |
| Kikongo / Kituba | – | – | no adapter | – | not measured | – | – | – |

Fula with the hooks folded on both sides (content only):

| Set | MMS WER / CER | Omni 1B WER / CER | Omni − MMS WER (paired) |
|---|---|---|---|
| FLEURS `ff_sn` | **40.2** / 11.3 | 46.6 / 12.6 | +6.3 (+3.3, +9.6) |
| WAXAL `ful_asr` | **41.6** / 12.0 | 53.4 / 13.1 | +11.7 (+6.7, +17.0) |

Real-time factor on this shared CPU: Omni 1B 0.30, MMS 0.35–0.64 [M].

### Special letters [M] (`letter_check.py`; aligned recall = share of the letter's reference occurrences transcribed as that letter)

| Set | Model | ɓ ref → recall | ɗ ref → recall | ƴ |
|---|---|---|---|---|
| FLEURS `ff_sn` | MMS `ful` | 68 → **6%** | 70 → **11%** | 2 → 0% |
| | Omni 1B | 68 → 25% | 70 → 29% | 2 → 0% |
| WAXAL `ful_asr` | MMS `ful` | 127 → **1%** | 257 → **3%** | – |
| | Omni 1B | 127 → **62%** | 257 → **78%** | – |

| Zulu click letters (FLEURS, 40 utt.) | c (ref 40) | q (ref 24) | x (ref 10) |
|---|---|---|---|
| MMS `zul` | 70% | 88% | 50% |
| Omni 1B | 73% | 92% | 50% |

Most click errors are another click letter (c→q 5 times in both models), not a non-click
consonant. For comparison, overall character accuracy is about 94% (CER 5.5–6.7%), so click
letters are recognised worse than average. Counts are small (x: 10).

### Reading

- **Zulu:** usable for transcript correction and tolerant feedback, not for scoring single
  sounds. Omnilingual 1B is significantly better than MMS (−4.8 WER) and is Apache-2.0, so it
  is the route. Words are long (agglutinative), so WER overstates the problem; CER 5.5% sits
  between Swahili (MMS 3.7%) and Hausa (Omnilingual 7.8%) [V-doc: docs/african-languages.md,
  ../round4/RESULTS.md]. Click letters survive 50–92% of the time and are
  confused with each other, which matters for a click-pronunciation exercise: per-click
  scoring would need its own data and tests [I].
- **Fula:** weak on both sets (WER 46–59%, CER 14–17%). The two models fail differently:
  **MMS gets more of the content but almost never writes ɓ or ɗ** (1–11% recall), so its
  output is not valid standard orthography; **Omnilingual writes the hooks** (62–78% on
  WAXAL, where the references use them consistently) but makes more word errors. Neither is
  good enough for pronunciation scoring; both could caption-assist with human or LLM
  correction. Only MMS is CC-BY-NC, so the commercial route is Omnilingual with a fine-tune
  (WAXAL `ful_asr` has 19,132 labelled training utterances, CC-BY-SA-4.0 [V: datasets-server
  size API]). No test set exists for Pulaar (Senegal) or Pular (Guinea) here; FLEURS "ff_sn"
  is not one.
- **Kikongo:** nothing can be measured without a test set, and no ASR model claims the
  language. Closing the gap needs either a paid set (Labari Kituba) or own recordings; see the
  briefs for the owner decision.

## 3. TTS availability (checked 8 December 2026)

| Route | Zulu | Kikongo (Kongo / Kituba) | Fula |
|---|---|---|---|
| **ElevenLabs Eleven v4 / v4 Turbo** | yes, `zu` | no | yes, `ff` "Fula (Pulaar)" |
| ElevenLabs Eleven v3 / v3 Conversational | no | no | no |
| ElevenLabs Multilingual v2, Flash v2.5 | no | no | no |
| ElevenLabs Scribe (STT) | Zulu, "Moderate" tier (>25–50% WER) | no | "Fulah (ful)", no tier given |
| **Azure Neural TTS** | `zu-ZA-ThandoNeural` (F), `zu-ZA-ThembaNeural` (M); footnote: no phonemes, custom lexicon or visemes | no | no |
| Azure STT | `zu-ZA` (standard, fast, LLM Speech) | no | `ff-SN` "Fulah (Senegal)" only via Azure LLM Speech |
| Azure pronunciation assessment (33 locales) | no | no | no |
| Google Cloud TTS (standard voice list, Chirp 3 HD) | no | no | no |
| Google Cloud Gemini-TTS page (GA locales) | no | no | no |
| **Gemini API TTS** (AI Studio docs: Gemini 3.1 Flash TTS Preview, 2.5 Pro Preview TTS) | no | "Kongo" listed | "Nigerian Fulfulde" listed |
| Lelapa AI Vulavula (South Africa) | product page says TTS for English, Afrikaans, isiZulu, Sesotho; developer docs list only STT and translation (conflict, unconfirmed) | no | no |
| Spitch (Nigeria) | no (Yoruba, Hausa, Igbo, Amharic, English per press) | no | no |
| Intron Sahara (Nigeria) | ASR (per press); TTS not confirmed | no | "Fulani" ASR (per press); TTS not confirmed |
| MMS-TTS (Meta, VITS, **CC-BY-NC-4.0**) | **no** (not in the 1,100-language list) | no (`kon`, `kng`, `ktu`, `mkw` absent) | `facebook/mms-tts-ful` "Fulah" (variety not stated) |
| Open voices on Hugging Face | none found | none found | `AIHubSN/Kiriku-Pulaar-TTS` (gated, licence not shown), `Qooladuntoye/fulfulde_tts_model` (no licence) – not usable without a licence |
| Open TTS **training data** | none found | none found | WAXAL TTS `ful` (Media Trust, Nigeria) and `fuf` (AIMS Senegal, "Pular"), **CC-BY-SA-4.0**; Common Voice has Adamawa (`fub`) and Borgu (`fue`) Fulfulde open for contribution |
| Other recorded data | NCHLT isiZulu Speech Corpus (SADiLaR: ~56 h read speech, 210 speakers, 8-speaker test suite, 4.4 GB; licence CC-BY-3.0 per a secondary table, SADiLaR page shows only "terms of use" [V for size, I for licence]); SADiLaR also lists an "IsiZulu Second Language Learner Speech Corpus" (handle 20.500.12185/685, licence not checked) | Labari "Kituba Speech Dataset (DR Congo)", commercial licence, on request (price not shown) | – |

Sources [V]: elevenlabs.io/docs/overview/models (v4 and v3 lists),
elevenlabs.io/docs/overview/capabilities/speech-to-text,
learn.microsoft.com/azure/ai-services/speech-service/language-support (TTS, STT,
pronunciation-assessment tabs), cloud.google.com/text-to-speech/docs/list-voices-and-types,
cloud.google.com/text-to-speech/docs/chirp3-hd, cloud.google.com/text-to-speech/docs/gemini-tts,
aistudio.google.com/docs/speech-generation (redirect from ai.google.dev),
dl.fbaipublicfiles.com/mms/tts/all-tts-languages.html, huggingface.co/facebook/mms-tts-ful,
lelapa.ai/vulavula and docs.lelapa.ai (via search summary), spitch press coverage (search
summary; the developer docs did not list languages), techcabal.com Intron coverage (search
summary; page blocked), huggingface.co/datasets/google/WaxalNLP, commonvoice.mozilla.org API,
huggingface.co/datasets/labari-voice/kituba-speech-dr-congo.

Notes:
- **Corrections to `docs/african-languages.md` (TTS table):** it says ElevenLabs v3 has no Zulu
  and v4 has Zulu: still true. It lists Gemini TTS "no" for Zulu and "yes" for Kongo and Fula:
  still true on the Gemini API docs; the Google Cloud Gemini-TTS page lists neither [V].
- Gemini "Kongo" is very likely the FLORES `kon` = Kituba data [I]; its quality and variety
  must be listened to before use.
- ElevenLabs v4 "Fula (Pulaar)" names Pulaar (Senegal/Mauritania); whether it reads Nigerian
  Fulfulde text well is unknown [I].
- No vendor offers **Kongo proper** TTS. No vendor offers pronunciation assessment for any of
  the three.

## Files

| File | What |
|---|---|
| `flores_sample.py` | deterministic FLORES devtest sample (A = 0–39, B = 40–79) |
| `run_nllb_ct2.py` | NLLB-200-distilled-600M via CTranslate2 int8 |
| `score_mt.py` | chrF++/chrF/BLEU with bootstrap CI |
| `paired_mt.py` | paired bootstrap of two systems, hooked-letter counts |
| `fula_folded_mt.py` | Fula chrF++ with hooked letters folded |
| `letter_check.py` | survival of special letters (clicks, hooks) in ASR output |
| `results/mt_sampleA.json`, `results/mt_sampleB.json` | MT scores incl. per-sentence chrF++ (no text) |
| `results/mt_paired.json` | paired differences, folded Fula scores, sample ids |
| `fold_raw.py` | copies of ASR result files with the Fula hooks folded |
| `results/asr_scores.json`, `results/asr_scores_hooks_folded.json` | WER/CER with CIs |
| `results/asr_paired.json`, `results/asr_paired_hooks_folded.json` | paired Omni − MMS (Fula) |
| `results/letters_ff.json`, `results/letters_zu.json` | hooked-letter and click-letter survival |
| `results/hyps/*.json` | ASR hypotheses only (sentence/utterance ids + output; no references) |

Reproduce (scratch paths; downloads in their own empty folders, every script with `python3 -I`):

```
O=../omnilingual
python3 -I flores_sample.py <flores200/devtest> mt 0 40; python3 -I flores_sample.py <flores200/devtest> mtB 40 40
python3 -I run_nllb_ct2.py <ct2-int8 dir> mt/src.eng.txt mt/hyp.nllb600 zul_Latn kon_Latn fuv_Latn
python3 -I score_mt.py <flores200/devtest> mt/sample_ids.json out.json zul_Latn:claude:<hyp> ...
python3 -I $O/fetch_fleurs.py ff_sn 40 data/fleurs --sids-from ../results/african/mms_ful.json
python3 -I $O/import_old_mms.py ../results/african/mms_ful.json data/fleurs/ff_sn raw
python3 -I $O/fetch_hf_parquet.py https://huggingface.co/datasets/google/WaxalNLP/resolve/main/data/ASR/ful/ful-test-00000.parquet \
    dl_waxal_ful data/hf ful_waxal 40 --text transcription --id id
FAIRSEQ2_USER_ASSET_DIR=cards python3 -I $O/run_omni_ctc.py okiri_omniASR_CTC_1B_v2 raw data/fleurs/ff_sn data/hf/ful_waxal --limit 40 --tag omni1b --dtype bf16
python3 -I $O/run_mms.py mms raw data/hf/ful_waxal:ful --limit 40
python3 -I $O/score.py results/asr_scores.json raw/*.json --limit 40; python3 -I $O/paired_diff.py results/asr_paired.json raw --others omni1b
python3 -I fold_raw.py raw_folded raw/*ff_sn.json raw/*ful_waxal.json; python3 -I letter_check.py results/letters_ff.json --letters "ɓɗƴŋñ" raw/*.json
```

Licences: Omnilingual ASR Apache-2.0; MMS-1b-all and NLLB-200 CC-BY-NC-4.0 (measurement
only); FLORES-200 CC-BY-SA-4.0; FLEURS CC-BY-4.0; WAXAL Fula ASR CC-BY-SA-4.0.
