# Text-to-speech routed by cost (wave 5, task #41)

Built 8 December 2026. Sources: `docs/costs-and-pricing.md` §2.3–2.5 and the pass-3 note "ElevenLabs is
the voice, used carefully". Code: `ios/Okiri/Services/VoiceRouting.swift` (the router, pure),
`Services/DeviceVoices.swift`, `Services/ElevenLabsTTS.swift` (the player), `State/AppStore+VoiceRouting.swift`;
backend `_shared/tts_routing.ts`, `_shared/tts_routing_runtime.ts`, `tts-proxy/index.ts`; migration
`0033_tts_shared_cache.sql`. Constants: Tuning MARK "Text-to-speech routing", config `TTS_ROUTING_CONFIG`.

## What speaks what

Every tap-to-hear goes through `NaturalVoice.speak(…, surface:)`. The router takes the surface, the language, the
text's length, the best installed device voice's quality, the learner's access, the remote kill switches and
the cache state, and returns the voices to try in order. The device voice is always the last resort when the
phone has one for the language; with none (and no cloud voice) the line stays silent rather than being read in
another language's voice.

| Surface | First choice | Then |
|---|---|---|
| Word taps, glosses (`wordTap`), most learning cards (`learningCard`) | Device voice when it is good enough (enhanced or premium; basic is accepted for a short word in en, fr, es, de, it, pt, nl) | The shared stored word or line, then the device voice |
| Caption replays (`captionReplay`) | Device voice | The cheap cloud voice (never stored: caption text is YouTube's) on a paid plan |
| Lesson lines, pack words, dialogues, story and news lines, shared read-aloud, hero moments | **Shared line**: read from the public bucket; if missing, voiced once by the server with the quality model and stored for everyone | Device voice |
| Kiri's replies (`kiriReply`) | **Premium voice** on a plan with premium voice minutes (Max) | Cheap cloud voice if the phone has no premium voice, then the device voice |
| Scene lines, the learner's own text (`sceneLine`, `personal`) | Device voice if it is premium quality | Cheap cloud voice on a paid plan, inside the daily allowance, then the device voice |

- Sentences need an Apple **premium** voice to stay on the device; short text needs **enhanced** (Tuning
  thresholds). Learners download those in Settings; the app cannot.
- Guests read stored lines but cannot have new ones voiced (the proxy needs a session).
- Text over 1,000 characters (the proxy's cap) is device-only.
- Kid-safe access (`VoiceAccess.kidSafe`, for Okiri Kids and teen mode when they ship) is device-only.
- A tier the server refuses for the day (403 `plan`, 429 `daily limit reached`) is not asked again until the UTC
  day turns.

## The shared cache

- Key: SHA-256 of `okiri-tts-v1\n<lang>\n<voice>\n<normalised text>` (NFC, whitespace runs folded to one space
  from an explicit code-point list, trimmed). Path: `<cacheVersion>/<lang>/<voice>/<hex>.mp3` in the public
  bucket `tts-cache`. The device computes the same path (its own SHA-256, so Linux tests and iOS agree; both
  sides are pinned to the same four fixtures in fr and "xx").
- Apps read `…/storage/v1/object/public/tts-cache/<path>` directly: no function call, no token, no characters.
  A miss goes to `tts-proxy` with `tier: "shared"`, which checks Storage again, voices the line, stores it and
  returns it.
- Only fixed content is sent as `shared`. Kiri's replies, scene lines, caption replays and the learner's own text
  never are, so the bucket holds no learner data. Clips are also kept on the phone (the existing disk cache).
- To re-voice everything after a model or voice change, bump `cacheVersion` (config) and `ttsSharedCacheVersion`
  (Tuning).

## tts-proxy contract

A body **with** `tier` is routed; a body **without** it is the legacy request (the current TestFlight build) and
runs exactly as before.

`POST {text, voice_id, lang, tier: shared|standard|premium, voice_settings?}` → `audio/mpeg` with
`x-okiri-tts: hit|generated|standard|premium`; 403 `plan`; 429 `daily limit reached` or `rate limited`.

| Tier | Model | Who | Budgets (all also inside the legacy `tts_chars` global and per-account caps) |
|---|---|---|---|
| shared | quality (`eleven_multilingual_v2`; `eleven_v3` for languages it lacks, e.g. ln, ht, yo) | any signed-in learner | `tts_chars_shared` 300,000 a day; a hit costs nothing |
| standard | cheap (`eleven_flash_v2_5`, half price) where it has the language | paid plans (beta included) | `tts_chars_standard` 300,000 a day; 1,500 a day per account |
| premium | quality | plans with premium voice minutes (Max, owner) | `tts_chars_premium` 60,000 a day; minutes × 360 per account |

## Kill switches

- **Remote (device):** `features` in the remote config: `tts_cloud`, `tts_shared_cache`, `tts_premium` (each
  defaults on). `{"features": {"tts_cloud": false}}` stops every cloud voice; stored lines are still read.
- **Server:** the secrets `TTS_SHARED_DAILY_CHARS`, `TTS_STANDARD_DAILY_CHARS`, `TTS_PREMIUM_DAILY_CHARS` replace a
  tier's daily cap ("0" switches the tier off); `TTS_GLOBAL_DAILY_CHARS` still caps everything.

## Projected monthly TTS cost at 1,000 daily users

Usage per user per day from `docs/costs-and-pricing.md` §2.4 and §3.4 (mix 40% light, 45% typical, 15% heavy):
2,040 characters of fixed lines, 3,100 of per-learner text and 1,368 of Kiri and scene replies. ElevenLabs at
$0.08 per 1,000 characters (quality) and $0.04 (Flash). Every usage figure is an estimate [I].

| | Before (as built: ElevenLabs quality model for everything, cached per phone only) | After (routed) |
|---|---|---|
| Fixed lines | $4,896 | $80 to $390 (8% cache misses as an upper bound; about 400,000 characters per language, about $32, voiced once) |
| Per-learner text and replies | $10,723 | $1,590 of demand on Flash (90% of phones lack a premium voice; at most 1,500 characters per learner a day) |
| Premium Kiri | n/a | $0 in the beta (the beta plan has no premium minutes); about $47 once 1.8% of daily users are on Max |
| **Total, uncapped demand** | **$15,619** | **about $1,700 to $2,030 (−87 to −89%)** |
| **With the server caps as set** | at most $1,200 (the 500,000-character global cap trips after about 77 users' worth of audio each day; everyone else hears the robotic default voice) | at most about $800 (standard capped at $360, shared mostly one-off, premium at most $144); stored lines keep natural audio for every learner all day |

Levers if the "after" number must fall further: the standard per-account allowance (1,500 characters), letting
Apple **enhanced** voices speak sentences (`ttsDeviceQualityForSentences`), or a cheaper cloud voice for the
standard tier (Azure or Google at about $16 per 1M characters, 2.5 times cheaper than Flash) once a key exists.

## Not done in this package

- No cheaper non-ElevenLabs cloud voice (no Azure or Google key is set; the owner chose ElevenLabs).
- No pre-warming of the cache (lines are voiced on the first signed-in tap); a batch job voicing the starter set
  and the lesson library would let first-open guests hear natural audio too.
- Long articles (over 1,000 characters) are read by the device voice; paragraph chunking would let them use
  stored lines.
- Many call sites still use the default surface (`personal`, never stored); the main ones are tagged (SpeakButton,
  "Hear it", deck words, dialogues, word taps, Kiri, scenes, read-aloud).
