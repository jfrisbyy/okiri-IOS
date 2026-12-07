# African Latin-script languages: readiness for Okiri

Branch `claude/african-language-readiness`. Scripts and raw results: `ios/tools/language-readiness/` (`african_langs.py`, `fleurs_fetch.py`, `run_mms_multi.py`, `run_whisper_multi.py`, `wiki_counts.py`, `yt_african.sh`, `yt_summarize.py`, `score_african.py`, `tables_african.py`; results in `results/african/`). Date of measurement and source reads: 2026-12-07.

Evidence tags: **[V]** verified from a primary source read in this study, **[M]** measured by us, **[I]** inferred or judged. Tables in the appendix are generated from the JSON files by `tables_african.py`, so the numbers are not hand-copied.

## 1. Bottom line

| Confidence in an A1–C1 Okiri course | Languages | Why |
|---|---|---|
| **High** | Swahili | Only language with every leg: MMS WER 13.9% (Whisper 32.8%), ElevenLabs + Azure + open TTS, strong MT, biggest native video supply, Duolingo exists so demand is proven. |
| **Medium** | Zulu, Hausa, Somali, Shona, Afrikaans*, Nyanja/Chichewa | Usable ASR and at least one TTS route, text supply adequate. Weak spots differ per language (see §6). |
| **Medium-low** | Yoruba, Igbo, Xhosa, Lingala, Luganda, Twi/Akan, Kinyarwanda, Malagasy, Wolof | One leg is missing or weak: ASR (Yoruba, Igbo, Xhosa, Wolof), LLM (Lingala), or unmeasured ASR (Twi, Kinyarwanda, Malagasy). |
| **Low** | Oromo, Fula, Kamba, Luo, Northern Sotho, Kikuyu, Ewe, Bambara, Tswana, Sesotho, Umbundu, Kabuverdianu, Kongo, Tshiluba | No usable TTS and/or poor ASR/text/content. Revisit once own data exists. |

*Afrikaans is not under-served (Duolingo, Google, Azure, ElevenLabs all cover it); it ranks high on readiness but is off-mission.

**Recommended African launch order** (by own-model score, adjusted for mission): 1 Swahili, 2 Zulu, 3 Hausa, 4 Somali, 5 Shona, 6 Yoruba (needs own ASR work; huge demand), 7 Igbo, 8 Lingala (needs human-written text), 9 Twi/Akan (measure ASR first), 10 Nyanja, 11 Xhosa. Afrikaans can go any time as a cheap add.

## 2. Method

- **Candidates.** FLEURS Latin-script African languages, checked against the dataset's language list (20 measured; Swahili, Yoruba, Hausa, Igbo, Zulu, Xhosa, Somali, Wolof, Lingala, Luganda, Nyanja, Shona, Northern Sotho, Oromo, Fula, Kamba, Luo, Umbundu, Afrikaans, Kabuverdianu), plus 10 documentation-only MMS languages (Twi/Akan, Kinyarwanda, Kikuyu, Ewe, Bambara, Kongo, Tshiluba, Malagasy, Tswana, Sesotho). FLEURS has no data for the latter, so **their ASR was not measured** [M-gap]; their ASR score rests on whether an MMS adapter exists (documentation).
- **ASR [M].** 40 FLEURS test utterances per language (selected by sha1 order of id, first recording per id), CPU only. MMS-1b-all with the language adapter, greedy CTC; Whisper large-v3 (faster-whisper, int8, beam 5) only where Whisper lists the language (Swahili, Yoruba, Hausa, Somali, Shona, Afrikaans, Lingala). WER/CER via jiwer after NFC, lowercase, punctuation stripping. Audio fetched into a temp folder outside the repo, treated as untrusted (only the sampled files extracted, python run with `-I`). No audio or weights are committed.
- **TTS [V].** Primary sources read 2026-12-07: Hugging Face MMS-TTS repos and licences, ElevenLabs model pages, Azure and Google voice lists, Gemini TTS docs, WAXAL and BibleTTS dataset cards.
- **Text [V].** NLLB-200 FLORES-200 devtest chrF++ (published metrics files), Robinson 2023 (ChatGPT), LingBench++, Enis & Hopkins, AfroBench; corpus size from FineWeb2 and Wikipedia statistics API. MADLAD/CC-100/Glot500 were not tabulated (compressed sizes only / not read).
- **Content [M].** YouTube search pages for 5 native-language queries per language (news, stories, learn-X, comedy, drama/music), as in the Lingala study. `estimatedResults` is noisy and inflated by loose matching; use it for rank only.
- **Demand [V/I].** Speaker numbers are Wikipedia infobox readings (themselves citing Ethnologue); Ethnologue pages were not fetched. Duolingo "none found" is not proof of absence.
- **Scoring.** Rubric from `docs/language-expansion.md`: ASR 15, LLM 20, TTS 10, native video 20, captions 15, frequency 10, CEFR 10, each 0–3; score = Σ(sub × weight)/3. Two variants: **vendor** (commercial ASR/TTS only) and **own-model** (MMS-style ASR band from our measurement; TTS raised to 2 where commercially usable open single-speaker data exists to fine-tune on). Band for ASR: WER ≤10% →3, ≤20% →2, ≤50% →1, else 0. LLM = best published E→X chrF vs max(NLLB, Google). Video, frequency and CEFR rules are in `score_african.py`; CEFR is a judgement [I].

## 3. Findings

### ASR [M]
- MMS beats Whisper large-v3 everywhere both were run (Swahili 13.9 vs 32.8, Afrikaans 22.9 vs 33.5, Hausa 24.7 vs 81.3, Lingala 11.6 vs 72.2, Shona 22.5 vs 121.0, Somali 42.4 vs 88.3, Yoruba 53.8 vs 98.9). Whisper is not an option for these languages except Swahili and Afrikaans.
- Lingala here (11.6%) matches the earlier study (11.2%).
- Only Swahili (13.9%) and Lingala (11.6%) sit near the ≤10–15% zone; Kabuverdianu (16.6%), Shona (22.5%), Afrikaans (22.9%), Hausa (24.7%), Luo (26.6%), Northern Sotho (28.4%) are workable for pronunciation feedback with a tolerant scorer; Yoruba (53.8%), Oromo (64.7%) and Fula (46.4%) are not.
- **Caveat [V]:** MMS was trained on FLEURS train data. Read speech from the same corpus flatters it. Expect materially worse WER on learner and phone-recorded speech.
- **Licence [V]:** MMS-1b-all is CC-BY-NC 4.0. Measurement only; the product must use our own fine-tuned model (the "own-model path") or a commercial vendor.
- 40 utterances (~10 min) per language gives roughly ±5 points of WER noise [I].

### TTS [V]
- Commercial coverage is thin: ElevenLabs v4 lists Afrikaans, Fula, Hausa, Kamba, Lingala, Luganda, Shona, Somali, Swahili, Wolof, Zulu; v3 adds Yoruba and Chichewa. Azure neural: Afrikaans, Swahili (KE/TZ), Somali, Zulu. Google Cloud TTS: Afrikaans Standard only. Gemini TTS lists many but quality is unmeasured.
- MMS-TTS exists for 15 of the languages but is **cc-by-nc-4.0**: not usable commercially.
- Open commercial-usable training data: WAXAL (Google; CC-BY/CC-BY-SA, single speaker, check per language) and BibleTTS (OpenSLR, CC BY-SA 4.0; Asante/Akuapem Twi, Ewe, Hausa, Lingala, Yoruba). CC-BY-SA needs share-alike review before shipping a derived voice [owner decision].
- No commercial TTS found for Igbo, Xhosa, Northern Sotho, Oromo (as ElevenLabs/Azure), Umbundu, Kabuverdianu, Kongo, Tshiluba, Tswana, Sesotho.

### Text and LLM [V]
- NLLB-200 54.5B chrF++ E→X: Swahili 58.6, Hausa 53.5, Zulu 53.3, Xhosa 48.6, Lingala 48.0, Northern Sotho 50.8, Somali 43.0, Shona 43.4, Igbo 41.4, Yoruba 25.5, Fula 23.9. Full table in the appendix.
- Newer-LLM per-language numbers are scarce: no per-language figures found for GPT-4o/GPT-5/Claude 4.x; AfroBench gives aggregates only. The rubric's LLM column therefore leans on Gemini 2.5 Flash (LingBench++, ≤10 sentences, plain chrF, noisy) and Claude 3 Opus (7 languages, contamination caveat). **Treat LLM scores of 3 as optimistic [I]**; a native-speaker review of generated lessons is required before launch in every language except possibly Swahili.
- ChatGPT-3.5 (2023) was very weak for Lingala (14.7) and Yoruba (13.7): hence Lingala's LLM score of 0 and the "human-written text" recommendation.
- Corpora (FineWeb2 words, M): Afrikaans 1,598, Swahili 570, Somali 369, Hausa 273, Malagasy 164, Kinyarwanda 128, Xhosa 116, Igbo 76, Zulu 72, Yoruba 59, Shona 52, Lingala 11, Wolof 3.8, Umbundu 1.1 (96% Bible). Wikipedia: Afrikaans 148k, Swahili 141k, Hausa 122k, Malagasy 105k, Igbo 49k, Yoruba 41k; Ewe, Bambara, Tshiluba counts could not be fetched (rate limited).

### Content and demand [M/V]
- Swahili has by far the most native content (median first-page views 324k). Afrikaans (84k), Zulu (73k), Xhosa (59k) and Somali (157k) are next. Most others have median first-page views under 30k.
- YouTube's "estimated results" for Twi, Kikuyu, Kamba, Afrikaans reach 1.3M+ but are dominated by loose matches; do not read them as supply [I].
- CC-badged videos: at most 4 per language on the first pages sampled. The caption leg therefore relies on our own ASR.
- Speakers (L1, M): Hausa 58, Yoruba 48, Oromo 45.5, Fula 37, Igbo 34, Somali 24, Lingala 21, Kinyarwanda 15, Tshiluba 15, Zulu 12, Shona 9.6, Wolof 8.2, Xhosa 8, Afrikaans 7.2, Swahili 5.3 (+92 L2). Duolingo verified only for Swahili and Zulu. Diaspora signals (England and Wales Census 2021: Somali 61.8k, Akan 19.7k, Shona 10.6k, Swahili 10.0k, Yoruba 9.8k, Lingala 5.4k; US Swahili-at-home ~401k, category may be broad) favour Somali, Twi/Akan, Yoruba, Swahili.

## 4. Per-language confidence for an A1–C1 course

Confidence = can we build and ship all course legs (text, audio, pronunciation feedback, captions) at acceptable quality with a native reviewer. [I] unless noted.

| Language | Confidence | Main risk / what would raise it |
|---|---|---|
| Swahili | High | Few. Native review of C-level text. |
| Zulu | Medium | ASR 33% (own fine-tune needed); TTS from ElevenLabs v4/Azure. Orthography nuances. |
| Hausa | Medium | ASR 25% ok; TTS ElevenLabs + BibleTTS/WAXAL. Hooked letters/tones in text. |
| Somali | Medium | ASR 42% weak; TTS strong (Azure, ElevenLabs). Large diaspora demand. |
| Shona | Medium | ASR 22.5% good; TTS ElevenLabs v4; text adequate. |
| Afrikaans | Medium-high | Fully served already; low mission value. |
| Nyanja/Chichewa | Medium | ASR 32%; ElevenLabs v3 only. |
| Yoruba | Medium-low | ASR 54%, tonal diacritics; TTS ok; strong demand. Needs own ASR. |
| Igbo | Medium-low | No commercial TTS; open data exists (WAXAL). ASR 39%. |
| Xhosa | Medium-low | No TTS route found; ASR 38%. |
| Lingala | Medium-low | ASR excellent (11.6%); LLM text weak, human-authored content required; TTS ElevenLabs. |
| Luganda | Medium-low | ASR 38%; TTS ElevenLabs v4 + WAXAL. |
| Twi/Akan | Medium-low | ASR not measured; strong open TTS data and content. Measure with Common Voice/WAXAL ASR. |
| Kinyarwanda, Malagasy | Medium-low | ASR not measured; text supply good; TTS only NC MMS. |
| Wolof | Medium-low | ASR 40%; LLM 2; ElevenLabs v4 voice. |
| Others (Oromo, Fula, Kamba, Luo, N. Sotho, Kikuyu, Ewe, Bambara, Tswana, Sesotho, Umbundu, Kabuverdianu, Kongo, Tshiluba) | Low | See appendix; mostly missing TTS and thin content. |

## 5. Owner decisions

1. **Own-model path.** Approve a budget to fine-tune MMS (ASR) and VITS/MMS-style TTS on WAXAL/BibleTTS for the top languages. MMS weights are NC; confirm whether we train from the architecture on commercially usable data or use another base (Omnilingual ASR, Apache 2.0, ASR only).
2. **CC-BY-SA data.** Decide whether share-alike on WAXAL/BibleTTS-derived voices is acceptable.
3. **Launch order.** Confirm Swahili → Zulu → Hausa → Somali → Shona; decide whether Yoruba (large demand, weak ASR) jumps the queue.
4. **Native reviewers.** Required for every language; LLM quality is not independently verified.
5. **Mission fit.** Afrikaans is cheap but not under-served.
6. **Measurement gaps.** Approve a follow-up measuring ASR on Common Voice / WAXAL for the 10 docs-only languages and a real learner-speech sample.

## 6. Caveats and conflicts

- Sample sentences differ per language (each language's own FLEURS test), so WERs are not strictly comparable; 40 utterances is a small sample.
- Whisper audio decode: PyAV failed in this environment (`metadata_errors` argument); audio is decoded with soundfile instead. No effect on results.
- Wikipedia counts missing: Ewe, Bambara, Tshiluba (rate limit); none exist for Kamba, Luo, Umbundu, Kabuverdianu.
- Northern Sotho L1 conflicts between sources (3.2M vs ~6.2M).
- The brief says not to touch `ios/` but also asks for deliverables under `ios/tools/language-readiness/`; I wrote only there plus this doc. The harness-supplied commit trailers (Sonnet 5.5, a different session id) differ from the brief's; the brief's trailers are used, and no model identifier appears in commit text beyond that trailer.
- Not verified: Spitch, Lelapa TTS, Awarri, Gamayun, Common Voice TTS; Duolingo Xhosa announcement.

## Appendix: generated tables

## ASR (FLEURS test, 40 utts, CPU, WER/CER %)

| Language | MMS-1b-all WER | CER | Whisper-lv3 WER | CER | audio s |
|---|---|---|---|---|---|
| Swahili | 13.9 | 3.7 | 32.8 | 7.3 | 572 |
| Yoruba | 53.8 | 17.8 | 98.9 | 49.1 | 705 |
| Hausa | 24.7 | 7.9 | 81.3 | 29.6 | 845 |
| Igbo | 39.0 | 11.6 | – | – | 692 |
| Zulu | 33.3 | 6.7 | – | – | 672 |
| Xhosa | 38.5 | 7.2 | – | – | 551 |
| Somali | 42.4 | 12.3 | 88.3 | 29.9 | 596 |
| Wolof | 40.1 | 12.3 | – | – | 736 |
| Lingala | 11.6 | 3.4 | 72.2 | 15.5 | 753 |
| Luganda | 38.4 | 7.0 | – | – | 685 |
| Nyanja | 31.9 | 6.3 | – | – | 707 |
| Shona | 22.5 | 4.2 | 121.0 | 26.8 | 577 |
| Northern Sotho | 28.4 | 7.8 | – | – | 822 |
| Oromo | 64.7 | 17.6 | – | – | 435 |
| Fula | 46.4 | 13.6 | – | – | 592 |
| Kamba | 40.5 | 9.6 | – | – | 681 |
| Luo | 26.6 | 5.4 | – | – | 552 |
| Umbundu | 43.1 | 13.0 | – | – | 1034 |
| Afrikaans | 22.9 | 7.0 | 33.5 | 11.3 | 525 |
| Kabuverdianu | 16.6 | 4.5 | – | – | 555 |

## TTS

| Language | MMS-TTS (NC) | ElevenLabs v3 | v4 | Azure | Google Cloud | Gemini TTS | open data / other |
|---|---|---|---|---|---|---|---|
| Swahili | yes | yes | yes | 4 voices | no | yes | WAXAL TTS swa (CC-BY-SA-4.0, Makerere / Loud and Clear) |
| Yoruba | yes | yes | no | no | no | no | WAXAL TTS yor (CC-BY-SA-4.0, Media Trust); BibleTTS yor (CC-BY-SA-4.0, single speaker) |
| Hausa | yes | yes | yes | no | no | yes | WAXAL TTS hau (CC-BY-SA-4.0); BibleTTS hau (CC-BY-SA-4.0); Intron Sahara Hausa TTS (commercial, per press, unverified) |
| Igbo | no | no | no | no | no | yes | WAXAL TTS ibo (CC-BY-SA-4.0); Gemini 3.8 Flash only (not Flash-Lite) |
| Zulu | no | no | yes | 2 voices | no | no | Lelapa Vulavula TTS not confirmed (docs list STT/translation only) |
| Xhosa | no | no | no | no | no | no | none found |
| Somali | yes | yes | yes | 2 voices | no | yes | Gemini Flash only (not Flash-Lite) |
| Wolof | no | no | yes | no | no | no | WAXAL card lists wol TTS (AIMS Senegal, CC-BY-SA-4.0) but wol config commented out in README |
| Lingala | no | yes | yes | no | no | yes | BibleTTS lin (CC-BY-SA-4.0, single speaker) |
| Luganda | yes | no | yes | no | no | yes | WAXAL TTS lug (CC-BY-SA-4.0, Makerere/Loud and Clear); BibleTTS lug in paper only (not on OpenSLR) |
| Nyanja/Chichewa | yes | yes | no | no | no | yes | BibleTTS Chichewa in paper only (not on OpenSLR) |
| Shona | yes | no | yes | no | no | no | WAXAL ASR only |
| Northern Sotho | no | no | no | no | no | yes | Gemini lists Northern Sotho (Flash and Flash-Lite) |
| Oromo | yes | no | no | no | no | no | WAXAL ASR only |
| Fula | yes | no | yes | no | no | yes | WAXAL TTS ful (CC-BY-SA-4.0, Media Trust); Gemini lists Nigerian Fulfulde; ElevenLabs v4 lists Fula (Pulaar) |
| Kamba | no | no | yes | no | no | yes |  |
| Luo | no | no | no | no | no | no | WAXAL TTS luo (CC-BY-SA-4.0, Loud and Clear); BibleTTS luo in paper only; Intron Dholuo (LinkedIn claim) |
| Umbundu | no | no | no | no | no | no | none found |
| Afrikaans | no | yes | yes | 2 voices | yes | yes | Google Cloud TTS af-ZA-Standard-A (Standard voice) |
| Kabuverdianu | no | no | no | no | no | no | none found |
| Twi/Akan | yes | no | no | no | no | yes | MMS aka exists (twi does not); WAXAL twi/fat TTS (CC-BY 4.0, Univ. Ghana); BibleTTS Akuapem+Asante Twi (CC-BY-SA-4.0) |
| Kinyarwanda | yes | no | no | no | no | yes |  |
| Kikuyu | yes | no | no | no | no | yes | WAXAL TTS kik (CC-BY-SA-4.0, Loud and Clear); BibleTTS Kikuyu in paper only |
| Ewe | yes | no | no | no | no | no | WAXAL TTS ewe (CC-BY-4.0, Univ. Ghana); BibleTTS ewe (CC-BY-SA-4.0) |
| Bambara | yes | no | no | no | no | no | WAXAL card lists Bambara TTS (AIMS Senegal) but bam_tts config commented out in README |
| Kongo | no | no | no | no | no | yes | Gemini lists Kongo |
| Tshiluba | no | no | no | no | no | no | none found |
| Malagasy | yes | no | no | no | no | no |  |
| Tswana | no | no | no | no | no | no | Azure tn-* strings seen only in non-TTS tables |
| Sesotho | no | no | no | no | no | yes | Gemini lists Southern Sotho, Flash only |

## Text (FLORES-200 devtest chrF++, NLLB-200 54.5B) and corpora

| Language | E→X | X→E | Wikipedia articles | FineWeb2 words (M) |
|---|---|---|---|---|
| Swahili | 58.6 | 66.1 | 140662 | 569.5 |
| Yoruba | 25.5 | 46.3 | 41393 | 58.9 |
| Hausa | 53.5 | 57.3 | 122452 | 273.4 |
| Igbo | 41.4 | 54.4 | 49363 | 75.6 |
| Zulu | 53.3 | 61.5 | 13118 | 71.7 |
| Xhosa | 48.6 | 59.9 | 2603 | 115.9 |
| Somali | 43.0 | 52.8 | 14198 | 368.8 |
| Wolof | 29.7 | 41.2 | 1766 | 3.8 |
| Lingala | 48.0 | 50.6 | 5364 | 11.2 |
| Luganda | 39.8 | 46.7 | 6220 | 12.3 |
| Nyanja | 44.0 | 51.3 | 1168 | 62.6 |
| Shona | 43.4 | 50.5 | 11996 | 52.0 |
| Northern Sotho | 50.8 | 62.0 | 9140 | 6.4 |
| Oromo | 37.5 | 50.2 | 1973 | 19.2 |
| Fula | 23.9 | 33.5 | 22905 | 0.5 |
| Kamba | 25.9 | 34.0 | – | 0.7 |
| Luo | 38.5 | 43.7 | – | 2.0 |
| Umbundu | 26.6 | 31.5 | – | 1.1 |
| Afrikaans | 64.3 | 76.0 | 148413 | 1598.4 |
| Kabuverdianu | 42.8 | 68.4 | – | 2.4 |
| Twi/Akan | 37.9 | 47.6 | 4749 | 5.9 |
| Kinyarwanda | 49.7 | 56.0 | 11418 | 127.6 |
| Kikuyu | 37.1 | 47.8 | 3077 | 0.7 |
| Ewe | 39.0 | 40.1 | – | 8.2 |
| Bambara | 30.5 | 40.7 | – | 0.9 |
| Kongo | 45.3 | 42.9 | 2162 | 2.6 |
| Tshiluba (Luba-Lulua) | 35.2 | 41.3 | – | 2.7 |
| Malagasy | 50.0 | 57.5 | 104579 | 164.1 |
| Tswana | 48.5 | 51.8 | 6136 | 6.2 |
| Sesotho | 46.1 | 61.6 | 2312 | 79.3 |

## YouTube sampling (5 native queries per language)

| Language | median est. results | median first-page views | CC-badged | channels |
|---|---|---|---|---|
| Swahili | 1263084 | 324002 | 0 | 44 |
| Yoruba | 136174 | 4151 | 0 | 51 |
| Hausa | 199181 | 5389 | 0 | 28 |
| Igbo | 2541 | 7425 | 1 | 53 |
| Zulu | 2640 | 72744 | 1 | 54 |
| Xhosa | 1951 | 58717 | 1 | 37 |
| Somali | 151879 | 156508 | 2 | 39 |
| Wolof | 252603 | 28845 | 1 | 38 |
| Lingala | 571135 | 19432 | 2 | 36 |
| Luganda | 327086 | 8129 | 1 | 50 |
| Nyanja | 26865 | 8869 | 2 | 42 |
| Shona | 1213 | 11431 | 1 | 50 |
| Northern Sotho | 27422 | 19638 | 2 | 48 |
| Oromo | 182941 | 26813 | 0 | 52 |
| Fula | 7676 | 3009 | 0 | 29 |
| Kamba | 821955 | 8486 | 2 | 57 |
| Luo | 22103 | 3190 | 1 | 52 |
| Umbundu | 1845 | 2106 | 0 | 32 |
| Afrikaans | 1263170 | 84218 | 4 | 40 |
| Kabuverdianu | 1753 | 4040 | 3 | 37 |
| Twi/Akan | 1429852 | 34263 | 3 | 54 |
| Kinyarwanda | 44865 | 11187 | 0 | 41 |
| Kikuyu | 1361428 | 37328 | 1 | 52 |
| Ewe | 721742 | 15159 | 0 | 34 |
| Bambara | 88620 | 28907 | 3 | 46 |
| Kongo | 2247 | 3233 | 2 | 49 |
| Tshiluba | 1799 | 3190 | 0 | 30 |
| Malagasy | 10330 | 11684 | 0 | 40 |
| Tswana | 15265 | 17711 | 2 | 34 |
| Sesotho | 2945 | 51934 | 0 | 37 |

## Speakers and apps

| Language | L1 (M) | L2 (M) | Duolingo | other apps |
|---|---|---|---|---|
| Swahili | 5.3 | 92 | live (VERIFIED: Wikipedia Duolingo artic | uTalk, Pimsleur (VERIFIED site map), Mango 'Learn Swahili' (VERIFIED), Ling (VERIFIED) |
| Yoruba | 48 | 2.0 | none-found (not in Wikipedia Duolingo ar | uTalk, Ling |
| Hausa | 58 | 36 | none-found | uTalk |
| Igbo | 34 | None | none-found | uTalk, Mango 'Learn Igbo' (VERIFIED), Ling |
| Zulu | 12 | 16 | live (VERIFIED: Duolingo blog 26 Aug 202 | uTalk |
| Xhosa | 8 | 11 | unknown (announced 2021 per Quartz/Stuff | uTalk |
| Somali | 24 | None | none-found | uTalk, Ling, Mango (English for Somali speakers only, not Learn Somali) |
| Wolof | 8.2 | 9.5 | none-found | uTalk |
| Lingala | 21 | 20 | none-found | uTalk |
| Luganda | 5.6 | 5.4 | none-found | uTalk |
| Nyanja/Chichewa | 7 | None | none-found | uTalk (Chichewa/Nyanja) |
| Shona | 9.6 | 4.5 | none-found | uTalk |
| Northern Sotho (Sepedi) | 3.2 | 9.1 | none-found |  |
| Oromo | 45.5 | None | none-found | uTalk |
| Fula | 37 | 2.7 | none-found |  |
| Kamba | 4.6 | 0.6 | none-found |  |
| Luo (Dholuo) | 4.2 | None | none-found |  |
| Umbundu | 7 | None | none-found |  |
| Afrikaans | 7.2 | 10.3 | none-found (not in Wikipedia Duolingo ar | uTalk, Ling |
| Kabuverdianu | 0.871 | None | none-found | Pimsleur: not listed (VERIFIED site map; Haitian only) |
| Twi/Akan | 8.9 | 1.0 | none-found | Pimsleur 'Twi' (VERIFIED) |
| Kinyarwanda | 15 | None | none-found | uTalk |
| Kikuyu | 8.3 | None | none-found |  |
| Ewe | 5.0 | None | none-found |  |
| Bambara | 4.2 | 10 | none-found |  |
| Kongo (Kikongo) | 6.0 | 5.0 | none-found |  |
| Tshiluba | 15 | None | none-found |  |
| Malagasy | 25 | None | none-found | uTalk |
| Tswana (Setswana) | 4.1 | 2.7 | none-found | uTalk |
| Sesotho | 5.6 | 7.9 | none-found | uTalk |

## Rubric scores (0–100)

| Language | set | ASR v/o | LLM | TTS v/o | video | captions v/o | freq | CEFR | score vendor | score own-model |
|---|---|---|---|---|---|---|---|---|---|---|
| Swahili | measured | 3/2 | 3 | 3/3 | 3 | 2/3 | 2 | 2 | 88 | 88 |
| Afrikaans | measured | 2/1 | 3 | 3/3 | 3 | 2/2 | 2 | 2 | 83 | 78 |
| Zulu | measured | 1/1 | 3 | 3/3 | 2 | 2/2 | 1 | 2 | 68 | 68 |
| Hausa | measured | 2/1 | 3 | 2/2 | 2 | 2/1 | 2 | 2 | 73 | 63 |
| Somali | measured | 1/1 | 3 | 3/3 | 2 | 1/1 | 1 | 1 | 60 | 60 |
| Twi/Akan | docs-only | 0/1 | 3 | 1/2 | 3 | 0/1 | 0 | 1 | 47 | 60 |
| Luganda | measured | 1/1 | 3 | 2/2 | 2 | 1/1 | 1 | 1 | 57 | 57 |
| Igbo | measured | 1/1 | 3 | 0/2 | 1 | 1/1 | 1 | 2 | 47 | 53 |
| Xhosa | measured | 1/1 | 3 | 0/0 | 2 | 1/1 | 1 | 2 | 53 | 53 |
| Nyanja | measured | 1/1 | 3 | 2/2 | 1 | 1/1 | 1 | 2 | 53 | 53 |
| Shona | measured | 1/1 | 3 | 2/2 | 1 | 1/1 | 1 | 2 | 53 | 53 |
| Malagasy | docs-only | 0/1 | 3 | 1/1 | 1 | 0/1 | 2 | 2 | 43 | 53 |
| Yoruba | measured | 1/0 | 3 | 2/2 | 2 | 1/0 | 1 | 2 | 60 | 50 |
| Kamba | measured | 0/1 | 3 | 2/2 | 2 | 0/1 | 0 | 0 | 40 | 50 |
| Kinyarwanda | docs-only | 0/1 | 3 | 1/1 | 1 | 0/1 | 1 | 2 | 40 | 50 |
| Wolof | measured | 1/1 | 2 | 2/2 | 2 | 1/1 | 0 | 1 | 47 | 47 |
| Ewe | docs-only | 0/1 | 2 | 1/2 | 2 | 0/1 | 0 | 1 | 33 | 47 |
| Lingala | measured | 1/2 | 0 | 2/2 | 2 | 1/2 | 1 | 0 | 33 | 43 |
| Northern Sotho | measured | 1/1 | 3 | 0/0 | 1 | 1/1 | 0 | 2 | 43 | 43 |
| Luo | measured | 1/1 | 3 | 0/2 | 1 | 1/1 | 0 | 0 | 37 | 43 |
| Kabuverdianu | measured | 1/2 | 3 | 0/0 | 0 | 1/2 | 0 | 1 | 33 | 43 |
| Sesotho | docs-only | 0/0 | 3 | 0/0 | 2 | 0/0 | 1 | 2 | 43 | 43 |
| Oromo | measured | 0/0 | 3 | 1/1 | 2 | 0/0 | 0 | 1 | 40 | 40 |
| Fula | measured | 1/1 | 3 | 2/2 | 0 | 1/1 | 1 | 0 | 40 | 40 |
| Kikuyu | docs-only | 0/1 | 0 | 1/2 | 3 | 0/1 | 0 | 0 | 23 | 37 |
| Tswana | docs-only | 0/0 | 2 | 0/0 | 1 | 0/0 | 0 | 2 | 27 | 27 |
| Bambara | docs-only | 0/1 | 0 | 1/2 | 1 | 0/1 | 0 | 0 | 10 | 23 |
| Umbundu | measured | 1/1 | 1 | 0/0 | 0 | 1/1 | 0 | 0 | 17 | 17 |
| Tshiluba | docs-only | 0/0 | 2 | 0/0 | 0 | 0/0 | 0 | 0 | 13 | 13 |
| Kongo | docs-only | 0/0 | 1 | 0/0 | 0 | 0/0 | 0 | 0 | 7 | 7 |
