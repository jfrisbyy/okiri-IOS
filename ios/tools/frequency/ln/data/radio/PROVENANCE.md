# Radio transcripts: provenance

`radio_transcripts.jsonl.gz` holds ASR transcripts only. No audio is stored in the repo.

| Item | Value |
|---|---|
| Audio source | Congolese Speech Radio Corpus (CSRC), Lingala part (274 h in the original: 187.6 h radio archives, 86.4 h Creative-Commons YouTube clips, per the paper's Table 5) |
| Original publication | Kimanuka, U.; wa Maina, C.; Büyük, O. (2023). *Speech Recognition Datasets for Congolese Languages*. Mendeley Data V1, DOI 10.17632/28x8tc9n9k.1. Data in Brief article PMC10700368 |
| Copy read | `BantuLanguagesInitiative/CSRC` on Hugging Face (repackaging, same CC BY 4.0; shards 37, 41, 45, 49, 53, 57, 61, 65; `quality_score` 3 only, 6-30 s chunks; every 6th Lingala chunk of each shard). The Mendeley download itself was behind a Cloudflare challenge and was not used |
| Licence | CC BY 4.0 (Mendeley licence record and the Hugging Face card). Attribution: Kimanuka et al. 2023, as above; Hugging Face packaging by Bantu Languages Initiative. The Mendeley page notes third-party content in the dataset may need further permission; the paper says the authors hold written agreements with the broadcasters |
| Content | News bulletins ("journal lingala", morning and evening), 2015-2022, mostly Radio Okapi by the file names. Formal news register with interview clips |
| Radio Okapi site | radiookapi.net states no reuse licence, so it was **not** crawled |
| Recogniser | `facebook/mms-1b-all` + `lin` adapter (CC-BY-NC 4.0 weights: research / pre-commercial use only), greedy CTC, CPU, fp32 |
| Gate | `conf_mean` (mean max-probability over non-blank frames) >= 0.90 and >= 3 words. `calibration.json` has the WER by confidence band on WAXAL clips |
| Transcribed | 8.21 h in 1,184 chunks; kept 7.5 h in 1,085 chunks (see `radio_stats.json`) |
| Transcribed on | 7-8 December 2026 |
| Fields | `segment_id`, `text`, `dur` s, `conf_mean`, `conf_min10`, `blank_frac`, `source_id`, `source_file`, `date` (parsed from file name), `slot`, `program`, `start_s` |

The transcripts are machine output with an expected 12-30% word error rate. They are not reference text.
