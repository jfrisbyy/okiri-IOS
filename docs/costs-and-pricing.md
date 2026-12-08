# Costs and pricing

Prepared 7 December 2026. This is analysis only: no code was changed. Prices were read from
vendor pages on 7 December 2026.

**Tags.** [V] means read on the vendor's own page (or, where noted, in a repo doc that cites
it) on 7 December 2026. [I] means inferred: from memory, from third-party sources, from a page
whose price cells did not render, or from an assumption of mine. Every usage figure in the
model (cards, taps, minutes) is [I]. Treat the model as a structure to calibrate against real
measurement (the build plan's FE-14 cost measurement and the events table), not as a forecast.

---

## 0. Summary

**Per-user monthly cost** (a user who opens the app every day). Variable cost only; the shared
fixed cost per daily user is in §3.4.

| Persona | As built (ElevenLabs everywhere, no caps) | Routed stack, no caps | Recommended: Plus allowances | Max allowances |
|---|---|---|---|---|
| Light, 10 min/day | $5.26 | $0.89 | **$0.84** | $1.26 |
| Typical, 30 min/day | $19.33 | $3.51 | **$3.38** | $5.78 |
| Heavy, 90 min/day | $57.73 | $10.34 | **$4.84** | $11.70 |

**What drives the as-built number.** TTS. Text-to-speech through ElevenLabs is 60 to 80% of
the as-built cost for every persona, because per-learner text (rewritten articles, scene lines,
Kiri's voice) cannot be cached across users and costs $0.08 per 1,000 characters.

**Recommendation.**
- **ElevenLabs goes from the default path.** It stays at most as an optional premium Kiri voice
  on the top tier, and as a one-off bridge for shared lines in a language with no commercial-OK
  voice (§2).
- **Two paid tiers**, because the cost spread between a typical and a heavy voice user is too
  wide for one flat price. Prices (US storefront):
  - **Plus: $11.99 a month or $79.99 a year.**
  - **Max: $24.99 a month or $149.99 a year** (more voice, speaking, search and rewrites, plus a
    premium Kiri voice).
- **Free after the trial:** the whole For you feed, YouTube videos and YouTube's own captions,
  plus a small cached/on-device learning taste. **Trial: 7 days, everything open, inside daily
  allowances.**
- **Margin after Apple's 15%** (Small Business Program), blended 65% annual / 35% monthly
  payers: Plus 88% light, 53% typical, 33% heavy; Max 91% light, 60% typical, 18% heavy.
  Heavy users on annual Plus are about break-even (+$0.82 a month), and heavy annual Max is
  slightly negative (-$1.08 a month). That is what the caps are for.
- **Whole-business break-even** needs 11 to 18% of daily users paying while the app is
  growing (trial burn included), or 7 to 13% when mature, depending on scale (§4.6).

**Biggest risks:** unmetered TTS, per-learner rewrites read aloud, the trial costing more than
it converts, and API keys shipped in the app binary (§5).

---

## 1. Unit costs

All checked 7 December 2026 unless noted. USD.

### 1.1 LLMs

| Model | Input / output per 1M tokens | Notes | Tag |
|---|---|---|---|
| Claude, smallest tier (current generation) | $0.10 / $0.50 (prompts up to 100k); $0.50 / $2.50 above that. Batch $0.05 / $0.25. Cache read $0.01 | platform.claude.com/docs/en/about-claude/pricing. Newer tokenizer gives about 30% more tokens than older models on the same text | [V] |
| Claude, smallest tier (previous generation) | $1 / $5 | Same page | [V] |
| Gemini 3.1 Flash-Lite | $0.25 / $1.50 (audio in $0.50). Batch $0.125 / $0.75. Cached input $0.025 plus storage | aistudio.google.com/docs/pricing. This is the speaking engine's "fast small model" | [V] |
| Gemini 3.5 Flash-Lite | $0.30 / $2.50 | Same page | [V] |
| Gemini 2.5 Flash-Lite | $0.10 / $0.40 | Same page | [V] |
| Gemini 3 Flash Preview (legacy) | $0.50 / $3.00 (audio in $1.00) | The speaking engine's "analysis" tier | [V] |
| Gemini 3.6 and 3.8 Flash | $0.75 / $3.75 through 31 December 2026, **$1.50 / $7.50 from 1 January 2027** | Price doubles in three weeks. Do not plan on these for bulk work | [V] |
| OpenAI `gpt-4o-mini` | $0.15 / $0.60 | Not on the current pricing page, which lists gpt-6-luna at $0.10 / $0.50 and gpt-5.4-nano at $0.20 / $1.25. The $0.15 / $0.60 figure is from memory. It is the model the app calls today | [I] |
| OpenAI gpt-6-luna | $0.10 / $0.50 | developers.openai.com/api/docs/pricing. Batch is about half | [V] |
| OpenRouter | **No per-request markup.** 5.5% fee when buying credits (Standard), 8% (Business). BYOK: free up to $25,000 a month of list-price inference, then 5% | openrouter.ai/pricing | [V] |

The model uses two LLM price profiles:
- **Uncontrolled:** $0.25 / $1.50 plus the 5.5% OpenRouter fee on everything.
- **Controlled:** 75% of calls on a $0.10 / $0.40-0.50 model (Haiku 5.5, Gemini 2.5 Flash-Lite,
  gpt-6-luna) and 25% on a $0.50 / $3.00 model, which blends to about $0.20 / $1.13. The cheap
  tier's quality for non-English output must be measured per language before it is trusted.

### 1.2 Web search and grounding

| Service | Price | Tag |
|---|---|---|
| Perplexity Sonar through OpenRouter | $1 / $1 per 1M tokens, passed through. **The per-request search fee was not on the page.** | [V] tokens, [I] request fee |
| Perplexity Search API (direct) | $5.00 per 1,000 successful requests; $1.00 per 1,000 with Fast Search. No token charges. Up to 5 queries per request count as one | [V] docs.perplexity.ai |
| Gemini Google Search grounding | 5,000 free requests a month (Gemini 3 and later, shared), then $14 per 1,000; default cap 1,500 a day | [V] |
| Claude web search | $10 per 1,000 searches plus tokens | [V] |

The model uses **$0.008 per web search** (the Search API's $5 per 1,000 plus a small LLM
answer), with a 40% cache hit. The direct Perplexity Search API is cheaper than Sonar when only
cited results are needed; Sonar is for the optional "short French answer". Confirm Sonar's
request fee on the OpenRouter model page before launch.

### 1.3 Text to speech

Full comparison in §2. Headline prices:

| Service | Price | Tag |
|---|---|---|
| ElevenLabs API: v4, v3, v2 Multilingual | $0.08 per 1,000 characters | [V] elevenlabs.io/pricing/api |
| ElevenLabs v4 Turbo, v3 Conversational, Flash/Turbo | $0.04 per 1,000 characters | [V] |
| ElevenLabs plans | Free (10k chars), Starter $6 (75k), Creator $22 (275k), Pro $99 (1.238M), Scale $299 (3.738M). Every plan works out to $0.08 per 1,000 characters at the top model. **No cheaper overage rate is published**; the page says dollar prices are the same on every plan | [V] |
| Azure neural | about $16 per 1M characters; 0.5M characters free a month | free tier [V]; price [I]: the page rendered "$-" placeholders |
| Google Cloud TTS | Standard $4, WaveNet and Neural2 $16, Chirp 3 HD $30, Studio $160 per 1M characters; free tiers 1M to 4M | [I]: the page did not render |
| OpenAI `tts-1` / `tts-1-hd` | $15 / $30 per 1M characters | [V] |
| OpenAI `gpt-4o-mini-tts` | $0.60 per 1M text tokens in, $12 per 1M audio tokens out. The model page marks it and both snapshots **deprecated** | [V] |
| Gemini TTS | Not read cleanly. About $0.50 in / $10 out per 1M audio tokens for 2.5 Flash TTS; 25 or 32 audio tokens a second (sources disagree), so about $0.015 to $0.019 a minute | [I] |
| Own-hosted VITS-class | $0.02 per audio hour on CPU; see §2.3 | [I] |

### 1.4 Speech to text

| Service | Price per minute | Tag |
|---|---|---|
| Deepgram Nova-3 streaming, multilingual | **$0.0058** pay as you go ($0.0050 Growth). The page marks streaming rates as promotional; the earlier list price was $0.0092 | [V] deepgram.com/pricing |
| Deepgram Nova-3 streaming, monolingual | $0.0048 ($0.0042 Growth) | [V] |
| Deepgram Nova-3 pre-recorded | multilingual $0.0052, monolingual $0.0043 | [V] |
| Deepgram Flux multilingual | $0.0078 ($0.0068 Growth). New accounts get $200 free credit | [V] |
| ElevenLabs Scribe v3 batch | $0.20 an hour = $0.0033 a minute. Scribe v3 Live / v2 Realtime $0.22 an hour = $0.0037 a minute | [V] |
| Azure standard speech to text | $1.00 an hour = $0.0167 a minute; 5 free hours a month | rate [V] via `docs/pronunciation-scoring-design.md` (Azure retail price API); free tier [V] |
| OpenAI transcription | $0.0045 to $0.017 a minute; Whisper $0.006 | [V] |
| Apple `SpeechTranscriber` (iOS 26+) | $0; one locale per transcriber | [V] per `docs/speaking-engine-design.md` |

Today's app sends finished recordings to ElevenLabs Scribe (`Services/SpeechToText.swift`). The
speaking engine design chooses Deepgram Nova-3 for live code-switching.

### 1.5 Supadata, YouTube, Supabase

| Item | Price | Tag |
|---|---|---|
| Supadata | Free $0 (100 credits); Basic $5 (300, billed annually); Pro $17 (3,000); Mega $47 (30,000); Giga $297 (300,000); Supa $897 (1,000,000). A native transcript is 1 credit. An AI-generated transcript is 2 credits a minute. Translation is 30 credits a minute. Auto-recharge $0.01 / $0.002 / $0.001 per credit by plan | [V] supadata.ai/pricing |
| YouTube Data API | Free. Default quota 10,000 units a day. The fetched docs summary read: `search.list` 1 unit and 100 calls a day in its own bucket. **That differs from the repo's assumption of 100 units per search**; re-read the quota page before relying on either. Either way it is free within quota, and a quota increase needs the API Compliance Audit | [V] with a discrepancy, so partly [I] |
| Supabase Pro | $25 a month; 8 GB database per project; 100 GB storage ($0.0213 per GB over); 250 GB egress ($0.09 per GB over; cached egress $0.03); 100,000 MAU; **2M edge invocations ($2 per 1M over)**; $10 compute credit | [V] supabase.com/pricing |
| Supabase compute add-ons | Micro $10, Small $15, Medium $60, Large $110, XL $210, 2XL $410, 4XL $960, 8XL $1,870 a month; database $0.125 per GB over | [V] |
| Supabase Free | 500 MB database, 1 GB storage, 5 GB egress, 500,000 invocations; pauses after a week idle | [V] |

### 1.6 GPU for the speech worker

| Provider | Price | Tag |
|---|---|---|
| Modal, per second | T4 $0.000150 (about $0.54 an hour); L4 $0.000206 ($0.74); A10 $0.000275 ($0.99); L40S $0.000553 ($1.99); A100 40 GB $0.000608 ($2.19); A100 80 GB $0.000747 ($2.69); H100 $0.001192 ($4.29). CPU $0.0000131 per core-second ($0.047 per core-hour). Memory $0.00000222 per GiB-second. Starter plan $0 plus compute, $30 a month free credit; Team $250 plus compute, $100 credit | [V] modal.com/pricing |
| RunPod pods (always on), per hour, community / secure | L4 $0.44 / $0.69; A40 $0.35 / $0.59; L40S $0.79 / $1.09; A100 PCIe $1.19 / $2.09; A100 SXM $1.39 / $2.19; H100 PCIe $1.99 / $2.89; H100 SXM $2.69 / $4.39 | [V] runpod.io/pricing |
| RunPod serverless, per hour | L4 $0.75; A40 $1.22; L40S $1.89; A100 $2.99; H100 $5.89. The page does not separate flex from active workers | [V] |

Reading these for an always-on worker: one L4 pod for a month (730 hours) is about **$321
(community) to $504 (secure)** on RunPod and about **$540** on Modal at its per-second rate.
Serverless costs more per hour but nothing when idle; it wins below about 40 to 60% utilisation.
`docs/lingala-pilot.md` plans batch captioning on **CPU** (MMS-1b-all ran at about 2.7 times
real time on 4 cores [M]) and rents GPU only for training (about $30 to $120 for the MMS track),
so the worker's steady cost is a CPU host at $40 to $80 a month plus serverless GPU bursts.

### 1.7 Apple and competitors: see §4.

---

## 2. Can Okiri drop ElevenLabs?

**Short answer: yes for the default path.** ElevenLabs is the most expensive option by a factor
of 5 for the same characters, and the app's current use of it is the single largest cost. The
only things it does that the alternatives do not are: the most natural voice quality in the
major languages, and a commercially licensed Lingala voice today (Eleven v4 lists Lingala,
per `docs/lingala-pilot.md`).

### 2.1 The options

Cost per **audio hour** assumes about 15 characters a second, or about 54,000 characters an
hour [I].

| Option | Price | Cost per audio hour | Languages | Licence / terms | Quality notes | Tag |
|---|---|---|---|---|---|---|
| Apple `AVSpeechSynthesizer` | Free, on device | $0 | Every language iOS ships a voice for. Likely covered: French, Spanish, Portuguese, Italian, German, Dutch, Polish, Turkish, Indonesian, Vietnamese, Swedish, Norwegian, Czech, Hindi. **Likely not covered: Swahili, Lingala, Yoruba and most African languages** (check `AVSpeechSynthesisVoice.speechVoices()` on a device) | Part of iOS | Three quality levels: default, enhanced, premium. **The user must download enhanced and premium voices in Settings; the app cannot trigger the download**, so quality varies by phone and must fall back gracefully. Default voices sound robotic; premium is acceptable for single words and phrases. Works offline and with no latency. Personal Voice is user-only | [I]. The Apple docs page did not render, so this is API knowledge, not read on 7 December |
| Azure neural | $16 per 1M characters; 0.5M free a month | $0.86 | 140+ languages [I]; Swahili included [I] | Commercial use allowed; caching generated audio for your own app is normal [I] | Good, consistent voices; a step below ElevenLabs for expressiveness | price [I], free tier [V] |
| Google Cloud TTS | Neural2/WaveNet $16; Chirp 3 HD $30; Standard $4 per 1M | $0.86 / $1.62 / $0.22 | 50+ languages, fewer African ones [I] | Commercial | Chirp 3 HD is the natural-sounding tier | [I] |
| OpenAI `tts-1` / `tts-1-hd` | $15 / $30 per 1M characters | $0.81 / $1.62 | About 57 languages, tuned for English [I] | Commercial; **`gpt-4o-mini-tts` is deprecated** (input capped at 2,000 tokens) | Good in major languages | [V] |
| Gemini TTS | About $0.015 to $0.019 a minute | about $0.90 to $1.15 | 24+ [I] | Commercial; preview models change names and prices (a doubling on 1 January 2027 was reported for some tiers, unconfirmed) | Expressive, steerable | [I] |
| ElevenLabs | $0.08 per 1,000 ($0.04 on Turbo/Flash) | **$4.32** ($2.16 Turbo) | 70+, including Lingala on v4 / v3 [V] | Commercial on paid plans [I] | Best naturalness. Currently called from the phone with a client key (`Config.EXPO_PUBLIC_ELEVENLABS_API_KEY`) | [V] price |
| **Kokoro** (82M parameters) | Self-host | about $0.02 to $0.07 | American and British English, Spanish, French, Hindi, Italian, Japanese, Brazilian Portuguese, Mandarin | **Apache-2.0, weights included. Commercial OK** [V] | Very good for its size, runs on CPU or a small GPU. No German, Dutch, Polish, Swahili or African languages | [V] licence, [I] cost |
| **MeloTTS** | Self-host | about $0.02 | English (five accents), Spanish, French, Chinese, Japanese, Korean | **MIT. Commercial OK** [V] | Fast on CPU, decent, flat | [V] licence, [I] cost |
| **Chatterbox** (Resemble AI, 500M) | Self-host, needs a GPU | about $0.2 | **23 languages including Swahili, Hindi, Portuguese, Spanish, French, Italian, German, Dutch, Polish, Turkish**, plus six single-language finetunes [V] | **MIT** [V]. Every output carries an audible-to-detectors Perth watermark [V]. The repo says the project is **retired and unmaintained**, kept as an archive [V] | Expressive, voice-cloning capable. No upstream fixes if it breaks | [V] licence, [I] cost |
| **Parler-TTS** | Self-host | about $0.2 | The repo page lists none; in practice English [I] | **Apache-2.0** [V] | Not useful for a multi-language app | [V] licence |
| **Piper** | Self-host, runs on CPU and Raspberry Pi | about $0.02 | Many languages, voice by voice | **Code is GPL-3.0** [V] (OHF-Voice/piper1-gpl). **The project grants no licence over voices; only voices whose whole training-data chain permits commercial use are listed as usable, and several are excluded** [V]. GPL-3 code is a problem to embed in an iOS app; as a separate server process it is generally fine [I] | Okay quality, fast | [V] licence |
| **F5-TTS** | Self-host | n/a | Chinese and English mainly | Code MIT; **pretrained weights CC-BY-NC, non-commercial**, because of the Emilia training data [V]. **Not usable commercially** | n/a | [V] |
| **XTTS-v2** (Coqui) | Self-host | n/a | 17 languages [V] | **Coqui Public Model License**, which is non-commercial in effect, and Coqui as a company has wound down [I]. The page did not state commercial terms [V]. **Treat as not usable** | n/a | [V] name, [I] meaning |
| **Fish Speech** | Self-host | n/a | About 100 languages (S2-Pro) [V] | **Fish Audio Community License; S2-Pro weights under a separate Research License** [V]. Commercial terms not stated on the page. **Needs a written licence before any paid use** | Strong multilingual results | [V] |
| **Meta MMS-TTS** (VITS-style, per language) | Self-host | about $0.02 | **1,000+ languages, including Lingala, Swahili, Yoruba** [I] | **CC-BY-NC 4.0** per `docs/redesign-pass3-notes.md` and `docs/lingala-pilot.md`: fine for development, **not for a paid or public release** without a Meta licence or a retrain on a commercial base | Intelligible, flat; the only broad African coverage | [V] per repo docs |
| **Own fine-tuned VITS** | Train once, serve on CPU | about $0.02 | Any language you have about 5 to 20 hours of clean licensed audio for | **Yours.** Needs a commercially usable base or training from scratch, and recordings you own or hold rights to | Quality depends on the recordings. `docs/lingala-pilot.md` budgets $10 to $35 of GPU per voice fine-tune | [I] |

**Summary of licences.** Commercial-OK: Kokoro, MeloTTS, Chatterbox (maintenance risk), Parler
(English only), Piper (check each voice, GPL code). **Not commercial-OK:** F5-TTS weights, XTTS,
MMS-TTS weights, and Fish Speech unless licensed.

### 2.2 Self-hosted cost per hour of audio

- **CPU, VITS-class (MMS, Melo, Piper):** real-time factor about 0.1 on 4 cores [I]. That is
  0.1 hour times 4 cores times $0.047 per core-hour on Modal = **about $0.02 per audio hour**,
  or **$0.0004 per 1,000 characters**, if the worker is busy. Idle CPU is billed on an
  always-on host ($40 to $80 a month for 8 vCPU, per `docs/lingala-pilot.md`).
- **GPU, Kokoro or Chatterbox:** at 100% utilisation on an L4 ($0.74 an hour) about $0.015 to
  $0.2 per audio hour; at 20% utilisation five times that. An always-on L4 is **$321 to $540 a
  month** regardless of use. Use it only when volume justifies it (more than about 100,000
  daily learners' worth of dynamic speech, or when serving STT and pronunciation scoring from
  the same box).
- **Compared with ElevenLabs at $4.32 an audio hour, self-hosted CPU is about 200 times
  cheaper.** Against Azure at $0.86 it is about 40 times cheaper. The self-hosted saving only
  matters for volume that cannot be cached and is not served by on-device voices.

### 2.3 Routing, by content type

| Content | Voice | Why |
|---|---|---|
| Single words, short phrases, glosses, quick checks | **Apple on-device**, premium/enhanced if installed, default otherwise. Falls back to the cached cloud line if the device voice is default quality and the line is a lesson target | Free, instant, offline. Used for drafts and for the free tier |
| Shared lines: lesson sentences, "Say it" targets, pack words, scenario scripts, fixed Talk character lines | **Generate once with the best affordable cloud or self-hosted voice, store in Supabase Storage, serve from cache to everyone** (Azure neural or Google; Kokoro for fr, es, pt, it, hi; own VITS for under-served languages) | One-off cost. About 400,000 characters per language: $6 on Azure, $32 on ElevenLabs. Storage and egress at $0.0213 and $0.09 per GB are negligible |
| Per-learner text: rewritten articles read aloud, scene lines the model just wrote, Kiri's spoken replies | **Apple on-device by default.** Cloud neural (Azure, Gemini, Google; or self-hosted Kokoro/Chatterbox) only when the learner taps "natural voice", and only inside the daily allowance | This is the uncacheable volume. It is where an ElevenLabs-everywhere design explodes |
| Kiri voice conversation | Cloud neural at about $0.010 per 1,000 characters (a blend of Azure and self-hosted), streamed | About 360 characters per minute of talk |
| Languages with no good commercial-OK voice (Lingala, Yoruba, Swahili until a licensed model exists) | **Interim: ElevenLabs v4 (Lingala is listed) for shared cached lines only**, never dynamic text. **Target: own fine-tuned VITS**, because MMS-TTS is non-commercial | A bridge of tens of dollars per language, then no per-use cost |
| Premium Kiri voice (Max tier only) | ElevenLabs, 3 minutes a day | The one place the premium is the product |

### 2.4 What each approach costs a user per month (TTS only)

Characters per user per day (shared cacheable / per-learner dynamic) and voice minutes: light
600 / 1,000, 0.5 min; typical 2,000 / 3,000, 4 min; heavy 6,000 / 9,000, 12 min. Voice speech is
360 characters a minute.

| Approach | Light | Typical | Heavy |
|---|---|---|---|
| **ElevenLabs everywhere, shared lines cached only per device (as built)** | $4.27 | **$15.46** | **$46.37** |
| Azure for all dynamic text, shared lines cached | $0.59 | $2.21 | $6.62 |
| **Routed: shared cached (8% billed), 60% of dynamic text on device, 40% on cloud at $0.010 per 1,000** | **$0.20** | **$0.87** | **$2.61** |
| Same, with the cloud share on self-hosted CPU VITS | $0.01 | $0.03 | $0.10 (plus worker host) |

The routed stack cuts TTS cost by **95 to 96%**. The remaining cost is Apple/neural mix and
the cache-miss rate; both can be tuned.

### 2.5 Recommendation on ElevenLabs

1. **Remove it from every live, per-learner path now.** That means Kiri chat read-aloud,
   Talk/Text scene lines, news and discover read-outs, and Say-it playback of anything not
   pre-generated.
2. **Keep it, behind the server only, for two narrow uses:** (a) **a premium Kiri voice on Max**,
   capped at 3 minutes a day (about $0.03 a minute, $2.6 a month at the cap); (b) **a one-off
   generation of shared lines for languages with no commercial-OK alternative**, until the
   own-voice model is good enough. Both cost under $100 a month at any scale in this analysis.
3. **If the owner prefers a clean break,** drop (a) and skip (b) by launching those languages
   with Apple voices and own VITS only. The cost is voice quality in Lingala and Swahili.
4. **Do not buy an ElevenLabs subscription plan.** All plans work out to $0.08 per 1,000
   characters; a plan adds nothing but a minimum.
5. **Move the key off the phone.** `Config.EXPO_PUBLIC_ELEVENLABS_API_KEY` ships in the app
   binary. Anyone can extract it and run up the bill (§5).

---

## 3. Per-user monthly cost model

### 3.1 Assumptions [I]

Per day, for a user who opens the app every day:

| Activity | Light (10 min) | Typical (30 min) | Heavy (90 min) |
|---|---|---|---|
| News and discover items rewritten per learner | 3 | 8 | 24 |
| Tap-to-learn glosses | 8 | 25 | 70 |
| Kiri chat turns | 1 | 4 | 12 |
| Voice minutes (Kiri plus Talk) | 0.5 | 4 | 12 |
| Text-scene turns | 4 | 12 | 36 |
| Spoken journal sessions (5 min each) | 0.1 | 0.35 | 0.9 |
| Pronunciation attempts | 5 | 20 | 60 |
| Searches (about half use the web) | 0.5 | 2 | 6 |
| Shared sentences played (characters) | 600 | 2,000 | 6,000 |
| Per-learner text read aloud (characters) | 1,000 | 3,000 | 9,000 |
| Events logged | 60 | 200 | 600 |
| Egress (MB) | 3 | 10 | 30 |
| Edge invocations | 25 | 60 | 150 |

Unit costs of one action, controlled profile [I]:

- **Rewrite with check:** about 2,000 tokens in and 800 out, plus a faithfulness and overlap
  check of 2,500 in and 100 out. $0.0025 on the uncontrolled profile, about $0.0014 controlled.
  The tokens depend on the language's tokenizer; non-Latin and African languages cost more.
- **Gloss:** 400 in, 150 out, $0.0003 uncontrolled; 90% avoided by a shared cache plus Apple's
  Translation framework for plain word glosses.
- **Kiri turn:** 1,500 in (persona, memory, history), 150 out, about $0.0005.
- **Voice minute:** STT $0.0058 (half avoided with Apple speech), three LLM turns, and 360
  characters of TTS. Routed: about $0.008. As built: $0.037.
- **Spoken journal:** $0.041 as designed (Deepgram live recognition $0.029, bridges $0.003,
  analysis $0.009); about $0.034 with half the recognition on device. Written: $0.012. From
  `docs/speaking-engine-design.md` §1.10.
- **Pronunciation attempt:** no vendor fee. Every language uses Okiri's own MMS-based scorer at the
  Practice level (owner, 8 December 2026, night; `docs/pronunciation-cadence-mms.md`); the Azure
  option for French (about $0.0011 an attempt) is dropped. The cost is the speech worker's compute.
- **Web search:** $0.008, 40% cache hit when controlled.

**Feed media is $0 to Okiri.** Video plays in YouTube's embedded player and YouTube's captions
are free. What is paid for is the Supabase egress for thumbnails and metadata, the events and
the edge calls, and the shared pool (§3.4).

### 3.2 Three stacks compared

- **As built:** `gpt-4o-mini`-class LLM through OpenRouter at $0.25 / $1.50 with the 5.5% fee;
  ElevenLabs for all speech with shared lines cached only on the device; Deepgram for all
  speech recognition; no cache sharing; nothing capped.
- **Routed, uncapped:** the controlled LLM blend; shared TTS cache; on-device speech for half of
  recognition; routed TTS; cached glosses and searches. No allowances.
- **Recommended Plus:** the routed stack with daily allowances:
  10 rewrites, 4 voice minutes, 0.6 spoken journals, 20 pronunciation attempts, 3 web searches,
  20 text-scene turns; per-learner read-aloud mostly on device.
- **Max:** allowances of 20 rewrites, 15 voice minutes (the first 3 on the premium voice),
  2 spoken journals, 40 pronunciation attempts, 10 web searches.

### 3.3 Monthly cost per user, line by line (30 days)

| Line | Light, as built | Light, Plus | Typical, as built | Typical, Plus | Heavy, as built | Heavy, Plus |
|---|---|---|---|---|---|---|
| Feed media (video, captions) | $0 | $0 | $0 | $0 | $0 | $0 |
| News and discover rewrites per learner | 0.24 | 0.18 | 0.63 | 0.48 | 1.88 | 0.61 |
| Tap-to-learn glosses | 0.08 | 0.01 | 0.26 | 0.02 | 0.72 | 0.06 |
| Kiri chat and notification | 0.03 | 0.02 | 0.09 | 0.07 | 0.24 | 0.19 |
| Kiri and Talk voice (STT + LLM + TTS) | 0.55 | 0.12 | 4.38 | 0.96 | 13.14 | 0.96 |
| Talk/Text scenes (text, judge) | 0.08 | 0.06 | 0.25 | 0.19 | 0.75 | 0.32 |
| Speaking journal | 0.12 | 0.10 | 0.45 | 0.38 | 1.14 | 0.65 |
| Pronunciation scoring | 0.17 | 0.17 | 0.67 | 0.67 | 2.00 | 0.67 |
| TTS (shared lines and per-learner text) | 3.84 | 0.10 | 12.00 | 0.30 | 36.00 | 0.91 |
| Search | 0.15 | 0.07 | 0.60 | 0.29 | 1.80 | 0.43 |
| Events, storage, egress, edge calls | 0.01 | 0.01 | 0.02 | 0.02 | 0.06 | 0.06 |
| **Variable total** | **$5.26** | **$0.84** | **$19.33** | **$3.38** | **$57.73** | **$4.84** |
| Speech worker (amortised, §3.4) | included below | | | | | |

Routed stack without allowances: light $0.89, typical $3.51, heavy $10.34. Max allowances: light
$1.26, typical $5.78, heavy $11.70 (the premium voice and 15 voice minutes are the difference).
Heavy is the case where the allowances do real work: **$10.34 uncapped against $4.84 capped**.

**Transcripts and the clip pool are shared and cost no per-user variable amount.** Supadata
credits and the enrich LLM calls are fixed monthly costs in §3.4. The same is true of shared
originals for news and discover (fetched and researched once, rewritten per learner on delivery).

### 3.4 Scenarios at 1,000, 10,000 and 100,000 daily users

**Fixed shared monthly costs [I]**, and how they amortise:

| Item | 1k daily users | 10k | 100k |
|---|---|---|---|
| Supabase (Pro plus compute, egress and storage headroom) | $75 | $200 | $1,500 |
| Supadata (Mega, Giga, Supa; one credit per new transcript) | $47 | $297 | $897 |
| Pool LLM work (topics, difficulty, tagging; batch where possible) | $30 | $150 | $600 |
| Shared originals: discover research and article text, about 300, 1,500, 5,000 a day at about $0.012 | $110 | $540 | $1,800 |
| One-off TTS for shared lines (amortised) | $20 | $60 | $200 |
| Speech worker: CPU host plus serverless GPU bursts, then an always-on L4, then several | $100 | $400 | $1,800 |
| **Total** | **$382** | **$1,647** | **$6,797** |
| **Per daily user per month** | **$0.38** | **$0.165** | **$0.068** |
| of which speech worker | $0.10 | $0.04 | $0.018 |
| of which transcripts and pool (Supadata and LLM) | $0.077 | $0.045 | $0.015 |

Fixed cost per user falls about **5.6 times** from 1k to 100k users. Per-learner variable cost
does not amortise at all: it is flat per user. That is the structural point of the model.

**Mix used:** daily users are 40% light, 45% typical and 15% heavy. Paying users are skewed
toward typical and heavy (20 / 50 / 30), 15% of them on Max. Trial users (a 7-day trial under
tighter allowances: 6 rewrites, 2 voice minutes, 0.3 spoken journals, 10 pronunciation
attempts, 2 searches) are 15% of daily users while the app is growing, 5% when mature.
Post-trial free users use only cached and on-device features and cost about $0.11 a month.
Payers are 12% of daily users while growing, 14% when mature.

Trial cost per user in the trial: light $0.84, typical $2.39, heavy $3.21 (monthly equivalent);
**$0.49 per trial start**. At an 8% trial-to-paid rate that is **$6.10 per paying subscriber**,
about a month of net revenue. At 12% it is $4.06.

| | 1k daily users | 10k | 100k |
|---|---|---|---|
| **As built, everything open to everyone, no caps** | $19,465 a month | $194,652 | $1,946,520 |
| **Routed stack, no caps** | $3,485 | $34,854 | $348,542 |
| **Recommended, growing** (variable + fixed) | $1,231 | $10,161 | $91,910 |
| of which payers / trial / free / fixed | $457 / $314 / $80 / $380 | $4,573 / $3,135 / $803 / $1,647 | $45,729 / $31,351 / $8,030 / $6,797 |
| **Cost per daily user, growing** | $1.23 | $1.02 | $0.92 |
| **Net revenue** (after Apple's 15%) | $998 | $9,976 | $99,762 |
| **Profit, growing** | -$233 | -$185 | +$7,851 (8%) |
| **Cost per daily user, mature** | $1.11 | $0.89 | $0.80 |
| **Net revenue, mature** | $1,164 | $11,639 | $116,388 |
| **Profit, mature** | +$57 (5%) | +$2,718 (23%) | +$36,877 (32%) |

The first row is the point: **an uncontrolled launch costs about $19.5 per daily user a
month, against about $1.0 of net revenue per daily user.** With the stack and allowances, cost
falls to about $1 per daily user and the business turns positive around 10,000 daily users.
Revenue uses the recommended prices in §4.5 and a 65% annual / 35% monthly payer mix.

---

## 4. Cost controls, pricing and tiers

### 4.1 Cost controls and estimated savings

Savings are measured against the as-built cost for a typical user ($19.33) unless stated.

| Control | What it does | Estimated saving |
|---|---|---|
| **Cache shared originals and TTS by sentence** | Key audio by hash of (voice, text); article originals, discover research and transcripts shared across users. Lessons and "Say it" lines are generated once | Shared-line TTS falls to about 8% billable, and from $0.08 to $0.016 per 1,000. **TTS: -96%** ($12.00 to $0.44 for typical) |
| **Small models first, larger only when needed** | Route to a $0.10 / $0.50 model by default; escalate to Flash class only when a validator fails (overlap check, faithfulness check, language-ID mismatch) | **LLM lines: -25 to 40%** (rewrites $0.63 to $0.48 for typical). Smaller if the cheap model fails checks often |
| **Apple's Translation framework for free glosses** | Word and short-phrase glosses on device, with the LLM only for contextual senses | **Glosses: -90%** ($0.26 to $0.02) |
| **Apple speech and on-device TTS** | `SpeechTranscriber` (iOS 26+) for target-language-only recognition; system voices for drafts and per-learner read-outs; on-device pronunciation after Phase 2 | **Voice recognition: about -50%**. **Pronunciation: -100% after Phase 2** ($0.67 a month for typical). On-device TTS removes 60% of dynamic text |
| **Batch jobs** | Gemini and Claude batch are 50% off. Use for shared originals, discover research, pool tagging, Kiri's daily notifications, and nightly pre-generation of rewrites for learners with a morning habit | **-50% on those lines**: $400 to $900 a month at 100k users |
| **Prompt caching** | Persona and memory prefix cached (Claude cache read is 0.1 times; Gemini cached input is about 0.1 times) | **-30 to 50%** of Kiri and scene input cost |
| **Per-user daily soft caps** on voice minutes, spoken journals, searches, pronunciation attempts, premium voice, per-learner rewrites. At the cap, fall back (shared level-cached article, on-device voice, saved text), never a hard stop mid-activity | See §4.5 | **Heavy user: $10.34 to $4.84, -53%**. Typical: -4% (they rarely hit them) |
| **Free tier = cached and on-device features only** | No per-learner LLM, no cloud TTS, no cloud STT | **Free user costs about $0.11 a month** instead of $3.51 |
| **Tight trial allowances** | The trial is open but with lower daily allowances | Typical trial month $3.38 to $2.39, **-29%**; saves about $2 per paying subscriber |
| **Cost-per-user dashboard and alerts** | Every provider call logs (user, action, provider, units, estimated cost) to an `api_usage` table; daily rollups by tier and persona; alert when a user passes 3 times their tier's expected cost or a provider's daily spend passes a threshold | Catches the next ElevenLabs. Not a saving by itself; protects the margin |
| **Kill switches in remote config** | Per-provider and per-feature flags (`ttsCloudEnabled`, `voiceEnabled`, `webSearchEnabled`, `rewriteModelTier`, `dailyBudgetUsd`), read by the Edge Functions and the app, flipped without a release | Bounds the worst case: a runaway loop or a leaked key stops within minutes |
| **Move all keys server-side** | OpenRouter and ElevenLabs keys leave the app; every call goes through a function that checks session, entitlement and allowance | Closes the largest uncapped exposure (§5) |

### 4.2 Allowances (proposed)

Per learner per day, resetting at local midnight. "Fallback" is what happens at the cap.

| Allowance | Plus | Max | Trial | Free | Fallback |
|---|---|---|---|---|---|
| Per-learner rewrites | 10 | 20 | 6 | 0 | Shared level-cached version |
| Voice minutes (Kiri and Talk) | 4 | 15 | 2 | 0 | Text chat; on-device read-aloud |
| Premium (ElevenLabs) voice minutes | 0 | 3 | 0 | 0 | Standard neural voice |
| Spoken journal sessions | 0.6 (about 4 a week) | 2 | 0.3 | 0 | Written journal (about $0.012) |
| Pronunciation attempts | 20 | 40 | 10 | 0 | On-device check, or tomorrow |
| Web searches | 3 | 10 | 2 | 0 | YouTube, library and lessons only |
| Text-scene turns | 20 | 40 | 12 | 0 | Scene resumes tomorrow |
| Tap-to-learn glosses | unlimited (cached) | unlimited | unlimited | 5 on-device | Apple Translation |

The allowances are generous enough that a typical user rarely meets them (Plus typical $3.38
is nearly the uncapped $3.51). Show the remaining allowance quietly, for example "3 of 4 voice
minutes left today"; do not use the word "unlimited" anywhere for voice or speaking.

### 4.3 Apple's commission

- **15%** under the App Store Small Business Program on paid apps and in-app purchases, for
  developers with up to **$1 million** in proceeds in the prior calendar year (and the current
  year) [V], developer.apple.com/app-store/small-business-program.
- The same page says **subscriptions after their first year get a further reduced 10%** [V]. I
  did not model it; year-two subscribers are therefore slightly more profitable than shown.
- **30%** is the standard rate and the 15% after a subscriber's first year is the standard
  subscription rule [I]. Those two were not stated on the pages read, so confirm in App Store
  Connect. Enrol in the program before the first sale.
- At 30%, Plus blended net falls from $7.25 to $5.97 and typical-user margin from 53% to 43%.
- Sales tax and VAT: in many storefronts the listed price includes tax, which lowers net
  further by up to 20% [I]. The margins in this document ignore that.

### 4.4 Competitors

Primary pages for most competitors do not show prices in a fetchable form (prices render in
the app or behind a region check). **These figures are [I]**, from third-party trackers and
reviews checked 7 December 2026, which disagree with each other. Confirm on the App Store in
the target countries before publishing a price.

| App | Monthly | Annual | Notes |
|---|---|---|---|
| Duolingo Super | about $13 | about $84 (about $7 a month) | Family plan about $120 a year for up to 6 [I]; Duolingo does not publish it |
| Duolingo Max | about $30 | about $168 (about $14 a month) | Family about $240 a year; sources conflict and the tier was reported to be changing in 2026 |
| Babbel | Not read. The page confirms 1, 3, 6 and 12 month plans and lifetime but its prices did not render | | |
| Busuu Premium Plus | Sources range from $12.99 to $14.90 | $87.90 to $178.80 | Conflicting; one source says Premium and Premium Plus merged. Premium Plus has AI conversations, pronunciation feedback and Mistake Repair [V, from busuu.com] |
| Speak Premium Plus | about $39.99 | about $164.99 (US App Store); a $119.99 figure also appears | Official site says "on request" |
| Praktika | about $15 (reports $12 to $15) | about $96 (about $8 a month) | Help centre confirms weekly, monthly, quarterly and annual plans [V], not their prices |
| Pimsleur Premium | $19.95 (App Store $19.99) | All Access $164.95 a year | Audio-only $14.95; 7-day trial reported |

So the market is: **$7 a month effective on annual for the mass-market apps; $8 to $14 a month
for AI conversation apps (Praktika, Speak, Max); $20 for Pimsleur**. Okiri's feed, live
conversation and per-learner content sit between Super and Max. Plus at $80 a year ($6.67 a
month effective) is in line with Super; Max at $150 a year ($12.50 a month effective) is in
line with Duolingo Max and Speak.

### 4.5 Recommendation

**One paid tier or two?** Two. One flat tier would have to be priced for the heavy
user ($10 or more) and would lose the typical user, or be priced for the typical user and lose
money on heavy voice users. A second tier lets voice-hungry learners pay for what they cost
and keeps Plus cheap.

| | Free (after trial) | **Plus** | **Max** |
|---|---|---|---|
| US price | $0 | **$11.99 a month, $79.99 a year** | **$24.99 a month, $149.99 a year** |
| Effective monthly on annual | | $6.67 | $12.50 |
| Net after Apple 15% | | $10.19 a month; $5.67 a month on annual | $21.24 a month; $10.62 a month on annual |
| Contents | The whole For you feed, **including YouTube videos and YouTube's own captions**; shared news at the level (Okiri summary, tap-to-learn limited to cached glosses); 5 on-device glosses a day; saved clips | Everything in the owner's paid layer: lessons, translations, tap-to-learn, Kiri, Talk and Text, reviews, level checks, speaking journal and pronunciation, inside the allowances in §4.2 | Plus with the larger allowances, a premium Kiri voice (3 minutes a day), longer speaking sessions and priority on new languages |

**Free tier and the YouTube rule.** Never charge for, gate, or show a paywall in front of or
over a video; YouTube's own captions stay free. Everything above is Okiri's own layer, which
the rule allows (Developer Policies III.F.3 and III.G, as recorded in
`docs/redesign-pass3-notes.md`). The paywall appears only when a learner taps a paid
feature. Free users cost about $0.11 a month.

**Trial.** 7 days with everything open (the owner's decision), under the trial allowances in
§4.2 so a heavy trial user costs $3.21 and not $10 or more. The trial costs about $0.49 a
start; at an 8% trial-to-paid rate that is $6.10 per subscriber. Use StoreKit introductory
offers, and track trial-to-paid by cohort.

**Gross margin per persona after Apple's 15%** (blended 65% annual / 35% monthly):

| | Plus net $7.25 | Plus annual only, net $5.67 | Plus monthly only, net $10.19 | Max net $14.34 | Max annual only, net $10.62 |
|---|---|---|---|---|---|
| Light ($0.84 / $1.26) | $6.41 (88%) | $4.83 (85%) | $9.35 (92%) | $13.08 (91%) | $9.36 (88%) |
| Typical ($3.38 / $5.78) | $3.87 (53%) | $2.29 (40%) | $6.82 (67%) | $8.56 (60%) | $4.85 (46%) |
| Heavy ($4.84 / $11.70) | $2.41 (33%) | $0.82 (15%) | $5.35 (52%) | $2.64 (18%) | -$1.08 (-10%) |

Heavy annual users are the margin risk. They are held at break-even on Plus by the allowances
and they self-select into Max, where the premium voice is what costs money. If heavy annual
Max stays negative in measurement, cut the premium-voice minutes to 2 or move Max annual to
$169.99.

**Break-even.** Including the fixed shared costs and trial burn, the business needs this share
of daily users paying:

| Daily users | Growing (trial 15% of daily users) | Mature (trial 5%) |
|---|---|---|
| 1,000 | 18% | 13% |
| 10,000 | 13% | 9% |
| 100,000 | 11% | 7% |

A paying share of 10 to 15% of daily users is plausible for a product with an obvious paid
layer, but it is an assumption, not a measured number. **At small scale the fixed costs and
the trial matter more than the allowances.** Per-payer break-even is easy: a typical Plus
subscriber covers their own cost with $3.87 to spare.

**What to cap:** voice minutes, spoken journals, pronunciation attempts, web searches,
per-learner rewrites, premium voice, scene turns, trial usage. Do **not** cap the feed, videos,
YouTube captions, cached glosses or reviews (they cost almost nothing).

### 4.6 Regional pricing

Many target learners are in Africa, Latin America and South Asia. Apple lets the price be set
per storefront. The binding constraint is cost, which is in dollars: a typical Plus user costs
$3.38 anywhere.

| Region | Plus monthly / annual | Rule | Margin, typical user [I] |
|---|---|---|---|
| US, Canada, UK, EU, Australia | $11.99 / $79.99 | Standard | 53% |
| Brazil, Mexico, Colombia, Argentina, Chile | $7.99 / $49.99, about 62% of US | Full Plus, allowances unchanged | net $3.54 a month on annual against $3.38: about **5%**. Cut voice to 3 minutes and pronunciation to 15 to reach 20% |
| India, Indonesia, Philippines, Vietnam | $3.99 / $24.99 | **Plus Lite** (below) | net $1.77 against Lite $1.13: 36% |
| Nigeria, Kenya, Ghana, DR Congo and other African storefronts | $2.99 / $19.99 | **Plus Lite** | net $1.42 against $1.13: about 20% |

**Plus Lite** is the cost floor for low-income storefronts: no cloud voice, no cloud speech
recognition, no pronunciation cloud calls (on-device only), 4 per-learner rewrites a day,
12 text-scene turns, Kiri text chat, cached glosses. Variable cost is about **$0.45 light,
$1.13 typical, $1.93 heavy**. A heavy Lite user on a $2.99 plan loses money; it works because
heavy users are a minority, and because the remaining allowances flex.
Max is not offered in Lite regions.

Under-served African languages cost less in the learner's chat and more in the speech worker,
so a cheap price in an under-served-language market also pulls on the fixed worker cost
(§3.4). Do not offer free access to the worker's cloud voice until the self-hosted model is
stable.

### 4.7 Family plans

A five-seat family at $149.99 a year nets $127.50 ($10.62 a month) against about 2.5 active
seats at $3.38 = $8.45 a month, a 20% margin. A cheaper family plan ($119.99, net $8.50 a
month) is break-even and loses money if all five seats are active typical users ($16.90).
**Recommend deferring a family plan to after launch** and, if offered, pool the allowances
(2.5 seats' worth, not 5), price at $149.99 a year, and use Apple Family Sharing.

---

## 5. Risks

1. **Heavy users on unlimited plans.** A heavy social-media user costs $10.34 a month on the
   routed stack and $57.73 on the as-built stack. Anything marketed as "unlimited voice",
   "unlimited speaking" or "unlimited conversation" loses money on annual plans. Do not use
   those words; use allowances.
2. **TTS.** It is 60 to 80% of the as-built cost. The risks are (a) read-aloud of rewritten
   articles (about 2,000 characters, $0.16 each on ElevenLabs, cannot be shared), (b) Kiri
   and scene voices, and (c) the client key. Mitigation is §2: on-device by default, cache the
   rest, cloud neural only on request.
3. **Per-learner rewriting.** Each rewrite is cheap ($0.0014 to $0.0025), but there is no
   sharing, so it scales with usage rather than users, and it depends on tokenizer: Hindi,
   Chinese and African languages can use 2 to 3 times the tokens of English. The faithfulness
   and overlap checks add a second call per item. Mitigation: allowances, a shared per-level
   version as the fallback, pre-generate in batch (50% off), generate only for cards that rank
   in the top half of the feed (as the build plan already specifies), and measure cost per
   learner-day.
4. **The trial.** About $0.49 a start, $4 to $6 per subscriber, with an assumed 8 to 12%
   conversion. If real conversion is 3%, that is $16 per subscriber. Trial allowances and a
   trial cost cap per device are required.
5. **Keys in the app.** `Services/ConverseService.swift`, `TranslationService.swift`,
   `TranscriptService.swift`, `ElevenLabsTTS.swift` and `SpeechToText.swift` read OpenRouter,
   ElevenLabs and Supadata keys from `Config` (the `EXPO_PUBLIC_` names). Anyone can extract
   them from the binary. A single extracted key has no cap. This is a bigger exposure than
   any pricing choice. The speaking design also flags `gemini-live-token` returning a URL
   with the Gemini key (`docs/speaking-engine-design.md`). Move every key into the Edge
   Functions (`backend/supabase/functions`) behind session, entitlement and allowance checks.
6. **Price changes by vendors.** Deepgram streaming is a promotional price (list $0.0092);
   Gemini 3.6 and 3.8 Flash double on 1 January 2027; ElevenLabs and Gemini TTS models change
   names. Keep a provider interface and re-run this model quarterly.
7. **Licences.** MMS-TTS and MMS recognition weights are non-commercial: they cannot ship in
   a paid release. Plan the commercial swap (§2.1) before the first paid user in a language that
   depends on them. Chatterbox is MIT but unmaintained. F5-TTS weights, XTTS and (unlicensed)
   Fish Speech are out.
8. **Apple voice quality is not guaranteed.** Enhanced and premium voices are user-downloaded;
   a user with only default voices hears a robotic voice. The free tier's quality depends on
   this, so the app should prompt the download in Settings and fall back to cached cloud
   lines for lesson targets.
9. **YouTube and Supadata.** YouTube's quota page reads differently from the repo's
   assumption (see §1.5); the quota increase and the API Compliance Audit are required
   anyway. Supadata credits are fixed per plan, so a surge of new languages needs Giga or
   higher.
10. **Model assumptions.** All usage figures are inferred. If real heavy users take 3 times the
    rewrites, or the cheap model fails the checks 30% of the time, costs rise by roughly 15 to
    25% in the controlled stack. Measure before fixing prices.

---

## 6. Owner decisions

1. **ElevenLabs.** Remove from live per-learner paths (recommended); keep only as a premium
   Kiri voice on Max and as a bridge for shared lines in under-served languages. Or remove it
   entirely.
2. **Tiers.** Two (Plus and Max) at $11.99 / $79.99 and $24.99 / $149.99, or one tier with
   allowances at the Plus price.
3. **Free tier contents.** Confirm the feed, YouTube videos and captions plus a small cached
   learning taste (shared news at level, 5 on-device glosses a day). The earlier direction made
   tap-to-learn paid; decide whether the taste above is acceptable.
4. **Trial.** Keep 7 days with everything open, under daily allowances (recommended), or lengthen
   it. Decide whether a trial needs a payment method up front.
5. **"Unlimited" language.** Agree to market allowances, not unlimited, for voice and speaking.
6. **Regional prices.** Approve the Latin America, South Asia and Africa price levels and the
   Plus Lite plan (no cloud voice).
7. **Family plan.** Defer (recommended) or launch with pooled allowances.
8. **Apple.** Enrol in the Small Business Program (15%); confirm whether year-two subscriptions
   are 10% or 15% in App Store Connect.
9. **Cheap-model policy.** Approve routing 75% of LLM calls to a $0.10 / $0.50 class model,
   subject to per-language quality checks.
10. **Server-side keys.** Approve moving all OpenRouter, ElevenLabs and Supadata keys out of the
    app, and the cost log, dashboard and kill switches, as work that precedes launch.
11. **MMS licence.** Ask Meta for a commercial licence, or commit to the commercial-base retrain
    for Lingala and other MMS-based languages (the cost is in `docs/lingala-pilot.md` §4.6).
12. **Budget guardrails.** Set a daily spend limit per provider and a per-user daily cost cap
    that the remote config enforces (suggest $0.50 a day Plus, $1.00 Max).
13. **A pricing experiment.** Run price tests ($9.99 / $11.99 / $14.99 monthly) after launch,
    since every competitor figure here is inferred.

---

## 7. Sources read

Repo: `docs/redesign-pass3-notes.md` (monetization and YouTube rules, trial, per-learner
rewriting, discover agent, Kiri, Talk and Text, search, own models);
`docs/speaking-engine-design.md` §1.10 and §8 (session costs); `docs/backend-clip-pool.md`
(Supadata and Supabase notes); `docs/feed-engine-build-plan.md` (news cost controls);
`docs/pronunciation-scoring-design.md` §8 (Azure cost); `docs/lingala-pilot.md` §4.6 and §6.5
(GPU and budget). `docs/speech-worker.md` does not exist. Code: `Services/ConverseService.swift`,
`TranslationService.swift`, `TranscriptService.swift`, `ElevenLabsTTS.swift` and
`SpeechToText.swift` (providers and client-side keys); `backend/supabase/functions` has no model
calls except the topic classifier (`_shared/topic_classifier.ts`), which uses OpenRouter.

Vendor pages read 7 December 2026: platform.claude.com pricing; aistudio.google.com pricing;
developers.openai.com pricing; openrouter.ai pricing; docs.perplexity.ai; elevenlabs.io API
pricing; deepgram.com pricing; supabase.com pricing; modal.com pricing; runpod.io pricing;
supadata.ai pricing; YouTube Data API quota page; Apple's Small Business Program page; GitHub
and Hugging Face pages for Kokoro, MeloTTS, Chatterbox, Parler-TTS, F5-TTS, XTTS-v2, Fish Speech,
Piper and Coqui. The Azure, Google Cloud TTS, Apple speech, Duolingo, Babbel and Busuu pages did
not render their prices; those figures are tagged [I].
