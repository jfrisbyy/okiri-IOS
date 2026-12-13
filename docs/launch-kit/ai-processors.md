# Adult French AI processors

**13 December 2026 · Local release review for G12.** The owner approved using specific processors with explicit learner permission. The names below come from the existing French routes. This inventory does not establish a signed vendor agreement, hosted configuration, retention guarantee or authorization to launch.

## Who receives learner input

The app signs in to Okiri through Supabase. The server verifies the session and checks the account’s current online practice permission before forwarding free-form practice text or audio. The app may supply identifying details inside the text or recording if the learner includes them. Do not add the learner’s email, install ID, account ID or journal session ID as provider metadata.

| Function and purpose | Recipient and data | Choice and storage |
| --- | --- | --- |
| `llm-proxy` for Kiri, scenes, answers, translation and safety checks | OpenRouter → OpenAI GPT-4o mini. Up to 60 messages and 24,000 total characters, including selected text, answers, prior turns, optional Kiri memory and learning context. Moderation may receive the latest learner turn and reply. | Practice permission v2. The proxy returns text without storing a conversation. Progress, Kiri memory and optional reply reports have separate storage rules. |
| `speak-assist` for language detection and hints | OpenRouter → Google Gemini 3.1 Flash Lite on Vertex AI. Up to 400 indexed words for detection, or a short span with nearby words, languages, register and level for a hint. | Practice permission v2. Session labels stay on the Okiri side. The app may keep a journal on the device. |
| `speak-analyze` for feedback | OpenRouter → Google Gemini 3 Flash Preview on Vertex AI. Transcript or written text, up to 2,000 words, language and level, word confidence, sentence ranges, concepts and matches. | Practice permission v2 and matching account. The app may save the recap on the device. |
| `stt-proxy` for French recognition | ElevenLabs Scribe v2 receives a recording of at most 6,000,000 bytes and optional language code. | Practice permission v2 and device microphone access. The proxy returns a transcript. Saving journal audio on the phone starts off each time. |
| `tts-proxy` for cloud pronunciation and readouts | ElevenLabs receives up to 1,000 characters per call with a voice, model and settings. | Practice permission v2 before synthesis. Public fixed audio already in Storage can play without new synthesis. A client cannot publish audio by labelling text shared. Misses return private audio only. The device may cache audio locally. |
| `web-search` for optional results and answers | OpenRouter → Perplexity Sonar receives query text, language and level on an uncached search. | Separate opt-in until Search closes, including for guests. Each request requires the opt-in flag. Okiri’s shared query and result cache has a 72-hour lifetime. Verify physical cleanup separately. |

OpenRouter requests for these purposes specify a single host, disable provider fallback and request both `data_collection: "deny"` and `zdr: true`. A missing compatible endpoint must leave the feature unavailable. A standby key may retry the same service. Routing preferences cannot establish what a vendor actually logs, stores or deletes. ElevenLabs is a direct processor with separate terms.

## Boundaries to keep

- The consent function keeps the request envelope at `v: 1`. Only a live `third_party_ai` receipt at version 2 or above satisfies the new practice check. Migration 0021 already supports version 2. A missing lookup fails closed. An old v1 grant must be renewed. The previous `AI_CONSENT_ENFORCE=off` override has no effect. Withdrawals remain available after the status and grant allowance is spent.
- Turning permission off blocks new device requests. The server must receive the withdrawal to enforce it elsewhere. The matching session retries at sign-in, on return to the app, in Privacy and legal and before sign-out. Forcing sign-out or switching accounts can clear a queued request. A signed-in learner can withdraw again on any device even without a local grant. A request already sent cannot be recalled. The web search flag is per request and supplies no durable receipt. Neither choice permits audio training. The server rejects new training grants and sends no training instruction from a legacy grant.
- French uses short recordings for post-session transcription. `speak-transcribe` is for other, chunked languages. Its Okiri worker clears delivered transcripts and schedules undelivered results for cleanup after 24 hours with a ten-minute sweep. Session metadata includes timing and digests. Immediate per-account erasure there remains unproved.
- Public lessons and level readings remain shared, including for a legacy paid account. Their generators receive catalogue inputs. Personal vocabulary and recurring mistakes stay out of those prompts. Only fixed scenario choices may trigger shared generation. Review legacy materials separately.
- Direct Gemini Live token issuance is off. No approval follows for streaming, Deepgram, ElevenLabs Agents, new processors, Kids, school use, personalized paid generation or model training.

## Checks before release

1. Deploy the matching consent and proxy set to an approved test project before exercising a signed build. Test refusal, v1, v2, withdrawal on another device, account switching, pending grants, retries and outage. Inspect redacted request metadata only. Verify guest and signed-in catalogue access with online practice and web search declined.
2. Confirm exact served provider, model, region, processor agreements, training settings, logging, data retention and deletion for each row and standby account. Verify that an unavailable approved endpoint cannot cause fallback to another host. Keep any unverified route disabled.
3. Inspect earlier public audio objects and cached derivatives before serving them. A hash path cannot establish provenance. Verify account and guest deletion across queues, device caches, logs, providers and backups. Record the actual expiry and removal times.
4. Verify separation from school and child accounts in the deployed identity system. A valid adult-app session and a grant alone cannot establish age. Reconcile the signed app, [policy](../legal/privacy-policy.md) and [Apple answers](app-privacy-labels.md) with actual data handling and legal review.
