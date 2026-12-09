# French voice transport qualification

This branch starts at S03 `c1091dd0b3fd1ecae2819e9332a0707dbfad85f7`. It takes the
Speak packet, timeline, hint and assist boundaries from S04
`8c241541fe4bfc5d05d1558b40baee11d7e88b55`. The route exercise uses a nonpersonal
generated audio sample and a loopback endpoint. It requires no provider account.

## Routes on the pinned inputs

| Route | Request and response | First live gate |
| --- | --- | --- |
| Talk typed, or a recorded push-to-talk turn | `ConverseView` sends recorded audio to `stt-proxy`, whose signed-in, consent-gated request forwards to ElevenLabs Scribe. The committed or typed turn goes through `ConverseService` and moderated `llm-proxy` to OpenRouter. `NaturalVoice` can play ElevenLabs audio from `tts-proxy` or use the device voice. | The hosted proxies need their configured secrets and consent. Typed and recorded-turn recovery are separate from the live call. |
| Talk live with Okiri turn taking | `TalkLiveSession` asks the injected `TalkProviderAdapter` to issue a ticket and connect. `TalkProviderInput` feeds `TalkFrenchRecognition`, then `TalkTurnPolicy` commits the turn. `ConverseReplyWorker` consumes approved dialogue and playable audio. The existing proxy contracts return a complete moderated JSON reply and then a complete private MP3. | S03 supplied the connection only in debug replay. Neither pin contains a French Agent ticket endpoint or a deployed Deepgram grant issuer. A Talk ticket alone cannot open capture. |
| Speak live | `speak-route` returns the French `liveTagged` configuration. Nova-3 word tags and final segments settle a sentence in the journal timeline. `CodeSwitchSegmenter` and `SpeakHintScheduler` send bounded context to `speak-assist`, where signed-in access, consent and service limits apply before the provider. `BridgePicker` selects the fitting fragment. A render acknowledgement supplies display evidence. | S04 has a real assist handler and a packet replay. The live streaming flag is false and no grant issuer exists in either pin. |
| Speak after-session and worker chunked | French uses the file-backed `stt-proxy` path when live recognition is unavailable. `speak-transcribe` accepts the configured `ln`, `ht` and `ig` chunked tiers, then polls the worker's caption jobs. The worker's `/v1/asr/ws` uses its own service bearer and PCM16 message format. | The worker's live endpoint serves its own recognition contract. `store=false` prevents training-media retention on the chunk path. The worker returns and stores a job result under its job contract. |

`DeepgramStreamingClient` now sends short-lived bearer grants to the fixed
`wss://api.deepgram.com/v1/listen` URL with Nova-3, linear16 and `mip_opt_out=true`.
`FrenchVoiceCaptureBindings` connects that socket to the existing Talk capture and
Speak journal inputs. Each physical capture needs a fresh scoped grant. Reconnect
starts with a new stream identity and the caller's session-relative audio offset.
After a failed capture, a fresh attempt needs explicit caller input. The grant issuer still needs an
approved server-side policy and a Deepgram account authorized for this use. The
public API contract specifies a short-lived provider bearer. Learner, consent and
capture checks remain Okiri's responsibility.

- Wire references for the provider [Listen client](https://github.com/deepgram/deepgram-python-sdk/blob/6849251fdeeba1467ad0397a0078d314a01d3578/src/deepgram/listen/v1/client.py), [Results schema](https://github.com/deepgram/deepgram-python-sdk/blob/6849251fdeeba1467ad0397a0078d314a01d3578/src/deepgram/listen/v1/types/listen_v1results.py), and [short-lived grant endpoint](https://github.com/deepgram/deepgram-python-sdk/blob/6849251fdeeba1467ad0397a0078d314a01d3578/src/deepgram/auth/v1/tokens/raw_client.py).

`TalkScopedProxy` requires an explicit checked `allow` verdict before synthesis and
marks the private synthesis request for consent checks. The dialogue, reply audio and
Speak assist clients pin the original account and recheck scope before dispatch and
after the result. Redirects are refused and local HTTP caching is disabled. The TTS
proxy's legacy response is no-store. The provider's handling of audio on an authorized
account needs separate verification.

## Reproduce locally

From the repository root on Linux with Docker, Swift 6.2's container image,
Python 3, curl and ffmpeg installed, run the qualification command.

```sh
ios/tools/voice-provider/qualify.sh
```

The fixture binds only to IPv4 loopback and uses generated PCM and MP3. The script
validates that ffmpeg can decode the exact reply clip. Its console receipt includes
counts and durations. It omits request bodies, response text, audio and bearer values.

The client uses `DispatchTime.uptimeNanoseconds`. Talk starts timing when it
enqueues the last PCM frame, before `CloseStream`. Speak starts when the earlier
mixed-language span settles. The playback marker comes from a test sink that
receives the exact verified MP3. The display marker comes from the real scheduler
and a test render acknowledgement. The server records independent monotonic
intervals per fixture handler. The percentiles use nearest rank. These are replay
measurements with a real local socket and HTTP exchange.

The fault cases interrupt a socket before a final, reconnect to a new stream with
one accepted final, and withhold terminal metadata until finalization times out.
The late recognition and suspended HTTP assist cases revoke consent before
releasing the result. Both discard the late answer. An interrupted dialogue
response and an unchecked moderation verdict both stop before synthesis.

## Observed loopback receipt

The command exited 0 on Linux x86-64 with Swift 6.2.4 and FFmpeg 7.1.5.
All 118 Swift checks passed in 13 suites. Client timings are milliseconds.

| Client interval | Samples | Misses | p50 | p95 |
| --- | ---: | ---: | ---: | ---: |
| End of Talk turn to first complete MP3 | 12 | 0 | 96.664 | 104.437 |
| End of Talk turn to test playback sink acknowledgement | 12 | 0 | 96.677 | 104.753 |
| Settled Speak span to assist response | 12 | 0 | 38.783 | 116.005 |
| Settled Speak span to test render acknowledgement | 12 | 0 | 38.869 | 118.080 |

The fixture server timed these handler intervals separately in milliseconds.
The Speak bridge fixture pauses briefly to allow another PCM frame to arrive.

| Server interval | Samples | p50 | p95 |
| --- | ---: | ---: | ---: |
| Talk close request to final Results and metadata sent | 12 | 0.085 | 0.470 |
| Talk dialogue handler to reply sent | 12 | 0.097 | 0.287 |
| Talk synthesis handler to MP3 sent | 12 | 0.093 | 1.011 |
| Speak audio frame accepted to Results sent | 24 | 0.135 | 3.032 |
| Speak bridge handler to reply sent | 12 | 35.344 | 113.950 |

Additional checks ran on this checkout. Deno 2.3.7 passed 57 cases using the upstream
assertion module pinned to `b3a2c2a2623db6b9ce833d79fbbb18e90722c269` because `jsr.io`
was unavailable here. The speech worker passed 76 cases on Python 3.12 using its
installed development requirements, with one TestClient dependency deprecation warning.

```sh
(cd backend/supabase/functions && deno test --no-lock --allow-read \
  tests/speak_assist_test.ts tests/speak_contract_test.ts tests/speak_transcribe_test.ts \
  tests/ai_consent_test.ts tests/proxy_test.ts tests/tts_routing_test.ts)
(cd speech-worker && python -m pytest -q)
```

## Remaining native and provider acceptance

The qualification runner injects the provider-compatible WebSocket implementation on
Linux, where Foundation's `URLSessionWebSocketTask` rejects the WebSocket scheme.
The shipped socket uses Apple's URLSession. The native checks require a build with
the owner's host wiring and an approved route configuration.

1. With the native host wiring, an approved capture-grant issuer, approved French/English
   test speech and a scoped test account, run Talk on an iPhone. Check the grant, TLS
   WebSocket upgrade, final Results, terminal acknowledgement and first audible reply.
   Log device monotonic turn-end, first audio and audible-start markers separately from
   server time.
2. Speak while that reply plays. Verify barge-in stops the existing reply and the
   next turn commits once. Repeat on the built-in speaker and an approved headset
   with one route change. Disconnect once before final acknowledgement, reconnect
   with a fresh grant, and revoke consent during one pending response.
3. Open Speak, finish an English span within a French sentence, and keep speaking
   through the displayed French hint. Record span-settled, assist response and
   presentation time. Confirm that the microphone stays active and that the hint
   appears only in its original authorized journal. If the grant is unavailable,
   verify the fallback and record the live attempt as unavailable.
