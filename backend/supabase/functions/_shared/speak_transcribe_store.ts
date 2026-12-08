// speak_transcribe_store.ts — the Supabase store behind speak-transcribe (Deno only; not imported by the unit tests,
// which use memoryTranscribeStore). Tables from backend/migrations/0017_speak_transcribe.sql: job ids, byte digests and
// times only, never audio or words. Inserts are first-writer-wins (`on conflict do nothing`, then read back).

import type { Db } from "./runtime.ts";
import type { Consent, TranscribeChunk, TranscribeSession, TranscribeStore } from "./speak_transcribe.ts";

interface SessionRow {
  session_id: string;
  language: string;
  consent: string;
  opened_at: string;
  last_seq: number | null;
}

interface ChunkRow {
  seq: number;
  start_s: number;
  end_s: number;
  digest: string;
  job_id: string;
}

function toSession(r: SessionRow): TranscribeSession {
  return {
    sessionId: r.session_id,
    language: r.language,
    consent: r.consent === "training" ? "training" : "none" as Consent,
    openedAt: Math.floor(Date.parse(r.opened_at) / 1000),
    lastSeq: r.last_seq,
  };
}

function toChunk(r: ChunkRow): TranscribeChunk {
  return { seq: r.seq, start: Number(r.start_s), end: Number(r.end_s), digest: r.digest, jobId: r.job_id };
}

export function supabaseTranscribeStore(db: Db): TranscribeStore {
  const sessions = () => db.from("speak_transcribe_sessions");
  const chunks = () => db.from("speak_transcribe_chunks");
  const session = async (userId: string, sessionId: string): Promise<TranscribeSession | null> => {
    const { data, error } = await sessions().select("session_id, language, consent, opened_at, last_seq")
      .eq("user_id", userId).eq("session_id", sessionId).maybeSingle();
    if (error) throw new Error(error.message);
    return data ? toSession(data as SessionRow) : null;
  };
  const all = async (userId: string, sessionId: string): Promise<TranscribeChunk[]> => {
    const { data, error } = await chunks().select("seq, start_s, end_s, digest, job_id")
      .eq("user_id", userId).eq("session_id", sessionId).order("seq");
    if (error) throw new Error(error.message);
    return (data as ChunkRow[] ?? []).map(toChunk);
  };
  return {
    session,
    async openSession(userId, s) {
      const { error } = await sessions().upsert({
        user_id: userId, session_id: s.sessionId, language: s.language, consent: s.consent,
        opened_at: new Date(s.openedAt * 1000).toISOString(), last_seq: s.lastSeq,
      }, { onConflict: "user_id,session_id", ignoreDuplicates: true });
      if (error) throw new Error(error.message);
      const stored = await session(userId, s.sessionId);
      if (!stored) throw new Error("speak_transcribe_sessions: row not readable after insert");
      return stored;
    },
    async closeSession(userId, sessionId, lastSeq) {
      const { error } = await sessions().update({ last_seq: lastSeq })
        .eq("user_id", userId).eq("session_id", sessionId).is("last_seq", null);
      if (error) throw new Error(error.message);
    },
    chunks: all,
    async putChunk(userId, sessionId, c) {
      const { error } = await chunks().upsert({
        user_id: userId, session_id: sessionId, seq: c.seq, start_s: c.start, end_s: c.end, digest: c.digest, job_id: c.jobId,
      }, { onConflict: "user_id,session_id,seq", ignoreDuplicates: true });
      if (error) throw new Error(error.message);
      const stored = (await all(userId, sessionId)).find((x) => x.seq === c.seq);
      if (!stored) throw new Error("speak_transcribe_chunks: row not readable after insert");
      return stored;
    },
  };
}
