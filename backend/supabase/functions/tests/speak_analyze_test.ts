import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";
import type { LlmRequest } from "../_shared/llm.ts";
import { StubLlm } from "../_shared/llm.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { handleSpeakAnalyze } from "../_shared/speak_analyze.ts";

const owner = "11111111-1111-4111-a111-111111111111";
const entry = {
  v: 1,
  sessionId: "synthetic-private-id",
  mode: "speech",
  language: "fr",
  nativeLanguage: "en",
  level: "A2",
  words: [
    { i: 0, w: "Bonjour", l: "t", c: 0.99 },
    { i: 1, w: "ferretería", l: "u", c: 0.99, sourceLanguage: "es" },
  ],
  sentences: [[0, 1]],
  concepts: [],
  matches: [],
};
const finding = {
  at: [1, 1],
  said: "ferretería",
  target: "quincaillerie",
  kind: "word",
  conceptId: null,
  asked: false,
};

function deps(currentConsent: boolean, allow = true): ProxyDeps & { aiConsent(): Promise<boolean> } {
  return {
    userId: () => Promise.resolve(owner),
    consume: () => Promise.resolve(allow),
    aiConsent: () => Promise.resolve(currentConsent),
    secret: () => undefined,
    fetch: () => Promise.reject(new Error("Unexpected network")),
    now: () => new Date("2026-01-02T00:00:00Z"),
  };
}
function request(account = owner): Request {
  return new Request("https://example.test/speak-analyze", {
    method: "POST",
    headers: { "x-okiri-account": account },
    body: JSON.stringify(entry),
  });
}

Deno.test("analysis is structured, removes the session identity at the provider boundary, and preserves third-language hints", async () => {
  let input: LlmRequest | undefined;
  const llm = new StubLlm({
    speakAnalyze: (req) => {
      input = req;
      return JSON.stringify({ issues: [], switches: [finding], uses: [], wentWell: [] });
    },
  });
  const response = await handleSpeakAnalyze(request(), deps(true), () => llm);
  assertEquals(response.status, 200);
  assertEquals(response.headers.get("cache-control"), "no-store");
  const body = await response.json();
  assertEquals(body.sessionId, entry.sessionId);
  assertEquals(body.switches, [{ ...finding, lex: null }]);
  assert(input?.jsonSchema);
  assertEquals(JSON.parse(input.user).words, entry.words);
  assert(!input.user.includes(entry.sessionId) && !input.user.includes(owner));
});

Deno.test("wrong owner, revoked consent and exhausted cap never send text to analysis", async () => {
  const provider = () => {
    throw new Error("Unexpected provider call");
  };
  assertEquals((await handleSpeakAnalyze(request("wrong-owner"), deps(true), provider)).status, 403);
  const declined = await handleSpeakAnalyze(request(), deps(false), provider);
  assertEquals(declined.status, 403);
  assertEquals((await declined.json()).error, "consent_required");
  assertEquals((await handleSpeakAnalyze(request(), deps(true, false), provider)).status, 429);
});

Deno.test("a fabricated transcript quote is refused without echoing it in the error", async () => {
  const llm = new StubLlm({
    speakAnalyze: JSON.stringify({ issues: [], switches: [{ ...finding, said: "invented" }], uses: [], wentWell: [] }),
  });
  const response = await handleSpeakAnalyze(request(), deps(true), () => llm);
  assertEquals(response.status, 502);
  assertEquals(await response.json(), { error: "invalid analysis reply" });
});

Deno.test("a withdrawal while the recap is being prepared blocks provider access", async () => {
  const ports = deps(true);
  ports.consume = () => {
    ports.aiConsent = () => Promise.resolve(false);
    return Promise.resolve(true);
  };
  const report = await handleSpeakAnalyze(request(), ports, () => new StubLlm({}));
  assertEquals(report.status, 403);
});
