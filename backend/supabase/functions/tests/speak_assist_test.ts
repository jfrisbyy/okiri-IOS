import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";
import { handleSpeakAssist, type SpeakAssistDeps } from "../_shared/speak_assist.ts";

const bridge = {
  v: 1,
  mode: "bridge",
  sessionId: "synthetic-french-journal",
  generation: 1,
  revision: 4,
  range: [5, 6],
  language: "fr",
  nativeLanguage: "en",
  level: "A2",
  span: "hardware store",
  before: "Hier je suis allé au",
  after: "pour",
  beforeInSentence: 5,
  learningLemmaIds: [],
  checkTarget: false,
};

const segment = {
  v: 1,
  mode: "segment",
  sessionId: bridge.sessionId,
  generation: 1,
  revision: 7,
  range: [5, 6],
  language: "fr",
  nativeLanguage: "en",
  sourceLanguages: ["es"],
  words: [{ i: 5, w: "ferretería" }, { i: 6, w: "pour" }],
};

function post(body: unknown): Request {
  return new Request("https://test.invalid/functions/v1/speak-assist", { method: "POST", body: JSON.stringify(body) });
}

function deps(...answers: unknown[]) {
  const payloads: Record<string, unknown>[] = [];
  const ports: SpeakAssistDeps = {
    userId: () => Promise.resolve("synthetic-jwt-user"),
    consume: () => Promise.resolve(true),
    secret: () => undefined,
    aiConsent: () => Promise.resolve(true),
    fetch: () => Promise.reject(new Error("network in replay")),
    now: () => new Date(0),
    complete: (_system, user) => {
      payloads.push(JSON.parse(user));
      assert(answers.length > 0, "unexpected provider call");
      return Promise.resolve(JSON.stringify(answers.shift()));
    },
    lookup: (_language, forms) => Promise.resolve(forms.map((form) => ({ form, lemmaId: 42, band: 7 }))),
  };
  return { ports, payloads };
}

Deno.test("assist bridge validates fit, retries invalid output, and attaches lexicon without sending identity", async () => {
  const replay = deps(
    { aside: false, candidates: [{ replaceBefore: 1, fragment: "à la quincaillerie pour" }] },
    { aside: false, candidates: [{ replaceBefore: 1, fragment: "à la quincaillerie" }] },
  );
  const response = await handleSpeakAssist(post(bridge), replay.ports);
  assertEquals(response.status, 200);
  assertEquals(await response.json(), {
    v: 1,
    aside: false,
    isTargetWord: false,
    candidates: [{
      replaceBefore: 1,
      fragment: "à la quincaillerie",
      lex: { lemmaIds: [42, 42, 42], bands: [7, 7, 7] },
    }],
  });
  assertEquals(replay.payloads.length, 2);
  for (const payload of replay.payloads) {
    assertEquals(payload.before, bridge.before);
    assertEquals(payload.after, bridge.after);
    for (const field of ["sessionId", "generation", "revision", "range", "learningLemmaIds"]) {
      assert(!(field in payload));
    }
  }
});

Deno.test("assist requires the signed-in user and consent before model or lexicon work", async () => {
  const replay = deps();
  assertEquals(
    (await handleSpeakAssist(post(bridge), { ...replay.ports, userId: () => Promise.resolve(null) })).status,
    401,
  );
  assertEquals(
    (await handleSpeakAssist(post(bridge), { ...replay.ports, aiConsent: () => Promise.resolve(false) })).status,
    403,
  );
  assertEquals((await handleSpeakAssist(post({ ...bridge, before: "word ".repeat(13) }), replay.ports)).status, 400);
  assertEquals((await handleSpeakAssist(post({ ...bridge, sourceLanguage: "sw" }), replay.ports)).status, 400);
  assertEquals(replay.payloads, []);
});

Deno.test("segment assist validates third-language capability and attaches the original request scope", async () => {
  const spans = [{ at: [5, 5], l: "u", sourceLanguage: "es", said: "ferretería", meta: false }];
  const replay = deps({ sessionId: "other", generation: 9, spans }, { spans: [{ ...spans[0], said: "other" }] });
  const result = await handleSpeakAssist(post(segment), replay.ports);
  assertEquals(result.status, 200);
  assertEquals(await result.json(), {
    v: 1,
    sessionId: bridge.sessionId,
    generation: 1,
    revision: 7,
    range: [5, 6],
    spans,
  });
  assertEquals((await handleSpeakAssist(post(segment), replay.ports)).status, 502);
  assertEquals((await handleSpeakAssist(post({ ...segment, sourceLanguages: ["sw"] }), replay.ports)).status, 400);
  assertEquals(replay.payloads.length, 2);
  assertEquals(replay.payloads[0], {
    language: "fr",
    nativeLanguage: "en",
    sourceLanguages: ["es"],
    words: segment.words,
  });
});

Deno.test("segment assist forwards only word indexes and text even when words carry nested private metadata", async () => {
  const replay = deps({ spans: [] });
  const input = { ...segment, words: segment.words.map((word) => ({ ...word, account: "private", detail: { sessionId: "private" } })) };
  assertEquals((await handleSpeakAssist(post(input), replay.ports)).status, 200);
  assertEquals(replay.payloads[0].words, segment.words);
});

Deno.test("a withdrawal during the lexicon lookup stops the bridge before its first completion", async () => {
  const replay = deps({ aside: true, candidates: [] });
  replay.ports.lookup = () => {
    replay.ports.aiConsent = () => Promise.resolve(false);
    return Promise.resolve([]);
  };
  const response = await handleSpeakAssist(post({ ...bridge, span: "shop", checkTarget: true }), replay.ports);
  assertEquals(response.status, 403);
  assertEquals(replay.payloads, []);
});
