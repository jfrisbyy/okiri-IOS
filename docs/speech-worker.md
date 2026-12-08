# Speech worker: Okiri's own speech service (Lingala first, on Meta MMS)

Status: built and tested on CPU, 7 December 2026. Nothing is deployed. Code: `speech-worker/`.
Evidence tags as elsewhere in `docs/`: [M] measured here, [V] verified at a source,
[I] inferred or estimated.

## 1. What it is and why

The commercial providers cover English, French and the other big languages. They do not
cover Lingala (`docs/language-expansion.md` §3). The owner decided on 8 December 2026
(`docs/redesign-pass3-notes.md`, "Lingala: build on Meta's MMS now") to build Lingala speech
on Meta's MMS while Okiri is pre-commercial, and to treat **our own collected data as the
lasting asset**.

The speech worker is a separate Python service, not an Edge Function, because it holds a
1B-parameter model in memory. It gives Okiri:

| Capability | Endpoint | Model (config) |
|---|---|---|
| Batch captioning: time-aligned segments, word timestamps and confidences | `POST /v1/captions/jobs` (URL) or `/v1/captions/jobs/upload` (file), `GET /v1/captions/jobs/{id}` | `facebook/mms-1b-all` + per-language adapter |
| Near-real-time chunked recognition for the speaking engine | `POST /v1/asr/stream/{session}` (PCM16 chunks) or `WS /v1/asr/ws` | same |
| Forced alignment of known text (word times for a given transcript) | `POST /v1/align` | same |
| Code-switch spans: where the learner switched to their own language | `POST /v1/codeswitch` | target adapter + native pass + text language evidence |
| TTS | `POST /v1/tts` | per-language VITS map |
| Data flywheel: clips, captions, corrections, review | `POST /v1/corrections`, `POST /v1/corrections/{id}/review`, `GET/DELETE /v1/clips/{id}` | SQLite locally; Supabase SQL for review |
| Optional LLM correction pass, corrected spans marked | `correct: true` on a caption job | stub `LlmCorrector` behind the `Corrector` interface |

Every model, language and threshold is in `speech-worker/config/worker.toml`. Single values
can be overridden by environment variables (`OKIRI_SPEECH__ASR__DEVICE=cuda`). Adding any of
MMS's 1,162 languages is one config line: `yo = { adapter = "yor" }`.

## 2. Measured on CPU (smoke run, 7 December 2026) [M]

Setup: 4 vCPUs, no GPU, float32, `torch.set_num_threads(4)`. FLEURS Lingala **test** split,
one recording per sentence. The first clips are the sentences measured in
`docs/language-expansion.md` §3.2, so the numbers are comparable. Everything runs through the
worker's own pipelines (silence windows, greedy CTC, word grouping), not a bare model call.
Raw output: `speech-worker/results/smoke_cpu.json`. Downloads were kept in a scratch folder
and run with `python -I`.

| Measure | Result |
|---|---|
| Model load (1B base + `lin` adapter, local disk) | 28.5 s cold; 3.7–4.4 s with the OS file cache warm |
| **Batch captioning**, 10 utterances, 205 s of audio | **WER 12.3%, CER 4.2%**, real-time factor **0.36–0.43** (about 2.5× faster than real time on 4 vCPU) |
| The same model in `docs/language-expansion.md` §3.2 (40 utterances, bare model call) | WER 11.2%, CER 3.4%: consistent |
| Word timestamps: greedy-CTC word times vs forced alignment of the reference text | Mean boundary difference 7 ms over 209 exactly-recognised words. This checks consistency between the two code paths. It is **not** accuracy against human-marked times, which needs a hand-timed set |
| **Chunked live recognition**, 0.5 s chunks, 4 utterances | **WER 15.0%**, CER 8.5%, against batch WER 8.0% on the same 4 utterances. Words become final 1.35 s (audio time) after they end. **Compute 1.40 s mean, 1.93 s p90 per 0.5 s chunk: not real-time on CPU** |
| Live recognition before the left-context and agreement fix | WER 186% (hallucinations such as "merererere" on 1 s buffers): the reason for §4.2 |
| **TTS, `khof312/mms-tts-lin`** (the only MMS-format Lingala voice) | RTF 0.25, but **unintelligible**: MMS ASR on its output gives WER 97.6%, CER 67.9% (5 sentences). Not usable (§6) |
| TTS pipeline check, `facebook/mms-tts-fra` → MMS French ASR | WER 0% and 14% on two sentences |
| **Code-switch**: Lingala clip + French or English sentence (MMS-TTS) + Lingala clip, 3 mixed clips | All 3 switches found. Native-run text: "je ne sais pas comment dire" (complete), "i want to go to the market" (complete), and only "l…" of "le marché du samedi". Time recall 0.65 / 0.31 / 0.61 (mean 0.52; the TTS span includes its own silence padding); precision 1.0 / 1.0 / 0.64 |
| Code-switch false alarms: 3 pure-Lingala clips × French and English native passes, 106 s | 0.66 s marked native ("p na"): **0.6% of audio** |
| Fine-tuning script, CPU dry run (2 steps, batch 2, 4 clips) | 23.5 s per step; 2,254,929 trainable parameters; the saved adapter loads back into the worker through `adapter_path` and evaluates |

What the numbers say:

- **Batch captioning on CPU is viable** for the feed: at RTF about 0.4 on 4 vCPU, one machine
  captions roughly 50 hours of audio a day.
- **Live Lingala needs a GPU.** On 4 vCPU each 0.5 s chunk costs about 1.4 s of compute. A GPU
  runs the 1B model 30–100× faster [I], which brings a chunk well under 100 ms.
- **Streaming costs accuracy** (15% vs 8% WER on the same clips). The cause is shorter context
  per decode. Larger chunks (1 s) and a longer `left_context_s` trade latency for accuracy;
  tune them on the GPU.
- **Code-switch detection works on text evidence, not confidence**, and it is conservative:
  few false alarms, partial recall. Confidence alone found nothing (§4.3). Real learner
  speech, not TTS, is the next test. The obvious gains are an acoustic language ID run on
  `unsure` spans, and lexicons built from Okiri's own captions.
- **There is no usable open Lingala TTS in MMS format** (§6).

## 3. Architecture

```
 Edge Functions (ingest, speak-assist, …) ── Bearer token ──► speech worker (FastAPI, 1 process)
                                                             │
   captions job ─► fetch (https only, public IPs, size cap) ─┤
                   decode (soundfile → ffmpeg fallback) ─────┤
                   silence windows ≤ 30 s ───────────────────┤
                   MMS-1b-all + adapter (LRU, lock) ─────────┤─► CTC log-probs per window
                   greedy CTC → token frame runs ────────────┤─► words: start, end, confidence
                   caption segments (pause / 6 s / 84 chars)─┤
                   optional Corrector (LLM stub) ────────────┤─► corrected spans marked
                   store (clip + caption v1 + provenance) ───┘
   live chunks ─► StreamSession: left context + local agreement ─► final / interim words
   codeswitch ─► target pass + native pass + TextLid (+ MMS-LID) ─► target/native/unsure runs
   tts ─► per-language VITS map ─► WAV (+ licence headers)
```

Module map (`speech-worker/okiri_speech/`):

- `config.py`: typed config, TOML plus env overrides, validated at start.
- `asr/mms.py`: one base model; adapters (about 9 MB each) cached as state dicts and swapped
  under a lock. `adapter_path` points a language at our own fine-tuned adapter folder.
- `asr/whisper.py` (faster-whisper) and `asr/provider.py` (an interface for Deepgram and the
  like; the worker never calls a paid provider on its own): other native-language passes.
- `alignment.py`: pure numpy. Greedy CTC with frame runs, Viterbi forced alignment, and
  interpolation for words with no alignable characters.
- `segmenting.py`: silence detection, window planning, caption segments.
- `streaming.py`: chunk sessions (see §4.2).
- `correction.py`: `Corrector` interface, `NullCorrector`, the `LlmCorrector` stub, and
  `apply_correction`.
- `codeswitch.py` + `textlid.py` + `lid.py`: span-level language decisions.
- `tts.py`, `store.py`, `engine.py` (pipelines), `api.py` (HTTP).

### 3.1 Captions: the output shape

```json
{ "lang": "ln", "duration_s": 14.3, "model": "facebook/mms-1b-all:lin",
  "real_time_factor": 0.36, "corrected_by": null,
  "text": "…", "heard_text": "…",
  "segments": [ { "start": 1.96, "end": 6.1, "text": "…", "heard_text": "…", "confidence": 0.94,
      "words": [ { "text": "basalelaka", "start": 1.96, "end": 2.66, "confidence": 0.97,
                   "lang": "ln", "source": "heard", "timing": "acoustic", "low_confidence": false } ],
      "corrections": [] } ] }
```

Word confidence is the mean frame probability of the word's characters along the best CTC
path. Words below `alignment.low_confidence` (0.55) are flagged.

### 3.2 Corrected words are never mistaken for heard words

The LLM pass (`correction.mode = "llm"`, off by default) sends only low-confidence segments,
with low-confidence words starred, and asks for spelling and word-boundary fixes only.
`apply_correction` diffs the reply against the heard words:

- unchanged words keep `source: "heard"`, their acoustic times and their confidence;
- changed or inserted words get `source: "corrected"`, `heard` (what the recogniser had),
  `confidence: null`, and timing `aligned` (forced alignment of the new text to that span)
  or `interpolated`;
- each change is listed in `segment.corrections`, and `heard_text` still gives the
  recogniser's own words;
- rewrites changing more than `max_edit_ratio` (35%) of a segment are rejected.

Downstream rules:

- pronunciation scoring and learner credit read `source`;
- the store keeps LLM corrections as `proposed` until a person accepts them (enforced in
  SQLite and by a CHECK in the Supabase SQL);
- the training export never uses an LLM correction a person has not accepted.

The stub needs one injected function, `complete(prompt) -> str`, to go live.

## 4. How the app calls it

### 4.1 Per-language routing

`docs/speaking-engine-design.md` routes each capability per language to the best provider.
`TargetLanguageConfig` (`asrLocale`, `LanguageCapability.speechRecognition`) is the seam on
the phone. The proposal (needs app work, not done here):

| Capability | Languages providers cover (fr, es, …) | Lingala and other MMS-only languages |
|---|---|---|
| Feed captions | Supadata / provider transcripts | `ingest` → `POST /v1/captions/jobs` with the clip URL, `store: true` with the clip's licence and `consent_scope: "service_only"` (or `training` where the licence allows) |
| Live speaking | Deepgram Nova-3 `multi` straight from the phone | phone → `speak-stream` Edge Function (new) → `/v1/asr/stream/{session}` in 0.5–1 s PCM chunks; or the worker's WebSocket behind a short-lived token minted like `speak-token` |
| English/French span detection (bridge) | Deepgram's per-word `language` | `/v1/codeswitch` (target `ln`, native = the learner's language) on each breath group; runs go to the existing `CodeSwitchSegmenter` → `speak-assist` bridge |
| Post-session analysis and recap | provider batch | captions job on the session recording, `source_kind: "learner_speech"`, `consent_scope` from the learner's setting |
| TTS | ElevenLabs | ElevenLabs v4 if its Lingala passes native review; the worker's `/v1/tts` is development-only (see §6) |

A per-language entry would carry `{asr: "deepgram" | "worker", tts: "elevenlabs" | "worker"}`,
stored server-side so routing changes without a release.

### 4.2 Live recognition details

Each `POST /v1/asr/stream/{session}?lang=ln` adds a chunk. The server keeps the uncommitted
audio and re-decodes it with `left_context_s` (2 s) of already-committed audio in front,
because MMS hallucinates on very short inputs (measured: "merererere" on 1 s buffers without
it). A word becomes **final** when:

- it ends more than `commit_lag_s` (0.8 s) before the buffer's end; and
- the previous decode had the same word at the same place ("local agreement").

Everything else is **interim**. Buffers over `max_buffer_s` (12 s) are force-committed, so
compute stays bounded. Send `final=true` at the end of a breath group.

### 4.3 Code-switch detection

The worker runs two passes over the same audio:

- the **target pass**: MMS with the Lingala adapter;
- the **native pass**: MMS with the `fra`/`eng` adapter by default, at no extra memory; or
  faster-whisper; or a provider through `ProviderRecognizer`.

It aligns the two passes' words by time, then decides per span.

**Measured: recogniser confidence does not separate the languages.** Lingala spelling is
close to phonemic, so the Lingala adapter writes French speech as *je ne sai pas komen dire*
at 0.87–0.99 confidence, and the French adapter writes Lingala as *bato bayebi biloko* at
0.98–1.00. Mean confidence over a mixed clip: Lingala pass 0.977, French pass 0.978.

What does separate them is the **text**: whether each pass's words look like their language.
`TextLid` builds a character trigram model and a word list per language from a word-frequency
file. Those files are in `speech-worker/data/lexicons/`, built from FLEURS **train**
transcripts (CC-BY 4.0) with `scripts/build_lexicon.py`.

Mean log-probability per character, with the in-list bonus:

| Speech | Native pass text scored as its own language | Target pass text scored as Lingala |
|---|---|---|
| French | *je ne sais pas comment dire* as French: −1.32 | *je ne sai pas komen dire*: −2.52 |
| Lingala | *bato bayebi biloko* as French: −3.63 | *bato bayebi biloko*: −0.97 |

Each unit's decision is `(native confidence + text score) − (target confidence + text score)`
against `native_margin`. Then:

- one-word islands become `unsure`, the same rule as `CodeSwitchSegmenter` rule 1;
- native runs shorter than 0.25 s become `unsure`;
- optional acoustic language ID (`lid = "mms-lid"`, `facebook/mms-lid-126`) can confirm or
  veto each run.

The output runs use the app's shape: `target` / `native` / `unsure`, with times, text and
scores. Two cases still need the LLM:

- loanwords (*weekend*, French words long since part of Kinshasa Lingala);
- meta-talk ("comment on dit…").

`speak-assist`'s existing lexicon check and meta-talk stripping (§1.5–1.6) handle them.
**Kinshasa Lingala borrows heavily from French**, so the word lists should come from Okiri's
own corrected captions as soon as there are enough, and the French list should not
penalise established loans.

## 5. The data flywheel

Tables (SQLite in `store.py`; Supabase shape in
`speech-worker/sql/speech_data.supabase.sql`, **FOR REVIEW ONLY**, not a numbered migration):

- `clips`: language, audio hash, duration, `source_kind`, source reference, **licence**,
  **consent_scope** (`training` / `service_only` / `none`), a pseudonymous `speaker_ref`, and a
  fixed `split`.
- `captions`: versioned, never overwritten. `kind`: `asr`, `asr+llm`, `human` or `imported`.
  Also stores the model and **model licence**, the shown text, the heard text, and segments
  JSON.
- `corrections`: append-only. Each row records the heard and corrected text, the time span,
  who corrected it (`llm`, `learner`, `native_reviewer`, `owner`) and the review status.
- `provenance_events`: created, captioned, corrected, reviewed, consent changed, exported,
  deleted.
- `jobs`: caption job state.

Audio is content-addressed (sha256) on disk, or in the private `speech-audio` bucket.

Rules, enforced in code and tested:

1. Every clip needs a licence and a consent scope.
2. Only `consent_scope = 'training'` clips are exported.
3. The training transcript is chosen in this order:
   1. a human caption;
   2. the ASR caption with person-made or person-accepted corrections applied;
   3. nothing.

   Raw MMS output is a pseudo-label, exported only with `--with-asr`.
4. The split is a hash of the speaker (or the clip), so held-out clips and speakers never
   leak into training as data grows. The fine-tuning script also refuses to run if
   evaluation and training clips overlap.
5. A learner's deletion removes the audio and excludes the clip from every export.

## 6. TTS for Lingala: Meta has no MMS-TTS Lingala voice

The task named `facebook/mms-tts-lin`. **It does not exist.** The Hub returns 401 for it,
while `mms-tts-fra`, `-eng` and `-swh` return 200. Meta's original MMS-TTS release has no `lin`
archive either: `dl.fbaipublicfiles.com/mms/tts/lin.tar.gz` returns 403, while `eng.tar.gz`
returns 200 [V, 7 Dec 2026]. The per-language map (`[tts.languages]`) is in place, and the
endpoint returns each voice's licence and a dev-only flag in headers.

Open candidates found:

| Voice | Format | Licence | Measured |
|---|---|---|---|
| `khof312/mms-tts-lin` (third-party fine-tune of `mms-tts-swh` on FLEURS) — configured as the placeholder | transformers VITS, safetensors | Card states none; base is CC-BY-NC | MMS ASR on its output: **WER 97.6%, CER 67.9%** (5 sentences): unintelligible [M] |
| `facebook/mms-tts-fra` (pipeline check) | transformers VITS | CC-BY-NC | MMS ASR on its output: 0% WER on "je ne sais pas comment dire", 14% on a second sentence (*samédi*) [M] |
| `multilingual-tts/VITS-OpenBible-Lingala` | Coqui TTS `.pth` (pickle) | **CC-BY-SA-4.0** [V card] | Not run: pickled weights can execute code on load; review in an isolated container first |
| `DigitalUmuganda/lingala_vits_tts` (ESPnet VITS, 71.6 h BibleTTS) | ESPnet `.pth` (pickle) | Card states none; data CC-BY-SA | Not run, same reason |

Recommendation: keep ElevenLabs v4 as the Lingala voice candidate (it needs native review),
and train **Okiri's own VITS voice**. Two routes:

- fine-tune `mms-tts-swh`: CC-BY-NC, development only, like MMS;
- train from scratch: commercially clean.

Train on BibleTTS Lingala (71.6 h, CC-BY-SA) plus recorded prompts from a paid native
speaker. Budget about 10–30 GPU-hours [I].

## 7. Fine-tuning and evaluation

Scripts in `speech-worker/training/`:

- `prepare_manifest.py`: builds JSONL manifests from FLEURS TSV + audio, or from the store
  (consented clips only).
- `finetune_adapter.py`: the Hugging Face MMS adapter recipe, with two starting points:
  - `--init existing`: continue from MMS's `lin` adapter and vocabulary;
  - `--init new`: a fresh adapter and a vocabulary built from our text.

  It freezes the base and trains about 2.5 M parameters. It writes
  `adapter.lin.safetensors` + `vocab.json` + `provenance.json` (which records every training
  row's licence). `--mode full` trains a whole CTC model: that is the commercial swap.
- `evaluate.py`: WER/CER through the serving path on any number of manifests, typically
  FLEURS Lingala test plus `okiri_ln_heldout`. Writes `results/eval_<name>.json`.

Dry run here (CPU, 2 steps on 4 FLEURS test clips, evaluated on 2 others) [M]: it runs end
to end at 23.5 s per step, saves `adapter.lin.safetensors` (9.05 MB) + `vocab.json` +
`provenance.json`, and the worker serves it through `adapter_path`. The tiny run says nothing
about quality: CER moved 3.7% → 2.5% on 2 clips, which is noise. A real run needs a GPU (§7.2).

### 7.1 Commands (rented GPU)

```bash
# on the GPU box (RunPod / Modal / Lambda), repo checked out, in speech-worker/
pip install --index-url https://download.pytorch.org/whl/cu124 torch torchaudio
pip install -r requirements.txt
# data (FLEURS CC-BY 4.0: Lingala train 18.2 h; test 2.6 h)
for s in train test; do
  curl -LO https://huggingface.co/datasets/google/fleurs/resolve/main/data/ln_cd/$s.tsv
  curl -LO https://huggingface.co/datasets/google/fleurs/resolve/main/data/ln_cd/audio/$s.tar.gz
  mkdir -p fleurs && tar -xzf $s.tar.gz -C fleurs
done
python -I training/prepare_manifest.py fleurs --tsv train.tsv --audio-dir fleurs/train --out manifests/fleurs_ln_train.jsonl
python -I training/prepare_manifest.py fleurs --tsv test.tsv --audio-dir fleurs/test --one-per-sentence --out manifests/fleurs_ln_test.jsonl
python -I training/prepare_manifest.py store --lang ln --split train   --out manifests/okiri_ln_train.jsonl
python -I training/prepare_manifest.py store --lang ln --split heldout --out manifests/okiri_ln_heldout.jsonl
# baseline
python -I training/evaluate.py --lang ln --name mms-lin manifests/fleurs_ln_test.jsonl manifests/okiri_ln_heldout.jsonl
# adapter fine-tune (start from MMS's lin adapter; our data + FLEURS train)
python -I training/finetune_adapter.py --lang-iso lin --init existing \
  --train manifests/okiri_ln_train.jsonl manifests/fleurs_ln_train.jsonl \
  --eval manifests/okiri_ln_heldout.jsonl --out runs/lin-v1 \
  --epochs 4 --batch-size 16 --lr 1e-3 --fp16 --grad-checkpointing
python -I training/evaluate.py --lang ln --name okiri-lin-v1 --adapter-path runs/lin-v1 \
  manifests/fleurs_ln_test.jsonl manifests/okiri_ln_heldout.jsonl
```

Note: MMS was trained on FLEURS's training split, so FLEURS test is somewhat favourable to
MMS (`docs/language-expansion.md` §3.2). **Okiri's held-out clips are the number that
matters**, because they are the real register: news, music, conversation, learners.

### 7.2 GPU hours and cost [I]

Assumptions:

- MMS-1B with frozen base, adapter only: roughly 80–150× real time per training pass on an
  A100 with fp16;
- full XLS-R-300M fine-tune: 30 epochs;
- prices from [Modal](https://modal.com/pricing) (L4 about $0.80/h, A100-80GB about $2.50–2.70/h),
  [RunPod](https://www.runpod.io/pricing) (A100 PCIe about $2.09/h on Secure Cloud) and
  [Hugging Face Endpoints](https://huggingface.co/docs/inference-endpoints/pricing) (L4 $0.80/h,
  A10G $1.00/h). These were checked by web search on 7 Dec 2026, and the sources disagree.
  Confirm before renting.

| Run | Data | GPU-hours | Cost |
|---|---|---|---|
| MMS adapter, `--init existing`, 4 epochs | FLEURS 18 h + 20 h of ours | 1–2 A100 | **$3–6** |
| Same | + 100 h of ours | 3–6 A100 | $8–16 |
| Commercial: XLS-R-300M full CTC, 30 epochs | 40–120 h | 8–25 A100 | $20–65 |
| Commercial: w2v-BERT 2.0 (600M) full CTC, 10–20 epochs | 40–120 h | 10–30 A100 | $25–80 |
| Commercial: Whisper large-v3 full fine-tune, 3–5 epochs | 40–120 h | 15–40 A100 | $40–110 |
| Evaluation (FLEURS test 2.6 h + held-out) | | < 0.2 L4 | < $0.20 |

Data, not compute, is the cost: transcription by native reviewers at about $1–2 per audio
minute [I] makes 100 h about $6–12k, which is in line with the pilot budget in
`docs/language-expansion.md`.

### 7.3 Commercial swap recipe

MMS weights are CC-BY-NC 4.0. Before a paid or public release, either license MMS from Meta or
swap the model. The swap uses the **same data and the same scripts**:

1. **Data:** export `train` / `heldout` manifests from the store. Use human and accepted
   corrections only, and check the licence column; `provenance.json` lists the licences.
   - Raw MMS pseudo-labels carry CC-BY-NC lineage. Leave them out unless counsel says
     otherwise.
   - Share-alike data (WAXAL Lingala CC-BY-SA, BibleTTS) needs a lawyer's view
     (`docs/language-expansion.md` §5).
2. **CTC route (recommended first):**
   `finetune_adapter.py --mode full --base facebook/wav2vec2-xls-r-300m` (Apache-2.0), or
   `facebook/w2v-bert-2.0` (MIT; needs the `Wav2Vec2BertForCTC` class, a small change).
   The vocabulary comes from our text (`--init new` behaviour). The result drops into the
   worker as `asr.base_model` with the same alignment, streaming and code-switch code.
3. **Whisper route:** fine-tune `openai/whisper-large-v3` (Apache-2.0 weights) with the
   standard Hugging Face seq2seq recipe, using the `<|ln|>` token (Whisper has it). It gives
   punctuation and casing, but no CTC frames. Word timestamps then come from
   cross-attention or from aligning its text with the CTC model. The worker's
   `WhisperRecognizer` already serves it.
4. **Gate:** ship the swap only when it matches MMS within 2 points of WER on Okiri's
   held-out clips.

## 8. Hosting options [I, prices as §7.2]

Memory: MMS-1B is about 3.9 GB in float32 (CPU) or about 2 GB in fp16 (GPU), plus about 1 GB
of runtime overhead. Budget 8 GB of RAM per CPU replica.

| Option | Captions (batch) | Live chunks | Monthly cost |
|---|---|---|---|
| **CPU VM (4–8 vCPU, 16 GB)**, e.g. Hetzner/OVH/Fly | RTF 0.36–0.43 on 4 vCPU [M]: about 50 h of audio per day per VM; fine for a feed of tens of hours/month | Chunk compute 1.4 s per 0.5 s chunk [M]: **not real-time on 4 vCPU** | $30–80 always-on |
| **Modal (serverless GPU, L4)** | Scale to zero; cold start ≈ 20–40 s (model load measured 28 s on CPU from local disk) | Usable if kept warm (min containers 1 ⇒ ~$580/month) | ~$0.80/h only while running; 100 h audio/month at RTF ~0.02 ≈ **$2** |
| **RunPod serverless / pods** | Same idea, per-second billing | Warm pod L4/A10 ~$0.4–1.1/h | $10–800 depending on warm time |
| **HF Inference Endpoints (custom container)** | Scale-to-zero available | L4 $0.80/h always-on ≈ $580/month | as left |

Recommendation:

- **Now (pilot):** one small CPU VM, or Modal with scale-to-zero, for **batch captioning
  only**. Lingala clips are captioned at ingest, so latency doesn't matter.
- **Live Lingala speaking:** this needs a warm GPU, at roughly $400–600 a month for one L4.
  It is not worth it until Lingala has learners. Until then, the Lingala speaking session
  records on the phone and gets the recap after the batch pass, the offline behaviour
  already designed in `docs/speaking-engine-design.md`.
- **Never** put MMS weights in an image distributed to users or in the app binary.

## 9. Licence notes

- **MMS-1b-all, MMS-TTS, MMS-LID:** CC-BY-NC 4.0 [V]. Development, testing and internal
  evaluation are fine. A paid or public release is not.
  - Pre-commercial Okiri can run the worker for its own development and for testers.
  - Whether a free public beta counts as non-commercial is a legal question. Assume it does
    **not** without counsel.
  - Every caption row stores `model_licence`, so MMS-derived artefacts can be found and
    re-made after the swap.
- **khof312/mms-tts-lin:** no licence stated; derived from CC-BY-NC weights. Development only.
- **FLEURS** (lexicons, evaluation, adapter training): CC-BY 4.0. Attribution is in
  `data/lexicons/SOURCES.md`.
- **faster-whisper / Whisper:** MIT / Apache-2.0. Commercially usable.
- **XLS-R:** Apache-2.0. **w2v-BERT 2.0:** MIT. Both are commercial swap bases.
- **Okiri's own data:** the asset. Its value depends on recording consent and licence per
  clip, which the store forces.

## 10. Owner decisions

1. **TTS for Lingala.** Meta has no MMS Lingala voice, and the only MMS-format one fails
   (§6). Options:
   - **(a)** ElevenLabs v4 Lingala after native review (recommended for launch);
   - **(b)** commission Okiri's own VITS voice from BibleTTS plus a paid native speaker
     (about $1–3k for recording plus <$100 compute) [I];
   - **(c)** review and try the CC-BY-SA OpenBible VITS in an isolated container.
2. **Hosting now:** a CPU VM or Modal scale-to-zero for batch captions only. Recommended:
   Modal; it is cheapest at low volume and the GPU is there when live Lingala needs it.
3. **Live Lingala speaking:** defer the warm GPU (about $400–600 a month) until Lingala has
   learners. Until then, Lingala speaking is transcribed chunk by chunk during the session
   (`speak-transcribe`, `speaking-engine-design.md` §11).
4. **Learner consent wording** for `consent_scope = 'training'`: opt-in, per learner, with
   deletion honoured (the store already deletes audio).
5. **Feed-clip captions as training data:** YouTube clips' licences rarely allow training.
   Default them to `service_only`. Use only clips whose licence allows training, Okiri's own
   recordings, and reviewed learner speech.
6. **LLM correction:** wire the stub to a model (the bridge's Flash-Lite class is enough), or
   leave it off. Off is the default. Corrected spans are marked either way, and they become
   training data only after a person accepts them.
7. **Native reviewers:** budget for transcription review (about $1–2 per audio minute) [I].
   It is the main cost of the flywheel and the main driver of quality.
8. **The Supabase SQL** (`speech-worker/sql/speech_data.supabase.sql`) needs review before it
   becomes a numbered migration.
