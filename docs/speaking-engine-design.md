# The speaking engine: design

**Status:** proposal for owner review, 7 December 2026. It designs the owner's decision
"the speaking engine is a core feature" (`redesign-pass3-notes.md`, last section). It reads
with "Say it is practice, not scoring" and "Mastery can go backwards; the level can't" in
the same notes, with [`pronunciation-scoring-design.md`](pronunciation-scoring-design.md)
(D8: a transcript cannot judge pronunciation), with
[`feed-engine-build-plan.md`](feed-engine-build-plan.md) §2 and §3 (the FE packages this
slots into) and with [`curriculum-map.md`](curriculum-map.md) §8 (the proving checklist:
grammar needs a productive use).

**How to read it.** Facts are marked **[V]** (checked against a primary source on 7 December
2026, listed in §10) or **[I]** (inferred: my judgement, an estimate or arithmetic, to be
checked by the spike in SE-0). Repository facts were read in this session.

**Nothing here changes code.** A build workflow is editing `ios/` and `backend/` now. File
names are a plan.

**Update, 8 December 2026:** §11 (one journal path) replaces the journal's routing and the
record-then-recap path; read it first.

**The owner's clarification** (`redesign-pass3-notes.md`, "Uninterrupted, with quiet help
only for English") is built in throughout:
- the session is free and uninterrupted: nothing pauses, nothing asks for a tap, and no error
  is pointed out live;
- the **only** live aid is a quiet bridge for an English span: the missing part, rendered to
  fit the learner's own sentence;
- **nothing is shown for the target language they speak**: no English meanings, and no live
  transcript either.

**Where this overrides earlier documents.**
- It replaces Speak's free-speech mode (`SpeakView` + `SpeakFeedbackService` +
  `AppStore.recordSpeakFeedback`) for journal sessions. That path books misses at the
  speaking weight (1.0) and books the model's "strong concepts" as untested hits. The
  speaking engine books evidence the way `SceneJudge` does (§4.5).
- All model and recogniser keys move behind Supabase Edge Functions. The client-shipped
  OpenRouter and ElevenLabs keys (`Config`) are not used by any new path.

---

## 0. Summary

**The experience.**
1. A prompt card ("Tell me about your day") is the start.
2. The learner taps the mic once, or just starts typing, and talks for as long as they like.
   There is no stop button. A soft ring fills towards 5 minutes, and a hard cap sits at 10.
3. While they speak, the screen is calm: the prompt, a voice waveform and the ring. There is
   no transcript, no meanings and no error marks.
   - When they fall back to English for something they can't say, a **bridge** fades into a
     fixed, glanceable spot. It shows the missing part in the target language, fitted into
     their own sentence: « …allé **à la quincaillerie** pour… » for "hardware store".
   - It works out which part was missing, and is not a word-for-word translation of the
     English.
   - Nothing pops up, makes a sound, pauses or asks for a tap.
4. A swipe up ends the session. The next card is the recap: one thing that went well, the
   one or two errors that matter most, a phrase they reached for in English, and perhaps a
   more natural way to say something. That makes 2–4 items in all.
5. Behind the recap:
   - **evidence** goes to the concepts, through the same door and at the same weight as a
     Talk or Text scene;
   - **English fallbacks** become word and phrase targets;
   - the **speaking-style profile** updates;
   - the **audio** is kept on the phone for "Hear yourself over time" in Profile.

**The recommended stack.**

| Stage | Choice | Why |
|---|---|---|
| Live recognition | **Deepgram Nova-3, `language=multi`, streaming**, connected from the phone with a 30-second grant token minted by `speak-token` | It is the only checked service that tags **every word** with its language during streaming [V]. English and French are in its code-switching set [V]. It costs $0.0058/min pay as you go [V]. With `mip_opt_out=true`, audio is kept only while it is processed [V] |
| Fallback recogniser | AssemblyAI streaming (32 code-switching languages, language per turn) for target languages outside Deepgram's set; Apple `SpeechTranscriber` (iOS 26+, on device, target language only) when offline | Coverage and offline |
| The bridge ("say that part in French") | `speak-assist` Edge Function in `bridge` mode → a fast small model (Gemini 3.1 Flash-Lite class, $0.25 / $1.50 per 1M tokens [V]). It is given the target-language words before and after the English span, and returns up to 2 fitted fragments with lemma ids. **The phone picks** the one with the best known-word coverage | Known words never leave the device (build plan §2.12) |
| Analysis | `speak-analyze` → a stronger model (Gemini 3 Flash class, $0.50 / $3.00 per 1M [V]) with JSON-schema output, concept ids from the learner's band, word-indexed spans | — |
| Guards and evidence | Pure Swift on the device: ASR-confidence, audibility (silent-morphology) and span-echo guards, then `recordProductiveUse` at `Tuning.sceneUseEvidenceWeight` (0.8) | Same weight and door as `SceneJudge` |
| Storage | Audio and transcripts **on the device** by default. Opt-in backup to a private Supabase Storage bucket. After 30 days a session is thinned to a 15-second highlight | Journals are diaries |

**Latency targets** (p50 / p95, measured in SE-0 and on device):

| Path | Target |
|---|---|
| English span ends → bridge visible | ≤ 1.5 s / 3.0 s |
| Swipe → recap shell, with local stats | ≤ 0.3 s |
| Swipe → full recap | ≤ 6 s / 12 s for a 5-minute session |

A bridge that would arrive later than 6 s is not shown live; it goes to the recap (§1.7).

**Cost of a 5-minute spoken session:** about **$0.041** [I]:
- recognition, $0.029;
- live bridges, about $0.003;
- analysis, about $0.009;
- storage, negligible.

A written session costs about $0.012. At 1,000 daily learners each doing one spoken session a
day, that is **about $1,230 a month**, or about $320 at a realistic 30% uptake (§8).

**Work:** 15 packages, SE-0 to SE-14, about **62 engineer-days**. The speaking critical path is
about 28 days: SE-0 → SE-2 → SE-4 → SE-5 → SE-6 → SE-7. Most of it runs beside the FE lanes.
Its links to FE-1, FE-6, FE-12, FE-13, FE-14 and FE-17 are in §7.2.

**Two findings outside this design.**
1. The existing `gemini-live-token` Edge Function appears to return a WebSocket URL that
   contains the Gemini API key. The legacy client redacts `key=` from it before logging
   (`expo/hooks/useGeminiLive.ts`), and the function is callable with the public anon key.
   If so, anyone can extract the key [I]. **Rotate the key**, and replace the function with
   Gemini ephemeral tokens, which Google recommends for exactly this [V], or retire it.
2. `Tuning.sayItEvidenceWeight` and `FeedProving`'s Say-it productive credit still exist,
   although "Say it is practice, not scoring" removed that credit. The build workflow
   probably has this in hand. This design does not rely on Say-it evidence.

*Status (integration of the parallel branches, December 2026): both are resolved on the main
branch. The key-proxies merge replaced `gemini-live-token` with one that mints Gemini ephemeral
tokens for signed-in users (`docs/backend-key-proxies.md`; the owner has rotated the key),
and the scene-cards merge removed `Tuning.sayItEvidenceWeight` and the Say-it productive credit.*

---

## 1. Real-time pipeline

### 1.1 What the repository has today

| Piece | File | Relevance |
|---|---|---|
| Recording | `Services/VoiceRecorder.swift` | `AVAudioRecorder` to an `.m4a` file with a hard cap. **There is no live audio stream**: nothing can be sent while the learner speaks. Its interruption handling (talkmedia-4-3) is worth keeping |
| Speech to text | `Services/SpeechToText.swift` | Posts the finished file to ElevenLabs `scribe_v1` with a client key. Batch only, with no language per word |
| Chat model | `TalkModelClient` in `ConverseService.swift` | OpenRouter `openai/gpt-4o-mini` with a **client-shipped key** |
| Free-speech feedback | `SpeakFeedbackService`, `Models/SpeakFeedback.swift`, `AppStore.recordSpeakFeedback` | One corrected line, a note, a "natural" line, a 0–100 score, and up to 3 mistake and 3 strong concept ids, validated by `ConceptIdFilter`. Misses at weight 1.0; strengths booked `untested` |
| Scene judge | `Services/SceneJudge.swift` | Pattern match on authored target forms, then an optional LLM confirm; `recordProductiveUse` at 0.8 (D7) |
| Mastery rule | `Services/MasteryRule.swift` | Proof ledger (recognition, recall and productive days); grammar needs a productive use |
| Legacy live voice | `expo/hooks/useGeminiLive.ts` → `gemini-live-token` (deployed, not in the repository) | A Gemini native-audio conversation (`gemini-2.5-flash-native-audio-preview-12-2025`) with input and output transcription. It is a talking tutor, not a passive listener |
| Language config | `Models/TargetLanguageConfig.swift` | `asrLocale`, `ttsLocale`, and `LanguageCapability.speechRecognition`. The right seam for per-language recogniser choice |

### 1.2 What the recogniser must do

- **Stream words while the learner speaks.** The transcript is never shown live; the engine
  needs it to find English spans as they happen.
- **Say which language each word or segment is in**, so an English stretch inside French
  speech is found as it ends. Per-word is far better than per-turn: a learner says « Hier je
  suis allé au… *hardware store* … pour acheter… » in one breath.
- **Return a confidence per word**, so the analysis never punishes a misheard word (§2.3).
- **Word timestamps**, for the "Hear yourself" highlights (§4.4).
- Sessions of 5–10 minutes; no vendor retention; a key that never ships in the app.

### 1.3 Candidates

| Service | Code-switching and language ID | Latency | Cost per minute | Privacy | Verdict |
|---|---|---|---|---|---|
| **Deepgram Nova-3 multilingual** (`language=multi`) | Code-switching streaming over WebSocket. **Every word carries a `language` field**, for example `{"word":"veo", …, "confidence":0.97, "language":"es"}`, and each result lists its languages [V]. The documented code-switching set is en, es, fr, de, hi, ru, pt, ja, it, nl [V]. Optional `language_hint` biases detection on Nova-3 [V]. `endpointing=100` is recommended for code-switching [V] | No figures on the pages checked [V]. Interim words arrive within a few hundred ms and finals about 100–400 ms after a pause [I, SE-0 measures] | **$0.0058** pay as you go, **$0.0050** Growth [V] | `mip_opt_out=true` per request: "retained only for the duration necessary to process the request" [V]. Grant tokens from `/v1/auth/grant`: 30 s by default, at most 3,600 s, and only needed while the WebSocket opens [V]. EU endpoint not confirmed [I] | **Recommended** |
| Deepgram Flux multilingual (`flux-general-multi`) | Code-switches natively; languages come per **turn** (`TurnInfo.languages`) [V]. Same 10 languages [V] | Built for voice-agent turn-taking [I] | $0.0078 / $0.0068 [V] | As above | Second choice. Turn-level language is coarser than Nova-3's words, and it costs more |
| AssemblyAI streaming (`assemblyai-stt-3-7-realtime-agent`) | Code-switches mid-sentence across **32 languages**, French included, on by default. `language_code` and `language_confidence` **per turn**, with nothing per word [V] | No figures [V] | $0.0075 (agent model) or $0.005 (realtime). **Billed by WebSocket session time, idle included** [V] | Zero retention of streaming audio and transcripts when opted out of training; no training with EU servers [V] | **Fallback** for target languages outside Deepgram's set. English spans are found from turn language plus the assist call's own segmentation (§1.5) |
| Gemini Live: `gemini-3.5-transcribe-live` | Automatic language identification "including multilingual conversations and code-switching" [V]. **No language field is documented in the response**, and timestamps are **per utterance, with no word timestamps** [V]. Sessions last at most **10 minutes** [V] | "Low-latency" interim hypotheses, no figures [V] | $0.005/min audio in + $0.004/min text out ≈ **$0.009** [V] | Paid tier: not used to improve products [V]. Ephemeral tokens recommended for mobile [V] | Rejected: no word language, word confidence or word time, so neither the guards nor the highlights work |
| Gemini Live conversational (native-audio models, as the legacy app used) | Speaks back by design. Output is audio, with transcripts alongside [V] | Turn-based | $0.005/min audio in, plus audio out at $0.018/min if it talks [V] | As above | Rejected: the journal needs a silent listener, not a tutor that takes turns |
| OpenAI Realtime transcription (`gpt-live-transcribe`) | Takes an expected `languages` list, but "doesn't return detected-language predictions" [V]. Only `gpt-transcribe` returns `languages`, and only after a committed turn [V]. Code-switching not addressed [V] | `delay` setting from `minimal` to `xhigh`; no server VAD on `gpt-live-transcribe` [V] | **$0.017** [V] (`gpt-4o-mini-transcribe` batch: $0.003 [V]) | Not used for training by default; up to 30 days of abuse logs; `/v1/realtime` eligible for zero data retention [V] | Rejected: three times the cost, and no per-segment language while live |
| Azure Speech, continuous language ID | Up to 10 candidate languages. "Continuous LID doesn't support changing languages within the same sentence" [V]. Continuous LID is in the C#, C++, Java, JavaScript and Python SDKs only, **not Swift or Objective-C** [V]. Each switch replays 1–3 s to the new recogniser, **billed twice** [V] | Higher initial latency with LID [V] | $1.00/h ≈ $0.0167 [V, pronunciation doc], plus a continuous-LID add-on (price not readable on the page) [V] | Real-time audio not retained [V, pronunciation doc] | Rejected: misses exactly the mid-sentence switch that matters |
| Apple `SpeechAnalyzer` / `SpeechTranscriber` | **iOS 26+** [V]; Okiri targets iOS 18 [V, repository]. One locale per transcriber, with no language identification on the API surface [V]. "The analyzer can only analyze one input sequence at a time" [V]. Two analyzers, French and English, fed the same buffers is possible in principle but unproven [I] | On device; no network | **$0** | Audio never leaves the phone | **Offline fallback** on iOS 26+ (target language only; no bridges) and the "keep my voice on my phone" option (§4.2) |

**Why per-word language matters so much.** The live aid depends on finding the *English
span*, not the English turn. With turn-level tags, the bridge can only follow the whole breath
group. It also loses the French words either side, which the bridge needs to fit the sentence.
With word-level tags, the bridge can appear as the English stretch ends, while the learner is
still mid-thought. Every other check fails on that point or on cost.

**Caveat [I].** Deepgram's pages do not publish word-level language-ID accuracy on short
English islands in French learner speech. Accented French can be tagged as English, and
English loanwords used in French (*weekend*, *parking*) are real French. SE-0's bake-off
measures this before anything is built on it, and §1.5 smooths it.

### 1.4 Architecture

```
 PHONE                                                         SUPABASE                  VENDORS
 ┌──────────────────────────────────────────────────────┐
 │ SpeakCapture (AVAudioEngine tap, 16 kHz mono)        │
 │   ├─► AAC 24 kbps file  (always; the archive, §4)    │
 │   └─► PCM Int16, 100 ms chunks ──────────────────────┼──────────────► Deepgram /listen (WSS)
 │                                                      │  token ◄── speak-token ──► /v1/auth/grant
 │ StreamingASR ◄─ interim/final words {text, t0, t1,   │
 │                  confidence, language}               │
 │ LiveTranscript (pure): stable finals + volatile tail │
 │   (kept in memory for the engine; NEVER displayed)   │
 │ CodeSwitchSegmenter (pure): target runs / native runs│
 │ AssistScheduler (pure): debounce, dedupe, rate limit │
 │   └─ native-language span ended ── bridge ──────────┼─► speak-assist ──► fast LLM
 │        (before-context + span + after-context)       │      + server lexicon (lemma ids, bands)
 │ BridgePicker (pure): known-word coverage choice      │
 │ BridgeSpot (view): one glanceable fragment, fades    │
 │                                                      │
 │ swipe ─► finalize (≤1.5 s) ─► SpeakSession saved     │
 │   ─► SceneJudge.match per sentence (pure)            │
 │   ─► speak-analyze ──────────────────────────────────┼─► speak-analyze ──► analysis LLM
 │   ◄─ SpeakAnalysis JSON                              │      (no storage, no body logs)
 │ SpeechEvidenceGuard (pure) ─► SpeakEvidence (pure)   │
 │   ─► AppStore.recordProductiveUse / targets / style  │
 │ SpeakRecapPicker (pure) ─► recap card                │
 └──────────────────────────────────────────────────────┘
```

**Why the phone connects to Deepgram directly.** A relay through an Edge Function adds a
hop to every 100 ms chunk, and Supabase Edge Functions are not built to hold 10-minute
audio WebSockets [I]. The grant token is valid only while the connection opens [V].
`speak-token` mints it only after:
- checking the user session;
- checking the entitlement (a paid feature, per the monetisation note);
- checking the daily cap (`CONFIG.speak.dailySessionsPerUser`).

The request parameters are fixed by the app build:
- `model=nova-3`, `language=multi`, `language_hint=<target>`, `language_hint=<native>`;
- `interim_results=true`, `endpointing=100`, `smart_format=true`, `punctuate=true`;
- `mip_opt_out=true`, `encoding=linear16`, `sample_rate=16000`.

`speak-token` returns them so they can be changed without a release.

### 1.5 Finding the English span (pure, `CodeSwitchSegmenter`)

The input is the finalized words, each with a language tag. The output is a list of runs,
each `target`, `native` or `unsure`. The rules, all with `Tuning` values:

1. **Smoothing.** A one-word island of the other language between two runs of at least 2
   words is **unsure**, not a switch. It is resolved by the assist call's lexicon check
   (rule 3). This catches accented target words mis-tagged as English, and loanwords.
2. **Proper nouns** (capitalised by `smart_format` in mid-sentence, or found in the prompt's
   slot fillers) belong to the run around them.
3. **Loanwords.** An English-tagged run of at most `speakLoanwordMaxWords` (2) is sent to
   `speak-assist` with `checkTarget: true`. If the server lexicon has the form as a
   target-language word (*weekend*, *parking*, *email* in French), the reply is
   `isTargetWord: true`: no bridge is shown, and the words are re-tagged as target.
4. **A native run is "ended"** when a target-language word follows it, or after
   `speakSpanEndSilenceMs` (700) of silence from the endpointing events.
   - When target-language words follow, the scheduler waits up to `speakBridgeAfterContextMs`
     (600) for at most 3 of them to finalise, so the bridge can fit the way back into French.
     Then a `bridge` request is made.
   - A run ended by silence goes at once, with no after-context.
5. **Fillers** ("um", "euh") never form a run on their own. The filler list is
   per-language data in `TargetLanguageConfig`, with the native language's own list too.
6. **Meta-talk** ("how do you say…", "what's the word") stays inside the run. The bridge call
   strips it (§1.6), so the learner who says « Je voudrais… how do you say… *borrow* … ta
   voiture » gets « emprunter », not a translation of "how do you say".

### 1.6 The bridge: the missing part, fitted to the learner's sentence

The owner's rule: the aid "works out which part was missing and translates only that part, as
it would fit into the learner's French sentence". This is span-level translation **in
context**, not translation of the English words.
- It may adjust the last one or two French words before the span so the result fits. *au* +
  "hardware store" becomes *à la quincaillerie*, because *quincaillerie* is feminine.
- It never rewrites anything else the learner said. Corrections are for the recap.

**Request (`speak-assist`, mode `bridge`):**
```json
{ "sessionId": "uuid", "mode": "bridge", "language": "fr", "nativeLanguage": "en",
  "level": "A2", "span": "hardware store",
  "before": "Hier je suis allé au", "after": "pour acheter des vis",
  "learningLemmaIds": [512, 1877], "register": "familiar", "checkTarget": false }
```
- `before` is at most `speakBridgeBeforeWords` (12) target-language words, from the current
  sentence and the one before.
- `after` is at most 3 words (§1.5 rule 4), or empty.

**Response:**
```json
{ "aside": false, "isTargetWord": false,
  "candidates": [ { "replaceBefore": 1, "fragment": "à la quincaillerie",
                    "lex": {"lemmaIds": [88, 40211], "bands": [1, 7]} } ] }
```
- `replaceBefore` (0–2) is how many of the last `before` words the fragment replaces.
- The display is built on the phone, not by the model:
  - the kept context word or two;
  - the fragment in bold;
  - the first `after` word.

  For example: « …allé **à la quincaillerie** pour… ».

**What the server does:**
1. If `checkTarget` is set and the lexicon has the span as a target-language form, it returns
   `{isTargetWord: true}`.
2. Otherwise it calls the fast model with the prompt below.
3. It validates the result:
   - `replaceBefore` is within 0–2;
   - the fragment is at most `CONFIG.speak.bridgeMaxWords` (8) words, or the span length + 4;
   - the fragment does not repeat `after`.

   On failure it retries once, then returns nothing. **No bridge is better than a wrong one.**
4. It lemmatises each fragment with the FE-5 lexicon and attaches `lex {lemmaIds, bands}`.
   Ranks are never sent (evening decision).
5. It caches spans of at most `CONFIG.speak.assistCacheMaxWords` (4) per
   `(language, level, normalised span, last-2-before-words, first-after-word)` in a shared
   table, like `translation_cache`. Longer spans are never cached, because they are the
   learner's own sentences.

**Prompt** (per-language template; placeholders in braces):

```
A learner of {target} (CEFR {level}) is speaking freely. Mid-sentence they switched to
{native} because they could not say something in {target}, then may have switched back.
{target} before: "{before}"
{native} span:   "{span}"
{target} after:  "{after}"
Work out what the learner meant to say in the {native} span, ignoring hesitations and
remarks about the language itself ("how do you say", "what's the word"). If the span is
only an aside not meant as part of the sentence ("sorry", "wait"), set aside to true.
Otherwise give the {target} words that fill the gap so that before + your words + after
reads as one natural {target} sentence. Translate the meaning, not word for word; if it is
a set phrase or idiom, use the {target} equivalent. Stay at {level} or one level above,
use the most common words possible, match the register "{register}". You may replace at
most the last 2 words of "before" (for example an article or preposition that must change
to fit your words); say how many in replaceBefore. Never change anything else.
Return ONLY JSON: {"aside":false,"candidates":[{"replaceBefore":0,"fragment":"..."}]}
with 1 or 2 candidates, the plainest first.
```

**On the phone (`BridgePicker`, pure).** For each candidate it computes
`coverage = known lemmas / all lemmas` with the device's `VocabularyModel` (FE-6). Lemmas in
`learningLemmaIds` count half. It shows the candidate with the highest coverage, breaking
ties by order. **This is how "use their known words" works without sending the known-word set
anywhere.**

**Edge cases:**
- **A whole sentence in English** (the learner gave up on French for a sentence) is bridged
  the same way, with the previous sentence as `before`. The fragment cap of 8 words still
  applies. Longer content goes to the recap, not the live spot.
- **An aside** (`aside: true`) shows nothing.

**Why not one model for everything.** The live path needs first output in under a second for
about 20 tokens. A small model behind an Edge Function in the same region meets that [I].
The analysis needs care, not speed (§2).

### 1.7 How the bridge appears without interrupting

**The live screen** holds:
- the prompt;
- a soft voice waveform, which shows the learner they are being heard;
- the 5-minute ring;
- one **bridge spot**.

There is no transcript, no English meaning of anything said in the target language, and no
error mark. The owner's rule is "nothing is shown for the French they speak". A live
transcript would also show the recogniser's own mistakes, which reads as being corrected.

**The bridge spot:**
- **Position.** It sits in the upper third of the card, under the prompt: a fixed place the
  eye can find without searching, and away from the swipe area.
- **Content.** It shows only the target-language fragment, in context: « …allé **à la
  quincaillerie** pour… ». There is no English (the learner knows what they meant), and no
  note.
- **Motion.**
  - A fragment fades in over 250 ms, with no sound and no haptic.
  - It stays for `speakBridgeDwellSeconds` (8), then settles into a small, dimmed "recent"
    line beneath, which keeps the last `speakBridgeRecentMax` (2).
  - A newer bridge replaces the main one with a cross-fade. Nothing stacks up, and nothing
    covers the prompt.
- **Non-interactive.** Nothing in the session asks for a tap:
  - the bridge spot has no buttons, and taps on it do nothing;
  - the card's only gesture is the swipe that ends it.

  Every bridge is replayable with audio in the recap's "Everything from this session".
  Audio never plays during the session, because it would go into the microphone.
- **Late bridges.** A bridge that misses its latency budget (`speakBridgeLateSeconds`, 6 s)
  is not shown live, because the moment has passed. It goes to the recap.
- **Errors** are noted silently (§2) and shown only in the recap, and in later lessons
  through the engine.

**Rate limits** (`AssistScheduler`):
- at most `speakAssistMaxInFlight` (2) requests at a time;
- at most `speakAssistMaxPerMinute` (12);
- the same normalised span is never requested twice in a session.

The bridge text is also remembered (`SpeakSession.bridges`), so credits can exclude what was
read off the screen (guard G11, §2.3).

### 1.8 How the session ends on a swipe

The session card is a feed card (§6.4). Swiping up is the only "stop".

1. **At once (≤ 50 ms):**
   - the microphone tap is removed, so the system mic indicator goes off;
   - the AAC file is closed;
   - Deepgram receives `{"type":"Finalize"}`.
2. **Within `speakFinalizeWaitSeconds` (1.5):** the remaining finals arrive. Then
   `{"type":"CloseStream"}` is sent and the socket closed. Anything still volatile is kept
   as `unfinalised` words: kept in the saved transcript, never analysed for errors.
3. **The next card is the recap.** Its shell renders immediately from local data: time
   spoken, target-language minutes, and the bridges already shown. The analysis fills in
   when it lands (§2.7).
4. **Short sessions.** If the session has fewer than `speakMinSecondsForRecap` (20) seconds of
   speech or `speakMinTargetWordsForRecap` (8) target-language words, there is no recap card.
   The session is kept as practice, the day counts for the streak, and nothing is analysed.
5. **Other ways a session ends**, all treated as a swipe:
   - backgrounding;
   - a phone call or Siri (the existing interruption observer);
   - the hard cap, `speakSessionHardCapSeconds` (600).
6. **Resuming.** The recap carries **"Keep talking"** for
   `speakResumeWindowSeconds` (120). It re-opens the same session and appends to it. The
   analysis is cancelled and re-run on the whole session. This covers an accidental swipe
   without bringing back a stop button.

### 1.9 Offline and failure behaviour

**The rule: the learner can always talk, and the recording is always kept.** The bridge is a
bonus that can fail quietly.

| Situation | What happens |
|---|---|
| No network at start | Recording runs, and the screen looks the same apart from bridges. On iOS 26+ with the target-language assets installed, `SpeechTranscriber` transcribes on the device for the later analysis (it is not displayed). The bridge spot shows once, dimmed: "English help is off — keep talking, your recap will come when you're back online". The session is queued |
| `speak-token` refuses (cap, not entitled, server down) | Same as no network. The paywall appears only on tapping the card, never mid-session |
| WebSocket drops mid-session | Recording continues. Reconnect with backoff, up to `speakReconnectMaxAttempts` (3). The gap is not replayed live; it is covered by the post-session transcription below |
| Live transcript has gaps, or live never worked | After the swipe, `speak-transcribe` sends the AAC file to Deepgram pre-recorded (`nova-3`, `language=multi`, `mip_opt_out=true`), which returns the same word format. The live words are replaced wholesale |
| `speak-assist` slow or failing | No bridges, and no message: a silent empty spot is less of an interruption than an apology. Late bridges go to the recap |
| `speak-analyze` fails or times out (`speakAnalyzeTimeout`, 20 s) | The recap shows local stats and the bridges already shown, with "Your full recap is still on its way". One retry in the background; a second failure means no errors and no evidence for that session (§2.5). The audio and transcript stay |
| Offline at the swipe | The recap shows local stats. Analysis runs when the network returns, and a badge on Profile's "Your voice" marks a new recap |
| Microphone denied | The card opens in written mode (§5), with a short line on how to enable the mic (existing `MicAvailability` copy) |

### 1.10 Cost of one 5-minute spoken session

Assumptions [I]:
- about 500 words spoken;
- about 10 English spans;
- prompts as in §1.6 and §2.2.

| Item | Arithmetic | Cost |
|---|---|---|
| Live recognition (Deepgram Nova-3 multi, pay as you go) | 5 min × $0.0058 | $0.029 |
| `bridge` calls (fast model at $0.25 in / $1.50 out per 1M) | 10 × (≈650 in + ≈80 out) | $0.003 |
| Analysis (Gemini 3 Flash class at $0.50 / $3.00 per 1M) | ≈6,500 in + ≈2,000 out | $0.009 |
| Post-session transcription (only on failure) | 5 min, pre-recorded | +$0.02–0.03 when used [I] |
| Edge Functions | ≈12 invocations (2M a month included, then $2 per 1M [V]) | ≈ $0 |
| Storage | 0.9 MB a session on the phone; optional backup (§4.3) | ≈ $0 |
| **Total** | | **≈ $0.041** |

**The same session on the alternatives (recognition only):**
- AssemblyAI agent model: $0.038 (plus any idle time);
- Gemini transcribe-live: $0.045;
- OpenAI `gpt-live-transcribe`: $0.085;
- Azure: $0.083 plus the LID add-on;
- Apple: $0.

---

## 2. Analysis after the session

### 2.1 Error taxonomy

Every finding is one of these kinds. Each kind has a fixed route to the engine.

| Kind | What it is | Example (French) | Concept id | Engine effect |
|---|---|---|---|---|
| `grammar` | A form that breaks a rule the taxonomy names | *je suis allé* said as *j'ai allé* | Required: a grammar concept, for example `passe-compose-etre` | Concept miss (§2.5) |
| `obligatory_context` | A form the context demands but the learner avoided | Narrating yesterday entirely in the present | Required (the avoided concept) | Concept miss, at most 1 a session |
| `wrong_word` | A real word with the wrong meaning or collocation | *faire une décision* for *prendre une décision*; a false friend | A vocabulary, phrasing or grammar concept if one fits (`verb-noun-collocations`, `savoir-vs-connaitre`), else null | Concept miss if a concept fits; otherwise a phrase target |
| `register` | Right words, wrong social level for the prompt | *tu* to a formal addressee in a voicemail prompt; slang in a formal task | A register concept (`tu-vs-vous`, `formal-register`, …) | Concept miss only when the prompt **declares** a register (§6.1); otherwise a note |
| `unnatural` | Correct but calqued or stiff; a more idiomatic way exists | *je suis 25 ans* is grammar; *ça me fait plaisir* for an English "it makes me happy" calque is `unnatural` | A phrasing concept if one fits (`idioms`, `idiomatic-fluency`, …) | **Never a miss.** A "better phrasing" item and a style signal |
| `vocabulary_gap` | An English fallback | "hardware store" | None | Word or phrase target (§2.6), never a concept miss |
| `went_well` | A correct, level-relevant use | A correct *passé composé* with *être* | The concept used | Credit only through the pattern match (§2.5) |

**Out of scope by rule.**
- **Pronunciation:** D8. A transcript cannot judge it; no pronunciation concept is ever
  offered to the analysis.
- **Spelling and accents in speech:** the recogniser chose them.
- **Content:** the analysis never comments on what the learner said about their life.

### 2.2 The analysis call (`speak-analyze`)

**Input** (built on the phone; nothing is stored server-side):
```json
{ "sessionId": "uuid", "mode": "speech", "language": "fr", "nativeLanguage": "en",
  "level": "A2", "prompt": {"id": "journal.day", "register": null, "elicits": ["passe-compose-avoir"]},
  "words": [{"i":0,"w":"Hier","l":"t","c":0.98}, {"i":1,"w":"je","l":"t","c":0.99}, …,
            {"i":7,"w":"hardware","l":"n","c":0.93}, …],
  "sentences": [[0,12],[13,30], …],
  "concepts": [{"id":"passe-compose-avoir","name":"Passé composé with avoir","cat":"grammar"}, …],
  "matches": [{"m":"m1","sentence":0,"conceptId":"passe-compose-etre","form":"suis allé","at":[1,3]}] }
```
- **`words` and `sentences`** come from `LiveTranscript`. `l` is target, native or unsure,
  and `c` is the recogniser's confidence. Every span the model returns must use these
  indices.
- **`concepts`** is the candidate list. It holds the teachable concepts at or below the
  learner's band plus one band, excluding pronunciation (D8): about 100–150 ids, built from
  the store exactly as `ConceptIdFilter.promptList` does today. Ids are per language: the
  concept map is a per-language capability (`LanguageCapability.conceptMap`).
- **`matches`** are the `SceneJudge.match` hits, computed on the phone per target-language
  sentence for every concept with target forms (§2.5). The model is asked to confirm or
  reject each one. This is the "LLM check on top" of D7, folded into the same call.

**System prompt** (per-language template; reviewed through the pipeline like the news
summary templates):

```
You analyse a monologue by a learner of {target} at CEFR {level}, whose own language is
{native}. It was transcribed by speech recognition: each word has an index, a language tag
(t = {target}, n = {native}, u = unsure) and a recognition confidence. Spelling, accents,
punctuation and capitals were chosen by the recogniser, not the learner: never report them.
Judge only what a listener would hear.

Report, using word indices for every span:
1. issues: real errors in {target} words. For each: type (grammar | obligatory_context |
   wrong_word | register | unnatural), the span, what was said (copy the words exactly),
   a corrected or more natural version, its {native} meaning, one short {native}
   explanation (max 20 words), conceptId from the list (or null), audible (true only if a
   listener would hear the difference between what was said and the correction),
   severity (blocks_meaning | noticeable | minor), confidence 0-1.
   Report at most 12 issues; prefer errors that recur or block meaning. Do not report
   anything above {level}+1 as an error; at most offer it as "unnatural".
2. fallbacks: each run tagged n that the learner used because they lacked the {target}
   words. For each: the span, the {target} way to say it at their level, its kind
   (word | phrase | idiom).
3. uses: for each match id given, "correct" or "incorrect" for the named concept.
4. wentWell: up to 3 spans that show a {level}-relevant form used correctly, with conceptId.
5. topics: up to 3 short {native} labels for what the learner talked about.
6. style: register (familiar | neutral | formal), address (tu | vous | mixed | none or
   the language's equivalent), tenses used (ids from the list), calques (count).
Do not comment on the content of what the learner said. Do not invent words that are not
in the transcript. Return ONLY JSON matching the schema.
```

**Structured output.** A JSON schema is enforced through the provider's structured-output
mode. The pure Swift parser `SpeakAnalysisParser` then re-validates everything, as
`SpeakFeedbackParser` does:
- unknown `conceptId`s are dropped (`ConceptIdFilter.valid`);
- spans out of range are dropped;
- each `said` must equal the transcript's words at the span, after `ShadowingScorer.parts`
  folding. If not, the issue is dropped as a hallucinated span;
- each list is capped (`speakAnalysisMaxIssues` 12, `…MaxFallbacks` 20, `…MaxWentWell` 3).

**Model.** A Gemini 3 Flash-class model through the Edge Function. Owner decision 2 chooses
OpenRouter or a direct Gemini key; either way the key is server-side. The temperature is 0.
The function:
- holds the key;
- rate-limits per user;
- never logs request bodies;
- stores nothing.

**Topic labels** are mapped server-side to FE-4 topic-tree node ids by the existing
constrained classifier. Only ids go back to the phone.

### 2.3 Never penalise what the recogniser misheard

`SpeechEvidenceGuard` is pure and harness-tested. It decides for each issue whether it is
**shown** in the recap, and separately whether it **counts** as evidence. The tests run in
this order:

| # | Guard | Fails → |
|---|---|---|
| G1 | **Span echo.** `said` equals the transcript at the span (folded) | Dropped entirely (not shown, not counted) |
| G2 | **Language.** Every word in the span is tagged target (not native or unsure) | Dropped |
| G3 | **Finalized.** No word in the span is `unfinalised` (§1.8) | Dropped |
| G4 | **Recogniser confidence.** The lowest confidence over the span **and one word either side** ≥ `speakMinWordConfidence` (0.80) | Not counted. Shown only if G5–G6 pass and the model's confidence ≥ `speakIssueShowMinConfidence` (0.5) |
| G5 | **Audibility (silent morphology).** In speech mode the correction must differ from what was said **under the language's phonetic key** (`PhoneticKey.fold`) *and* the model said `audible: true`. French examples: *il mange* / *ils mangent*, *allé* / *allée* / *aller* / *allez*, *petit ami* / *petite amie* (in most contexts), *a* / *à*, *et* / *est* all fold to the same key, so the recogniser's spelling cannot show the learner's choice. *grand* / *grande* and *il a* / *ils ont* differ, so they pass | Not counted and **not shown** in speech mode. In written mode G5 is skipped (§5) |
| G6 | **Near-homophone substitution.** For `wrong_word`, when the phonetic keys of said and correction are within one edit, the recogniser may have heard the learner's wrong sounds as a wrong word | Not counted; shown as "better phrasing" without a concept |
| G7 | **Model confidence** ≥ `speakIssueMinModelConfidence` (0.7) | Not counted; shown if ≥ 0.5 |
| G8 | **Band.** The concept's band is at or below the learner's band + `speakEvidenceMaxBandAbove` (0). A B2 form from an A1 learner is not a lapse, and is not taught | Not counted; shown as "better phrasing" |
| G9 | **Category.** The concept is not pronunciation (D8) | Dropped |
| G10 | **Session floor.** The session has at least `speakMinTargetWordsForEvidence` (30) target-language words that pass G3 | Nothing in the session counts (all may still be shown) |
| G11 | **Assisted.** The span does not reproduce a bridge shown in this session within the last `speakAssistedWindowSeconds` (90). "Reproduces" means the bridge fragment's folded words occur in the span, or the span's content lemmas are a subset of the bridge's. Words read off the screen are not the learner's own production, right or wrong | Neither credited nor counted as a miss. Shown in the recap only as the bridge itself |

**`PhoneticKey`** is a per-language plug-in, selected by `TargetLanguageConfig.tokenizerId`.
The synthetic `xx` language uses the identity, so the guard reduces to G1–G4 and G6–G10.

The French key is a small rule set, written in Swift from the standard description of French
orthography. It is not a G2P model, and it uses nothing GPL. Its rules:
- drop final *-s*, *-x*, *-t*, *-d*, *-z*, *-p* after a vowel or nasal;
- drop final *-e*, *-es*, *-ent* after a consonant, but keep that consonant;
- fold *é*, *er*, *ez*, *ai* and *et* to one vowel, and *è*, *ê*, *ais*, *ait* and *aient* to
  another;
- fold the nasal spellings to their vowel;
- drop *h*;
- reduce doubled consonants.

It is deliberately conservative: a pair it wrongly folds only loses evidence, never adds a
penalty [I]. SE-5's fixture list of 200 French minimal and non-minimal pairs pins it down.

**Why G5 matters.** Agreement and person endings are the commonest "errors" an LLM will
report on a French transcript. Most are inaudible. The recogniser's language model picked
the spelling, so the learner may have been right, or the error may be inaudible and
harmless in speech. Counting them would unmaster written-agreement concepts from speech,
which is exactly what D8's logic forbids. Those concepts are proven in writing (§5).

### 2.4 Confidence handling across the pipeline

| Signal | Source | Used for |
|---|---|---|
| Word confidence | Deepgram per word [V] | G4, highlights (§4.4), unsure smoothing (§1.5) |
| Language tag | Deepgram per word [V] | G2, span finding |
| Model confidence | Analysis output | G7, recap ordering |
| `audible` | Analysis output, cross-checked by `PhoneticKey` | G5 (both must agree) |
| Match confirmation | Analysis `uses` | Credit (§2.5) |

A session whose median word confidence is below `speakLowQualityMedianConfidence` (0.75),
from noise or a far-away mic, books **no evidence at all**. Its recap says "It was hard to
hear you clearly this time". This mirrors the pronunciation design's rule "poor audio books
nothing".

### 2.5 From findings to evidence through `MasteryRule`

**Principle: the speaking engine books evidence exactly as a Talk or Text scene does.** It
uses the same door (`AppStore.recordProductiveUse`), the same weight
(`Tuning.sceneUseEvidenceWeight` = 0.8) and the same pattern-first rule (D7), plus the
recogniser guards above. A new constant `Tuning.speakEvidenceWeight` is defined **as**
`sceneUseEvidenceWeight`, and a test pins them equal.

**Productive credit (a correct use).**
1. On the phone, for every concept with authored target forms (`AppStore.sceneTarget(for:)`),
   run `SceneJudge.match(reply: sentence, target:)` on each target-language sentence.
   - This is the same derivation from authored items, with the same
     `sceneJudgeMinReplyWords` (2), `sceneJudgeMinSingleWordLetters` (4) and
     `sceneJudgeMaxFrameGapWords` (3).
   - Concepts are limited to the learner's band (G8) and to those that are teachable.
2. Every match must pass **G2–G4 and G11** on the matched words. A credit on misheard words
   is as wrong as a penalty on them, and a form read off the bridge spot is not a productive
   use.
3. Send the surviving matches in `matches`. Then for each:
   - `uses` = "correct" → `correctUse(confirmedByModel: true)`;
   - `uses` = "incorrect" → `misuse`;
   - no answer, or the analysis failed → `correctUse(confirmedByModel: false)`. **The pattern
     match stands**, as `SceneJudgeService` does when the checker is `.unavailable`.
4. **At most `speakMaxCreditsPerConceptPerSession` (1)** credit per concept per session. A
   5-minute monologue that uses the passé composé twenty times is one productive use on one
   day, like one scene reply. The mastery rule counts days and kinds, not volume.
5. Book: `recordProductiveUse(conceptId:, correct: true, weight: speakEvidenceWeight)`. This
   writes `.productive` on today's day key, tested, never a check-in.

**A miss (an error).**
1. An issue with a `conceptId` that **passes G1–G11** is a candidate miss. So is a `misuse`
   from step 3 above.
2. **At most `speakMaxMissesPerConceptPerSession` (1)** miss per concept per session. One slip
   is one miss on its concept (talkmedia-10-2); a session is one occasion.
3. **No lapse corroboration** (wave 2, owner, 8 December 2026). The speaking-only rule that
   held a miss on a proven-mastered concept until a second occasion within 14 days is gone,
   with its settings. A speaking miss simply counts at its lower weight. The protection it
   gave now comes from the mastery rule itself, for every source: mastery is held with
   hysteresis (`Concept.holdsMastery`) and slips only when the estimate is below
   `Tuning.masterySlipThreshold` (0.6) after `Tuning.masterySlipMinAnswers` (4) graded answers
   since it last stood at the earn line (`Tuning.masteryEarnThreshold`, 0.85). See the pass-3
   notes, "Wave 2 decisions: what was built".
4. Book: `recordProductiveUse(conceptId:, correct: false, weight: speakEvidenceWeight)`.
   - It is not a check-in (`Tuning.isCheckInFormat` stays false for speech): no 2× miss
     weight and no retention-governor entry (talkmedia-6-2).
   - A concept whose ENGINE belief drops below `Tuning.masteryThreshold` is marked `lapsedAt`
     by the existing code in `recordConceptAnswer` and re-checked quietly; one that slips under
     the rule shows "Needs a refresh". Both come back as refreshers, through `FeedProving`'s
     targets and FE-12's `lapsed` class (LV weight 0.8).
   - The displayed level never drops (`provenAt` is kept, `commitConcept`).

**What the arithmetic gives** (wave 2 `Tuning`: recency λ = 0.93, earn 0.85, slip 0.6 after 4
graded answers): one or two speaking misses never take mastery away. A 30% sentence error rate
(one credit and one miss booked per session) makes a freshly proven concept slip in its 8th
session and a long-held one in its 13th (`SpeakEvidenceTests`, SE-14 gate).

**What never books evidence:**
- English fallbacks: they are vocabulary targets, §2.6;
- `unnatural` items;
- `went_well` items without a pattern match: an LLM's opinion of a strength is not proof.
  Today's Speak books these as `untested`; the engine stops doing that;
- anything in a session failing G10 or the quality floor;
- anything when the analysis failed, apart from step 3's pattern-match credits;
- spelling.

**Idempotence.** The booking is keyed by `sessionId`. The `SpeakSession` keeps
`evidenceBookedAt`. A re-analysis after "Keep talking" books only the difference: credits
and misses not already booked for this session.

**The streak.** Any session of at least `speakMinSecondsForRecap` (20 s) counts as learning
activity (`recordLearningActivity`), as scenes do.

### 2.6 English fallbacks become word and phrase targets

For each guarded fallback (G1, G3; language is native by definition):

1. **Target text.** This is the analysis's `fallbacks[].target`, or the bridge shown live
   if the analysis gave none. The server lemmatises it in the `speak-analyze` response
   (`lex {lemmaIds, bands}`, FE-5).
2. **Single word, or a multiword with one content lemma:**
   - the lemma joins **Learning** with the source `speechFallback` and a `productiveNeed`
     flag. This is pass 3's "the word joins Learning automatically", as for a tapped word. It
     is reviewed through the existing deck path as a captured gap
     (`sourceType: .speech`, `isLearnerAuthored: true`), deduped on the headword.
   - It is **not** negative evidence on receptive knowledge (`VocabularyModel`). Not finding
     a word while speaking says nothing about recognising it.
3. **Multiword phrase or idiom.** A `PhraseTarget { id, language, text, english, lemmaIds,
   conceptId?, timesNeeded, firstNeededAt, lastNeededAt, wonAt? }` is stored on the device
   (`PhraseTargets`), capped at `speakPhraseTargetMax` (50), oldest-won first out. It also
   becomes a captured gap like today's Speak cards.
4. **Engine effects** (§7.2):
   - fallback lemmas get **priority in `learningLemmaIds`**: up to
     `speakLearningLemmaPriorityShare` (0.5) of the 20 ids, newest and most-needed first. The
     server's `vocab` source then finds clips with them;
   - FE-12 adds a planner term `feedLVFallbackNeed` (0.5) × the share of a pack's lemmas that
     are fallback lemmas. Word and phrase packs that teach what the learner reached for get
     chosen;
   - a fallback lemma in the learner's current core band counts as an unproven core word
     with double weight in `u_core` for clips (`speakFallbackCoreBoost`, 2.0, capped by
     `u_core ≤ 1`).
5. **"Won" detection.** In a later session, if a phrase target's text occurs in a
   target-language sentence, it is marked won. The match uses `SceneJudge.occurs` on folded
   words and passes G2–G4, and the phrase must not have been suggested in that same session.
   A won phrase:
   - gives productive evidence on its lemmas in `VocabularyModel` (FE-6 productive flag);
   - is listed in Profile's "Phrases you've won" (§4.4);
   - is a "went well" candidate in the recap (§2.7).
6. **Demand signal for authoring** (owner decision 11). The server counts, per language and
   level, how often each *suggested target phrase* (never the English span, never the
   learner's sentence) was needed. It counts only from the cached short spans
   (≤ 4 words, §1.6), and keeps only counts with at least `CONFIG.speak.demandMinLearners`
   (20) distinct learners. Phrases in demand go to the authoring pipeline as phrase-pack
   candidates. **Nothing generated enters `MicroPacks.json` without the pipeline.**

### 2.7 The recap card: picking the 2–4 most useful items

`SpeakRecapPicker` is pure.

**Candidates:**
- shown issues (after the guards);
- fallbacks;
- better-phrasing items;
- went-well items: confirmed credits, won phrases, and the longest clean target-language
  stretch.

**Score per candidate:**
```
score(c) = base(kind) + 0.3·[severity = blocks_meaning] + 0.5·min(1, (repeats(c) − 1)/2)
         + 0.4·[c's concept is a proving or repair target: nearMastery, lapsed, weak, learning]
         + 0.3·[c's lemmas are unproven core words of the current core band]
         + 0.2·styleFit(c)                         (§3: an idiom for an idiomatic speaker, etc.)
         − 0.5·[same concept or phrase in a recap in the last speakRecapRepeatDays (3)]
base: error 1.0 · fallback 0.9 · better phrasing 0.6
```

**Composition rules:**
1. **Slot 1 is always one "went well" item.** The preference order is a credited productive
   use, then a won phrase, then a measured fact ("You spoke French for 3 min 40 s, your
   longest yet"). Something true is always available. It is never a score.
2. **Errors:** up to `speakRecapMaxErrors` (2), with distinct concepts, highest score first.
   Only errors that passed the **count** guards may name a concept. An error that is shown
   but not counted shows the correction without a concept name. A concept without teachable
   material is never named (store-6-3); its correction still shows.
3. **Fallback:** the top one (the "say it" the learner most needed: repeated, core band).
4. **Fill** to `speakRecapMaxItems` (4) with the best remaining items scoring at least
   `speakRecapFillMinScore` (0.8). There are at least `speakRecapMinItems` (2) items whenever
   anything exists beyond slot 1.
5. Everything else goes under **"Everything from this session"**: every shown issue, every
   fallback and every bridge (with audio), collapsed.

**Each item** shows what was said, the better version, its English, a play button (TTS,
`ttsLocale`) and **Practice**. Practice opens a 3-item drill built from the item:
- for a concept error, the concept's authored items through `FeedProving`'s typed recall;
- for a fallback, the gap's recognition-then-recall flow.

That is graded evidence through the normal paths. Nothing needs saving (pass 3: "no save
button").

**Tone** follows "Mastery can go backwards": never "you're getting worse". A slipped
skill reads "Let's brush up on the passé composé", with the refresher already queued.

**Timing.** The shell is shown at once. Items fill in when the analysis lands. A recap not
ready in `speakRecapPatienceSeconds` (12) lets the learner swipe on; it waits in Profile → Your
voice with a badge.

---

## 3. The speaking-style model

### 3.1 What is measured

`SpeakingStyle` is pure. It works from the guarded transcript and the analysis, per session:

| Feature | Definition | Source |
|---|---|---|
| Target share | Target-language words ÷ all words (fallback rate = 1 − this) | Transcript |
| Speech rate | Target-language words per minute of speech (pauses > 2 s excluded) | Word timestamps |
| Mean length of utterance | Words per sentence (target only) | Transcript |
| Clause density | Subordinate-clause markers per sentence, from the language's subordinator list (`TargetLanguageConfig`, data not code) | Transcript |
| Lexical diversity | Moving-average type–token ratio over 50-word windows (lemmas when FE-5 is available, folded forms before) | Transcript |
| Frequency profile | Share of tokens by band (1–8), from the server lex in the analysis response | Lex |
| Fillers | Fillers per 100 words, from the language's filler list. Fillers are not errors: *du coup* is a B1 concept (`spoken-fillers`) | Transcript |
| Repetition and self-repair | Same lemma repeated within 5 words; restarts (a word sequence repeated with a change) | Transcript |
| Idiomaticity | Idioms and set phrases used (`wentWell` items with phrasing concepts, plus matches against authored idiom items) minus calques (`style.calques`, `unnatural` items), per 100 words | Analysis + pattern match |
| Register | Familiar, neutral or formal share; address form (*tu*/*vous*); familiar markers (dropped *ne*, *on* for *nous*: per-language marker list) | Analysis `style` + transcript |
| Tense and mood range | Distinct tense ids used, and their shares | Analysis `style.tenses` |
| Connectors | Distinct connectors used, from the language's connector list (`everyday-connectors`, `argument-connectors` items) | Transcript |
| Topics | FE-4 node ids | Analysis → server classifier |

**The profile** is an exponentially weighted average per feature with a half-life of
`speakStyleHalfLifeSessions` (5). It is shown or used only after `speakStyleMinSessions` (3).

Three labels are derived for engine use:
- **literal ↔ idiomatic**: the idiomaticity tercile against the learner's own level band;
- **casual ↔ formal**;
- **short ↔ complex sentences**: MLU and clause density against the band's expectation,
  which is calibrated from beta data. Until then it is relative to the learner's own history.

### 3.2 How it shapes recommendations

| Consumer | Effect |
|---|---|
| **FE-12 learning planner** | A new term `+ feedLVStyleFit (0.2) · styleFit(k)`. Idiom and phrase packs score up for idiomatic speakers. Literal speakers get high-frequency set phrases and collocations first (`verb-noun-collocations` before `idiomatic-fluency`). Register packs follow the learner's register. **Avoidance:** a concept the learner never produces where it fits (tense range misses the passé composé on past-narration prompts) gets `certNeed` routed to a **speaking prompt** that elicits it (§6.2) |
| **FE-13 packs** | Phrase packs whose phrases fix the learner's calques, matched by phrasing concept id, get `certNeed`-level value. Scenario packs follow journal topics |
| **FE-10 scorer (media)** | Two small terms inside `Learning(u,i)`. (a) Fallback lemmas are learning lemmas (§2.6), so `u_learning` and `u_core` already rise for clips that contain them. (b) `u_shape`: a clip whose sentence length (the server's per-window words per sentence) sits just above the learner's MLU (i+1) scores up to `feedSpeechShapeWeight` (0.1). Taste is untouched: journal topics enter only as a decaying profile prior `P(t)` at `profileJournalTopicWeight` (0.2), like search topics |
| **Per-learner rewriting** (pass 3, "one A1 is not every A1"; FE-14's rewrite) | The rewrite brief carries up to 5 phrase targets, up to 3 repair concepts, the register label and a target sentence length. It never carries transcripts, journal content or topics beyond node ids |
| **Prompts** (§6) | Topics, avoidance and Kiri facts choose the next prompt |
| **Profile** | One line under "Your skills → speaking": "You mostly speak in short, simple sentences. Next: joining ideas with *parce que* and *quand*." It is generated from the labels by authored copy templates, never a number the engine cannot defend |

### 3.3 Privacy: what stays on the device

| Data | Device | Server |
|---|---|---|
| Audio | ✔ (the archive, §4) | Only with backup on (§4.2). Streamed transiently to Deepgram (not retained with `mip_opt_out`) |
| Transcript and analysis | ✔ | Transiently to `speak-assist` and `speak-analyze`; never stored or logged. Backup copy only with backup on |
| Style profile (all features) | ✔ | **Never as a whole.** A per-request rewrite brief (§3.2) and, if the owner allows (decision 9), a weekly `speak_style` event with bucketed values |
| Phrase targets | ✔ | Their lemma ids, inside `learningLemmaIds` (already allowed, build plan §2.12) |
| Topics from journals | ✔ as node ids | Node ids in feed requests, like search topics |
| Concept evidence | ✔ (existing store and snapshot) | Existing progress sync |
| Kiri facts from journals | Only with consent (decision 10) | Only `{topicIds, packIds, expiry}` facts, per FE-17 |

---

## 4. Storage

### 4.1 Format and size

- **Recording.** `SpeakCapture` writes AAC-LC, mono, 16 kHz, `speakAudioBitrate` 24 kbps.
  That is 180 KB a minute, about **0.9 MB for 5 minutes** [I, arithmetic]. Speech stays
  intelligible at this rate, and AAC plays everywhere.
  - Opus is smaller but needs a CAF container on iOS [I]. Not worth it.
- **Transcript and analysis.** JSON, about 30–60 KB per session [I].
- **Highlight clip.** 15 s at 24 kbps, about 45 KB.

### 4.2 Where it lives, consent and deletion

**Default: on the device.** Files go in Application Support under `Speaking/<language>/`,
included in the device's own encrypted backup. Journals are diaries, and the owner's privacy
line so far keeps personal content on the phone (search history, known words).

**Optional cloud backup** (one toggle, off by default): "Back up my recordings to my Okiri
account".
- A private Supabase Storage bucket `speaking`, with paths `<user_id>/<language>/<session_id>.m4a`
  and `.json`.
- RLS: own objects only; no public URLs; signed URLs for 10 minutes for playback on another
  device.
- A `speaking_sessions` row per session holds metadata only: id, language, date, duration,
  prompt id, target-language minutes and starred. It needs owner approval like every
  migration.

**Consent** comes in a one-time sheet before the first session, in plain words:
- "Okiri listens while you talk to help you live. Your voice is streamed to Deepgram to be
  written down, and they don't keep it."
- "What you said goes to our AI to write your recap. It isn't stored or used for training."
- "Your recordings stay on your phone unless you turn on backup."
- Choices: **Start**, and **"Write instead"**.

On iOS 26+ there is a third choice, **"Keep my voice on my phone"**: Apple's on-device
transcriber, target language only, with no live English help. Typed analysis still runs on
the text.

The App Store privacy label and privacy policy name Deepgram and the LLM provider as
processors [I: whether transient processing counts as "collected" is for whoever owns the
label, as in the pronunciation design §7].

**Deletion:**
- per session: swipe to delete in Your voice, removing audio, transcript and the backup
  copy;
- "Delete all recordings" in Settings → Privacy;
- account deletion cascades the bucket prefix.

**Evidence already booked stays.** It is the learner's progress, not their content, as with
every other surface. Deleting a session never changes mastery.

### 4.3 Retention and cost

**`SpeakArchive.thin` (pure) keeps:**
- every session in full for `speakArchiveKeepAllDays` (30);
- after that, one full session per ISO week (starred first, then the most target-language
  minutes). Every other session keeps only its **highlight clip and transcript**;
- after `speakArchiveWeeklyKeepWeeks` (52), one full session per month;
- **the first-ever session for each language, always**: the "then" in "then and now";
- starred sessions, never thinned (at most `speakArchiveMaxStarred` 20).

**Size per learner, one session a day** [I]:
- about 27 MB for the full last 30 days;
- plus about 0.9 MB a week for the weekly keepers;
- plus 45 KB per thinned day.

That is about **75 MB after a year**, and about 100 MB after two.

**Backup cost at 1,000 learners, all opted in:**
- at most about 75 GB in the first year, inside the Pro plan's 100 GB [V];
- beyond the allowance, $0.0213 per GB [V], about $1 a month at 2 years;
- playback egress is small, with 250 GB included [V].

### 4.4 Profile: "Hear yourself over time"

A **Your voice** section in Profile, under "Your skills", per target language:

1. **Then and now.** Two play buttons:
   - your first session's highlight, and the latest one's;
   - each with its date and prompt.

   The highlight (`SpeakHighlight.pick`, pure) is the longest window of at most
   `speakHighlightSeconds` (15) that is:
   - all target language;
   - at or above the recogniser-confidence floor;
   - free of shown issues;
   - preferably after the first minute (warmed up).
2. **Three measured trends,** once there are at least 3 sessions. They are sparklines with no
   score, because each is a direct measurement the engine can defend:
   - minutes spoken in the target language a week;
   - share said in the target language (100% − fallback rate);
   - target-language words a minute.
3. **Phrases you've won.** Phrases the learner once said in English and has since said in the
   target language (§2.6), newest first, each with the date it was needed and the date it was
   won. This is the most direct proof of the owner's "they learn to say what they couldn't say
   before".
4. **All sessions.** A list by date: prompt, length, a play button and a star. Opening one
   shows the transcript, with the bridges and recap items in place.
5. **Pending recaps** carry a badge here.

---

## 5. Written mode

**Entry.**
- a "Write instead" button on the session card, available at any moment (also mid-session:
  the spoken part is kept and the session becomes mixed);
- the card's keyboard field;
- automatically when the microphone is unavailable.

**Mixed language is expected.** The learner types English wherever they lack the words.

**The live aid is the same quiet bridge as in speech, and nothing else:**
- After a typing pause of `speakWriteDebounceMs` (700) or a sentence-ending punctuation mark,
  the current sentence goes through `NLLanguageRecognizer` (on device, free) as a pre-filter.
- When it shows native-language content, `speak-assist` runs with `mode: "segment"` on that
  sentence. It finds the native spans and returns a bridge for each in one call: the §1.6
  prompt, extended to find spans in a typed sentence.
- **The bridge spot** sits just above the keyboard, with the same rules as speech:
  - the fragment in context, with no English;
  - nothing to tap, and nothing changed in the learner's text.

  The learner may retype the sentence in the target language, or not. Nothing asks them to.
- **No meanings or marks** are shown on what they typed in the target language.
- **Provenance.** Text typed within `speakAssistedWindowSeconds` (90) of a bridge that
  reproduces it is `assisted` (G11). It earns no credit and books no miss. This is the
  written form of the rule that words read off the screen are not the learner's own
  production.

**Analysis.** The same call with `mode: "writing"`. Words carry no recogniser confidence
(treated as 1.0) and no `unfinalised` state. The guards differ:

| Guard | Writing |
|---|---|
| G4 (recogniser confidence) | Not applicable |
| G5 (audibility) | **Off.** Agreement and endings are visible in writing, so silent-morphology errors count. Written mode is where `adjective-agreement`, `past-participle-agreement` and person endings are proven and lost |
| G6 (near-homophone) | Off |
| Spelling | Accent and case slips are shown as "spelling" items, **never concept evidence**. This mirrors `AnswerGrader`'s leniency, except for `accent-marks`, whose authored items define what counts |
| G11 (assisted) | Applies as in speech: text reproducing a recent bridge is neither credited nor a miss |

**Evidence** follows the same rules as speech: `speakEvidenceWeight` (0.8), at most one credit
and one miss per concept per session (no lapse corroboration since wave 2), and the session floor in
words. It books `.productive` proof only. Typed lesson answers book recall and productive at
format weights; free writing stays at the scene level, because Text scenes are typed too and
book 0.8.

**Storage:** text only, under the same on-device and backup rules. **Cost:** about $0.012 a
session (assists plus analysis, no recognition) [I].

---

## 6. Prompts

### 6.1 Prompt types

Each prompt template is **authored content**: English instruction, target-language prompt
line, elicited concepts, topics, levels and declared register.

| Type | Example (English instruction / authored French line) | Elicits (concept ids) | Declared register |
|---|---|---|---|
| Journal: today | "Tell me about your day." / « Raconte-moi ta journée. » | `present-er-verbs`, `passe-compose-avoir` (A2+), `everyday-connectors` | none |
| Journal: yesterday or the weekend | "What did you do last weekend?" | `passe-compose-avoir`, `passe-compose-etre`, `imparfait` (A2+), `sequencing-a-story` (B1) | none |
| Plans | "What are you doing this week?" | `near-future`, `futur-simple`, `hopes-plans-ambitions` (B1) | none |
| Opinion on the last clip or news story | "What did you think of that video?" (context: the card just watched) | `expressing-opinion`, `likes-and-dislikes`, `cause-and-consequence` | none |
| Retell | "Tell me what happened in the clip you just watched." | past tenses, `reported-speech-present` (B1) | none |
| Describe and compare | "Describe where you live. How is it different from where you grew up?" | `adjective-agreement`, `comparatives`, `c-est-il-y-a` | none |
| Voicemail | "Leave a message for your landlord about the broken heater." | `polite-requests`, `complaints-and-problems`, `tu-vs-vous` | **formal** |
| Mediation (D9; English source allowed) | "Your French friend can't read this English notice. Tell them what it says." (source text authored) | `relaying-simple-information` … `summarising-a-short-text` | per task |
| Kiri follow-up | "Last time you mentioned a trip — how did it go?" | from the fact's topic template | none |

### 6.2 How the engine chooses

`SpeakPromptPicker` is pure. It is called when the planner opens a speaking slot (§6.4) or the
learner's daily sequence reaches "journal".

```
PV(p) = 1.0 · Σ_c∈elicits(p) [c needs .productive or is lapsed/weak, in band]      proof need
      + 0.4 · avoidance(p)        (p elicits a concept the style model finds avoided)
      + 0.3 · A(topic(p))         (taste, FE-9)
      + 0.4 · kiriFact(p)         (an unexpired Kiri fact maps to p's topic template, FE-17)
      + 0.2 · context(p)          (p refers to the card just watched or read)
      − 0.5 · [same type used in the last speakPromptTypeCooldownDays (2)]
      − 1.0 · [p above the learner's band]
```

Ties go to "Journal: today". The planner is told which concepts the session can prove, so a
journal is the feed's strongest production card for grammar. It is the natural "missing
production" filler in FE-12's evidence-kind matching (build plan §2.7). Pattern-matched use is
the only credit, so a prompt that elicits the passé composé gives the learner the chance to
prove it without forcing it.

### 6.3 Generated prompts without shipping invented French

The rule "do not invent French" (`workplan.md`) governs **authored, fixed content**. The
engine keeps every fixed target-language string authored:

1. **Templates are authored.** `Resources/SpeakPrompts.json` (per language, keyed by template
   id) holds the English instruction, the target-language prompt line per level band, the
   elicited concepts, topic ids, the declared register and optional **slots**. It goes
   through the authoring pipeline and `validate_foundation_content.py` (schema, concept ids
   exist, every slot has an authored filler list).
2. **Slots fill only from authored closed lists.** For example `{trip}` → « ton voyage »,
   « ton week-end à {city} ». City names are proper nouns, not French.
3. **What is generated at run time is English only:** a Kiri follow-up's English instruction,
   composed from the fact's topic ("Last time you mentioned a trip…"). Its target-language
   line is the topic template's authored line. When no authored line fits, the card shows
   the English instruction alone, and the learner answers in the target language.
4. **Runtime target-language text that is not fixed content** (live bridges,
   corrections, the recap's "better" versions) is the same class as Converse corrections and
   news summaries, which the owner has accepted as runtime features:
   - shown as Okiri's help (bridges) or as recap corrections;
   - kept only as the learner's own captured gaps (`isLearnerAuthored`);
   - never promoted into authored content except through the pipeline (§2.6's demand queue).
5. **Per-language prompt templates** for the LLM calls (§1.6, §2.2) are reviewed through the
   pipeline, as the news summary templates are (build plan §2.9).

### 6.4 Where the session card appears

- **In For you,** as the card type `journal` in the feed's adaptive card mix (pass 3, "Feed
  order"). The mix decides where and how often it appears, and learns from skips.
  - The speaking engine owns only what the card *is*: its prompt (§6.2) and its learning value.
  - For FE-12 it is a `LearningCardCandidate` of kind `speakSession`, with `evidenceKinds`
    `[.productive]` for the concepts its prompt elicits.
  - It counts toward the learning share (it is not media), and is never the first card after
    Today (media first).
  - `speakSessionsPerDayFeedMax` (1) is only a ceiling on what the engine offers unprompted.
    A learner who skips journals sees fewer, as with any card type.
- **In the learner's own daily sequence** ("journal → news → lesson → media"), set in
  Settings. Their order wins over the learned one. The speaking engine exposes `journal` as a
  sequence step and does not own the sequence feature.
- **Not a discover card or a news card.** It never borrows their slots or reader.
- **In Learn → Practice → Speak.** The Speak tile opens the same engine, which replaces
  `SpeakView`'s free-speech mode.
- **From Kiri.** Kiri can start a session with a follow-up prompt, as it can start a scene.
- **Paid.** It is a learning-layer feature: the paywall shows on tapping the card after the
  trial, never over or before a video.

---

## 7. Work packages

**Conventions** (as `feed-engine-build-plan.md` §3):
- constants go in `Tuning.swift` under `MARK: Speaking engine`, or in `_shared/config.ts`
  under `speak`;
- logic is view-free, and pure files are added to `ios/tools/linuxbuild/engine-files.txt`;
- the Linux harness passes with zero warnings;
- backend tests run under `backend/tools/node-test-shim`;
- migrations are "FOR REVIEW ONLY";
- every suite runs in French and in the synthetic `xx`. Under `xx`, the phonetic key is the
  identity, the code-switching provider is the fallback, and there are no prompts beyond the
  synthetic catalogue.

**Sizes:** S is 1–2 engineer-days, M 3–5, L 6–10.

### 7.1 Packages

#### SE-0. Spike, bake-off and contracts (M, 4 days)

**Spike work:**
- Record 40 code-switched French and English monologue clips (A1–B2 style: accents, hesitations,
  English islands of 1–6 words, loanwords, noise). Hand-transcribe them with a language tag
  per word.
- Run them through Deepgram Nova-3 multi, Flux multi, AssemblyAI, Gemini 3.5 transcribe-live
  and OpenAI `gpt-live-transcribe`, live-paced. Then run Apple `SpeechTranscriber` (fr-FR)
  on an iOS 26 device.
- **Measure:**
  - per-word language-ID accuracy on English islands (recall at span level);
  - French WER;
  - interim and final latency;
  - word-confidence calibration (the share of wrong words below 0.80);
  - cost.

**Contracts:**
- `backend/supabase/functions/tests/fixtures/speak_session_v1.json` (words),
  `speak_assist_v1.json` and `speak_analysis_v1.json`;
- copies under `ios/OkiriTests/Fixtures/`, with the FE-0 hash check.

**Go/no-go:**
- Deepgram's English-span recall must be ≥ `0.85` with span-boundary error of at most 1 word
  on 80% of spans. Otherwise the plan switches to Flux or AssemblyAI with turn-level spans,
  and §1.7's bridges appear per turn.
- G4's 0.80 is re-set from the calibration.

#### SE-1. Live transcript and code-switch segmentation (device, pure, M, 4 days)

**Files:**
- `Models/SpeakSession.swift`: `SpokenWord {text, start, end, confidence, lang: target|native|unsure, state: volatile|final|unfinalised}`, `SpeakSession {id, language, promptId, mode, startedAt, endedAt, endedBy, words, sentences, audioFile?, analysis?, evidenceBookedAt?, bridges: [ShownBridge {span, fragment, lemmaIds, shownAt}], assisted ranges}`;
- `Services/LiveTranscript.swift`: merges interim and final results, keeps finals stable,
  splits sentences on endpointing events and punctuation. It is never rendered during the
  session;
- `Services/CodeSwitchSegmenter.swift`: §1.5;
- `Services/AssistScheduler.swift`: §1.5 rule 4's after-context wait, and §1.7's limits,
  dedupe and late-drop;
- `Services/BridgePicker.swift`: §1.6 coverage choice, and the display built from
  `replaceBefore` (kept context, fragment, first after-word).

**Tuning:**
- `speakLoanwordMaxWords` 2, `speakSpanEndSilenceMs` 700;
- `speakAssistMaxInFlight` 2, `speakAssistMaxPerMinute` 12;
- `speakBridgeAfterContextMs` 600, `speakBridgeBeforeWords` 12;
- `speakBridgeDwellSeconds` 8, `speakBridgeRecentMax` 2, `speakBridgeLateSeconds` 6.

**Tests:**
- finals never change once final;
- a one-word English island in French is `unsure`;
- a filler never forms a run;
- the same span is never requested twice;
- the rate limit holds over a 10-minute synthetic stream;
- French → English → French waits for the after-context but never beyond 600 ms;
- meta-talk stays inside the run;
- the picker prefers the candidate with higher known coverage and breaks ties by order;
- `replaceBefore` is clamped to 0–2 and never reaches past the current sentence;
- the `xx` run passes.

**Acceptance:** SE-0 fixtures replay into the expected runs.

#### SE-2. Capture and streaming client (device, M, 5 days)

**Files:**
- `Services/SpeakCapture.swift`: `AVAudioEngine` input tap; `AVAudioConverter` to 16 kHz
  Int16; 100 ms chunks; parallel AAC writer; interruption and background handling (the
  `VoiceRecorder` rules);
- `Services/StreamingASR.swift`: protocol `StreamingASR { start(params), send(chunk),
  finalize(), close(); events: AsyncStream<ASREvent> }`, with `ASREvent` decoding pure and
  harness-tested;
- `Services/DeepgramStreamingClient.swift` (`URLSessionWebSocketTask`), with reconnect;
- `Services/OnDeviceTranscriber.swift`: `@available(iOS 26, *)` `SpeechAnalyzer` path;
  target-language words only, `lang = target`, with a capability check through
  `SpeechTranscriber.supportedLocales` and asset install;
- `Services/SpeakSessionService.swift`: token fetch, provider choice from
  `TargetLanguageConfig`, failure states (§1.9).

**`TargetLanguageConfig` additions:**
- `streamingASRProvider` (deepgram | assemblyai | none);
- `codeSwitchSupported`;
- `fillerWords`, `subordinators`, `connectors`, `familiarMarkers` (data);
- `phoneticKeyId`.

**Tuning:**
- `speakAudioSampleRate` 16000, `speakAudioBitrate` 24000, `speakChunkMs` 100;
- `speakFinalizeWaitSeconds` 1.5, `speakReconnectMaxAttempts` 3;
- `speakSessionTargetSeconds` 300, `speakSessionHardCapSeconds` 600.

**Tests:**
- event decoding against Deepgram fixtures (interim, final, `speech_final`, error, close);
- the reconnect state machine;
- the provider choice per language config.

Device-only XCTest: capture format, mic indicator off within 50 ms of finalize, background
ends the session.

**Acceptance:** a 5-minute device session streams with no dropped chunks; the file is
present and playable.

#### SE-3. Backend: token, assist, transcribe (backend, M, 5 days)

**Files:**
- `functions/speak-token/index.ts`: session check, entitlement, daily cap, Deepgram
  `/v1/auth/grant` (ttl 30), returns token and fixed params;
- `functions/speak-assist/index.ts`: modes `bridge` (§1.6) and `segment` (§5); lexicon
  check; model call; result validation (fragment length, `replaceBefore`, no repeat of
  `after`); lemmatise; short-span cache. There is no gloss mode: nothing is translated for
  the target language the learner speaks;
- `functions/speak-transcribe/index.ts`: upload of at most 10 min, Deepgram pre-recorded,
  same word format;
- `_shared/speak.ts` (pure): parameter building, response trimming, cache keys, limits;
- `_shared/lang/<code>.ts`: the prompt templates per language;
- `migrations/00xx_speak_assist_cache.sql` (shared cache table, with no user id).

**Config** (`CONFIG.speak`):
- `dailySessionsPerUser` 5, `dailyAssistCallsPerUser` 400, `maxSessionSeconds` 600;
- `assistCacheMaxWords` 4, `tokenTtlSeconds` 30;
- `models.assist`, `models.analyze`;
- `deepgram.params`.

No request bodies are logged anywhere, enforced by a test on the logger wrapper.

**Tests:**
- parameter building (always `mip_opt_out=true`);
- no key in any response;
- caps;
- the cache never stores spans over the word limit;
- an invalid fragment is retried once, then nothing is returned;
- an aside returns no candidates;
- `isTargetWord` for lexicon hits;
- the second-language `xx` config.

**Acceptance:** the owner reviews the functions and the migration. The Deepgram key is a
Supabase secret.

**Owner action:** rotate the Gemini key behind `gemini-live-token`, and retire or rebuild that
function on ephemeral tokens.

#### SE-4. Session surface: card, bridge spot, swipe-to-end (device views, M, 5 days)

**Files:**
- `Views/SpeakSessionCard.swift`: prompt, a one-tap mic or keyboard start, voice waveform,
  soft 5-minute ring, the bridge spot. No transcript, no meanings, no error marks, no stop
  button, and no tappable control once the session runs;
- `Views/BridgeSpot.swift`: fade in, dwell, cross-fade, the dimmed recent line;
- the `FeedModel` hook: `cardDidDisappear` on a live session triggers end-of-session (§1.8);
  the next card becomes the recap;
- the consent sheet (§4.2);
- the "Keep talking" resume.

Views read state only; every decision lives in SE-1, SE-6 and SE-7 pure files.

**Tests:** `SpeakScreens` (pure stage and copy, like `TalkScreens`): stage from state, ring
fraction, failure copy per §1.9 row.

**Acceptance:**
- swipe ends the session and shows the recap shell in ≤ 0.3 s on an iPhone 12 class device;
- no audio plays while recording;
- an accessibility audit: the bridge is announced politely by VoiceOver
  (`.announcement` at low priority) and never steals focus.

#### SE-5. Analysis call and guards (device pure + backend, L, 7 days)

**Files:**
- `functions/speak-analyze/index.ts` plus the `_shared/speak.ts` schema;
- `Services/SpeakAnalysisParser.swift` (pure): schema validation, `ConceptIdFilter`, span
  echo, caps;
- `Services/SpeechEvidenceGuard.swift` (pure): G1–G11;
- `Services/PhoneticKey.swift`: a protocol plus `FrenchPhoneticKey` and the identity for `xx`;
- `Services/SpeakAnalysisService.swift`: request building, from candidate concepts and
  `SceneJudge` matches.

**Tuning:**
- `speakMinWordConfidence` 0.80, `speakIssueMinModelConfidence` 0.7,
  `speakIssueShowMinConfidence` 0.5;
- `speakEvidenceMaxBandAbove` 0, `speakMinTargetWordsForEvidence` 30;
- `speakLowQualityMedianConfidence` 0.75, `speakAnalyzeTimeout` 20;
- `speakAnalysisMaxIssues` 12, `speakAnalysisMaxFallbacks` 20, `speakAnalysisMaxWentWell` 3;
- `speakAssistedWindowSeconds` 90.

**Tests:**
- every guard on fixtures, including a misheard word at 0.6 confidence never counted;
- *ils mangent* / *il mange* never counted in speech, but counted in writing;
- *grand* / *grande* counted;
- a hallucinated span is dropped;
- a form repeated from a bridge shown 30 s earlier is neither credited nor a miss (G11),
  while the same form 10 minutes later is judged normally;
- a pronunciation concept is dropped;
- an above-band concept is not counted;
- a low-quality session books nothing;
- `FrenchPhoneticKeyTests` over 200 pairs;
- the parser rejects malformed JSON;
- Deno tests for the schema and the no-logging rule.

**Acceptance:**
- on the SE-0 clips with injected errors, at most 2% of counted misses fall on words the hand
  transcript shows were said correctly [I: target];
- an owner audit of 50 analyses before beta.

#### SE-6. Evidence booking (device, pure + store, M, 3 days)

**Files:**
- `Services/SpeakEvidence.swift` (pure): from guarded issues, confirmed matches and the
  session → `[EvidenceDecision {conceptId, correct, weight}]`, with the per-session caps
  (wave 2: no corroboration or pending lapse signals);
- `AppStore.recordSpeakSession(_:)`: books through `recordProductiveUse`, streak and
  idempotence by session id.

**Tuning:**
- `speakEvidenceWeight` (= `sceneUseEvidenceWeight`);
- `speakMaxCreditsPerConceptPerSession` 1, `speakMaxMissesPerConceptPerSession` 1;
- (`speakLapseCorroborationDays` removed in wave 2);
- `speakMinSecondsForRecap` 20, `speakMinTargetWordsForRecap` 8.

**Tests:**
- `speakEvidenceWeight == sceneUseEvidenceWeight`;
- `EvidenceWeightFloorTests` covers it (0.8 > 0.30);
- a credit books `.productive` proof on today; a miss writes no proof;
- one credit and one miss per concept per session;
- (wave 2) a mastered concept is not taken away by one or two spoken misses: the rule's
  hysteresis decides, as for every source;
- re-analysis books only the difference;
- nothing books when analysis failed, except pattern-match credits;
- never a check-in (the governor window is unchanged);
- the `xx` run passes.

**Acceptance (FE-1 gate, SE-14):** no synthetic learner loses mastery from recogniser noise
alone.

#### SE-7. Recap card (device, M, 4 days)

**Files:**
- `Services/SpeakRecapPicker.swift` (pure): §2.7;
- `Views/SpeakRecapCard.swift`: shell, fill-in, items, Practice, "Everything", "Keep talking";
- the Practice adapters into `FeedProving` typed recall and the gap flow.

**Tuning:**
- `speakRecapMaxItems` 4, `speakRecapMinItems` 2, `speakRecapMaxErrors` 2;
- `speakRecapFillMinScore` 0.8, `speakRecapRepeatDays` 3;
- `speakRecapPatienceSeconds` 12, `speakResumeWindowSeconds` 120.

**Tests:**
- slot 1 is always went-well;
- at most 2 errors with distinct concepts;
- a non-teachable concept is never named;
- an uncounted issue never names a concept;
- recently shown items sink;
- 2–4 items whenever candidates exist.

**Acceptance:** owner review of 20 recaps from SE-0 clips.

#### SE-8. Written mode (device, M, 4 days)

**Files:**
- the `SpeakSessionCard` keyboard mode;
- `Services/WrittenAssist.swift` (pure): debounce, `NLLanguageRecognizer` pre-filter,
  per-range provenance (G11); the bridge spot above the keyboard (no swap, no tap);
- the guard switches by mode (SE-5).

**Tuning:** `speakWriteDebounceMs` 700.

**Tests:**
- assisted ranges never credit;
- spelling items never book evidence;
- G5 is off in writing;
- a mixed spoken-then-written session books once.

**Acceptance:** a typed mixed entry produces bridges and a recap with no network call per
keystroke.

#### SE-9. Fallbacks into the engine (device, M, 4 days; after FE-6 and FE-12)

**Files:**
- `Services/PhraseTargets.swift` (pure store and "won" detection);
- `AppStore` capture of fallback gaps (`sourceType: .speech`);
- the `learningLemmaIds` priority;
- FE-12 term `feedLVFallbackNeed`;
- FE-10 `u_core` fallback boost.

**Tuning:**
- `speakPhraseTargetMax` 50, `speakLearningLemmaPriorityShare` 0.5;
- `feedLVFallbackNeed` 0.5, `speakFallbackCoreBoost` 2.0.

**Tests:**
- a fallback never books a concept miss or receptive negative evidence;
- a won phrase needs G2–G4 and must not have been suggested in the same session;
- the priority share holds;
- packs with fallback lemmas rank up in the planner.

**Acceptance (FE-1):** synthetic speakers' fallback lemmas reach proven at least 20% faster
than in the baseline [I: target].

#### SE-10. Speaking-style model (device, M, 4 days; after FE-12, FE-13 and SE-5)

**Files:**
- `Services/SpeakingStyle.swift` (pure): features, the weighted average, labels;
- the hooks: FE-12 `feedLVStyleFit`, FE-13 calque-fix value, FE-10 `u_shape`, the FE-14
  rewrite brief, the profile prior for journal topics;
- the Profile speaking line (authored copy templates).

**Tuning:**
- `speakStyleHalfLifeSessions` 5, `speakStyleMinSessions` 3;
- `feedLVStyleFit` 0.2, `feedSpeechShapeWeight` 0.1, `profileJournalTopicWeight` 0.2.

**Tests:**
- feature arithmetic on fixtures;
- labels stable under one outlier session;
- nothing derived before 3 sessions;
- the style profile never appears in any request type except the rewrite brief's allowed
  fields (a request-encoding test).

**Acceptance:** two synthetic learners at the same level with different style histories get
different phrase-pack orders (the pass-3 "one A1 is not every A1" check).

#### SE-11. Prompt catalogue and picker (device + content, M, 4 days; content track separately)

**Files:**
- `Resources/SpeakPrompts.json` (pipeline-authored, per language);
- `Models/SpeakPrompt.swift`;
- `Services/SpeakPromptPicker.swift` (pure, §6.2);
- the FE-12 adapter (`speakSession` candidate);
- the Kiri follow-up from FE-17 facts;
- validator rules in `validate_foundation_content.py` (or a sibling).

**Tuning:** `speakPromptTypeCooldownDays` 2, `speakSessionsPerDayFeedMax` 1.

**Tests:**
- a nearMastery grammar concept missing production yields a prompt that elicits it;
- above-band prompts are never picked;
- the type cooldown holds;
- the validator rejects a slot without an authored filler list, or an unknown concept id.

**Content track:** about 30 French templates across A1–B1 at beta (owner approves the
volume).

#### SE-12. Archive, consent, retention and "Your voice" (device + backend, M, 5 days)

**Files:**
- `Services/SpeakArchive.swift`: on-device store, plus `thin` (pure) and `SpeakHighlight.pick`
  (pure);
- `Views/YourVoiceView.swift` (Profile section);
- the backup uploader;
- `migrations/00xx_speaking_storage.sql`: bucket, RLS and the `speaking_sessions` metadata;
- the deletion paths.

**Tuning:**
- `speakArchiveKeepAllDays` 30, `speakArchiveWeeklyKeepWeeks` 52, `speakArchiveMaxStarred` 20;
- `speakHighlightSeconds` 15.

**Tests:**
- thinning keeps the first session, starred sessions and one per week and month;
- the highlight is all target language and above the confidence floor;
- delete removes every copy;
- trends appear only from 3 sessions.

**Acceptance:** owner review of the migration; a privacy-label note.

#### SE-13. Measurement (backend + device, S, 2 days; after FE-2 and FE-3)

**Events** (no text, no audio, ever):
- `speak_session_start {promptId, promptType, mode, provider, level}`;
- `speak_session_end {durationS, targetWords, targetShare, fallbackCount, endedBy, liveFailed}`;
- `speak_assist {mode, latencyMs, cached, late}`, sampled;
- `speak_recap_view {itemKinds, analyzeMs, failed}`;
- `speak_recap_action {itemKind, action}`;
- `speak_evidence {credits, misses, pendingLapses, droppedByGuard: {G4:n, G5:n, …}}`;
- `speak_archive {backupOn}`.

**Dashboard view** `measurement_speaking`, showing:
- sessions per active learner;
- the share of sessions at 2 minutes or more;
- fallback share over learner age in days;
- assist latency p50 and p95;
- guard drop rates (if G4 drops more than 40% of issues, the floor is wrong);
- cost per session.

#### SE-14. Simulation gate (evaluation, S, 2 days; after FE-1 and SE-6)

`ios/OkiriTests/FeedSim/SyntheticSpeaker.swift` gives synthetic learners spoken
sessions with:
- a true error rate per concept;
- recogniser noise (confidence draws; substitutions on silent endings);
- fallbacks by vocabulary.

**Gates:**
- noise alone never unmasters (no lapse when the true error rate is 0);
- a true error rate of 30% or more on a mastered concept lapses it within 3 sessions;
- the productive-proof day count matches the mastery rule;
- all of the above in `xx`.

### 7.2 How it slots into the FE dependency graph

```
SE-0 spike + contracts ─┬─► SE-1 transcript + segmentation ─┐
                        ├─► SE-2 capture + streaming ───────┼─► SE-4 session surface ─► SE-5 analysis + guards ─► SE-6 evidence ─► SE-7 recap
                        └─► SE-3 backend (token/assist) ◄── FE-21 language config, FE-5 lexicon (graceful without)
SE-5 ◄─ FE-21 (concept map per language)                 SE-6 ◄─ MasteryRule, SceneJudge (exist)
SE-8 written mode ◄─ SE-4, SE-5
SE-9 fallbacks → engine ◄─ SE-6, FE-6 vocabulary model, FE-12 planner, FE-13 packs
SE-10 style model ◄─ SE-5, FE-10, FE-12, FE-13, FE-14 (rewrite brief), FE-9 (profile prior)
SE-11 prompts ◄─ FE-12 (learning-card kind), FE-17 (Kiri facts), FE-4 (topic ids)
SE-12 archive + Your voice ◄─ SE-2, SE-5
SE-13 measurement ◄─ FE-2, FE-3
SE-14 simulation gate ◄─ FE-1, SE-6
Adaptive card mix + learner daily sequence (feed work, not this design) ─► places the `journal` card type that SE-11 exposes
```

**Sequencing:**
- **Speaking critical path:** SE-0 (4) → SE-2 (5) → SE-4 (5) → SE-5 (7) → SE-6 (3) → SE-7 (4),
  about **28 days**.
- **Backend:** SE-3 runs beside SE-1 and SE-2.
- **Later:** SE-9, SE-10 and SE-11 wait for FE-12 and FE-13, which sit after the feed's own
  critical path. A first beta can therefore ship SE-0 to SE-8 and SE-12, with the speaking
  card reachable from Learn → Speak and Kiri, and join the feed planner once FE-12 lands.

**Total:** about **62 engineer-days** (SE-0 4, SE-1 4, SE-2 5, SE-3 5, SE-4 5, SE-5 7, SE-6 3,
SE-7 4, SE-8 4, SE-9 4, SE-10 4, SE-11 4, SE-12 5, SE-13 2, SE-14 2). Content (prompt
templates, per-language LLM templates) and the owner's audits are not counted.

---

## 8. Costs at 1,000 daily learners

Per session (§1.10, §5) [I]: spoken $0.041, written $0.012. Monthly at 30 days:

| Uptake | Sessions a month | Spoken (80%) + written (20%) | Monthly |
|---|---|---|---|
| 30% of daily learners do one session | 9,000 | 7,200 × $0.041 + 1,800 × $0.012 | **≈ $320** |
| 60% | 18,000 | | ≈ $640 |
| 100% (the owner's "start every day with the journal") | 30,000 | 24,000 × $0.041 + 6,000 × $0.012 | **≈ $1,060** |
| 100%, all spoken | 30,000 | 30,000 × $0.041 | ≈ $1,230 |

**Fixed and other costs:**
- Deepgram Growth pricing ($0.0050/min [V]) cuts the recognition line by about 14% at a
  prepaid commitment;
- Supabase storage and invocations: ≈ $0 inside the Pro plan at this scale (§4.3);
- post-session re-transcription on failures: + about 5% [I].

**Alternatives at 100% spoken** (recognition alone, per month):
- OpenAI `gpt-live-transcribe`: ≈ $2,550;
- Gemini transcribe-live: ≈ $1,350;
- AssemblyAI agent model: ≈ $1,125 plus idle time;
- Azure: ≈ $2,500 plus the LID add-on.

**Guardrails:**
- the per-user daily session cap (5);
- the hard cap of 10 minutes;
- assist rate limits;
- the paid tier.

The worst case for a single heavy user is 5 × 10 min × $0.0058 + LLM ≈ **$0.40 a day**.

---

## 9. Owner decisions

The recommendation is in parentheses.

1. **Live recogniser: Deepgram Nova-3 multilingual**, phone-direct with 30-second grant
   tokens, `mip_opt_out=true` on every request, with AssemblyAI as the fallback for languages
   outside Deepgram's code-switching set. (Recommended, subject to SE-0's go/no-go.) Also
   ask Deepgram for EU processing if EU learners matter.
2. **LLM route.**
   - Live assists go to a Flash-Lite-class model and analysis to a Flash-class model.
   - Both run server-side through Edge Functions, either via the existing OpenRouter account
     (with provider data-collection denied) or a direct Gemini paid-tier key, which is not
     used to improve products [V].

   (Recommended: a direct Gemini paid key, for fewer processors. Either way, remove the
   client-shipped keys from new paths.)
3. **Audio and transcripts on the device by default,** with opt-in cloud backup, the thinning
   policy in §4.3 and a 15-second highlight after 30 days. (Recommended.)
4. **Consent sheet,** including "Write instead" and, on iOS 26+, "Keep my voice on my phone".
   (Recommended.)
5. **Evidence:**
   - weight equal to `sceneUseEvidenceWeight` (0.8);
   - at most one credit and one miss per concept per session;
   - **lapse needs corroboration** (two occasions) for proven-mastered concepts —
     superseded in wave 2 (8 December 2026) by hysteresis in the mastery rule itself;
   - optionally the same corroboration for `SceneJudge` (moot since wave 2).

   (Recommended. Without corroboration, a single spoken slip can lapse a freshly mastered
   concept, per §2.5's table.)
6. **Silent morphology is never counted from speech** (G5). Agreement and endings are proven
   and lost in writing. (Recommended; it follows D8's logic.)
7. **English fallbacks are never concept misses.** They become word and phrase targets.
   (Recommended.)
8. **Recap of 2–4 items,** always opening with something that went well. (Recommended.)
   No live errors is the owner's decision already, not a question.
9. **Telemetry:** a weekly `speak_style` event with bucketed style features? (Recommended:
   no at beta. The session events in SE-13 are enough.)
10. **Kiri memory from journals.** May Kiri extract facts ("trip to Lyon in May") from journal
    transcripts? It would need a separate opt-in and FE-17's facts-only interface.
    (Recommended: opt-in, facts only, extracted on the device's request at session end and
    never stored server-side.)
11. **Phrase-demand queue for authoring:** aggregated counts of suggested target phrases
    (≤ 4 words, ≥ 20 distinct learners, never English spans or sentences). (Recommended.)
12. **No live transcript on screen.** The owner ruled out meanings for the target language
    learners speak. This design also hides the transcript itself, because the recogniser's
    own mistakes would read as live correction. The transcript appears after the session, in
    the recap and Your voice. (Recommended.)
13. **Session shape:**
    - soft 5-minute ring, hard cap 10 minutes;
    - swipe ends the session;
    - "Keep talking" on the recap for 2 minutes.

    (Recommended.)
14. **Paid feature after the trial,** with a daily cap of 5 sessions. (Recommended.)
15. **Security now:** rotate the Gemini key behind `gemini-live-token` and move to ephemeral
    tokens or retire it. (Recommended, urgent if the inference in §0 holds.)
16. **Speak tab:** the speaking engine replaces `SpeakView`'s free-speech mode and
    `recordSpeakFeedback`'s untested "strong concept" hits. (Recommended.)
17. **Journal placement belongs to the feed's adaptive card mix and the learner's daily
    sequence.** The speaking engine supplies the `journal` card type, its prompt and its
    learning value, and does not set its own cadence beyond a ceiling of one unprompted
    offer a day. (Recommended, to avoid two owners of feed order.)

---

## 10. Sources (checked 7 December 2026)

- **Deepgram:**
  - [Multilingual code switching](https://developers.deepgram.com/docs/multilingual-code-switching)
    (`language=multi`, per-word `language`, `endpointing=100`, Flux `flux-general-multi`);
  - [Models and languages overview](https://developers.deepgram.com/docs/models-languages-overview)
    (the code-switching language set);
  - [Pricing](https://deepgram.com/pricing) (Nova-3 multilingual $0.0058 / $0.0050 per
    minute; Flux multilingual $0.0078 / $0.0068);
  - [Token-based authentication](https://developers.deepgram.com/guides/fundamentals/token-based-authentication)
    (`/v1/auth/grant`, 30 s default, 3,600 s maximum, valid while the WebSocket opens);
  - [Model Improvement Partnership Program](https://developers.deepgram.com/docs/the-deepgram-model-improvement-partnership-program)
    (`mip_opt_out=true`; retention only for processing).
- **AssemblyAI:**
  - [Multilingual streaming](https://www.assemblyai.com/docs/universal-streaming/multilingual-transcription)
    (32 languages, mid-sentence code-switching, per-turn `language_code` and
    `language_confidence`);
  - [Pricing](https://www.assemblyai.com/pricing) ($0.30 / $0.45 per hour; billed by session
    time);
  - [Data retention FAQ](https://www.assemblyai.com/docs/faq/how-long-is-my-data-stored)
    (zero retention for streaming when opted out).
- **Google Gemini:**
  - [Pricing](https://aistudio.google.com/docs/pricing) (Live models $0.005/min audio in;
    `gemini-3.5-transcribe-live` $0.005 + $0.004 per minute; `gemini-3-flash-preview`
    $0.50 / $3.00; `gemini-3.1-flash-lite` $0.25 / $1.50; paid-tier data not used to improve
    products);
  - [Live API](https://aistudio.google.com/docs/live-api) (ephemeral tokens recommended;
    audio output);
  - [Live transcription](https://ai.google.dev/gemini-api/docs/live-api/live-transcribe)
    (automatic language identification with code-switching, no documented language field,
    utterance-level timestamps, 10-minute sessions, `auth_tokens.create`).
- **OpenAI:**
  - [Pricing](https://developers.openai.com/api/docs/pricing) (`gpt-live-transcribe` $0.017
    per minute; `gpt-4o-mini-transcribe` $0.003; realtime audio tokens);
  - [Realtime transcription](https://developers.openai.com/api/docs/guides/realtime-transcription)
    (`languages` list; "doesn't return detected-language predictions"; client-side VAD;
    client secrets);
  - [Your data](https://developers.openai.com/api/docs/guides/your-data) (no training by
    default; 30-day abuse logs; `/v1/realtime` eligible for zero data retention).
- **Microsoft Azure:**
  - [Language identification](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-identification)
    (up to 10 candidates for continuous LID; no switching within a sentence; SDK list;
    overlap billing);
  - [Speech pricing](https://azure.microsoft.com/en-us/pricing/details/speech/) (continuous
    LID is an add-on; 5 free hours);
  - the $1.00/h standard rate as verified in `pronunciation-scoring-design.md` §9.
- **Apple** developer documentation (JSON): `SpeechAnalyzer` and `SpeechTranscriber`
  (iOS 26.0+; one input sequence per analyzer; transcriber instances can share engines).
- **Supabase:** [Pricing](https://supabase.com/pricing) (Pro: 100 GB storage then $0.0213
  per GB; 250 GB egress then $0.09; 2M function invocations then $2 per 1M).
- **Repository** (read in this session):
  - `Services/SceneJudge.swift`, `MasteryRule.swift`, `FeedProving.swift`,
    `ConverseService.swift`, `SpeechToText.swift`, `VoiceRecorder.swift`, `TalkScreens.swift`,
    `TalkSupport.swift`, `SpeakFeedbackService.swift`, `Tuning.swift`;
  - `Models/SpeakFeedback.swift`, `ConceptTaxonomy.swift`, `TargetLanguageConfig.swift`;
  - `Views/SpeakView.swift`, `ConverseView.swift`;
  - `State/AppStore.swift` (`recordConceptAnswer`, `recordProductiveUse`,
    `recordSpeakFeedback`, `recordSpeakingEvidence`);
  - `expo/hooks/useGeminiLive.ts` (the `gemini-live-token` flow);
  - `docs/backend-clip-pool.md` (deployed functions `converse`, `gemini-converse` and
    `gemini-live-token`, not in the repository).

---

## 11. One journal path (owner, 8 December 2026)

**This section replaces** the journal's routing in §1.3–§1.4 and Appendix W2 ("Routing and
modes", "Record, then recap"). The rest of the design (bridges, analysis, guards, evidence,
recap card, storage) is unchanged. The owner's direction: "it literally just needs to be written
to a transcript, and then an llm follows that transcript and identifies the gap or the part that
is spoken in native language … why are we over complicating this."

### 11.1 The path

Speech → transcript → the LLM span detector (`speak-assist` `segment`, `CodeSwitchSpanDetector`)
finds the native-language parts and the gaps → the analysis. It is the same in every language.
The detector is **always** asked, over the whole transcript, and runs **as the session goes**:
each complete sentence is sent once (`SpanDetectionParser.incrementalRequests`), and the spans
found during the session are passed to the final pass (`known`, `sentThrough`) so nothing is
sent twice. Per-word language tags, where a recogniser gives them, are only a hint that makes the
live bridge faster; the LLM's spans outrank them. Language ID over the words stays only as the
fallback when the detector cannot answer (offline).

### 11.2 One per-language choice: which recogniser writes the transcript

`CONFIG.speak.routing.recognisers` (served by `speak-route`, routing table version 2; mirrored by
`SpeakRoutingTable` and pinned by `routing_v1.json`) maps each target language to one tier:

| Tier | What writes the transcript | Live bridges | Languages now |
|---|---|---|---|
| **liveTagged** | Live, per-word language tags (Deepgram Nova-3 `multi`, the 10-language code-switching set) | Yes, when the learner's language is liveTagged too. Any other pair (French for a Mandarin speaker) runs as liveTarget | en, es, fr, de, hi, ru, pt, ja, it, nl |
| **liveTarget** | Live, target language only | No: native spans come from the transcript as it grows | **sw** |
| **chunked** | Okiri's speech worker, chunk by chunk during the session (`speak-transcribe`, §11.3) | No | ln, ht, ig (until live hosting exists) |

Kiri calls and scenarios: ElevenLabs Agents where it accepts the language; otherwise the own
pipeline where the speech worker serves the language (chunked); otherwise unavailable. Moving a
language between tiers is a config change, with no release.

### 11.3 Chunked transcription during the session (`speak-transcribe`)

It replaces "record, then recap". The phone cuts the audio while the learner speaks
(`SpeakChunkPlanner`: at the first pause of ≥ 0.3 s once a chunk holds 15 s, never under 10 s,
never over 20 s, else at the quietest stretch; all in `Tuning.speakTranscribe*`) and uploads each
chunk at once. The server hands each chunk to the worker's captioning as it arrives, so the words,
the native spans and the analysis are ready almost as soon as the learner stops.

The contract (`_shared/speak_transcribe.ts`, fixture `speak/transcribe_v1.json`, Swift types in
`Models/SpeakSession.swift`):
- **chunk:** multipart `{v, sessionId, seq, language, consent, start, end, file}` → 202
  `{status: "accepted", duplicate: false}`;
- **idempotent re-send:** the same `(sessionId, seq)` with the same bytes (SHA-256) → 200
  `{duplicate: true}` with no second worker job; other bytes for that seq → 409;
- **poll:** JSON `{v, op: "poll", sessionId, seqs}` → each chunk's status, and its words when done
  (chunk-relative times; `SpeakChunkMerger` shifts them by `start` and re-indexes);
- **done:** JSON `{v, op: "done", sessionId, lastSeq, seqs?}` → the same status plus `missing`, the
  seqs up to `lastSeq` never received. The phone re-sends those; a chunk that fails
  `Tuning.speakTranscribeMaxSendAttempts` times becomes a gap, never a wait.

The store (`backend/migrations/0017_speak_transcribe.sql`, **for review, not applied**) keeps job
ids, byte digests and times per (learner, session), never audio or words; rows are pruned after
the session's 1-hour TTL. The phone side is pure (`SpeakChunkPlanner`, `SpeakChunkMerger`,
`SpeakTranscribeLedger`) behind a thin `SpeakTranscribeTransport`.

**Limits are a safety cap only** (`CONFIG.speak.transcribe`): counted per **session** (the first
chunk of a new session id), never per chunk or poll; 30 sessions a day and 10 a minute per
learner; a session of at most 600 s, 120 chunks, 30 s and 2 MB per chunk. This supersedes the
daily cap of 5 in §9 item 14 for this endpoint (a product limit, if any, belongs to the
entitlement, not to transcription).

### 11.4 Live recognisers by language (checked 8 December 2026)

[V] = read in the vendor's documentation on 8 December 2026; [I] = inferred.

| Language (wave) | Tier | Live options | Why |
|---|---|---|---|
| French, Spanish, English, Portuguese, German, Italian (A–B); Dutch (C) | liveTagged | Deepgram Nova-3 `multi`: per-word `language` in streaming [V]; all in the 10-language `multi` set [V] | Unchanged |
| **Swahili (A)** | **liveTarget** | **Deepgram Nova-3 `sw`**: in Nova-3's monolingual list [V]; Nova-3 runs "in batch or streaming" [V], `sw` streaming not stated per language [I]; words carry times and confidence as every Deepgram result does [I]. Alternatives: Azure `sw-KE` and `sw-TZ` real-time [V]; AWS Transcribe `sw-KE`/`TZ`/`UG`/`RW`/`BI` streaming (not in 5 regions) [V]; ElevenLabs Scribe v3 Live "90+ languages", pointing to the same list as batch, where Swahili is "High accuracy" [V], realtime Swahili not stated [I]. Not: Deepgram's 55-language multilingual set (no Swahili) [V]; AssemblyAI streaming (32 languages, no Swahili) [V]; Google Chirp 3 (streams, but no word timestamps or word confidence in streaming [V], which the guards need, §1.2) | A suitable live recogniser exists, so Swahili leaves the worker. Deepgram first: the same client and grant token as liveTagged with `language=sw`; SE-0 confirms `sw` streaming and measures WER, with Azure `sw-KE` as the fallback |
| Lingala (A, pilot) | chunked | None live: not on Deepgram, AssemblyAI or AWS [V]; Azure only through LLM Speech (batch) [V]; Google lists `ln-CD` on `chirp`/`chirp_2` [V], streaming not checked [I]; Scribe lists Lingala (batch, no accuracy bucket) [V] | Own worker until hosting |
| Haitian Creole (B) | chunked | **AWS Transcribe `ht-HT` streaming** [V] (not in 5 regions); nothing else live: not Deepgram, AssemblyAI, Google or Scribe [V]; Azure LLM Speech batch only [V] | Kept in chunked per the owner's decision; AWS is a possible liveTarget (§11.6) |
| Igbo (priority) | chunked | Google `ig-NG` on `chirp_2` [V], streaming not checked [I]; Scribe lists Igbo at 25–50% WER (batch) [V]; Azure LLM Speech batch only [V]; not on Deepgram, AssemblyAI or AWS [V] | Own worker until hosting |
| Turkish, Polish, Indonesian, Vietnamese (C) | none yet | Deepgram Nova-3 monolingual lists all four, and its 55-language multilingual set includes them [V] | Not routed for the journal yet; each can join liveTarget (or liveTagged once the 55-language set is measured) by config |

Sources: Deepgram [models and languages](https://developers.deepgram.com/docs/models-languages-overview),
[code switching](https://developers.deepgram.com/docs/multilingual-code-switching); ElevenLabs
[speech to text](https://elevenlabs.io/docs/overview/capabilities/speech-to-text),
[models](https://elevenlabs.io/docs/overview/models),
[realtime language options](https://elevenlabs.io/docs/eleven-api/guides/how-to/speech-to-text/realtime/language-options),
[Scribe v3](https://elevenlabs.io/blog/scribe-v3); AssemblyAI
[multilingual streaming](https://www.assemblyai.com/docs/universal-streaming/multilingual-transcription);
Google [Speech-to-Text languages](https://docs.cloud.google.com/speech-to-text/docs/languages),
[Chirp 3](https://docs.cloud.google.com/speech-to-text/docs/models/chirp-3); Azure
[language support](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support?tabs=stt);
AWS [Transcribe languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html).

### 11.5 What was removed

- The route `recordThenRecap` and the separate record-then-recap branch; `ownPipelineLive` is now
  `ownPipeline`, the one path.
- The recognisers `providerStreaming`, `workerLive` and `workerBatch`, and the table lists
  `codeSwitchStreamingLanguages`, `workerLiveLanguages` and `workerBatchLanguages` (now the one
  `recognisers` map).
- `speak-recap` and `_shared/speak_recap.ts`, its poll tickets (HMAC over learner and job: the
  store replaces them), `CONFIG.speak.recap`, `recap_job_v1.json`, `SpeakRecapJobStatus` and
  `SpeakRecapSubmit`. All renamed to **speak-transcribe** (`_shared/speak_transcribe.ts`,
  `CONFIG.speak.transcribe`, `transcribe_v1.json`, `SpeakTranscribe*`). "Recap" now means only
  the recap card.
- The segmenter's "ask the LLM only when something is undecided" rule.
- The per-recording limits (4 a minute, 10 a day, counted per upload).

### 11.6 Still open for the owner

1. **Haitian Creole live?** AWS Transcribe streams `ht-HT`. Moving it to liveTarget is one config
   line, but adds a vendor and its accuracy is unmeasured. (Recommended: keep chunked until SE-0
   measures it against the worker on the CMU set.)
2. **Widen liveTagged?** Deepgram now says Nova-3 multilingual covers 55 languages, including zh
   and hi, which would give live bridges to pairs like French for a Mandarin speaker. The `multi`
   option is still described with the 10. (Recommended: keep the 10 until SE-0 measures one new pair.)
3. **Wave C journal:** route Turkish, Polish, Indonesian and Vietnamese as liveTarget now, or wait
   for their launch. (Recommended: at their launch.)
4. **Apply migration 0017** (speak-transcribe's store) when the chunked tier goes live.

---

## Appendix W2. Wave 2 foundations, as landed (8 December 2026)

Built for review; nothing deployed. It implements SE-0's contracts, SE-1's pure parts, SE-5's
parser and guards, SE-6's evidence booking, the live-call routing and Kiri's language ramp, with
the pass 3 decisions of 8 December 2026 folded in (switches are word, phrase or grammar targets;
code-switch detection for any language over the transcript; routing by language; two speaking
modes; the own pipeline for Lingala, Haitian Creole and Igbo as record, then recap).

**Contracts (SE-0).** `backend/supabase/functions/tests/fixtures/speak/` holds
`session_v1.json`, `assist_v1.json` (bridge and LLM span detection), `analysis_v1.json`,
`recap_v1.json`, `routing_v1.json` (table, cases and the two modes) and `recap_job_v1.json` (now
`transcribe_v1.json`, §11).
Byte-identical copies sit in `ios/OkiriTests/Fixtures/speak/` (the backend suite
compares the bytes). Device types: `Models/SpeakSession.swift`. Backend checkers:
`_shared/speak_contract.ts`. Departures from §2.2: fallbacks are `switches` with
`kind: word | phrase | grammar`, `conceptId` (required for grammar) and `asked` ("how do I say");
the analysis may carry display-only `pronunciationNotes` for calls (never evidence, D8); a call
session carries `turns` (agent turns are context only).

**SE-1.** `Services/CodeSwitchSegmenter.swift`: evidence from LLM span detection (the
`CodeSwitchSpanDetector` interface; spans count only when they echo the transcript), then the
recogniser's tags when it code-switches, then language ID over the words
(`TranscriptLanguageID`: character n-gram models and word lists built from frequency data the
caller supplies). The §1.5 rules follow (islands, fillers, names, loanwords, the silence end).
Tested on Swahili with English mixed in from a monolingual transcript, and on a synthetic pair.
`Services/BridgePicker.swift`: the coverage pick, `replaceBefore` clamping, the display and the
request context. `AssistScheduler` and `LiveTranscript` are not built yet.

**SE-5 and SE-6.** `Services/PhoneticKey.swift` (per-language plug-in by `tokenizerId`; French
rules, identity elsewhere), `Services/SpeakAnalysisParser.swift`,
`Services/SpeechEvidenceGuard.swift` (G1–G11 plus the taxonomy's never-evidence kinds) and
`Services/SpeakEvidence.swift` (`SpeakMatchFinder`, `SpeakEvidencePlanner`, the per-language
`SpeakEvidenceLedger` with pending lapses and word, phrase and concept-need targets, and
`AppStore.recordSpeakSession`). `Tuning.speakEvidenceWeight` is defined as
`sceneUseEvidenceWeight`. The streak counts a session of at least `speakMinSecondsForRecap`
(§2.5); §1.8's "the day counts" for shorter sessions was not followed.

**Routing and modes** (routing replaced by §11). `CONFIG.speak.routing` is the source of truth, served by `speak-route`;
`Services/SpeakRouting.swift` and `_shared/speak_route.ts` resolve identically (pinned by the
fixture). The phone holds no language list: with no table, nothing is routed. The journal goes
live with bridges only when the recogniser code-switches between both languages of the pair,
live without bridges when it covers only the target, else through the worker. The two modes are
`SpeakCallModeRules.coach` and `.inCharacter` (mirrored in `CONFIG.speak.modes`, with the
standard guardrails of 8 December 2026, night); `SpeakCallConfig.make` assembles a call.
`Services/KiriLanguageRamp.swift`: the level sets a band, evidence (proven phrases, productive
concepts, recent target share) moves Kiri inside it, target-only past
`kiriRampTargetOnlyAt` with hysteresis and a one-time announcement.

**Record, then recap** (removed: replaced by chunked transcription during the session,
`speak-transcribe`, §11.3). `speak-recap` (`_shared/speak_recap.ts`) took the recording, handed it
to the speech worker's `/v1/captions/jobs/upload` as `learner_speech` (kept only with training
consent) and returned a learner-bound, expiring ticket; polling it returned the words in the
session shape (target-tagged, final, heard text for corrected words, one sentence per caption
segment). Secrets: `OKIRI_SPEECH_URL`, `OKIRI_SPEECH_TOKEN`. `speech-worker/config/worker.toml`
gained the `hat` and `ibo` adapters.

**Gates (SE-14, asserted in `SpeakEvidenceTests`).** Recogniser noise alone never unmasters; a
30% true error rate on a mastered concept (fresh or long-held) lapses it within 3 sessions; the
productive-proof days match the mastery rule. All in French and `xx`.

## Continuous Speak local acceptance

Session 04 started at `3162ac1b2ebf324ad453920eabfc77051f870154`. The local replay uses the
ordinary Learn → Speak entry and a fixed `speak:d1` inventory item in the Feed Speak prompt card.
Both present `SpeakView` and pin the personal owner, target, native language, prompt, journal
activity, processing consent and capture identity before recording. The debug launch supplies
recognition and assist responses to the recorder and journal. The production route still selects
chunked or after-session recognition when live capture is unavailable.

| Evidence | Input and observed result |
| --- | --- |
| Journal controller and provider packet adapter | `providerReplayShowsPriorSentenceHintWhileNextSentenceContinues` sends `hard` as an interim word, finalizes `hardware`, then reconnects with an overlapping `hardware store` result and a duplicate final. The two sentences retain their ranges. The earlier bridge sends only `Hier je suis allé au` / `hardware store` / `pour réparer.` to the fixture assistant. `Ensuite je rentre.` enters while the response is pending. The ambiguous `und` word generates no hint. The display acknowledgement records `à la quincaillerie` once, at simulated session time 2.8 s and 1.6 s after the span ended. |
| Recognition and assist isolation | `SpeakJournalRecognitionTests` covers malformed packets, capture and reconnect generations, bounded size, unknown tags and settled prefixes. `liveMixedLanguageReplayClosesAndReopensUnderOriginalScope` exercises Spanish `ferretería` through French/English scoped detection. `pendingHintCannotReachNewTargetAfterContextSwitch`, `readyHintCrossingRenderCutoffGoesToRecapUnlessSuperseded` and `delayedReplyEnrichesTheOriginalArchiveAfterFinish` verify scope and range checks and recap-only responses. `provisionalRecognitionFallsBackOrCancelsWithoutLeavingLocalAudio` replaces wholly provisional text, retains the original file bytes on Stop and discards provisional audio on Cancel. |
| Private archive and analysis retry | `SpeakArchiveTests` interrupts close before and after moving sealed audio. A new archive instance reopens the same key with identical recording bytes, timestamps and shown-hint provenance, then completes retry against the saved payload. Unsealed inputs stay hidden and are purged. A tombstone survives reopening and prevents late analysis from returning the entry. Foreign owners, wrong targets or generations, revoked consent, cancellation and deletion all block the relevant delivery. |
| Personal evidence consumer | `SpeakJournalEvidenceTests` submits an echo of `à la quincaillerie` for practice need, then submits later unaided use as independent French credit on its original day. A repeated delivery leaves one booking. Reopening with revoked consent, a changed assignment or an unrelated owner leaves the ledger empty. An authorized replay of that archived session creates one practice need and zero productive proof for the echo. |
| Local backend handlers | Deno 2.3.7 ran 24 checks for assist, the speaking contract, transcription and analysis. The fixtures validate response shape and scope, and prevent a wrong owner, absent consent or exhausted cap from reaching the assistant or analyzer. |

Swift 6.2 on Linux passed 32 focused checks and 70 adjacent checks from the same compiled suite.
On this runner, `jsr.io` was unavailable. The Deno run used an import map for `@std/assert`
1.0.13 and `@std/internal` pointing to their upstream source at
`b3a2c2a2623db6b9ce833d79fbbb18e90722c269`.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --filter 'SpeakJournal|SpeakArchive|BridgePicker' --jobs 3
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --filter 'SpeakHintScheduler|SpeakEvidence|SpeakTranscribe|SpeakRouting|CodeSwitchSegmenter|TalkScreen' --jobs 3
cd backend/supabase/functions
deno test --no-lock --allow-read tests/speak_assist_test.ts tests/speak_contract_test.ts tests/speak_transcribe_test.ts tests/speak_analyze_test.ts
```

On a Mac with Xcode and an available iOS Simulator, set `SIMULATOR_UDID` to that device and run
both selectors from the repository root. The Linux run parsed the native files and exercised the
controller, file bytes and fixtures. The two selectors still require native execution.

```sh
xcodebuild test -project ios/Okiri.xcodeproj -scheme Okiri \
  -destination "platform=iOS Simulator,id=$SIMULATOR_UDID" CODE_SIGNING_ALLOWED=NO \
  -parallel-testing-enabled NO \
  -only-testing:OkiriUITests/SpeakJournalUITests/testLiveHintFromFeedAndLearnWhileSpeaking \
  -only-testing:OkiriUITests/SpeakArchiveUITests/testPrivateJournalReopensPlaysAndStaysDeletedAfterRelaunch
```

Actual microphone capture and provider-generated hints need an iPhone and an authorized live
recognition and assist configuration. Speak through a completed mixed-language sentence, keep
talking through the live hint, then stop and listen to the reopened archive recording. Verify
audible playback on the device separately from the file and playback-control checks. The local
evidence fixtures exercise the branch's personal ledger. A combined durable learner-store
handoff remains a separate integration check.
