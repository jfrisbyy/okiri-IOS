// speak-transcribe — chunked transcription during the session: the phone's audio chunks → the speech worker's
// captioning → words in the session contract (see _shared/speak_transcribe.ts). Secrets: OKIRI_SPEECH_URL,
// OKIRI_SPEECH_TOKEN. Tables: backend/migrations/0017_speak_transcribe.sql.
import { proxyDeps } from "../_shared/proxy_runtime.ts";
import { adminClient } from "../_shared/runtime.ts";
import { handleSpeakTranscribe } from "../_shared/speak_transcribe.ts";
import { supabaseTranscribeStore } from "../_shared/speak_transcribe_store.ts";

Deno.serve((req) => handleSpeakTranscribe(req, { ...proxyDeps(), store: supabaseTranscribeStore(adminClient()) }));
