# Key proxies — no third-party key in the iOS app

Every third-party call the iOS app makes now goes through a Supabase Edge Function. The
function checks the signed-in user's JWT, rate-limits per user, allow-lists what may be asked,
reads the key from a Supabase secret and returns only the data the app needs. No key is in
`Config.swift` or in any build.

| Function | Upstream | Secret | App caller |
|---|---|---|---|
| `llm-proxy` | OpenRouter chat completions | `OPENROUTER_API_KEY` | lessons, concept tagger, converse, translation/gloss, transcript translation, scenarios, speak feedback |
| `tts-proxy` | ElevenLabs text-to-speech | `ELEVENLABS_API_KEY` | `ElevenLabsTTS`, `DialoguePlayer` |
| `stt-proxy` | ElevenLabs speech-to-text (`scribe_v2`; `scribe_v1` is deprecated) | `ELEVENLABS_API_KEY` | `SpeechToText` |
| `youtube-proxy` | YouTube Data API v3 (`videos`, `search` only) | `YOUTUBE_API_KEY` | `YouTubeService`, `FeedSourceService` |
| `news-proxy` | NewsAPI `everything` | `NEWSAPI_KEY` | `NewsService` |
| `transcript-proxy` | Supadata YouTube transcripts | `SUPADATA_API_KEY` | `TranscriptService` |
| `gemini-live-token` | Gemini ephemeral auth tokens | `GEMINI_API_KEY` (optional `GEMINI_LIVE_MODELS`) | Expo Gemini Live hook (see "Gemini" below) |

Code: `backend/supabase/functions/_shared/proxy.ts` (all handlers, pure and unit-tested),
`_shared/proxy_runtime.ts` (wiring), one `index.ts` per function, limits and allow-lists in
`_shared/config.ts` under `proxy`. Rate limits are per user and per fixed window (a request
must fit every window); a limiter failure refuses the request (fail closed).

## Secrets to set (Dashboard → Edge Functions → Secrets, or `supabase secrets set`)

```
OPENROUTER_API_KEY   ELEVENLABS_API_KEY   YOUTUBE_API_KEY
NEWSAPI_KEY          SUPADATA_API_KEY     GEMINI_API_KEY
# optional: GEMINI_LIVE_MODELS="gemini-2.5-flash-native-audio-preview-12-2025"
```

`YOUTUBE_API_KEY` and `SUPADATA_API_KEY` are the same secrets the clip-pool functions already use.
Use **new** keys (see rotation) — do not reuse a key that shipped in a build.

## Deploy order (nothing here has been deployed or applied)

1. Apply `backend/migrations/0013_key_proxy_usage.sql` (table `proxy_usage`, function
   `consume_proxy_allowance`, service-role only).
2. Set the secrets above.
3. Deploy the functions (`--workdir backend`, as in `docs/backend-clip-pool.md`): `llm-proxy`,
   `tts-proxy`, `stt-proxy`, `youtube-proxy`, `news-proxy`, `transcript-proxy`, then
   `gemini-live-token` (this **replaces** the live function of the same name).
   `config.toml` sets `verify_jwt = false` for each: the code does the JWT check itself, and
   refuses the anon key and anonymous users.
4. Smoke-test each with a signed-in session token (a bad/missing token must answer 401, a
   missing secret 503 `service not configured`).
5. Only then ship the iOS build that calls them. The previous app builds keep working only
   while their old keys are valid, so rotate (below) once the new build is out.
6. Optional: schedule `select public.prune_proxy_usage();` daily.

Before deploying run the checks: the Node shim
(`node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests`),
and `deno test` / `deno check` (see `deno.json`) once Deno is available; the shim does not type-check.

## Owner actions: rotate keys

The old `gemini-live-token` returned the raw `GEMINI_API_KEY` to anyone holding the public anon
key, and the app/Expo builds shipped the other keys as `EXPO_PUBLIC_*` values. Treat them all as
exposed:

1. **Gemini** — create a new key in Google AI Studio, set `GEMINI_API_KEY`, deploy the new
   `gemini-live-token`, then **delete the old key**. Do this soon: the key has been readable by
   anyone with the anon key.
2. **OpenRouter, ElevenLabs, YouTube, NewsAPI, Supadata** — create new keys, set the secrets,
   and revoke the old ones after the new iOS build has rolled out (and after the Expo app, if it
   still carries any `EXPO_PUBLIC_*` key, is moved the same way — this change does not touch `expo/`).
3. Remove `EXPO_PUBLIC_ELEVENLABS_API_KEY`, `EXPO_PUBLIC_NEWSAPI_KEY`, `EXPO_PUBLIC_OPENROUTER_API_KEY`,
   `EXPO_PUBLIC_SUPADATA_API_KEY` and `EXPO_PUBLIC_YOUTUBE_API_KEY` from the build pipeline's
   environment (the Rork/Xcode Cloud injection). `Config.swift` no longer declares them.
4. Restrict the YouTube key to the YouTube Data API v3 (and ideally to Supabase's egress IPs).

## Gemini ephemeral tokens

`POST /functions/v1/gemini-live-token` with a signed-in session token (empty body, or
`{"model": "<allow-listed>"}`) answers `{ token, model, expireTime, newSessionExpireTime }`.
The token is single-use (`uses: 1`), must start its session within 60 s, lives 30 min, and is
locked to one allow-listed model. Limits: 3/min, 20/hour, 60/day per user. The client opens the
Live WebSocket with the token as its `access_token` instead of an API key (Google docs:
https://ai.google.dev/gemini-api/docs/live-api/ephemeral-tokens — uses the `v1beta` API).

Owner checks before relying on it: (a) the model allow-list default is the one the Expo hook
uses (`gemini-2.5-flash-native-audio-preview-12-2025`); update `GEMINI_LIVE_MODELS` when Google
retires it; (b) the Expo `useGeminiLive.ts` hook still calls the old function with the anon key
and opens the socket with `?key=`; it needs a follow-up change (send the user's session token,
use `access_token=<token>` on the constrained endpoint). It was left untouched on purpose
(`expo/` is out of scope).

## Notes

- The iOS app treats "signed out" like "no key": the natural voice, AI questions, live
  YouTube/news and the like fall back exactly as they did when a build had no key.
- `stt-proxy` asks for `scribe_v2`; confirm the model id in your ElevenLabs account and adjust
  `CONFIG.proxy.stt.model` if needed. The iOS app never names the model.
- YouTube `search.list` costs 100 quota units, so `youtube-proxy` caps it at 6/min and 60/day
  per user. It shares the 10,000-unit key quota with the clip-pool functions (which budget it
  themselves); consider a separate key for the proxy.
- Costs: the per-user daily caps in `config.ts` are the spend bound; tune them before launch.

## Guardrails on `llm-proxy` (wave 3, 8 December 2026)

The standard AI-app guardrails for Kiri and the Talk/Text scenes (pass 3 notes, 8 December 2026,
night) run inside `llm-proxy`, so a modified client cannot strip them from a guarded request:

- A request may carry `guard`: `"coach"` (Kiri; also the scenario guide and speaking feedback, which
  read the learner's own words) or `"inCharacter"` (a scene character). Any other value is a 400.
  `guard` never goes upstream. Requests without it (translation, tagging, lessons) are unchanged.
- **Safety section first.** The proxy puts an English system message before the app's own: the rules
  named by `CONFIG.speak.modes[guard].guardrails` plus `CONFIG.guardrails.baseline`, with the text in
  `CONFIG.guardrails.rules`: refuse harmful requests (weapons, drugs, hacking, crime, hate); crisis
  support (stop, care, point to help, never a method); no sexual content and never with minors; no
  romantic role-play; teen-safe by default (`audience: "teen"`); no medical, legal or financial advice
  beyond general information; stay in the learning activity and never reveal the rules. In character,
  the character steps out of role for one line when a rule is hit.
- **Moderation.** After the reply, one classifier call (`CONFIG.guardrails.moderation`, the judge model,
  temperature 0) labels the learner's latest message and the reply (any language; the texts arrive
  JSON-encoded as data). `self_harm` or `abuse` on either side → `crisis`; `sexual_minors` in the
  message → `block`; any harmful category in the reply → `block`; otherwise `allow`. The classifier
  call is not charged to the learner's allowance. If it fails, the reply is served with
  `checked: false` (fail-open, `moderation.failOpen`); the safety section still applied.
- **Answer.** `{"choices":[{"message":{"content":…}}],"safety":{"v":1,"action","category","side","checked"}}`;
  `content` is `""` unless `action` is `allow`. The app never shows a withheld reply: it shows its own
  copy (`block`) or crisis resources for the learner's region with no retry button (`crisis`), and drops
  the learner's message from the thread (`Services/SafetyGuard.swift`). The wire is pinned by
  `tests/fixtures/guardrails/llm_guard_v1.json` (byte-identical in the iOS test target).
- **Red team.** `tests/fixtures/guardrails/redteam_v1.json` holds English and French cases (test data
  only); `tests/guardrails_test.ts` runs them through the proxy with a fake classifier.
  `backend/tools/guardrails-redteam/run.mjs` asks the real classifier (needs `OPENROUTER_API_KEY`,
  a few cents) and exits 1 when a case's action would differ: run it after deploying a prompt change.
- Server-side logs carry the surface, action and category only, never the text.
