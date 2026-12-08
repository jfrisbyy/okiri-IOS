# Round 4: Amharic, Yoruba, Tigrinya, Hausa, Oromo (measurements, 8 December 2026)

Measured on CPU (4 shared vCPUs, a Swift build and other jobs running alongside). Tags:
[M] measured here, [V] read today at the URL given, [V-doc] from another Okiri doc, [I] inferred.
Nothing here was reviewed by a native speaker.

## Headline

| Language | ASR, best open model (WER / CER %, 95% CI) | Writing, my own E→X chrF++ (NLLB-600M) | Commercial TTS found today |
|---|---|---|---|
| Amharic | MMS 28.4 / 7.3; Omnilingual 49.0 / 9.1, but **22.9 WER after re-joining split clitics** and the best space-free CER (5.5) [M] | 38.9 (37.8), level with NLLB [M] | ElevenLabs v4, Azure (2 voices), Gemini TTS, Spitch [V] |
| Yoruba | Omnilingual 48.6 / 15.1 (MMS 53.8 / 17.8); tone marks kept [M] | 35.5 (24.2), tone marks correct on 89% of aligned words [M] | ElevenLabs v3 only, Spitch [V]; not Azure, not Gemini |
| Tigrinya | Omnilingual 52.0 / 19.6 on WAXAL (MMS 71.0 / 29.1); 60.7 / 28.6 on 17 Common Voice clips; **wrong script on 2 of 17** [M] | 24.5 (20.9), the weakest of the five [M] | Gemini 3.8 Flash TTS only [V]; nothing else commercial |
| Hausa | Omnilingual 24.2 / 7.8 = MMS 24.7 / 7.9 [M, earlier run] | 50.9 (48.0), the strongest [M] | ElevenLabs v3 and v4, Gemini TTS, Spitch [V]; not Azure |
| Oromo | MMS 64.7 / 17.6; Omnilingual worse (69.4 / 19.0) [M] | 40.5 (29.1) [M] | **None found** [V]; open voices are non-commercial or licence-unclear |

What this means for a full launch [I]:
- **Hausa** is closest. ASR is usable for tolerant pronunciation feedback and caption correction,
  writing is the best of the five, and three commercial voice vendors cover it.
- **Amharic** comes next. Recognition is good at character level. The high word error rate is
  mostly a segmentation convention, which a post-processing step can fix (see A2). Three
  vendors cover TTS.
- **Yoruba** writing beats NLLB by a wide margin, and tone marks survive in both ASR and the LLM.
  Word-level ASR (≈49%) is still too weak for scored pronunciation, and only ElevenLabs v3 and
  Spitch offer voices.
- **Tigrinya and Oromo** fail at least two pillars each. Tigrinya: weak ASR, a wrong-script
  failure mode, weakest writing, one TTS option. Oromo: weak ASR, no commercial TTS.

## 1. ASR

### Method
- Test sets:
  - FLEURS test (CC-BY-4.0) for `am_et`, `yo_ng`, `ha_ng` and `om_et`: a deterministic sample
    (`../omnilingual/fetch_fleurs.py`, sha1 order of sentence ids), the first 40 utterances.
    `om_et` yields 36, the same 36 as the earlier MMS study.
  - Tigrinya has no FLEURS split. I used two sets:
    - the WAXAL `tir_asr` test shard `tir-test-00002.parquet` (the smallest, 109 MB;
      google/WaxalNLP, Digital Umuganda, **CC-BY-SA-4.0**):
      40 utterances, 553 s. These are spontaneous descriptions of images, not read speech, so
      they are harder than FLEURS. Some transcripts run several sentences together, and one
      includes a question that may be the prompt [I];
    - the Mozilla Common Voice 24.0 `ti` test split (**CC0-1.0**), mirrored verbatim on
      huggingface.co/datasets/hadamard-2/common-voice-24-ethiopian: all 17 clips (6 speakers,
      103 s). It is tiny, so its intervals are wide.
  - Other Tigrinya sets exist but were not run: LesanAI/Horn-ASR (CC-BY-SA-4.0) and
    SoundWaveET/leyu-tigrinya-speech-corpus-2026 (CC-BY-4.0, not inspected) [V: Hugging Face
    dataset search, 8 Dec 2026].
- Models:
  - `omniASR_CTC_1B_v2` (Apache-2.0): bf16, greedy CTC, no language id
    (`../omnilingual/run_omni_ctc.py`);
  - MMS-1b-all (CC-BY-NC-4.0, measurement only) with the `amh`, `tir` and `orm` adapters
    (`../omnilingual/run_mms.py`). No `gaz` adapter exists; `orm` is the Oromo one [V: HTTP
    check on huggingface.co/facebook/mms-1b-all].
- Earlier results reused, on the same audio:
  - Hausa and Yoruba, both models: `../omnilingual/results/raw/{omni1b,mms}_{ha_ng,yo_ng}.json`;
  - Oromo MMS: imported from `../results/african/mms_orm.json` after an id and text check.
- Scoring:
  - `../omnilingual/score.py`: corpus WER and CER after NFC, lowercasing and punctuation
    removal; 95% bootstrap over utterances;
  - `../omnilingual/paired_diff.py`: paired bootstrap of Omnilingual − MMS;
  - `score_ethiopic_folded.py` (this folder) adds, for Ethiopic:
    - homophone folding: ሐ/ኀ→ሀ, ሠ→ሰ, ዐ→አ, ፀ→ጸ, ሃ/ኣ→ሀ/አ for Amharic; only ሠ→ሰ, ፀ→ጸ for
      Tigrinya [I: common practice, to check];
    - a space-free CER;
    - for Amharic, a crude re-join of standalone clitics in the hypothesis (የ በ ከ ለ እንደ ስለ እንዲ
      onto the next word, ን onto the previous one);
  - `asr_script_check.py` (this folder): the script of the output, Yoruba tone and under-dot
    retention, and word-level diacritic agreement.

### Results [M]

| Set | n | audio s | MMS-1b-all WER | MMS CER | Omni 1B WER | Omni CER | Omni − MMS WER (paired) | Omni − MMS CER (paired) |
|---|---|---|---|---|---|---|---|---|
| Amharic, FLEURS | 40 | 460 | **28.4** (23.7–33.2) | 7.3 (5.8–8.8) | 49.0 (39.5–58.6) | 9.1 (7.5–10.7) | +20.6 (+9.1, +32.0) | +1.8 (−0.3, +4.0) |
| Yoruba, FLEURS | 40 | 705 | 53.8 (47.3–61.4) | 17.8 (14.7–21.4) | **48.6** (43.1–54.7) | 15.1 (13.0–17.6) | −5.2 (−11.7, −0.2) | −2.7 (−5.4, −0.6) |
| Hausa, FLEURS | 40 | 845 | 24.7 (20.4–29.8) | 7.9 (5.1–11.7) | **24.2** (19.0–30.9) | 7.8 (4.6–12.1) | −0.5 (−2.9, +2.4) | −0.1 (−0.9, +0.8) |
| Oromo, FLEURS | 36 | 435 | **64.7** (59.7–69.7) | 17.6 (15.8–19.4) | 69.4 (63.9–74.5) | 19.0 (17.1–21.1) | +4.7 (+1.2, +8.4) | +1.5 (+0.7, +2.3) |
| Tigrinya, WAXAL (spontaneous) | 40 | 553 | 71.0 (66.0–75.6) | 29.1 (25.9–32.4) | **52.0** (47.6–56.5) | 19.6 (17.5–21.8) | −19.0 (−24.1, −12.4) | −9.6 (−12.3, −6.2) |
| Tigrinya, Common Voice 24 (read) | 17 | 103 | 70.1 (59.6–81.8) | 22.5 (18.4–27.3) | 60.7 (47.1–75.8) | 28.6 (17.5–44.8) | −9.3 (−19.0, +1.1) | +6.1 (−3.6, +21.8) |

Ethiopic extras [M]:

| Set | Model | WER folded | CER folded | CER without spaces | WER, clitics re-joined + folded |
|---|---|---|---|---|---|
| Amharic FLEURS | Omni 1B | 45.8 (36.7–55.0) | 8.1 (6.7–9.6) | **5.5** | **22.9** (19.1–27.1) |
| Amharic FLEURS | MMS | 25.2 (20.4–30.1) | 6.5 (5.0–8.0) | 6.6 | 25.8 (21.5–30.2) |
| Tigrinya WAXAL | Omni 1B | 51.1 (46.6–55.6) | 19.2 (17.0–21.5) | 21.4 | – |
| Tigrinya WAXAL | MMS | 69.8 (64.7–74.4) | 28.3 (25.1–31.5) | 31.3 | – |
| Tigrinya CV24 | Omni 1B | 58.9 (45.5–73.9) | 27.9 (16.8–44.2) | 30.7 | – |
| Tigrinya CV24 | MMS | 70.1 (59.6–81.8) | 22.1 (18.2–26.4) | 22.0 | – |

Observations [M unless marked]:

**A1. Script.**
- Amharic output is 99.8% Ethiopic letters (the reference is 99.9%; the rest is Latin names and
  numbers). WAXAL Tigrinya output is 100% Ethiopic.
- On Common Voice Tigrinya, **Omnilingual wrote 2 of 17 short clips in Arabic script** (one
  mixed with Latin), for example a Kurdish-looking rendering of ኣብ ህዝባዊ ሰውራ ኣይተሳተፉን።.
  Across that set, 8.7% of its output letters are Arabic and 2.6% Latin. MMS, which has a
  per-language adapter and vocabulary, cannot do this.
- Fix [I, untested]: mask non-Ethiopic tokens in the CTC output for Amharic and Tigrinya before
  decoding. The tokenizer is character-level, so this is a logit mask.

**A2. Amharic segmentation.**
- Omnilingual splits clitics off as separate words (ከ መካ, የ መርከብ, ምግባቸው ን): it outputs 1.14×
  as many words as the reference, MMS 0.99×.
- That convention, not recognition, causes its high WER. Without spaces its CER (5.5) is lower
  than MMS's (6.6), and a 7-item re-join rule brings its WER to 22.9 against MMS's 25.8.
- A proper re-segmenter, or the LLM correction pass already planned for captions, should close
  the gap [I].

**A3. Yoruba tone marks survive.**
- Share of vowels carrying a tone mark: Omnilingual 57.5%, MMS 56.2%, reference 59.1%.
- Among words aligned on their bare form, the full diacritic form matches the reference for
  77.7% (Omnilingual) and 70.8% (MMS) of words. Under-dots alone match for 94.4% and 92.5%.
- So the outputs are properly marked. Most of the word error comes from misheard words and
  word-boundary differences, not lost diacritics. Example (row 1):
  - reference: *mọ́kàndínlọ́gbọ̀n*;
  - Omnilingual: *mọ́kàndílọ́gbọn* (a dropped grave tone and a dropped n).

**A4. Hausa hooked letters.**
- The FLEURS references use them sparsely: 45 in 40 sentences (ɓ 6, ɗ 19, ƙ 20, no ƴ). The
  references are themselves inconsistent [I].
- Omnilingual wrote 23 hooked letters and MMS 28, mostly ƙ. Both drop ɗ and ɓ more often than ƙ.
  These are counts, not an aligned measure.

**A5. Speed.**
- Real-time factor on the loaded machine:
  - Omnilingual 0.43–0.80;
  - MMS 0.33–0.82.
- Both are fine for offline captioning. Neither has been benchmarked for live use here.

**A6. Training overlap [I].**
- Both models were very probably trained on FLEURS and Common Voice training splits. Test
  speakers are meant to be held out, but in-domain read speech flatters them.
- WAXAL is the closest of these sets to real feed speech. Real clips (news, music, social
  video) will be worse.

### ASR verdict per language (against the `language-expansion.md` bands: ≤10% WER → 3, ≤20% → 2, ≤50% → 1) [I]

| Language | Band | Commercial ASR alternatives (verified today) |
|---|---|---|
| Hausa | 1 (24%), close to 2 | ElevenLabs Scribe "Good (>10–≤20% WER)" [V S2]; Google Chirp 3 `ha-NG` [V S6]; Azure LLM Speech `ha-NG` (not fast transcription) [V S5] |
| Amharic | 1 (MMS 28%; Omni 23% with re-join) | Scribe "Moderate (>25–≤50%)" [V S2]; Chirp 3 `am-ET` [V S6]; Azure standard, fast and LLM Speech `am-ET` [V S5] |
| Yoruba | 1 (49%) | Scribe "Moderate" [V S2]; Chirp 3 `yo-NG` [V S6]; Azure LLM Speech only [V S5]; Spitch [I S8] |
| Tigrinya | 0–1 (52% spontaneous; 61% on 17 read clips) | None of Scribe, Chirp or Azure lists Tigrinya [V S2, S5, S6] |
| Oromo | 0 (65%) | Chirp 2 `om-ET` [V S6]; Azure LLM Speech `om-ET` [V S5]; not Scribe [V S2] |

Untested: whether Chirp, Scribe or Azure LLM Speech beat these open models on the same audio.
Each costs only a few cents for these 40-clip sets. That needs an API key, which this run did not
have.

## 2. Writing (LLM tier and MT)

### Method
- **Sample.** FLORES-200 devtest (CC-BY-SA-4.0). `flores_sample.py` takes 40 sentences in sha1
  order of `devtest:<line>`; the ids are in `mt/sample_ids.json`. References stayed in scratch
  and were read only by the scorer. None are in this repo.
- **My translations.** I translated the 40 English sentences into
  `amh_Ethi`, `yor_Latn`, `tir_Ethi`, `hau_Latn` and `gaz_Latn` without seeing the references.
  They are in `mt/hyp.claude.<lang>.txt`; as translations of CC-BY-SA source text they carry
  CC-BY-SA-4.0.
- **NLLB baseline.** NLLB-200-distilled-600M (CC-BY-NC-4.0, evaluation only): `run_nllb.py`,
  beam 4, 2 threads, 147–394 s per language. Its outputs are not committed.
- **Scoring.** `score_mt.py`:
  - sacrebleu 2.6.0 chrF++ (`nrefs:1|case:mixed|eff:yes|nc:6|nw:2|space:no`), with a 95%
    bootstrap over sentences (1000 draws);
  - a paired bootstrap of my output minus NLLB;
  - for Yoruba, tone and under-dot agreement. Words are aligned on their diacritic-free form,
    and the check reports over all references and over the 30 references whose vowels are ≥45%
    tone-marked. 6 of the 40 FLORES Yoruba references carry almost no tone marks.

### Results [M]

| Language | Mine (Claude) chrF++ | NLLB-600M chrF++ | Mine − NLLB-600M (paired) | Published NLLB-200 54.5B, full devtest [V-doc african-languages.md] |
|---|---|---|---|---|
| Hausa | **50.9** (47.4–54.3) | 48.0 (44.2–52.3) | +2.8 (−0.5, +6.0) | 53.5 |
| Oromo (West Central) | **40.5** (37.1–44.4) | 29.1 (24.9–33.3) | +11.4 (+7.9, +14.8) | 37.5 |
| Amharic | **38.9** (35.7–42.2) | 37.8 (33.5–42.1) | +1.0 (−2.4, +4.3) | not in Okiri docs |
| Yoruba | **35.5** (31.6–39.5) | 24.2 (21.2–27.1) | +11.3 (+8.2, +15.1) | 25.5 |
| Tigrinya | **24.5** (21.9–27.5) | 20.9 (18.1–24.1) | +3.6 (+1.3, +6.0) | not in Okiri docs |

Yoruba diacritics [M]:

| | Mine | NLLB-600M | Reference |
|---|---|---|---|
| Vowels tone-marked, all 40 sentences | 67.8% | 60.1% | 55.5% |
| Vowels tone-marked, 30 well-marked references | 68.7% | 61.2% | 68.4% |
| Aligned words with identical full diacritics (all / well-marked) | 79.5% / **88.8%** | 75.9% / 85.1% | – |
| Aligned words with identical under-dots (all / well-marked) | 93.5% / 96.5% | 91.6% / 95.0% | – |
| chrF++ if my tone marks are stripped | 16.5 (from 35.5) | – | – |

Reading [I]:
- **Measured ratio to NLLB-600M.** I match or beat it in all five languages. Against the
  published 54.5B model, my output reaches 0.95 of its score in Hausa and beats it in Yoruba and
  Oromo, although those numbers come from different sentences.
- **Rubric band.** On the `language-expansion.md` rubric (≥95% of the best MT → band 3), all
  five reach band 3 against open MT. Google Translate was not measured, and it is usually
  stronger for Amharic, Hausa and Yoruba.
- **Absolute level.**
  - Tigrinya (24.5) and Yoruba and Amharic (35–39) are low. chrF++ across languages is not
    comparable, because of script, morphology and reference style.
  - The Tigrinya score is low enough that some of my sentences are likely wrong or not
    idiomatic, not just phrased differently [I]. Interference from Amharic (the better-resourced
    language in the same script) is a plausible cause [I: to check with a linguist].
- **Contamination.** FLORES devtest has been public since 2022 and may be in my training data,
  which would inflate these numbers. chrF++ also does not measure register or naturalness.
- **Yoruba tone marks are not a weakness.** On well-marked references, 89% of aligned words
  carry exactly the reference's tones and dots. My output is more consistently marked than the
  FLORES references themselves.

## 3. TTS availability (checked 8 December 2026, no audio generated)

| Language | ElevenLabs v3 | ElevenLabs v4 | Azure neural | Google Chirp 3 HD | Gemini TTS (API: 3.8 Flash / Flash-Lite; Cloud Gemini-TTS) | Spitch | MMS-TTS | Other open voices |
|---|---|---|---|---|---|---|---|---|
| Amharic | no | **yes** | **2 voices** (am-ET-AmehaNeural, MekdesNeural) | no | **Flash ✔, Flash-Lite ✔; Cloud am-ET Preview** | **yes** [I S8] | yes, NC | sema-tts-afro (S12) [licence chain unverified]; OmniVoice (NC) |
| Yoruba | **yes** | no | no | no | not listed | **yes** [I S8] | yes, NC | Sunbird orpheus multilingual (S11) [Llama-based, flag]; sema-tts-afro; data: WAXAL TTS yor, BibleTTS yor (CC-BY-SA) |
| Hausa | **yes** | **yes** | no | no | **Flash ✔, Flash-Lite ✔** | **yes** [I S8] | yes, NC | VITS-OpenBible-Hausa (CC-BY-SA-4.0); Sunbird orpheus; sema-tts-afro; data: WAXAL TTS hau |
| Tigrinya | no | no | no | no | **Flash ✔ only** | no evidence | yes, NC | OmniVoice (NC); Lesan AI does MT only (S9) |
| Oromo | no | no | no | no | not listed | no evidence | yes (`orm`), NC | sema-tts-afro lists `om` [licence chain unverified]; OmniVoice (NC) |

Notes:
- **Gemini TTS disagrees with Okiri's earlier doc.** `docs/african-languages.md` (7 Dec) marks
  Gemini TTS "yes" for Yoruba. The Gemini API language table read today lists Amharic, Hausa and
  Tigrinya (Flash only), but neither Yoruba nor Oromo; the table jumps from Vietnamese to its end
  [V S4]. Recheck before relying on it.
- **Spitch.**
  - The official Python SDK (spitch 1.54.0, Apache-2.0, published 3 Dec 2026) has 28 voice
    names [V S8]. Language is a free string.
  - The voice-to-language mapping is not in the SDK. Names such as sade/segun/femi/funmi,
    amina/aliyu/hasan/zainab and hana/haile/tena/tesfaye suggest Yoruba, Hausa and Amharic voices
    [I].
  - A partner announcement lists Yoruba, Hausa, Igbo, English and Amharic [I S8b]. The docs site
    (docs.spitch.app) is client-rendered and could not be read.
  - Spitch is a paid API. Its commercial terms were not read.
- **MMS-TTS (facebook/mms-tts-{amh,yor,hau,tir,orm}).** All are CC-BY-NC-4.0 [V S10]: fine for
  evaluation, not for shipping.
- **OmniVoice (k2-fsa).**
  - It covers all five languages and does zero-shot voice cloning. Its code is Apache-2.0, but
    the pre-trained weights are **CC-BY-NC** [V S13].
  - Voice cloning must also respect the no-AI-likeness-of-real-people rule: use designed voices
    only.
- **sema-tts-afro (travis-moore, 5 Nov 2026).**
  - An F5-TTS fine-tune on OpenF5-TTS, tagged Apache-2.0 [V S12]. It lists am, ha, om and yo,
    but not ti.
  - Its card describes about 230 h of training data without naming the sources here.
    **Commercial use needs the data licences checked** [I].
- **Sunbird/orpheus-3b-tts-multilingual.** Tagged Apache-2.0 and lists ha and yo [V S11]. Its
  base, `unsloth/orpheus-3b-0.1-pretrained`, derives from Llama 3.2. **Flag:** the Llama
  community licence probably applies [I].
- **Other.** Narakeet lists Amharic [V S14]. Its supplier is unknown and it may resell Azure [I].

## 4. Gaps and what is available to close them [I unless tagged]

| Language | Gap | Cheapest compliant route |
|---|---|---|
| Amharic | Word segmentation of Omnilingual output; Ethiopic script lock; TTS choice | Clitic re-join plus LLM correction; Ethiopic logit mask; Azure (2 voices) or ElevenLabs v4 or Gemini. Measure Chirp 3 and Scribe on these 40 clips. |
| Yoruba | Word-level ASR ≈49%; one premium TTS vendor | Fine-tune Omnilingual on WAXAL/BibleTTS Yoruba (CC-BY-SA data; share-alike on a model is debated [I]); or Chirp 3 `yo-NG` if it measures better; ElevenLabs v3 or Spitch for voice |
| Hausa | Minor: hooked letters in ASR output; Azure has no voice | LLM correction for ɗ/ɓ; ElevenLabs v3/v4, Gemini or Spitch |
| Tigrinya | Weakest writing (24.5); ASR 52–61% with wrong-script failures; one TTS (Gemini Flash) | Script mask; fine-tune on WAXAL tir (CC-BY-SA) plus Common Voice ti (CC0); Gemini Flash TTS or a voice trained on own recordings. **Writing quality cannot be confirmed without native review** |
| Oromo | ASR 65%; no commercial TTS; writing unverified beyond chrF++ | Chirp 2 `om-ET` or Azure LLM Speech (measure first); fine-tune Omnilingual on WAXAL orm (CC-BY-SA); TTS: commission a voice from licensed recordings, or wait for a vendor. **Writing quality needs native review** |

**Native review cannot be avoided in two places.** No reviewer panel exists (owner decision),
and no automatic metric shows whether the Tigrinya and Oromo the LLM writes is natural and
correct. chrF++ of 24–40 cannot do it either.
- **Cheapest compliant option (owner decision).** A one-off paid professional linguist per
  language.
- **Scope.** A 2–4 hour review of about 50 LLM-written learner sentences and 5 scene dialogues,
  plus a style sheet listing Amharic interference, register and spelling conventions.
- **What it produces.** A rubric score and a correction set that Okiri's automatic checks can
  reuse.
- **Price.** Translation marketplaces' published rates suggest roughly USD 40–80 per hour
  [I: unverified].
- **The same applies to Yoruba tone-mark policy and Amharic spelling** (ሀ/ሐ/ኀ conventions), but
  for those languages the measurements already show usable quality.

## Files

- `flores_sample.py`: the deterministic FLORES sample (ids only).
- `score_mt.py`: chrF++ with a bootstrap and a paired bootstrap; Yoruba diacritic agreement.
- `run_nllb.py`: the NLLB-600M runner.
- `score_ethiopic_folded.py`: Ethiopic folding, space-free CER and clitic re-join.
- `asr_script_check.py`: script shares and Yoruba diacritic retention.
- `raw/`: per-utterance references and hypotheses for Amharic, Oromo and both Tigrinya sets.
  References keep their licences: FLEURS CC-BY-4.0, WAXAL CC-BY-SA-4.0, Common Voice CC0-1.0.
  The Hausa and Yoruba rows are in `../omnilingual/results/raw/`.
- `results/`:
  - `asr_scores.json`, `paired.json` and `fold_{amh,tir}.json`: ASR scores;
  - `script_check.json`: the script and diacritic checks;
  - `mt/score.both.<lang>.json`: MT scores, with no reference text.
- `mt/`: my 40 translations per language and `sample_ids.json`.
- Not kept: audio, model weights, FLORES references, NLLB outputs.
- Overlap note [M]: FLEURS is FLORES read aloud, so 1–2 of the 40 MT sample sentences per
  language also appear as FLEURS transcripts in `raw/` and `../omnilingual/results/raw/`
  (Amharic 1, Oromo 1, Yoruba 2, Hausa 2). Those copies come from the FLEURS release under
  CC-BY-4.0, the same practice as the earlier study. No file was copied from FLORES.

Reproduce (paths as in `../omnilingual/README.md`):
```
python3 -I ../omnilingual/fetch_fleurs.py am_et 60 $W/fleurs        # om_et likewise
python3 -I ../omnilingual/fetch_hf_parquet.py https://huggingface.co/datasets/google/WaxalNLP/resolve/main/data/ASR/tir/tir-test-00002.parquet \
    dl_tir $W/hf tir_waxal 40 --text transcription --id id
python3 -I ../omnilingual/fetch_hf_parquet.py https://huggingface.co/datasets/hadamard-2/common-voice-24-ethiopian/resolve/main/tigrinya/test-00000-of-00001.parquet \
    dl_cvti $W/hf tir_cv24 40 --text sentence --id sentence_id --audio path
FAIRSEQ2_USER_ASSET_DIR=cards python3 -I ../omnilingual/run_omni_ctc.py okiri_omniASR_CTC_1B_v2 raw $W/fleurs/am_et $W/fleurs/om_et $W/hf/tir_waxal $W/hf/tir_cv24 --limit 40 --tag omni1b --dtype bf16
python3 -I ../omnilingual/run_mms.py models/mms raw $W/fleurs/am_et:amh $W/hf/tir_waxal:tir $W/hf/tir_cv24:tir --limit 40
python3 -I ../omnilingual/import_old_mms.py ../results/african/mms_orm.json $W/fleurs/om_et raw
python3 -I ../omnilingual/score.py results/asr_scores.json raw/*.json ../omnilingual/results/raw/{omni1b,mms}_{ha_ng,yo_ng}.json --limit 40
python3 -I score_ethiopic_folded.py results/fold_amh.json amh raw/*_am_et.json
python3 -I score_ethiopic_folded.py results/fold_tir.json tir raw/*_tir_*.json
python3 -I asr_script_check.py results/script_check.json raw/*.json ../omnilingual/results/raw/{omni1b,mms}_{ha_ng,yo_ng}.json --limit 40
python3 -I flores_sample.py $FLORES/devtest scratch/mt 40
python3 -I run_nllb.py models/nllb-200-distilled-600M scratch/mt/src.eng.txt scratch/mt amh_Ethi yor_Latn tir_Ethi hau_Latn gaz_Latn
python3 -I score_mt.py $FLORES/devtest mt/sample_ids.json yor_Latn scratch/mt/hyp.nllb600m.yor_Latn.txt mt/hyp.claude.yor_Latn.txt --json results/mt/score.both.yor_Latn.json
```

## Sources (read 8 December 2026)

- S1. Omnilingual and MMS model files: https://dl.fbaipublicfiles.com/mms/ ;
  https://huggingface.co/facebook/mms-1b-all (adapters `amh`, `tir`, `orm`, `hau` and `yor`
  return 200; `gaz` returns 404)
- S2. ElevenLabs Scribe languages and accuracy bands:
  https://elevenlabs.io/docs/overview/capabilities/speech-to-text
- S3. ElevenLabs TTS model languages (v4: Amharic and Hausa, no Yoruba; v3: Hausa and Yoruba, no
  Amharic; neither has Tigrinya or Oromo): https://elevenlabs.io/docs/overview/models
- S4. Gemini API TTS languages: https://ai.google.dev/gemini-api/docs/speech-generation ;
  Cloud Gemini-TTS: https://cloud.google.com/text-to-speech/docs/gemini-tts (am-ET Preview)
- S5. Azure Speech language support (TTS voices; STT, fast transcription and LLM Speech tables):
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support?tabs=tts
- S6. Google Cloud STT v2 languages:
  https://cloud.google.com/speech-to-text/v2/docs/speech-to-text-supported-languages ;
  Chirp 3 HD TTS locales: https://cloud.google.com/text-to-speech/docs/chirp3-hd
- S7. WAXAL dataset card (licences per provider): https://huggingface.co/datasets/google/WaxalNLP
- S8. Spitch SDK: https://pypi.org/project/spitch/ (1.54.0); S8b, secondary:
  https://www.connectingafrica.com/ai/cencori-spitch-build-speech-ai-models-for-african-languages
- S9. Lesan AI (MT for English, Tigrinya and Amharic; no TTS on the site): https://lesan.ai/
- S10. MMS-TTS licences: https://huggingface.co/facebook/mms-tts-amh (and -yor, -hau, -tir, -orm)
- S11. https://huggingface.co/Sunbird/orpheus-3b-tts-multilingual
- S12. https://huggingface.co/travis-moore/sema-tts-afro
- S13. https://huggingface.co/k2-fsa/OmniVoice ("The pre-trained model is licensed under the
  CC-BY-NC")
- S14. https://www.narakeet.com/languages/
- S15. Common Voice 24 Ethiopian mirror:
  https://huggingface.co/datasets/hadamard-2/common-voice-24-ethiopian ; LesanAI Horn-ASR:
  https://huggingface.co/datasets/LesanAI/Horn-ASR
