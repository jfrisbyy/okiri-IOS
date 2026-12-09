// speak-transcribe — chunked transcription during the session: the phone's audio chunks → the speech worker's
// captioning → words in the session contract (see _shared/speak_transcribe.ts). Secrets: OKIRI_SPEECH_URL,
// OKIRI_SPEECH_TOKEN. Tables: backend/migrations/0017_speak_transcribe.sql, and public.user_consents (read only: a chunk
// is kept for training only with the learner's live consent row, 0021_app_store_blockers.sql).
import { proxyDeps } from "../_shared/proxy_runtime.ts";
import { adminClient } from "../_shared/runtime.ts";
import { handleSpeakTranscribe } from "../_shared/speak_transcribe.ts";
import { supabaseTranscribeStore } from "../_shared/speak_transcribe_store.ts";

const db = adminClient();

async function liveConsent(userId: string, kind: string, minVersion: number): Promise<boolean> {
  const { data, error } = await db.from("user_consents").select("version")
    .eq("user_id", userId).eq("kind", kind).is("withdrawn_at", null).gte("version", minVersion).limit(1);
  if (error) throw new Error(error.message);
  return (data ?? []).length > 0;
}

Deno.serve((req) => handleSpeakTranscribe(req, { ...proxyDeps(), store: supabaseTranscribeStore(db), liveConsent }));
