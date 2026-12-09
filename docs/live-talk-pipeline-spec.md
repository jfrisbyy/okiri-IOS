# Live Talk pipeline: our own STT → LLM → ElevenLabs TTS (research and design, no build)

Status: research and design only. Nothing here is built. Sources marked **[V]** were checked this session (URL given); **[I]** is inferred or estimated.

## 0. Summary

**Goal (owner, pricing v2).** Same ElevenLabs voices, our own STT → LLM → ElevenLabs TTS
pipeline, as fast and natural as ElevenLabs Agents, better for learners, for all 44 launch
languages, at about a third of the cost per minute.

**Recommended stack.**
- **Transport:** WebRTC through **LiveKit** (open-source Agents framework) on **LiveKit Cloud**
  for beta and launch; self-host the same code at ~300k talk minutes a month. Supabase keeps
  `talk-token`, routing, webhooks and the post-call analysis; it cannot hold media (400 s wall
  clock).
- **STT, per language:** Deepgram Nova-3 (multilingual with per-word language tags for the big
  10; monolingual sw, ha, yo, am, Twi, ca); Soniox as a cheap per-token code-switch candidate
  (63 languages); ElevenLabs Scribe Realtime for so, ceb and as an alternate; Okiri's own
  Omnilingual/MMS recogniser for ht, ln, jam, pcm, kea.
- **Turns:** VAD + LiveKit turn detector v1.1 / Smart Turn v3.2 where they cover the language,
  plus Okiri's **learner patience policy** (by level, filler- and own-language-aware, learned
  per learner).
- **LLM:** a Flash-Lite-class model called directly, cached prefix, rolling summary, ≤ 60 tokens
  a turn at low levels. The vendor must allow 13–17 users (the Gemini API terms do not).
- **TTS:** ElevenLabs **v4 Turbo** (~100 ms model, ~150 ms first speech, 90+ languages,
  $0.04/1k) over a warm WebSocket, the same voice IDs; Flash v2.5 fallback.

**Latency budget:** ≈ 560 ms p50 / 1.0 s p90 from turn commit to first audio, and ≈ 810 ms /
1.25 s voice-to-voice with a B1 endpoint. Target: match Agents within ±50 ms p50 and beat its
p90.

**Cost a connected minute:** $0.033 on LiveKit Cloud (38% of Agents' $0.085) and $0.024
self-hosted (28%). The voice is half of it. At 10k payers that is ~$27–35k a month vs ~$88k on
Agents.

**Learner edge:** per-learner patience, slower speech by level, the native-language ramp with
the same voice, live code-switch help, gated way-off nudges, scenario state, memory, and richer
analysis afterwards. It also covers the 8 languages Agents rejects.

**Top owner decisions:** O1 LiveKit Cloud; O2 an LLM/TTS contract that allows teen users (or
Talk 18+); O3 an ElevenLabs Enterprise deal (volume rate, concurrency, zero retention); O5 the
bake-off pass bars.

## 1. Architecture options

### 1.1 What exists today (read this session)
- **Phone:** `ConverseView` is push-to-talk: `VoiceRecorder` (`.playAndRecord`, `.measurement`, no
  voice processing) → `SpeechToText` (`stt-proxy` → ElevenLabs `scribe_v2` batch) → the LLM
  through `llm-proxy` (OpenRouter, a small model) → `ElevenLabsTTS` (`tts-proxy`,
  `eleven_multilingual_v2`). There is no duplex audio, no barge-in and no echo cancellation.
- **Journal:** `SpeakChunkedCapture` + `speak-transcribe` (10–20 s chunks to the speech worker)
  and the `liveTagged / liveTarget / chunked` recogniser table in `CONFIG.speak.routing`, served
  by `speak-route`. `agentLanguages` lists the 25 languages ElevenLabs Agents accepted on 8 Dec.
- **Tokens:** `gemini-live-token` mints ephemeral Gemini Live tokens (a pattern to copy for a
  `talk-token`).
- **Modes:** `CONFIG.speak.modes.coach` / `inCharacter` already carry the pedagogy switches
  (ramp, nudges, help, judged on goal). The live pipeline reads them; it does not redefine them.

### 1.2 Options compared

| Option | What it is | For Okiri | Against | Verdict |
|---|---|---|---|---|
| **A. LiveKit Agents (open source, Apache-2.0) on LiveKit Cloud** | WebRTC SFU + Python/Node agent workers with VAD, turn detector, STT/LLM/TTS plugins (Deepgram, ElevenLabs, Soniox, AssemblyAI, Google…), interruption handling | Fastest path to Agents-grade plumbing; Swift SDK with Apple voice processing; turn detector v1.1 **free on Cloud**; agent hosting, autoscale, regions handled | Cloud agent session is **$0.01/min** on top of vendors [V livekit.com/pricing] — 40% of our variable cost; iOS AEC regression reported in Swift SDK 2.12.0 (fixed/pinned) [V community.livekit.io/t/…/1785] | **Recommended for beta and launch** |
| **A'. Same code, self-hosted** (LiveKit server + agent workers on our VMs) | Identical code, our infra | Removes $0.01/min; any region we want (Johannesburg, Lagos, São Paulo) | We run TURN, autoscale, upgrades; the v1.1 turn detector costs $0.50/1k requests self-hosted → use the open v1.1-mini / Smart Turn instead | **Switch when > ~300k talk min/month** (§5.4) |
| **B. Pipecat (BSD-2) + Pipecat Cloud or self-hosted** | Python pipeline framework; Smart Turn v3.2 (BSD, 23 languages, ~65 ms CPU) [V github.com/pipecat-ai/smart-turn] | Very flexible frame pipeline; good for odd stages (MMS/Omnilingual, LLM span detector) | Transport is Daily or its small WebRTC; fewer first-party iOS pieces; more glue for us | Strong second choice; reuse **Smart Turn** inside A either way |
| **C. Custom WebSocket server** (Deno/Node/Go on Fly.io) | Phone streams PCM/Opus over WSS; server runs stages | Simplest mental model; no SFU | TCP head-of-line blocking on lossy mobile links (Lagos, Kinshasa, Port-au-Prince); we build jitter buffers, AEC tuning, reconnection, barge-in sync ourselves | Only as a fallback transport (below) |
| **D. Supabase Edge Functions** as the media server | | Already deployed | Worker wall clock **150 s free / 400 s paid**, CPU 2 s/request, WebSockets dropped ~half-way on "EarlyDrop" [V supabase.com/docs/guides/functions/limits; …/edge-functions-worker-timeouts-and-websocket-drops] | **No** for media. Yes for `talk-token`, routing, post-call webhook and analysis |

### 1.3 WebRTC vs WebSocket from iOS
- **WebRTC (recommended):** UDP + the Opus audio codec with FEC and adaptive jitter buffer; survives 3–5% packet
  loss gracefully; the LiveKit Swift SDK drives Apple's voice-processing I/O (AEC, AGC, noise
  suppression) [V mintlify.com/livekit/client-sdk-swift/guides/audio-management].
- **WebSocket fallback:** for networks that block UDP the SFU falls back to TURN/TLS (443)
  automatically [I]; a raw WSS path is not built.
- **Our own AVAudioEngine work** is limited to: voice processing on, ducking set to `min`, a
  200 ms volume ramp at agent playback start (Apple: AEC needs ~200 ms to converge)
  [V developer.apple.com/forums/thread/829784], and the existing interruption/background rules.

### 1.4 Where it runs
- **Agent workers** (STT/LLM/TTS orchestration, VAD, turn model, pedagogy layer): LiveKit Cloud
  regions first; self-hosted later on the cheapest CPU near users (Hetzner/OVH EU, Fly.io for
  edge regions such as `jnb`, `gru`, `bom`, `sin`) [I region names to confirm].
- **Vendor co-location matters more than our region:** Deepgram, Gemini and ElevenLabs all serve
  US and EU; ElevenLabs routes to the nearest of North America, Europe and Southeast Asia
  [V elevenlabs.io/blog/voice-agent-latency-optimization]. Put workers in **us-east** and
  **eu-west** first; an African learner's extra RTT (~150–200 ms to EU) [I] is paid once per
  hop, so the worker sits next to the vendors, not next to the learner.
- **Own ASR GPU** (ht, ln, jam, pcm, kea; fallback for tw, so, ceb): one warm L4 (Modal
  ~$0.74/h [V modal.com/pricing]) per active region, autoscaled; deferred until those languages
  have live-talk learners (owner, "speech-service hosting is deferred").
- **Concurrency:** peak concurrent calls ≈ monthly minutes ÷ 43,200 × 4 (evening peak factor)
  [I]: ~10 at 1k users, ~100 at 10k, ~1,000 at 100k. LiveKit Cloud Ship allows 20 concurrent
  agent sessions, Scale up to 600 [V]; above that, Enterprise or self-hosting.
- **Vendor concurrency:** Deepgram 150 (PAYG) / 225 (Growth) streams [V deepgram.com/pricing];
  ElevenLabs realtime concurrency 4–40 by plan [V elevenlabs.io/pricing/api] → an Enterprise
  ElevenLabs contract is required before ~40 concurrent calls (≈ 4k users).

### 1.5 Recommended shape

```
iPhone (LiveKit Swift SDK, voice-processing I/O, on-device VAD meter)
   │ WebRTC/Opus (UDP, TURN-TLS fallback)                     ▲ Opus audio + data-channel
   ▼                                                           │ (captions, nudges, state)
LiveKit SFU ── agent worker (Python, LiveKit Agents) ──────────┘
                 ├─ Silero VAD → turn policy (semantic model + learner patience, §2.2)
                 ├─ STT router (per language, §2.1): Deepgram | Soniox | Scribe RT | own ASR (GPU)
                 ├─ pedagogy layer (§4): ramp mix, nudge gate, help-in-target, scenario state
                 ├─ LLM (streaming, cached prefix, rolling summary, §2.3)
                 └─ ElevenLabs TTS websocket (v4 Turbo, same voice IDs, §2.4)
Supabase: talk-token (JWT, plan minutes, route) · talk-events webhook · speak-analyze afterwards
```

## 2. Each stage, per language

### 2.1 Streaming STT

**Candidates (prices per minute of audio sent):**

| Vendor / model | Languages (live) | Latency | Code-switch | Price | Notes |
|---|---|---|---|---|---|
| **Deepgram Nova-3** | 55 multilingual + monolingual extras incl. **sw, ha, yo, am, ak (Twi), ca** [V developers.deepgram.com/docs/models-languages-overview] | interim few hundred ms, finals 100–400 ms after pause [I, speaking-engine-design §1.3] | **Per-word `language`** in the 10-language set en es fr de hi ru pt ja it nl [V] | multi $0.0058 / mono $0.0048 PAYG; Growth $0.0050 / $0.0042 [V deepgram.com/pricing] | `mip_opt_out=true` = no storage [V developers.deepgram.com/docs/data-privacy-compliance]; no so, ceb, ht, ln |
| **Deepgram Flux** | en; `flux-general-multi` = the 10-language set [V] | built-in end-of-turn + eager EOT events | same 10 | $0.0065 en / $0.0078 multi [V] | STT and turn model in one; worth testing for the big 10 |
| **Soniox (v5/v6 real-time)** | 63 languages incl. af ar ca hr cs da el fi gl hu id ko ms nb pl ro sk sv sw tl tr vi zh hi + the big 10 [V docs.soniox.com/stt/concepts/supported-languages] | vendor claims low; unmeasured [I] | **Per-token language tags across all 63, mid-sentence** (vendor claim) [V soniox.com/speech-to-text/features/language-detection] | **~$0.12/h = $0.002/min** (token-billed) [V soniox.com/compare/stt/pricing] | Cheapest, and the only vendor tagging Taglish (tl+en), Swahili+English and ca+es per word. Not: am ceb ha ig ln so tw yo zu |
| **ElevenLabs Scribe v2 Realtime / v3 Live** | 90+ [V elevenlabs.io/docs/overview/models] incl. ha (Good), zu yo so am ig wo (Moderate, 25–50% WER), ceb ln kea (listed, no bucket) [V …/capabilities/speech-to-text] | v2 RT ~150 ms to committed transcript [V] | v3 Live multilingual mode handles mid-sentence switches (no per-word tag documented) [V] | $0.22/h = $0.0037 [V elevenlabs.io/pricing/api] | VAD commit + context turn prediction built in; same vendor/DPA as the voice |
| **AssemblyAI Universal-3.6 Pro Realtime** | 32 languages, auto code-switching [V assemblyai.com/blog/universal-3-6-pro-realtime-supported-languages] | punctuation-based turns | per turn | $0.0025 via LiveKit Inference [V livekit.com/pricing] | Bake-off alternate for Tier 1 |
| Google Chirp 3 / Azure / Speechmatics / AWS | broad; AWS Transcribe streams **ht-HT** [V-doc launch-languages §0] | | Azure continuous LID can't switch mid-sentence [V-doc speaking-engine-design §1.3] | $0.016+ | Fallbacks only (ht: AWS) |
| **Own: Omnilingual CTC 1B (Apache-2.0) / MMS** on GPU | any; measured: ht MMS 13.1% WER, ln MMS 11.6 vs Omni 15.9 [V-doc omnilingual-vs-mms] | chunked CTC on 1–2 s windows ≈ 300–600 ms finals on an L4 [I, to measure] | via a parallel English recogniser + LLM span detector (existing journal design) | GPU amortised (§5) | Required for ht, ln, jam, pcm, kea; MMS is CC-BY-NC (pre-commercial only) |

### 2.2 The 44 launch languages: route per stage
Exact list is owned by wave 7's `TargetLanguageConfig`; yo is gated (tone check, voice test).
Columns: **STT** primary → bake-off alternate · **CS** = per-word code-switch tags live
(D = Deepgram, S = Soniox, — = LLM span detector on the transcript) · **Turn** = semantic
turn model (L = LiveKit v1.1 14 languages [V livekit.com/blog/turn-detector-v1-1]; T = Smart
Turn v3.2 23 languages [V]; V = VAD + transcript heuristics + learner patience only) ·
**Agents** = accepted on 8 Dec (config) · **TTS** = ElevenLabs v4 Turbo unless noted.

| Lang | STT (primary → alt) | CS | Turn | Agents | TTS / note |
|---|---|---|---|---|---|
| en, es, fr, de, it, pt, nl | Deepgram Nova-3 multi → Soniox / Flux multi | D, S | L, T | yes (en implied) | v4 Turbo |
| hi, ru, ja | Deepgram multi → Soniox | D, S | L, T | not checked | non-Latin pack (wave 6) |
| pl, da, fi, nb (no) | Deepgram multi [V-doc] → Soniox | S | T (L: no) | yes | v4 Turbo |
| cs, sk, hr, hu, ro, sv, el | Deepgram multi → Soniox | S | V | cs hu ro sv yes; others unchecked | v4 Turbo |
| tr, id, vi, ko, zh, ar | Deepgram multi → Soniox | S | L/T (tr id zh ko in L; ar vi in T) | tr id vi yes | ar RTL; zh/ko wave 6 |
| ca, gl | Soniox (ca+es tags) → Deepgram `ca` mono / multi gl | S | V | ca yes | ca no Valencian voice |
| ms, af | Soniox → Deepgram multi | S | V | unchecked | v4 Turbo |
| tl | **Soniox** (Taglish tags) → Deepgram multi | S | V | yes | 30+ Filipino voices [V-doc tl.md] |
| ceb | Scribe RT → Omnilingual | — | V | untested | Tagalog-leak check |
| sw | Soniox (sw+en tags) → Deepgram `sw` mono → Scribe RT (High) | S | V | yes | v4 Turbo |
| ha | Deepgram `ha` mono → Scribe RT (Good) | — | V | yes | v4 Turbo (verify) |
| yo (gated) | Deepgram `yo` mono → Scribe RT (Moderate) → Omni (48.6% WER) | — | V | yes | tone check first |
| zu | Deepgram multi → Scribe RT (Moderate) → Omni (28.4%) | — | V | yes | two vendors [V-doc] |
| am | Deepgram `am` mono → Scribe RT (Moderate) | — | V | unchecked | fidel re-join (wave 6) |
| so | Scribe RT (Moderate) → Azure/AWS streaming → Omni | — | V | yes (unmeasured) | one native EL voice |
| tw | Deepgram `ak` mono (test) → **own Omni** fine-tune | — | V | no | **no EL voice confirmed**; Gemini TTS / own voice [V-doc tw.md] |
| ht | **own MMS/Omni** → AWS Transcribe `ht-HT` streaming | — | V | **rejected** | v4 lists 90+; ht to verify by listening |
| ln | **own MMS** (11.6% WER) → Omni fine-tune | — | V | **rejected** | v4 (lists Lingala [V-doc]) |
| jam, pcm | **own Omni + English recogniser in parallel** | — (span detector) | V | rejected | accent English voices + pronunciation dictionary |
| kea | **own Omni** (+ pt/en cross-check) | — | V | rejected | **own voice (critical path)** |

**What the table says.**
- **Every launch language has a live recogniser route**; 37 have a commercial streaming STT, and
  8 (ht, ln, jam, pcm, kea, tw-fallback, ceb/so-fallback) need the own GPU recogniser.
- **Agents' coverage is the binding gap for 8 languages** (ht, ln, ig, jam, pcm, kea, tw, and
  unverified ceb): the own pipeline is the *only* live route there, so it must exist anyway.
- **Semantic turn models cover only ~25 languages.** For the other ~20 the turn policy is VAD +
  transcript heuristics + learner patience (§2.2b); this is exactly where learners need patience
  most, so the gap is acceptable and is also an Agents gap [I: Agents' turn model coverage per
  language is not published].

### 2.2b Turn detection and endpointing
- **Layer 1, VAD:** Silero VAD on the worker (and a level meter on the phone for UI), 20 ms
  frames, `min_silence` starts at 200 ms (Smart Turn's recommended `stop_secs` 0.2 [V
  docs.pipecat.ai/…/smart-turn-overview]).
- **Layer 2, semantic end-of-turn:** LiveKit v1.1 (audio + the agent's last message as text;
  multilingual mean 521 ms at a 5% false-cut budget, 329 ms at 10% [V]) where covered; else
  Smart Turn v3.2 (audio-only, BSD-2, ~65 ms CPU [V]); else Scribe's context turn prediction or
  Flux EOT where that STT is in use.
- **Layer 3, Okiri's learner patience policy** (the part Agents can't do per learner):
  - `basePatienceMs` by level: A0–A1 1,600 · A2 1,200 · B1 900 · B2+ 650 (tunable in remote
    config; Agents offers one global *Patient* eagerness and a 1–30 s silence timeout per agent
    [V elevenlabs.io/docs/eleven-agents/customization/conversation-flow]).
  - **Hesitation-aware extension:** the transcript ends in a filler (*euh, ehm, eh, um, este,
    äh, eeh, sasa*…), an article, preposition, conjunction or a known incomplete frame
    (*je voudrais…, I want to…*) → extend by +800 ms, up to `maxHoldMs` 4,000.
  - **Own-language word detected** (CS tag or span detector) mid-sentence → the learner is
    probably searching for a word: hold, and (coach mode) offer the word softly after 2.5 s
    (§4).
  - **Learned per learner:** the policy records each learner's pause distribution inside their
    own turns (pauses followed by more speech) and sets patience at their p90 within-turn pause
    + 150 ms, clamped to the level range. Stored on device in the speaking-style model.
  - **Backchannel instead of taking the turn:** after 1.2 s of mid-sentence silence at A0–A2, the
    agent may play a short cached backchannel (*mm-hm, oui…, sí…*) from the same voice at −6 dB
    without taking the turn (cached audio, zero TTS cost).
- **Barge-in:** the learner speaking ≥ 300 ms with STT words (not just energy) during agent
  speech → stop TTS playback within 100 ms, truncate the agent's turn in the LLM history to what
  was actually played (from TTS alignment timestamps), resume listening. Short backchannels from
  the learner (*oui, ok, yeah*) under 500 ms do **not** interrupt.
- **Speculative LLM start:** at VAD stop, send the current transcript to the LLM; if the turn
  model then says "not done" or the final transcript changes beyond punctuation, cancel and
  restart. Saves ~150–250 ms on committed turns [I]; costs ~20–30% extra LLM input tokens [I].

### 2.3 LLM
- **Requirements:** first token ≤ 300 ms p50 from a warm, cached prefix; good A1–C1 output in 44
  languages; obeys the ramp/mode rules; streams; cheap.
- **Candidates (list prices, per 1M tokens, input / output / cached input)**
  [V aistudio.google.com/docs/pricing]:
  - Gemini 2.5 Flash-Lite $0.10 / $0.40 / $0.01 — cheapest; the default for the big languages.
  - Gemini 3.1 Flash-Lite $0.25 / $1.50 / $0.025 — default where 2.5 Flash-Lite fails the
    language-quality check (African languages, creoles).
  - Gemini 3.6/3.8 Flash $0.75 / $3.75 (promo to 31 Dec 2026; $1.50 / $7.50 from 2027) —
    only for post-call analysis, not live.
  - Through LiveKit Inference, GPT-5.4 mini ≈ $0.0030/min, Gemini 3.1 Flash Lite ≈ $0.0010/min
    [V livekit.com/pricing] — a useful sanity check on our per-minute LLM estimate.
  - **Age terms block Gemini API for Okiri's 13–17 learners** (§8): "directed towards or likely
    to be accessed by individuals under the age of 18" is prohibited [V aistudio.google.com/docs/terms].
    So the live LLM must be served through a contract that allows teen users (Vertex AI under
    Google Cloud terms, or another vendor) or Talk is 18+. **Owner decision O2.**
- **Call directly, not through OpenRouter,** for live turns (one less hop, ~30–80 ms [I]); keep
  OpenRouter for batch.
- **Prompt layout for caching:** [persona + mode rules + guardrails + language-specific rules]
  (static, cached) → [learner card: level, ramp mix, native language, 20 memory facts, scenario
  state] (per call, cached after turn 1) → [rolling summary] → [last 8 turns verbatim].
- **Rolling summary:** every 8 turns, a background call (not on the live path) folds the oldest
  turns into a ≤ 250-token summary that keeps: names/facts the learner said, open questions,
  scenario progress, phrases already offered. Per-turn input then stays flat at ~3–4k tokens
  whatever the call length.
- **Output shaping:** max 60 tokens per turn at A0–A2 (1–2 short sentences), 120 at B2+; the
  model streams sentence by sentence into TTS; a stop rule prevents lists or markdown.
- **Guardrails:** the existing `llm-proxy` guard rules move into the worker's system prompt;
  the moderation classifier runs **after** the turn on the transcript (async), with a hard
  in-line block list only, to keep it off the latency path.

### 2.4 ElevenLabs TTS
- **Models now** [V elevenlabs.io/docs/overview/models]:
  - `eleven_v4_turbo`: ~100 ms median model latency, 90+ languages, recommended for the most
    expressive real-time delivery; bidirectional WebSocket streaming; ~150 ms median time to first
    speech over WebSocket [V techcrunch.com/2026/09/28/…; unite.ai, vendor-reported].
    **$0.04/1k characters** [V elevenlabs.io/pricing/api].
  - `eleven_flash_v2_5`: ~100 ms, **32 languages**, $0.04/1k: the fallback for the languages it
    covers.
  - `eleven_v3_conversational`: ~165 ms, 70+ languages, $0.04/1k: a second expressive option to
    try by ear.
  - Turbo v2/v2.5 are **deprecated**; `eleven_v4` / `eleven_v3` ($0.08/1k) stay for cached content.
- **Decision:** live = **v4 Turbo** everywhere it passes a per-language listening test (the
  owner's pass-3 rule); Flash v2.5 as automatic fallback for its 32 languages; same voice IDs,
  including the native Professional Voice Clones.
- **Streaming:** one `stream-input` WebSocket per call, opened at call start and kept warm
  (`inactivity_timeout` up to 180 s); `chunk_length_schedule` lowered to [50, 90, 160, 250]
  for the first sentence (range 50–500) [V elevenlabs.io/docs/api-reference/…/stream-input];
  `flush` at each sentence end; `sync_alignment=true` so barge-in can truncate the history to
  the words actually heard; `language_code` set explicitly (prevents accent drift on short
  lines). Output `pcm_24000` (or `ulaw`/Opus where offered) to skip MP3 decode [I].
- **Speed control:** `voice_settings.speed` 0.7–1.2 [V]. Level map: A0 0.80 · A1 0.85 · A2 0.92 ·
  B1 0.97 · B2+ 1.0; plus the LLM writes shorter sentences and the pedagogy layer inserts commas
  for natural pauses (no SSML breaks: `enable_ssml_parsing` default off).
- **Voice consistency:** fixed `seed` per call, fixed voice settings per character; a
  pronunciation dictionary per language for names and loanwords (jam, pcm need it most).
- **Language coverage risk:** ElevenLabs has not published v4 Turbo's full language list
  [V via tbreak.com/…]. Before a language goes live, wave TALK-6 synthesises 20 test lines and the
  owner (or the native-signal panel) approves by ear. kea and tw have no confirmed vendor voice.

### 2.5 Echo, barge-in, fillers on iOS
- Apple voice-processing I/O through the LiveKit Swift SDK: AEC + AGC + noise suppression;
  `.playAndRecord` / `.voiceChat`; ducking `min`; ramp agent audio in over 200 ms; pin a Swift
  SDK version without the 2.12.0 echo regression and test it on device with speaker at full
  volume [V community.livekit.io/t/ios-aec-persistent-issue…/1785].
- Headphones/AirPods detected → lower barge-in threshold (no echo risk).
- **Filler handling:** the soft-timeout filler (Agents has one at 0.5–8 s [V]) is replaced by
  ours: if the LLM's first token has not arrived 700 ms after turn commit, play a cached
  level-appropriate thinking sound (*alors…, bueno…, hmm*) in the character's voice.
- Existing app rules carry over: background/interruption ends the call cleanly; the recorder's
  `stoppedAtCap` logic becomes the plan-minute cap.

## 3. Latency budget

**Definition (what the bake-off measures).** *Response latency* = from the moment the turn is
**committed** (end of the learner's speech plus the turn policy's decision) to the first
audible sample on the phone. *Patience* (how long we deliberately wait) is reported separately
and set per learner level; comparing pipelines at different patience would be meaningless, so
the bake-off runs both routes at matched settings (Agents *Patient* vs our B1 setting, §6).
We also report *voice-to-voice* (end of speech → first audio) for comparability with
published numbers.

### 3.1 Budget, Tier-1 language, warm call, learner on Wi-Fi/4G near the region [I unless marked]

| Stage | p50 | p90 | How |
|---|---|---|---|
| Mic → Opus frame → SFU → worker (uplink) | 50 | 110 | 20 ms frames; region co-located |
| VAD stop + semantic turn decision (B1 patience, excluded from response latency) | (250) | (550) | L v1.1 multilingual mean 329–521 ms [V]; speculative LLM starts at VAD stop |
| STT final after commit (residual, overlapped) | 30 | 120 | finals stream during speech; Scribe RT ~150 ms commit [V] |
| LLM first token (cached prefix, speculative head start) | 200 | 380 | Flash-Lite class; ElevenLabs' illustrative 250 / 600 [V blog] |
| First clause ready (≈ 6–10 tokens) | 60 | 120 | stream; flush at first comma/full stop |
| TTS first audio (v4 Turbo, warm WebSocket) | 150 | 250 | ~150 ms TTFS vendor figure [V]; illustrative 110 / 220 [V blog] |
| Worker → SFU → phone, jitter buffer, playout | 70 | 150 | Opus 20 ms; adaptive jitter buffer |
| **Response latency (commit → first audio)** | **≈ 560** | **≈ 1,000** | target ≤ 650 / ≤ 1,100 |
| **Voice-to-voice incl. a 250 ms B1 endpoint** | **≈ 810** | **≈ 1,250** | target ≤ 800 / ≤ 1,200 |

- **Far learners** (Kinshasa, Lagos, Port-au-Prince): add ~2 × 60–120 ms RTT on the
  phone ↔ region legs [I]; the vendor legs don't change because the worker sits by the vendors.
- **Own-ASR languages** (ht, ln, jam, pcm, kea): +250–450 ms for chunked CTC finals [I] →
  ~1.0–1.3 s voice-to-voice; these languages have **no Agents route at all**, so the comparison
  is with today's push-to-talk (several seconds), not with Agents.
- **First turn of a call:** the greeting is pre-generated while the call connects (text from
  the LLM during the WebSocket handshake, or a cached greeting per character and level), so the
  character speaks within ~300 ms of "connected".

### 3.2 What Agents achieves and how
- Vendor figures: Scribe v2 RT partials ~150 ms; Flash ~75 ms inference; an illustrative cascade
  of **~680 ms p50 / ~1,560 ms p95** time-to-first-audio (Jun–Nov 2026 post); routing to the
  nearest of NA/EU/SEA clusters [V elevenlabs.io/blog/voice-agent-latency-optimization].
- Their realtime speech-to-speech models (Eleven Realtime v1) report 470–620 ms to first audio
  [V via journaldunet.com and thenewstack.io; vendor-adjacent].
- Independent full-turn tests found ElevenLabs Agents at **~1.27–1.73 s** (phone-call
  benchmarks, caller-side, published by a competitor) [V telnyx.com/resources/voice-ai-agents-compared-latency,
  low trust]. In-app WebRTC (our case) should be faster than PSTN [I].
- **How:** STT, turn model, LLM routing and TTS co-located in one cluster; partials fed early;
  warm TTS connections; Flash/v4 Turbo models; their own turn model with eagerness settings.
  Our design copies each of these; the only structural disadvantage is one extra network hop
  between our worker and their TTS (~10–40 ms inside the same cloud region [I]), which the
  speculative LLM start more than covers.
- **Our target, honestly stated:** match Agents within ±50 ms p50 and beat its p90 (Agents'
  p95 tail is where learners notice), measured in-app in the bake-off (§6), not from blog
  figures.

## 4. Learner advantages Agents can't easily give

Agents does have *Patient* eagerness, a silence timeout, a soft-timeout filler, language
detection and custom LLMs [V conversation-flow doc]. What it cannot do is change those **per
learner, per turn, from what the learner just said**, or expose per-word audio/language data to
our pedagogy during the call. Each advantage below is a stage in our pipeline.

| # | Advantage | How it works in the pipeline | Agents today |
|---|---|---|---|
| L1 | **Patience that fits the learner** | §2.2b layer 3: level base + hesitation extension + own-language hold + learned per-learner pause p90 | One eagerness setting and one timeout per agent |
| L2 | **Slower, simpler speech at low levels** | Level → `speed` 0.80–1.0, max tokens per turn, sentence length, CEFR word list in the prompt; slows further after a "Quoi ?" from the learner | Speed is per agent; no per-turn adaptation [I] |
| L3 | **Native-language help, the ramp** | `coach` mode: the ramp mix (share of the learner's language) is computed from level + proven phrases before the call and adjusted live; TTS switches `language_code` per sentence with the **same voice** | One conversation language per session plus a language-switch tool [I] |
| L4 | **Code-switch detection live** | D/S per-word tags or the LLM span detector (existing `CodeSwitchSegmenter` design) mark own-language spans; coach mode gives the target words inside the target language; in-character mode reacts like a real person (*"Pardon ?"*) | Transcript only, no per-word language [I] |
| L5 | **Gentle live corrections, gated** | A parallel cheap classifier on each learner turn rates "way off" (meaning lost) vs "small slip"; only way-off turns in `coach` (`liveNudges: wayOffOnly`) inject a recast instruction (*"Tu veux dire… ?"*) into the next LLM turn. Never in `inCharacter` | Would need prompt-only hacks; no per-turn signal |
| L6 | **Pronunciation signals without interrupting** | The worker keeps the learner's audio per turn (with consent) and runs alignment scoring **after** the call (Omnilingual scorer); live it only flags "not understood" turns from STT confidence < 0.5 → the character asks again | Post-call audio only |
| L7 | **Scenarios with state** | Scenario goal checklist in the worker (slots: ordered item, paid, said goodbye); the LLM sees remaining goals; success judged on slots, not vibes | Possible with tools, more round-trips [I] |
| L8 | **Memory** | Learner card (≤ 20 facts, opt-in journal facts) in the cached prefix; rolling summary; facts extracted after the call | Agents memory exists but lives in ElevenLabs [I] |
| L9 | **Analysis afterwards with exact timing** | We hold word timings, STT confidences, CS spans, hesitations, barge-ins and nudges → `speak-analyze` gets richer input than a post-call transcript webhook (filled pauses, self-repairs, time-to-answer) | Transcript + audio via webhook |
| L10 | **Recogniser never penalises itself** | Low-confidence words are marked "misheard?" and excluded from error counting (speaking-engine-design §2.3) | Not exposed |
| L11 | **Every language, one product** | ht, ln, jam, pcm, kea, tw get the same live call on the own recogniser | Rejected languages have no call |
| L12 | **Cost lets us include talk on every plan** | §5: ~30–40% of Agents per minute; silence is not billed | $0.08 per connected minute, silence included |

**Kids impact:** exclude. Okiri Kids never gets open-ended AI chat (pass-3, Kids rule); the
`talk-token` function refuses any Kids account. Scripted fox lines are cached TTS, not this
pipeline.

## 5. Cost per minute

Assumptions as in `pricing-family-classroom.md` §0b.2: Kiri speaks ~40% of a connected minute
(**360 characters**; 540 in the beginner ramp); ~5 LLM responses a minute [I]. List prices,
verified this session.

### 5.1 By stage (one connected minute)

| Stage | Choice | $/min | Basis |
|---|---|---|---|
| STT | Deepgram Nova-3 multi (whole minute streamed) | 0.0058 | [V deepgram.com/pricing]; Growth 0.0050 |
| | Soniox real-time | 0.0020 | [V soniox.com/compare/stt/pricing], if it passes the bake-off |
| | Scribe RT | 0.0037 | [V elevenlabs.io/pricing/api] |
| | Own GPU ASR (L4 at 30% utilisation, ~30 streams) | ~0.0014 | $0.74/h [V modal.com/pricing] ÷ (30 × 60 × 0.3) [I]; a warm idle L4 is $533/month fixed |
| LLM | 2.5 Flash-Lite: 3k cached + 1k fresh in, 50 out, ×5, +25% speculative, + nudge classifier | ~0.0015 | prices [V aistudio.google.com/docs/pricing]; token counts [I] |
| | 3.1 Flash-Lite, same shape | ~0.0037 | same |
| TTS | v4 Turbo, 360 chars × $0.04/1k | 0.0144 | [V elevenlabs.io/pricing/api] |
| | beginner ramp, 540 chars | 0.0216 | |
| | backchannels, fillers, greetings | 0 | cached once per voice |
| Transport + compute | LiveKit Cloud agent session + WebRTC minute | 0.0105 | $0.01 + $0.0005 [V livekit.com/pricing]; turn model free on Cloud |
| | self-hosted LiveKit + workers | ~0.0020 | VMs, TURN, egress, headroom [I] |

### 5.2 Totals vs Agents

| Route | $/min | vs Agents ($0.085) | 60 min | 600 min (fair use) |
|---|---|---|---|---|
| **Agents** ($0.08 connected minute + our LLM ~$0.003–0.005) | **0.085** | 100% | $5.10 | $51.00 |
| Own, LiveKit Cloud, Deepgram, 2.5 Flash-Lite, v4 Turbo | **0.0327** | **38%** | $1.96 | $19.62 |
| Own, self-hosted, same vendors | **0.0242** | **28%** | $1.45 | $14.52 |
| Own, self-hosted, Soniox STT | 0.0204 | 24% | $1.22 | $12.24 |
| Own, Cloud, beginner ramp (540 chars) | 0.0399 | 47% | $2.39 | $23.94 |
| Own, Cloud, own-ASR language (ht, ln…), 3.1 Flash-Lite | ~0.031 + GPU fixed | ~36% | | |
| Own, self-hosted, after ElevenLabs volume deal (−30% TTS) [I] | ~0.020 | 24% | | |

- **"About a third" holds** on self-hosted transport (28%) and is 38% on LiveKit Cloud. The
  planning number in §0b ($0.027) sits between the two; **keep $0.027 for pricing**, start on
  Cloud (38%) and move to self-hosted at ~300k min/month (§5.4).
- **Voice is 45–60% of the own-pipeline cost.** The biggest lever is the ElevenLabs
  committed-volume rate, not STT or LLM choice.
- **Silence is free on the own route** (TTS only when the character speaks; STT can be VAD-gated
  later for another ~40% off STT [I]); Agents bills every connected minute.

### 5.3 At 1k / 10k / 100k paying users
Average ~104 talk minutes a payer a month (§0b.10 mix) → 104k / 1.04M / 10.4M minutes.

| | 1k payers | 10k payers | 100k payers |
|---|---|---|---|
| **Agents** variable | $8,840 | $88,400 | $884,000 |
| Agents notes | concurrency 4–40 by plan [V] → Enterprise needed from ~4k payers; burst $0.16 | | |
| **Own, LiveKit Cloud** variable | $3,400 | $34,000 | (Cloud Scale caps at 600 concurrent → Enterprise) |
| Cloud plan | Ship $50 | Scale $500 | Enterprise (quote) |
| **Own, self-hosted** variable | (not worth it) | $25,200 | $252,000 |
| Self-hosted fixed [I] | | ~$1,300 (6 worker VMs, TURN, monitoring) | ~$9,000 (≈50 VMs, multi-region, TURN) |
| Own-ASR GPU (ht, ln, jam, pcm, kea) [I] | $0 (deferred) or $533 | $533–1,070 (1–2 L4) | $2,000–4,000 |
| **Own total** | **~$3.5–4.0k** | **~$27–35k** | **~$263k** |
| **Saving vs Agents** | ~$5k/month | ~$53–61k/month | ~$620k/month |

### 5.4 When to leave LiveKit Cloud
- Cloud costs $0.0105/min vs ~$0.002 self-hosted: break-even against ~$2.5k/month of extra
  ops and fixed infra [I] at **~300k talk minutes a month** (~3k payers).
- Self-hosting keeps the same code (open-source LiveKit server + Agents). Use the open turn
  models (v1.1-mini under the LiveKit Model License, Smart Turn BSD) to avoid the self-hosted
  $0.50/1k EOT fee.

### 5.5 How cost grows with call length, and the caps
- **Per-minute cost is flat** with the rolling summary (input stays ~3–4k tokens a turn).
  Without it, input grows by ~250 tokens a turn, so LLM cost per minute at minute 30 would be
  ~6× minute 1 [I]; still < $0.01/min, but the summary is also needed for quality and latency.
- **TTS dominates and is linear in what the character says.** Caps:
  - characters per turn: 220 (A0–A2), 400 (B1+); ramp explanations capped at 2 sentences;
  - talk-to-listen ratio watch: if the character speaks > 55% of a call's minutes, the prompt
    nudges to ask more questions (better pedagogy and cheaper);
  - **call length:** coach 30 min, scenario 15 min, then a friendly wrap-up;
  - **silence:** 20 s → "Tu es toujours là ?"; 45 s → the call ends and stops metering;
  - **plan minutes** (`talk_minutes_month` 30 / 120 / fair-use 600) metered on connected
    minutes, enforced by `talk-token` at start and by the worker each minute; warn at 2 min left,
    wrap up at 0, never cut mid-sentence;
  - **service kill switch:** a global daily TTS-character ceiling for live talk on its own API
    key (separate from marketing, D12).

## 6. Quality bake-off plan

### 6.1 Design
- **Blind, randomised per call, within learner.** Each beta tester's eligible calls are
  randomly routed A (Agents) or B (own) with the **same voice ID, same TTS model family, same
  LLM brain** (Agents uses Okiri's custom LLM endpoint, as the routing decision already says), same
  prompts and the same call screen. Only the plumbing differs: STT, turn-taking, transport.
- **Matched patience:** Agents *Patient* + 1.5 s silence timeout vs own B1 patience for the
  headline comparison; a second arm runs the own route at the learner's level policy to measure
  what the learner advantage is worth (L1).
- **Languages:** the 25 Agents-accepted languages that are in the launch set. The 8 own-only
  languages are judged against fixed pass bars, not against Agents.
- **Sample size:** ≥ 300 calls per arm pooled (detects a 0.2-point naturalness difference on a
  5-point scale at 80% power, SD ~1.0 [I]); ≥ 30 calls per arm per language before that
  language's default flips; 2 weeks (owner decision D5).

### 6.2 Metrics (instrumented on device and worker)

| Metric | How measured | Pass bar to make own the default |
|---|---|---|
| Voice-to-voice latency p50 / p90 | Phone: on-device VAD end-of-speech timestamp → first non-silent playback sample (same clock) | p50 ≤ Agents + 50 ms **and** ≤ 850 ms; p90 ≤ Agents p90 **and** ≤ 1,300 ms |
| Response latency (commit → audio) | worker turn-commit event → phone playout event | p50 ≤ 650 ms |
| False interruptions (cut-offs) | the character starts while the learner resumes speech within 1.0 s; plus "it cut me off" tap | ≤ Agents rate, and ≤ 4% of turns at A1–A2 |
| Missed barge-ins | the learner speaks ≥ 700 ms over the character without it stopping | ≤ Agents, ≤ 2% |
| Self-interruptions / echo | the character's own audio in the STT transcript | 0 in the device matrix (iPhone 12–17, speaker full volume, AirPods) |
| Dead air | > 2.0 s with nobody speaking after a committed turn | ≤ 1% of turns |
| Naturalness | blind 1–5 rating after the call, plus "which felt more like a real person?" for testers who had both | non-inferior: mean diff ≥ −0.15 (90% CI) |
| Task success | scenario goal slots completed | ≥ Agents − 3 points |
| Recognition accuracy | WER/CER on the per-language learner test set (below) | ≤ Agents' STT WER + 2 points; and ≤ 20% WER (Tier 1) / ≤ 30% (others) |
| Code-switch span F1 | own-language spans in learner speech vs labels | ≥ 0.80 for the six native languages × Tier-1 targets |
| Cost per connected minute | vendor usage logs | ≤ 40% of Agents |

### 6.3 Per-language recognition test sets
- 40–60 clips per language of **learner** speech (L2 accents, hesitations, code-switches into
  the six native languages), plus 20 native clips; reuse the real-clip ASR harness from the
  language briefs; record with consent from beta testers and paid speakers.
- Each STT candidate in §2.2 is run on the same set; raw and spelling-normalised WER (jam, pcm,
  kea, so, tw normalisers exist in the briefs); CER for am, zh, ja, ko.
- The winning recogniser per language is written to `CONFIG.speak.routing.talkStt.<lang>`.
- "Accepted by Agents is not quality": yo, wo, so, zu are tested for **both** routes.

### 6.4 Decision rule
- A language switches its default to own when **all** pass bars hold for that language (pooled
  bars for latency/interruptions, per-language bars for WER and naturalness).
- If own fails only on latency or interruption for a language, the tuning wave runs once more
  (2 weeks); if a gap remains, that language uses the per-call split in §7.
- Results are a dashboard (TALK-9), refreshed nightly, and the owner signs off the flip.

## 7. Routing and fallback

### 7.1 Config (extends `CONFIG.speak.routing`, served by `speak-route`; version bump)
```ts
talk: {
  version: 1,
  killSwitch: "none",            // "none" | "allAgents" | "allOff" — remote, instant
  defaultRoute: "agents",        // flips to "own" per language after the bake-off (V3)
  routes: { fr: "bakeoff", es: "bakeoff", ht: "own", ln: "own", jam: "own", /* … */ },
                                 // "own" | "agents" | "bakeoff" | "split" | "off"
  stt: { fr: "deepgram-multi", tl: "soniox", ht: "own-mms", /* … */ },
  ttsModel: { default: "eleven_v4_turbo", fallback: "eleven_flash_v2_5" },
  splitAgentsFirstMinutesMonth: 60,   // = CONFIG.allowances.talk_agents_first_minutes_month
  bakeoffShareOwn: 0.5,
}
```

### 7.2 Rules
- **Route is chosen once, at call start,** by `talk-token` (server): kill switch → language
  route → plan (split minutes left?) → bake-off coin. The chosen route, STT and TTS model are
  written into the call record and the token. **Never switch mid-call.**
- **Connect-time fallback only:** if the own route cannot connect (no worker within 3 s, or a
  vendor health check is red), and the language is Agents-accepted, the same call starts on
  Agents with a "connecting…" state. After the first audio, a failure ends the call politely
  and the minutes are not charged; the learner can call again (the next call may take the other
  route).
- **Stage fallback inside the own route** (allowed because the learner hears no change in
  voice): STT vendor down at connect → next STT in the language's list; v4 Turbo error at
  connect → Flash v2.5 with the same voice where Flash covers the language. Mid-call, a TTS
  socket error reconnects once (≤ 1 s) on the same model.
- **Kill switch to Agents:** `allAgents` routes every Agents-accepted language to Agents and
  turns live talk **off** (record-then-recap, as today) for own-only languages; propagates
  within the phone's routing refresh (≤ 5 min) and immediately for new tokens.
- **Per-call split** (only if a gap remains after §6): the first `splitAgentsFirstMinutesMonth`
  minutes each month go to Agents for that language, the rest to own. Costs about +$3.50 a
  payer a month at 60 min [I: 60 × ($0.085 − $0.027)]. Off by default.
- **Speaking journal** stays on the own pipeline always (code-switch detection), unchanged.
- **Kids:** route `off`; `talk-token` refuses Kids and under-13 accounts.

### 7.3 Phone side
- `SpeakRouting` gains a `TalkRoute` (pure, fixture-pinned like `routing_v1.json`): the phone
  asks `talk-token`, receives `{route, livekitUrl, token}` or `{route: "agents", signedUrl}`, and
  opens the matching client. Both clients feed the same `CallScreen` state machine, so the UI is
  identical and blind.

## 8. Privacy and terms

### 8.1 Where audio and text go

| Hop | Data | Retention by default | Best setting | Source |
|---|---|---|---|---|
| Phone → LiveKit SFU | learner audio (Opus), agent audio | media relayed, not recorded unless egress is enabled [I] | no egress/recording on the SFU; worker keeps turn audio only with consent | [I, check LiveKit DPA] |
| Worker → Deepgram | learner audio | not stored with `mip_opt_out=true` (metadata and usage logs kept); processing in the US | always send `mip_opt_out=true` | [V developers.deepgram.com/docs/data-privacy-compliance; …/trust-security] |
| Worker → Soniox | learner audio | **not verified this session** | require no-retention/no-training in the contract before use | [I] |
| Worker → ElevenLabs Scribe RT / TTS | audio (STT), character text (TTS) | retained per privacy policy, history on by default, backups ≤ 30 days; **Zero Retention Mode** covers the TTS WebSocket and `/v1/speech-to-text/` endpoints but is for *select enterprise* customers only | request ZRM in the Enterprise deal; `enable_logging=false` on stream-input | [V elevenlabs.io/docs/eleven-api/resources/zero-retention-mode; stream-input reference] |
| Worker → LLM | transcript, learner card | Gemini API paid tier: not used for training; logged for a limited period for abuse detection | paid tier only; no free tier | [V aistudio.google.com/docs/terms] |
| Agents route | audio + transcript in ElevenLabs | per agent; ZRM per agent for select enterprise | ZRM on Okiri's agents | [V same ZRM page] |
| Okiri storage | call transcript, word timings, turn audio | speaking-engine-design §4.2–4.3 | audio only with the training opt-in; deletion honoured | [V-doc] |

### 8.2 Minimum-age clauses (important)
- **ElevenLabs ToS:** under 18 (or the age of majority) "may not use our Services" [V
  elevenlabs.io/terms-of-use]; the page has no rule on a customer's end users. Okiri is the
  customer; the OEM Terms govern embedding — **get the OEM/Enterprise terms to say 13–17
  end users are allowed** [I].
- **Gemini API Additional Terms:** 18+ to use the APIs, and no use in an app "directed towards
  or is likely to be accessed by individuals under the age of 18" [V aistudio.google.com/docs/terms].
  Okiri's guardrails assume teens (13+) — so the Gemini *API* cannot be the live LLM (and the
  existing `gemini-live-token` path has the same problem). Options: Vertex AI under Google
  Cloud terms (check its age terms), another LLM vendor whose business terms allow 13–17 with
  safeguards (OpenAI's API guidance asks for extra safeguards under 18 and zero data retention
  for under-13 data [V developers.openai.com/api/docs/guides/safety-checks/under-18-api-guidance]),
  or Talk limited to 18+. **Owner decision O2**, legal check before the build.
- **Deepgram:** no age clause found in this session; check the MSA/DPA [V search, not conclusive].
- **Okiri Kids:** no AI chat with children, so no live-talk vendor ever receives a child's voice.
  School plans with under-13 students: talk off unless a separate, consented classroom exception
  is decided (pricing V12).

### 8.3 Consent
- First call: a one-screen notice: the call is processed by named vendors, the transcript is
  analysed for the recap, audio is kept only with the training opt-in (existing
  `PrivacyConsent` + `withAiConsent` gate on `talk-token`).
- App Store privacy label and `PrivacyInfo.xcprivacy`: audio data, linked to the user, for app
  functionality; third-party AI disclosure as already done for STT.
- Region note: Deepgram zero-retention processing is US [V]; for EU learners, check EU endpoints
  for each vendor before the EU launch [I].

## 9. Build plan (not started)

Sized for the autonomous waves (S ≤ 2 days, M 3–5, L 6–10 of wave time) [I]. Nothing here is
started; the owner's O1–O3 come first.

| Pkg | What | Size | Depends on | Done when |
|---|---|---|---|---|
| **TALK-0** Spike & contracts | One worker on LiveKit Cloud: Deepgram → 2.5 Flash-Lite → v4 Turbo, French only; measure the §3 budget with a scripted caller; wire contracts (`talk-token` request/response, call-record, events) as fixtures | M | O1, O2 | p50/p90 numbers in a results file; fixtures pinned |
| **TALK-1** Server: worker | LiveKit Agents worker (Python): STT router, LLM streaming with cached prefix + rolling summary, TTS WebSocket manager (warm socket, alignment, flush, speed), greeting pre-gen, metering, health checks, structured logs | L | TALK-0 | French and Spanish calls end to end; load test 50 concurrent |
| **TALK-2** Server: Supabase side | `talk-token` (JWT, consent, Kids/age refusal, plan minutes, route choice, LiveKit token or Agents signed URL), `talk-events` webhook (minutes, call record), routing block in `config.ts`, migration for `talk_calls` | M | TALK-0 | backend tests green; kill switch tested |
| **TALK-3** iOS client | LiveKit Swift SDK; `TalkClient` protocol with LiveKit and Agents implementations; voice-processing I/O, ducking, 200 ms ramp; data channel for captions/nudges/state into `CallScreen`; reconnect; background/interruption; minute warnings | L | TALK-2 | device matrix: no echo at full volume; barge-in works; parse + harness green |
| **TALK-4** Turn-taking | VAD + v1.1 / Smart Turn + learner patience policy (level base, hesitation lexicon per language, own-language hold, learned pause p90), backchannels, barge-in with alignment truncation, speculative LLM start | L | TALK-1 | false-interrupt ≤ 4% at A1 on the test callers; pure policy unit-tested |
| **TALK-5** Pedagogy layer | ramp mix per turn, live code-switch → help-in-target, way-off nudge classifier, scenario slot state, speed/length by level, memory card; reuses `CONFIG.speak.modes` | L | TALK-1, TALK-4 | mode fixtures pass; coach vs in-character behave as the pass-3 rules |
| **TALK-6** Languages | per-language STT adapters (Deepgram mono/multi, Soniox, Scribe RT, own ASR client), hesitation lexicons, TTS listening test (20 lines each) for all 44; `talk.stt` and `talk.routes` filled | L (spread) | TALK-1; own ASR needs TALK-7 | every launch language has a tested route or is `off` with a reason |
| **TALK-7** Own ASR live | Omnilingual/MMS streaming chunk server on GPU (Modal or similar), ht/ln/jam/pcm/kea, + parallel English recogniser for jam/pcm | M | speech worker; owner's hosting go-ahead | ht and ln live calls at ≤ 1.3 s p50 |
| **TALK-8** Analytics & analysis | per-turn timing events, latency/interrupt metrics, cost per call; hand-off to `speak-analyze` with word timings, CS spans, hesitations; recap card | M | TALK-1, TALK-3 | dashboard rows populate; recap identical across routes |
| **TALK-9** Bake-off | random routing, blind rating sheet, test-set runner per language, nightly dashboard, decision report | M | TALK-3, TALK-6, TALK-8 | §6 report signed by the owner |
| **TALK-10** Self-hosting (later) | LiveKit server + workers on own VMs, TURN, autoscale, multi-region; open turn models | L | > ~300k min/month | cost/min ≤ $0.025 with the same metrics |

**Critical path:** TALK-0 → 1 → 4 → 5 → 9 (≈ 5–7 waves) [I]; TALK-2/3 in parallel after TALK-0;
TALK-6/7 in parallel per language.

### 9.1 Risks

| Risk | Impact | Mitigation |
|---|---|---|
| Age terms (Gemini API 18+, ElevenLabs 18+) | can't serve 13–17 learners legally on these terms | O2 before TALK-0; vendor contract or 18+ gate |
| Turn-taking worse than Agents for some languages | cut-offs, the thing learners hate most | learner patience defaults are long; per-language bake-off; split fallback |
| iOS echo (AEC convergence, SDK regressions) | the agent hears itself | pinned SDK, device matrix, ramp-in, headphone detection |
| v4 Turbo language quality unknown for small languages | wrong accent | per-language listening test; Flash v2.5 or own voice |
| Vendor concurrency (ElevenLabs 4–40, Deepgram 150) | calls refused at peak | Enterprise deals before 4k payers; queue + "busy" state |
| LiveKit Cloud cost (+$0.0105/min) | margin below plan | self-host at ~300k min/month |
| Soniox claims unverified | code-switch quality | it is a bake-off candidate only; Deepgram is the default |
| Own-ASR GPU cost when few learners | $533/month idle per region | scale-to-zero with a 10 s cold start accepted only for ht/ln beta; or keep record-then-recap |
| Two routes to maintain | engineering load | one `CallScreen`, one analysis path; Agents kept only as fallback after the flip |

## 10. Owner decisions

| # | Decision | Recommendation |
|---|---|---|
| **O1** | Transport and framework | **LiveKit Agents on LiveKit Cloud** for beta and launch; self-host at ~300k min/month (TALK-10). Pipecat's Smart Turn used inside it where it covers more languages |
| **O2** | Live LLM vendor under the age terms | Do not use the Gemini **API** for a 13+ app. Choose a vendor/contract that allows 13–17 users (legal check), or make Talk 18+ until it is settled. Same question for the ElevenLabs OEM terms |
| **O3** | ElevenLabs Enterprise deal | Before ~4k payers: committed-volume TTS rate (target ≥ 30% off), concurrency for ~100 calls, Zero Retention Mode, OEM terms naming teen end users |
| O4 | Live voice model | v4 Turbo everywhere it passes the listening test; Flash v2.5 fallback; v3 Conversational as an ear test |
| O5 | Bake-off pass bars and duration | §6.2 bars, 2 weeks, ≥ 300 calls per arm; own becomes default per language when it passes (pricing V3) |
| O6 | Learner patience defaults | A0–A1 1.6 s → B2+ 0.65 s, learned per learner after 5 calls |
| O7 | Per-call split | Off by default; on only for a language with a measured remaining gap |
| O8 | Own-ASR live hosting (ht, ln, jam, pcm, kea) | Start when those languages have paying talk users; until then record-then-recap (current decision) |
| O9 | Soniox as a second STT vendor | Allow it into the bake-off for code-switch tags (Taglish, Swahili+English, Catalan+Spanish) subject to a no-retention contract |
| O10 | Call caps | coach 30 min, scenario 15 min, silence end at 45 s, per-turn character caps (§5.5) |

## French call adapter and local verification

Learn opens the existing Conversation sheet and prepares the adapter with the selected scenario, local learner scope, language pair and level. The app host can supply `TalkCallAudio.nativeProvider` with a `TalkProviderAdapter`. The feature and service bindings require release approval. With no binding, Talk uses its existing recording and typed reply paths.

The host supplies a current consent decision, a short-lived ticket issuer, and a scoped media connection. The issuer rechecks authenticated account, activity and provider capability against the ticket. The adapter currently admits approved French scenarios. Denied, revoked, or changed approval closes the live scope. Guest and fictional authority are exercised through the isolated replay host.

The media connection accepts mono Float32 PCM and its native sample rate. It owns provider encoding and resampling. For Deepgram Nova-3, it supplies provider `Results` JSON with `is_final` and timed `channel.alternatives[].words`, a stable segment ID, a per-stream sequence and a connection generation. VAD changes and packet arrival use a monotonic call-relative clock. A provider fragment final can arrive during a pause. The app's turn policy controls when the learner yields. A capture finalization delivers all final fragments before returning its acknowledgement. The view acknowledges the admitted result once it accepts the current capture. A replacement connection can retry an unacknowledged segment and cannot add the same acknowledged segment again.

The dialogue connection supplies moderated text chunks and self-contained audio clips. The native sink starts each clip and reports its completion. Interruption or revocation cancels queued work, stops the active clip and ignores callbacks from retired attempts. Only fully played segments contribute to the acknowledged reply prefix. The normal Talk control also supports tap-to-interrupt. The local controller test drives overlapping speech and checks that the active clip is stopped.

Use the existing debug launch argument `-test-talk-replay` to open Learn with a fictional in-memory learner. Select Talk, then At a Café, then Speak your reply. The normal selector is `OkiriUITests/OkiriUITests/testTalkReplayFromLearnCommitsOneFrenchTurn`. The fixture sends prerecorded provider-shaped events through the same adapter setup and acknowledges playback in memory. The focused Linux suites exercise the controller and provider seam. A macOS simulator run is needed for SwiftUI navigation and the native build. Microphone release, actual interruption latency, headset transitions and first audible reply audio require a physical device and an approved live route.

Session 03 ships `recognition_journal_replay_v1.json` for the branch-local progressive transcript consumer and `recognition_unsupported_replay_v1.json` for an unavailable route. Keep the session ID and stable segment ID as journal identity. A newer revision replaces provisional text on that segment. Settle each final once and keep unresolved language tags uncertain. Packet arrival sequence orders the stream and does not supply the segment ordinal.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --filter 'Talk|SpeechCapture|SpeakRecognition' --jobs 3
cd speech-worker
python -m pytest -q
```

## Sources (checked 8 December 2026 unless marked)
- ElevenLabs models: https://elevenlabs.io/docs/overview/models
- ElevenLabs API pricing: https://elevenlabs.io/pricing/api
- ElevenLabs latency guide: https://elevenlabs.io/blog/voice-agent-latency-optimization
- ElevenLabs stream-input: https://elevenlabs.io/docs/api-reference/text-to-speech/v-1-text-to-speech-voice-id-stream-input
- ElevenLabs STT languages: https://elevenlabs.io/docs/overview/capabilities/speech-to-text
- ElevenLabs Agents conversation flow: https://elevenlabs.io/docs/eleven-agents/customization/conversation-flow
- ElevenLabs Zero Retention Mode: https://elevenlabs.io/docs/eleven-api/resources/zero-retention-mode
- ElevenLabs terms: https://elevenlabs.io/terms-of-use
- Eleven v4 / v4 Turbo launch: https://techcrunch.com/2026/09/28/elevenlabs-new-v4-speech-model-supports-more-expression-control-and-90-languages/ ; https://unite.ai/elevenlabs-launches-eleven-v4-with-low-latency-turbo-variant
- Third-party latency (competitor-published, low trust): https://telnyx.com/resources/voice-ai-agents-compared-latency
- Deepgram languages: https://developers.deepgram.com/docs/models-languages-overview
- Deepgram pricing: https://deepgram.com/pricing
- Deepgram privacy: https://developers.deepgram.com/docs/data-privacy-compliance
- Soniox languages: https://docs.soniox.com/stt/concepts/supported-languages
- Soniox pricing: https://soniox.com/compare/stt/pricing
- AssemblyAI realtime languages: https://www.assemblyai.com/blog/universal-3-6-pro-realtime-supported-languages
- LiveKit pricing: https://livekit.com/pricing
- LiveKit turn detector v1.1: https://livekit.com/blog/turn-detector-v1-1
- LiveKit iOS AEC thread: https://community.livekit.io/t/ios-aec-persistent-issue-stuck-between-a-rock-and-a-hard-place/1785
- Pipecat Smart Turn: https://github.com/pipecat-ai/smart-turn ; https://docs.pipecat.ai/server/utilities/turn-detection/smart-turn-overview
- Supabase Edge Function limits: https://supabase.com/docs/guides/functions/limits ; https://supabase.com/docs/guides/troubleshooting/edge-functions-worker-timeouts-and-websocket-drops
- Gemini pricing and terms: https://aistudio.google.com/docs/pricing ; https://aistudio.google.com/docs/terms
- OpenAI under-18 API guidance: https://developers.openai.com/api/docs/guides/safety-checks/under-18-api-guidance
- Modal GPU pricing: https://modal.com/pricing
- Apple voice processing / AEC: https://developer.apple.com/videos/play/wwdc2023/10235/ ; https://developer.apple.com/forums/thread/829784
- Repo: docs/redesign-pass3-notes.md, docs/pricing-family-classroom.md §0b, docs/costs-and-pricing.md,
  docs/speaking-engine-design.md, docs/launch-languages.md, docs/languages/*, docs/omnilingual-vs-mms.md,
  backend/supabase/functions/_shared/config.ts (`speak`, `proxy`), ios/Okiri/Services/{SpeechToText,
  SpeakRouting,SpeakChunkedCapture,VoiceRecorder}.swift, ios/Okiri/Views/ConverseView.swift.
