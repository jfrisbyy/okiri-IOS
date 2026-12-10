// speak-transcribe (one journal path, 8 December 2026): chunked transcription during the session for the chunked tier.
// The phone uploads chunks while the learner speaks; each goes to the merged speech worker's captioning as it arrives;
// re-sends are idempotent; "done" names the last seq and lists what never arrived; the safety cap counts sessions, not
// chunks. Fake worker, in-memory store and limiter; placeholder audio and tokens.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { transcribeStatusProblems } from "../_shared/speak_contract.ts";
import { effectiveConsent, handleSpeakTranscribe, memoryTranscribeStore, transcribeLanguages, type TranscribeDeps, wordsFromCaption } from "../_shared/speak_transcribe.ts";
import { fixtureJson } from "./support/fixtures.ts";

const WORKER = "https://speech.example.test";
const TOKEN = "worker-token-not-a-real-secret";
const NOW = new Date("2026-12-08T12:00:00Z");
const V = CONFIG.speak.contractVersion;
const SID = "5e55a000-0000-4000-8000-000000000003";
const C = CONFIG.speak.transcribe;

interface Call {
  url: string;
  method: string;
  auth: string | null;
  idempotencyKey: string | null;
  form: Record<string, string> | null;
}

/** A user_consents row as the fake lookup sees it. */
interface FakeConsent {
  user: string;
  kind: string;
  version: number;
  withdrawn?: boolean;
}

function world(opts: {
  user?: string | null;
  configured?: boolean;
  cap?: number;
  consents?: FakeConsent[];
  consentDown?: boolean;
  beforeWorkerUpload?: () => Promise<void>;
  dropFirstWorkerReply?: boolean;
} = {}) {
  const calls: Call[] = [];
  const counts = new Map<string, number>();
  const jobs = new Map<string, unknown>();
  const uploads = new Map<string, { id: string; audio: string }>();
  let next = 1;
  let now = NOW;
  const store = memoryTranscribeStore();
  const d: TranscribeDeps = {
    userId: () => Promise.resolve(opts.user === undefined ? "user-1" : opts.user),
    // Counts per (service, window): refuses past `cap` when one is set, else allows.
    consume: (_u, service, windowStart, windowSeconds, cap) => {
      const k = `${service}|${windowStart}|${windowSeconds}`;
      const n = (counts.get(k) ?? 0) + 1;
      if (n > Math.min(cap, opts.cap ?? cap)) return Promise.resolve(false);
      counts.set(k, n);
      return Promise.resolve(true);
    },
    secret: (name) => opts.configured === false ? undefined : ({ OKIRI_SPEECH_URL: WORKER, OKIRI_SPEECH_TOKEN: TOKEN } as Record<string, string>)[name],
    fetch: async (input, init) => {
      const url = String(input);
      const headers = new Headers(init?.headers);
      let form: Record<string, string> | null = null;
      if (init?.body instanceof FormData) {
        form = {};
        for (const [k, v] of init.body.entries()) form[k] = typeof v === "string" ? v : `<file ${(v as Blob).size}>`;
      }
      const idempotencyKey = headers.get("idempotency-key");
      calls.push({ url, method: init?.method ?? "GET", auth: headers.get("authorization"), idempotencyKey, form });
      if (url.endsWith("/v1/captions/jobs/upload")) {
        const file = init?.body instanceof FormData ? init.body.get("file") : null;
        assert(file instanceof Blob && idempotencyKey);
        const audio = new Uint8Array(await file.arrayBuffer()).join(",");
        await opts.beforeWorkerUpload?.();
        const existing = uploads.get(idempotencyKey);
        if (existing && existing.audio !== audio) return new Response("{}", { status: 409 });
        if (existing) return new Response(JSON.stringify({ job_id: existing.id, status: "queued" }), { status: 200 });
        const id = `job-0000-${String(next++).padStart(4, "0")}`;
        uploads.set(idempotencyKey, { id, audio });
        if (opts.dropFirstWorkerReply && uploads.size === 1) throw new Error("synthetic lost response");
        return new Response(JSON.stringify({ job_id: id, status: "queued" }), { status: 202 });
      }
      const job = jobs.get(decodeURIComponent(url.split("/").pop() ?? ""));
      return job ? new Response(JSON.stringify(job), { status: 200 }) : new Response("{}", { status: 404 });
    },
    now: () => now,
    store,
    liveConsent: (u, kind, minVersion) => opts.consentDown ? Promise.reject(new Error("lookup down")) : Promise.resolve(
      (opts.consents ?? []).some((r) => r.user === u && r.kind === kind && r.version >= minVersion && !r.withdrawn),
    ),
  };
  return { d, calls, jobs, store, counts, uploads, advance: (s: number) => { now = new Date(now.getTime() + s * 1000); } };
}

const TRAINING: FakeConsent = { user: "user-1", kind: C.trainingConsentKind, version: C.trainingConsentMinVersion };

function chunkReq(seq: number, opts: { session?: string; language?: string; consent?: string; start?: number; end?: number; bytes?: number; fill?: number } = {}): Request {
  const form = new FormData();
  form.set("v", String(V));
  form.set("sessionId", opts.session ?? SID);
  form.set("seq", String(seq));
  form.set("language", opts.language ?? "ln");
  if (opts.consent) form.set("consent", opts.consent);
  form.set("start", String(opts.start ?? seq * 15));
  form.set("end", String(opts.end ?? seq * 15 + 15));
  form.set("file", new Blob([new Uint8Array(opts.bytes ?? 64).fill(opts.fill ?? seq)], { type: "audio/mp4" }), "chunk.m4a");
  return new Request("https://fn.example.test/speak-transcribe", { method: "POST", body: form });
}

function jsonReq(body: unknown): Request {
  return new Request("https://fn.example.test/speak-transcribe", {
    method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body),
  });
}

Deno.test("the worker's caption result becomes the session contract's words: target-tagged, final, heard text, one sentence per segment", () => {
  const doc = fixtureJson("speak/transcribe_v1.json");
  for (const c of doc.chunks) {
    const mapped = wordsFromCaption(c.worker);
    assert(mapped);
    assertEquals(mapped.words, c.result.words);
    assertEquals(mapped.sentences, c.result.sentences);
    assertEquals(mapped.durationSeconds, c.result.durationSeconds);
  }
  for (const s of [doc.running, doc.done]) assertEquals(transcribeStatusProblems(s, V), []);
  assertEquals(wordsFromCaption({ nope: true }), null);
  assertEquals(wordsFromCaption(null), null);
});

Deno.test("chunked transcription serves the chunked tier only: ln, ht and ig yes; sw (live), fr (live) and xx no", async () => {
  assertEquals(new Set(transcribeLanguages()), new Set(["ln", "ht", "ig"]));
  for (const code of ["sw", "fr", "xx"]) {
    const { d, calls } = world();
    const res = await handleSpeakTranscribe(chunkReq(0, { language: code }), d);
    assertEquals(res.status, 400, code);
    assertEquals(calls.length, 0);
  }
});

Deno.test("a chunk needs a signed-in learner, a configured worker, the contract version and sane seq, times and size", async () => {
  assertEquals((await handleSpeakTranscribe(chunkReq(0), world({ user: null }).d)).status, 401);
  assertEquals((await handleSpeakTranscribe(chunkReq(0), world({ configured: false }).d)).status, 503);
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "maybe" }), world().d)).status, 400);
  assertEquals((await handleSpeakTranscribe(chunkReq(C.maxChunksPerSession), world().d)).status, 400, "seq past the cap");
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { start: 0, end: C.maxChunkSeconds + 1 }), world().d)).status, 400, "too long");
  assertEquals((await handleSpeakTranscribe(chunkReq(1, { start: C.maxSessionSeconds - 5, end: C.maxSessionSeconds + 5 }), world().d)).status, 400,
    "past the longest session");
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { start: 5, end: 5 }), world().d)).status, 400);
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { session: "short" }), world().d)).status, 400);
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { bytes: C.maxChunkBytes + 1 }), world().d)).status, 413);
  assertEquals((await handleSpeakTranscribe(new Request("https://fn.example.test/speak-transcribe", { method: "GET" }), world().d)).status, 405);
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "nope", sessionId: SID }), world().d)).status, 400);
});

Deno.test("each chunk goes to the worker as it arrives, as learner speech kept only with training consent", async () => {
  for (const [consent, keep] of [[undefined, false], ["none", false], ["training", true]] as [string | undefined, boolean][]) {
    const { d, calls } = world({ consents: [TRAINING] });
    const res = await handleSpeakTranscribe(chunkReq(0, consent ? { consent } : {}), d);
    assertEquals(res.status, 202);
    assertEquals(await res.json(), fixtureJson("speak/transcribe_v1.json").accepted);
    assertEquals(calls.length, 1);
    assertEquals(calls[0].url, `${WORKER}/v1/captions/jobs/upload`);
    assertEquals(calls[0].auth, `Bearer ${TOKEN}`);
    assertEquals(calls[0].form?.lang, "ln");
    assertEquals(calls[0].form?.source_kind, "learner_speech");
    assertEquals(calls[0].form?.store, keep ? "true" : "false");
    assertEquals(calls[0].form?.consent_scope, keep ? "training" : "none");
    assertEquals(calls[0].form?.licence, keep ? C.learnerClipLicence : undefined);
  }
});

Deno.test("re-sends are idempotent: the same bytes are a duplicate with no second job; other bytes for the seq are refused", async () => {
  const { d, calls, store } = world();
  assertEquals((await handleSpeakTranscribe(chunkReq(0), d)).status, 202);
  const again = await handleSpeakTranscribe(chunkReq(0), d);
  assertEquals(again.status, 200);
  assertEquals(await again.json(), fixtureJson("speak/transcribe_v1.json").duplicate);
  assertEquals(calls.length, 1, "no second worker job");
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { fill: 9 }), d)).status, 409);
  assertEquals(calls.length, 1);
  assertEquals((await store.chunks("user-1", SID)).length, 1);
  // A session keeps its language and consent.
  assertEquals((await handleSpeakTranscribe(chunkReq(1, { language: "ht" }), d)).status, 409);
  assertEquals((await handleSpeakTranscribe(chunkReq(1, { consent: "training" }), d)).status, 409);
});

Deno.test("concurrent retries use one worker job and conflicting bytes get 409", async () => {
  for (const secondFill of [0, 9]) {
    const ready = Promise.withResolvers<void>();
    let arrivals = 0;
    const { d, calls, store, uploads } = world({
      beforeWorkerUpload: () => {
        if (++arrivals === 2) ready.resolve();
        return ready.promise;
      },
    });
    const replies = await Promise.all([
      handleSpeakTranscribe(chunkReq(0), d),
      handleSpeakTranscribe(chunkReq(0, { fill: secondFill }), d),
    ]);
    assertEquals(replies.map((reply) => reply.status).sort(), secondFill === 0 ? [200, 202] : [202, 409]);
    assertEquals(calls.length, 2);
    assertEquals(calls[0].idempotencyKey, calls[1].idempotencyKey);
    assertEquals(uploads.size, 1);
    assertEquals((await store.chunks("user-1", SID)).length, 1);
  }
});

Deno.test("a retry recovers a worker job after the first reply is lost", async () => {
  const { d, calls, uploads } = world({ dropFirstWorkerReply: true });
  assertEquals((await handleSpeakTranscribe(chunkReq(0), d)).status, 504);
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { fill: 9 }), d)).status, 409);
  const retry = await handleSpeakTranscribe(chunkReq(0), d);
  assertEquals(retry.status, 200);
  assertEquals(await retry.json(), fixtureJson("speak/transcribe_v1.json").duplicate);
  assertEquals(uploads.size, 1);
  const anotherLearner = await handleSpeakTranscribe(chunkReq(0), { ...d, userId: () => Promise.resolve("user-2") });
  assertEquals(anotherLearner.status, 202);
  assert(calls[0].idempotencyKey !== calls.at(-1)?.idempotencyKey);
  assertEquals(uploads.size, 2);
});

Deno.test("the safety cap counts sessions, not chunks: a whole session's chunks are one count, and 30 sessions a day fit", async () => {
  const { d, counts } = world();
  const chunks = Math.floor(C.maxSessionSeconds / 15);
  for (let seq = 0; seq < chunks; seq++) assertEquals((await handleSpeakTranscribe(chunkReq(seq), d)).status, 202, `chunk ${seq}`);
  assertEquals([...counts.values()], [1, 1], "one session: one count per window");
  const daily = C.limits.find((l) => l.windowSeconds === 86_400);
  assert(daily && daily.max >= 30, "about 30 sessions a day");
  const burst = C.limits.find((l) => l.windowSeconds === 60);
  assert(burst && burst.max >= 5, "a burst cap normal use cannot reach");

  const capped = world({ cap: 1 });
  assertEquals((await handleSpeakTranscribe(chunkReq(0), capped.d)).status, 202);
  assertEquals((await handleSpeakTranscribe(chunkReq(1), capped.d)).status, 202, "more chunks of an open session are never capped");
  const other = await handleSpeakTranscribe(chunkReq(0, { session: "5e55a000-0000-4000-8000-000000000004" }), capped.d);
  assertEquals(other.status, 429, "a new session past the cap is refused");
});

Deno.test("polling returns each chunk's words as the worker finishes it; done lists what never arrived and closes the session", async () => {
  const doc = fixtureJson("speak/transcribe_v1.json");
  const { d, jobs } = world();
  for (const c of doc.chunks) {
    assertEquals((await handleSpeakTranscribe(chunkReq(c.seq, { start: c.start, end: c.end }), d)).status, 202);
  }
  jobs.set("job-0000-0001", { id: "job-0000-0001", status: "done", result: doc.chunks[0].worker });
  jobs.set("job-0000-0002", { id: "job-0000-0002", status: "running", result: null });
  const running = await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: SID, seqs: [1] }), d);
  assertEquals(await running.json(), doc.running);

  jobs.set("job-0000-0002", { id: "job-0000-0002", status: "done", result: doc.chunks[1].worker });
  const done = await handleSpeakTranscribe(jsonReq({ v: V, op: "done", sessionId: SID, lastSeq: 2, seqs: [2, 0, 1, 1] }), d);
  assertEquals(done.status, 200);
  assertEquals(await done.json(), doc.done);

  // Done is idempotent with the same last seq; a different one, or a chunk past it, is refused; a missing one may still come.
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "done", sessionId: SID, lastSeq: 2 }), d)).status, 200);
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "done", sessionId: SID, lastSeq: 3 }), d)).status, 409);
  assertEquals((await handleSpeakTranscribe(chunkReq(3, { start: 30, end: 40 }), d)).status, 409);
  assertEquals((await handleSpeakTranscribe(chunkReq(2, { start: 12, end: 20 }), d)).status, 202, "the missing chunk is re-sent");
  const after = await (await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: SID }), d)).json();
  assertEquals(after.missing, []);
  assertEquals(transcribeStatusProblems(after, V), []);
});

Deno.test("a failed worker job reports failed; a stranger's session, an unknown one and an expired one are refused", async () => {
  const { d, jobs, advance } = world();
  await handleSpeakTranscribe(chunkReq(0), d);
  jobs.set("job-0000-0001", { id: "job-0000-0001", status: "failed", error: "x" });
  const failed = await (await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: SID, seqs: [0] }), d)).json();
  assertEquals(failed.chunks[0].status, "failed");
  assertEquals(failed.chunks[0].words, null);

  const stranger = world({ user: "user-2" });
  stranger.d.store = d.store;
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: SID, seqs: [0] }), stranger.d)).status, 404);
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: "5e55a000-0000-4000-8000-00000000dead" }), d)).status, 404);
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: SID, seqs: Array.from({ length: C.maxSeqsPerPoll + 1 }, (_, i) => i) }), d)).status, 400);
  advance(C.sessionTtlSeconds + 1);
  assertEquals((await handleSpeakTranscribe(jsonReq({ v: V, op: "poll", sessionId: SID }), d)).status, 410);
  assertEquals((await handleSpeakTranscribe(chunkReq(1), d)).status, 410);
});

// Training consent is the server's call, never the body's: consent=training is honoured only for a signed-in learner
// with a live training consent row; anything else is sent to the worker as `none`, and the request still succeeds.
function keptAs(calls: Call[]): { store: string | undefined; scope: string | undefined; licence: string | undefined } {
  const up = calls.filter((x) => x.url.endsWith("/v1/captions/jobs/upload"));
  assertEquals(up.length, 1);
  return { store: up[0].form?.store, scope: up[0].form?.consent_scope, licence: up[0].form?.licence };
}
const NOT_KEPT = { store: "false", scope: "none", licence: undefined };
const KEPT = { store: "true", scope: "training", licence: C.learnerClipLicence };

Deno.test("training consent: a guest (no verified user) is never kept: the decision is none and the handler refuses with no worker call", async () => {
  // Even with a consent row on file for the id a body might name, no verified user means none.
  const w = world({ user: null, consents: [TRAINING] });
  assertEquals(await effectiveConsent(w.d, null, "training"), "none");
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), w.d)).status, 401);
  assertEquals(w.calls.length, 0, "nothing reaches the worker");
});

Deno.test("training consent: a signed-in learner with no consent row is sent as none, and the chunk is still accepted", async () => {
  const { d, calls, store } = world();
  const res = await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), d);
  assertEquals(res.status, 202);
  assertEquals(keptAs(calls), NOT_KEPT);
  // Another learner's consent row does not count, nor another kind.
  const other = world({ consents: [{ ...TRAINING, user: "user-2" }, { user: "user-1", kind: "third_party_ai", version: 1 }] });
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), other.d)).status, 202);
  assertEquals(keptAs(other.calls), NOT_KEPT);
  // The session still keeps what the app asked for: a later chunk with the same consent is not a conflict.
  assertEquals((await store.session("user-1", SID))?.consent, "training");
  assertEquals((await handleSpeakTranscribe(chunkReq(1, { consent: "training" }), d)).status, 202);
});

Deno.test("training consent: a signed-in learner with a live consent row is kept for training", async () => {
  const { d, calls } = world({ consents: [TRAINING] });
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), d)).status, 202);
  assertEquals(keptAs(calls), KEPT);
  // An app that asks for none is never kept, consent row or not.
  const none = world({ consents: [TRAINING] });
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "none" }), none.d)).status, 202);
  assertEquals(keptAs(none.calls), NOT_KEPT);
});

Deno.test("training consent: a withdrawn, outdated or unreadable consent is sent as none; withdrawing mid-session stops the keeping", async () => {
  for (const opts of [{ consents: [{ ...TRAINING, withdrawn: true }] }, { consents: [{ ...TRAINING, version: C.trainingConsentMinVersion - 1 }] },
    { consents: [TRAINING], consentDown: true }]) {
    const { d, calls } = world(opts);
    assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), d)).status, 202);
    assertEquals(keptAs(calls), NOT_KEPT);
  }
  // No consent port wired at all: never kept.
  const bare = world({ consents: [TRAINING] });
  delete bare.d.liveConsent;
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), bare.d)).status, 202);
  assertEquals(keptAs(bare.calls), NOT_KEPT);
  // Mid-session: kept while the row is live, not after it is withdrawn.
  const row: FakeConsent = { ...TRAINING };
  const live = world({ consents: [row] });
  assertEquals((await handleSpeakTranscribe(chunkReq(0, { consent: "training" }), live.d)).status, 202);
  row.withdrawn = true;
  assertEquals((await handleSpeakTranscribe(chunkReq(1, { consent: "training" }), live.d)).status, 202);
  const ups = live.calls.filter((x) => x.url.endsWith("/v1/captions/jobs/upload"));
  assertEquals(ups.map((x) => x.form?.store), ["true", "false"]);
});
