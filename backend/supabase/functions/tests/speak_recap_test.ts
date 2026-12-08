// Record, then recap (wave 2): the own pipeline for the languages ElevenLabs Agents does not accept. The phone's
// recording goes to the merged speech worker's batch captioning through speak-recap; the words come back in the
// session contract's shape. Fake worker and limiter; placeholder audio and tokens.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { recapJobStatusProblems } from "../_shared/speak_contract.ts";
import { handleSpeakRecap, makeTicket, readTicket, recapLanguages, wordsFromCaption } from "../_shared/speak_recap.ts";
import { fixtureJson } from "./support/fixtures.ts";

const WORKER = "https://speech.example.test";
const TOKEN = "worker-token-not-a-real-secret";
const NOW = new Date("2026-12-08T12:00:00Z");

interface Call {
  url: string;
  method: string;
  auth: string | null;
  form: Record<string, string> | null;
}

function deps(opts: { user?: string | null; jobs?: Record<string, unknown>; consumeOk?: boolean; configured?: boolean } = {}) {
  const calls: Call[] = [];
  const d: ProxyDeps = {
    userId: () => Promise.resolve(opts.user === undefined ? "user-1" : opts.user),
    consume: () => Promise.resolve(opts.consumeOk ?? true),
    secret: (name) => opts.configured === false ? undefined : ({ OKIRI_SPEECH_URL: WORKER, OKIRI_SPEECH_TOKEN: TOKEN } as Record<string, string>)[name],
    fetch: async (input, init) => {
      const url = String(input);
      const headers = new Headers(init?.headers);
      let form: Record<string, string> | null = null;
      if (init?.body instanceof FormData) {
        form = {};
        for (const [k, v] of init.body.entries()) form[k] = typeof v === "string" ? v : `<file ${(v as Blob).size}>`;
      }
      calls.push({ url, method: init?.method ?? "GET", auth: headers.get("authorization"), form });
      if (url.endsWith("/v1/captions/jobs/upload")) {
        return new Response(JSON.stringify({ job_id: "job-0000-0001", status: "queued" }), { status: 202 });
      }
      const id = decodeURIComponent(url.split("/").pop() ?? "");
      const job = opts.jobs?.[id];
      return job ? new Response(JSON.stringify(job), { status: 200 }) : new Response("{}", { status: 404 });
    },
    now: () => NOW,
  };
  return { d, calls };
}

function upload(language: string, extra: Record<string, string> = {}, bytes = 64): Request {
  const form = new FormData();
  form.set("language", language);
  for (const [k, v] of Object.entries(extra)) form.set(k, v);
  form.set("file", new Blob([new Uint8Array(bytes)], { type: "audio/mp4" }), "session.m4a");
  return new Request("https://fn.example.test/speak-recap", { method: "POST", body: form });
}

function pollReq(ticket: string): Request {
  return new Request("https://fn.example.test/speak-recap", {
    method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ ticket }),
  });
}

Deno.test("the worker's caption result becomes the session contract's words: target-tagged, final, heard text, one sentence per segment", () => {
  const doc = fixtureJson("speak/recap_job_v1.json");
  for (const c of doc.cases) {
    const mapped = wordsFromCaption(c.worker);
    assert(mapped);
    assertEquals(mapped.words, c.status.words);
    assertEquals(mapped.sentences, c.status.sentences);
    assertEquals(mapped.durationSeconds, c.status.durationSeconds);
    assertEquals(recapJobStatusProblems({ v: CONFIG.speak.contractVersion, status: "done", ...mapped }, CONFIG.speak.contractVersion), []);
  }
  assertEquals(wordsFromCaption({ nope: true }), null);
  assertEquals(wordsFromCaption(null), null);
});

Deno.test("tickets are bound to the learner and expire", async () => {
  const exp = Math.floor(NOW.getTime() / 1000) + 60;
  const ticket = await makeTicket(TOKEN, "user-1", "job-0000-0001", "ln", exp);
  assertEquals(await readTicket(TOKEN, "user-1", ticket, exp - 1), { jobId: "job-0000-0001", language: "ln" });
  assertEquals(await readTicket(TOKEN, "user-2", ticket, exp - 1), null, "another learner");
  assertEquals(await readTicket(TOKEN, "user-1", ticket, exp + 1), null, "expired");
  assertEquals(await readTicket("other-key", "user-1", ticket, exp - 1), null, "forged");
  const [payload, sig] = ticket.split(".");
  assertEquals(await readTicket(TOKEN, "user-1", `${payload}x.${sig}`, exp - 1), null, "tampered");
  assert(!ticket.includes(TOKEN));
});

Deno.test("record-then-recap serves the worker's languages only: ln, ht and ig yes; fr (agents) and xx no", async () => {
  const served = recapLanguages();
  for (const code of ["ln", "ht", "ig"]) assert(served.includes(code), code);
  for (const code of ["fr", "xx"]) {
    const { d, calls } = deps();
    const res = await handleSpeakRecap(upload(code), d);
    assertEquals(res.status, 400, code);
    assertEquals(calls.length, 0);
  }
});

Deno.test("a submission needs a signed-in learner, a configured worker, room in the limit and a recording of sane size", async () => {
  assertEquals((await handleSpeakRecap(upload("ln"), deps({ user: null }).d)).status, 401);
  assertEquals((await handleSpeakRecap(upload("ln"), deps({ configured: false }).d)).status, 503);
  assertEquals((await handleSpeakRecap(upload("ln"), deps({ consumeOk: false }).d)).status, 429);
  assertEquals((await handleSpeakRecap(upload("ln", { consent: "maybe" }), deps().d)).status, 400);
  const big = await handleSpeakRecap(upload("ln", {}, CONFIG.speak.recap.maxAudioBytes + 1), deps().d);
  assertEquals(big.status, 413);
  const get = new Request("https://fn.example.test/speak-recap", { method: "GET" });
  assertEquals((await handleSpeakRecap(get, deps().d)).status, 405);
});

Deno.test("a submission hands the recording to the worker as learner speech, kept only with training consent", async () => {
  for (const [consent, keep] of [[undefined, false], ["none", false], ["training", true]] as [string | undefined, boolean][]) {
    const { d, calls } = deps();
    const res = await handleSpeakRecap(upload("ln", consent ? { consent } : {}), d);
    assertEquals(res.status, 202);
    const body = await res.json();
    assertEquals(body.v, CONFIG.speak.contractVersion);
    assertEquals(body.status, "queued");
    assertEquals(body.pollAfterSeconds, CONFIG.speak.recap.pollAfterSeconds);
    assert(typeof body.ticket === "string" && !JSON.stringify(body).includes(TOKEN), "no key in the answer");
    assertEquals(calls.length, 1);
    assertEquals(calls[0].url, `${WORKER}/v1/captions/jobs/upload`);
    assertEquals(calls[0].auth, `Bearer ${TOKEN}`);
    assertEquals(calls[0].form?.lang, "ln");
    assertEquals(calls[0].form?.source_kind, "learner_speech");
    assertEquals(calls[0].form?.store, keep ? "true" : "false");
    assertEquals(calls[0].form?.consent_scope, keep ? "training" : "none");
    assertEquals(calls[0].form?.licence, keep ? CONFIG.speak.recap.learnerClipLicence : undefined);
  }
});

Deno.test("polling returns pending, then the words; another learner's ticket is refused", async () => {
  const doc = fixtureJson("speak/recap_job_v1.json");
  const jobId = "job-0000-0001";
  const exp = Math.floor(NOW.getTime() / 1000) + 60;
  const ticket = await makeTicket(TOKEN, "user-1", jobId, "ln", exp);

  const running = await handleSpeakRecap(pollReq(ticket), deps({ jobs: { [jobId]: { id: jobId, status: "running", result: null } } }).d);
  assertEquals(await running.json(), doc.pending);

  const done = await handleSpeakRecap(pollReq(ticket),
    deps({ jobs: { [jobId]: { id: jobId, status: "done", result: doc.cases[0].worker } } }).d);
  assertEquals(done.status, 200);
  assertEquals(await done.json(), doc.cases[0].status);

  const failed = await handleSpeakRecap(pollReq(ticket), deps({ jobs: { [jobId]: { id: jobId, status: "failed", error: "x" } } }).d);
  assertEquals(await failed.json(), doc.failed);

  const stranger = await handleSpeakRecap(pollReq(ticket), deps({ user: "user-2", jobs: { [jobId]: { status: "done" } } }).d);
  assertEquals(stranger.status, 403);
  assertEquals((await handleSpeakRecap(pollReq("garbage"), deps().d)).status, 403);
});
