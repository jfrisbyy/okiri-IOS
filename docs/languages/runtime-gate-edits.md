# Runtime gate: edits for the integrator (session 7, 9 December 2026)

Hot files are not edited by the language sessions (plan §10.2 item 4). This page lists the one-line
edits that close runtime-gate checks the acceptance suite reports (`docs/languages/STANDARD.md`
§4.2), with the evidence read today. Nothing here makes a language learnable: every language
listed stays behind the gate until R1–R7 are all green and the owner moves it.

## R5 speech recognition: routes for `gl` (Galician) and `af` (Afrikaans)

**What the suite checks.** R5 passes when the code has a route in `CONFIG.speak.routing`: either in
`agentLanguages` (ElevenLabs Agents, calls and scenarios) or in `recognisers` (the transcript
recogniser for Speak sessions: `liveTagged`, `liveTarget` or `chunked`).

**Providers that serve the two languages** (pages read 2026-12-09 by the session's fetcher; a
provider "lists" a language, it does not promise quality, STANDARD §4.3):

| Provider | Galician | Afrikaans | Mode | Source |
|---|---|---|---|---|
| Meta MMS (the speech worker's model family, `docs/omnilingual-vs-mms.md`) | `glg` ASR ✔ | `afr` ASR ✔ | batch and chunked | huggingface.co/facebook/mms-1b-all; dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html [V] |
| Meta Omnilingual ASR | `glg_Latn` | `afr_Latn` | batch and chunked | github.com/facebookresearch/omnilingual-asr, `src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py` [V] |
| Deepgram Nova-3 | `gl` (monolingual list) | `af`, `af-ZA` (monolingual and multilingual lists) | "batch or streaming"; no per-language streaming column | developers.deepgram.com/docs/models-languages-overview [V] |
| AWS Transcribe | `gl-ES` batch, streaming | `af-ZA` batch, streaming | both | docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html [V] |
| Azure Speech | `gl-ES` real-time, batch | `af-ZA` real-time, batch | both | learn.microsoft.com/…/speech-service/language-support?tabs=stt [V] |
| Google Speech-to-Text | `gl-ES` chirp, chirp_2, chirp_3 | `af-ZA` chirp, chirp_2, chirp_3 | streaming not verified | docs.cloud.google.com/speech-to-text/docs/languages [V] |
| ElevenLabs Scribe (batch) | `glg`, "Excellent (≤ 5 % WER)" | `afr`, "Good (> 10 % to ≤ 20 % WER)" | batch; realtime list does not name either | elevenlabs.io/docs/overview/capabilities/speech-to-text [V]; …/realtime/language-options [V] |
| ElevenLabs Agents | not named | not named | the page says "31 languages" without listing them | elevenlabs.io/docs/agents-platform/customization/language [V] |

**Recommended route: `chunked` for both**, the same tier as `ln`, `ht` and `ig`: the speech worker
(MMS / Omnilingual) serves both languages, and nothing else in the routing table needs a new
vendor client. Deepgram Nova-3 (`liveTarget`, as Swahili) is the live option when a Speak session
for these languages needs it; AWS and Azure are the fallbacks. Neither language joins
`agentLanguages` until an ElevenLabs test agent accepts it (the 8 December method).

**The edit** (`backend/supabase/functions/_shared/config.ts`, `CONFIG.speak.routing`; one hunk):

```ts
      /** Bumped on any change; the phone keeps the last table it saw. */
      version: 3,
      …
      recognisers: {
        en: "liveTagged", es: "liveTagged", fr: "liveTagged", de: "liveTagged", hi: "liveTagged", ru: "liveTagged",
        pt: "liveTagged", ja: "liveTagged", it: "liveTagged", nl: "liveTagged",
        sw: "liveTarget",
        ln: "chunked", ht: "chunked", ig: "chunked",
        gl: "chunked", af: "chunked",   // MMS glg/afr; Deepgram Nova-3 gl/af is the live option (docs/languages/runtime-gate-edits.md)
      } as Record<string, "liveTagged" | "liveTarget" | "chunked">,
```

Tests: `backend/supabase/functions/tests/fixtures/speak/routing_v1.json` holds a copy of the table
(`"version": 2` and the `recognisers` map) that `tests/speak_contract_test.ts` asserts equals
`CONFIG.speak.routing`; add the two rows and bump the version there in the same change, and the
phone fixture mirrored from it (`ios/OkiriTests` speak fixtures, if `sync_feed_fixtures.py` or the
fixture sync covers `speak/`). After the
edit, `python3 ios/tools/languages/acceptance.py --lang gl af` shows R5 pass.

## R6 content seeds: a third Danish channel (done, not a hot file)

`backend/seed/content_seeds/channels.json` gained **DR P3** (`@DRP3`, broadcaster, main audience):
the page title was read at youtube.com/@DRP3 on 9 December 2026 (YouTube serves the fetcher no
page body, so no video title or subscriber count was seen there); vidIQ showed 115K subscribers
the same day. Candidates checked and not used: `@drultra` (DR Ultra, 247K on vidIQ, DR's channel for
children and young people, so a per-video made-for-kids question; could be a second `kids`
candidate), `@tv2echo` (exists; no page body), `@drskole` (schools); `@DRNyheder`, `@tv2nyhederne`,
`@TV2Danmark`, `@DRKoncerthuset`, `@DRNyhederTV` return 404, and `@DRTV` and `@dr` are unrelated
channels. The seed is a candidate only: the per-video checks still decide.

## What stays open on the runtime gate (unchanged)

- **R3 lexicon** (all 44): licensed lists loaded through `seed_lexicon.sh` (session 4; the build
  scripts are Codex package C1).
- **R7 proving content** (all but fr): concept content or a starter set (Codex package C2).
- **R4 TTS:** ht, pcm, tw, kea are not on the ElevenLabs Eleven v4 list.
- **R5:** the 13 langs-b languages without a route (sk, hr, el, ko, zh, ar, ms, ceb, jam, pcm, tw,
  kea, am) need the same provider check as above before a route is written.
- **R1–R2 wiring** for langs-b waits for the script line and the target-pack design (roadmap §10.2
  item 5).
