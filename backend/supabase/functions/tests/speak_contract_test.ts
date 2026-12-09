// Speaking engine contracts (SE-0, wave 2): the shared fixtures under fixtures/speak/ are byte-identical in the iOS
// test target, every fixture conforms, the malformed cases are refused, and routing (one per-language recogniser choice)
// resolves every fixture case from CONFIG.speak.routing exactly as the phone does. Placeholder tokens only; French and the synthetic "xx".

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import {
  analysisProblems,
  bridgeProblems,
  recapProblems,
  segmentProblems,
  segmentRequestProblems,
  sessionProblems,
  type SpeakActivity,
  SPEAK_TIERS,
  transcribeStatusProblems,
} from "../_shared/speak_contract.ts";
import { baseLanguage, languagesInTier, resolveRoute, routeConfigBody, routingTable } from "../_shared/speak_route.ts";
import { fixtureBytes, fixtureJson, IOS_FIXTURES_DIR } from "./support/fixtures.ts";

const V = CONFIG.speak.contractVersion;
const FILES = ["session_v1.json", "assist_v1.json", "analysis_v1.json", "recap_v1.json", "routing_v1.json", "transcribe_v1.json"];
// deno-lint-ignore no-explicit-any
const clone = (x: any) => JSON.parse(JSON.stringify(x));

Deno.test("the speaking fixtures are byte-identical in the iOS test target and carry the contract version", () => {
  for (const name of FILES) {
    const path = `speak/${name}`;
    assertEquals([...fixtureBytes(path)], [...fixtureBytes(path, IOS_FIXTURES_DIR)], name);
    assertEquals(fixtureJson(path).v, V, name);
  }
});

Deno.test("sessions conform for French and xx; malformed sessions are refused", () => {
  const { sessions } = fixtureJson("speak/session_v1.json");
  assertEquals(new Set(sessions.map((s: { language: string }) => s.language)), new Set(["fr", "xx"]));
  for (const s of sessions) assertEquals(sessionProblems(s, V), [], s.language);
  const bad = clone(sessions[0]);
  bad.words[2].i = 7;
  bad.sentences = [[0, 99]];
  bad.nativeLanguage = bad.language;
  bad.bridges[0].replaceBefore = 3;
  const problems = sessionProblems(bad, V);
  assert(problems.some((p) => p.includes("must equal its position")));
  assert(problems.some((p) => p.startsWith("sentences")));
  assert(problems.some((p) => p.includes("must differ")));
  assert(problems.some((p) => p.startsWith("bridges")));
});

Deno.test("bridge and span-detection pairs conform; a span that does not echo, or an aside with candidates, is refused", () => {
  const doc = fixtureJson("speak/assist_v1.json");
  for (const pair of doc.bridge) assertEquals(bridgeProblems(pair.request, pair.response, V), [], pair.request.language);
  for (const pair of doc.segment) assertEquals(segmentProblems(pair.request, pair.response, V), [], pair.request.language);
  const aside = clone(doc.bridge[0]);
  aside.response.aside = true;
  assert(bridgeProblems(aside.request, aside.response, V).length > 0);
  const many = clone(doc.bridge[0]);
  many.request.learningLemmaIds = Array.from({ length: 21 }, (_, i) => i);
  assert(bridgeProblems(many.request, many.response, V).some((p) => p.includes("≤ 20")));
  const echo = clone(doc.segment[0]);
  echo.response.spans[0].said = "invented words";
  assert(segmentProblems(echo.request, echo.response, V).some((p) => p.includes("echo")));
});

Deno.test("scoped segment batches validate revision, global indices, nested echoes and source capability", () => {
  const request = {
    v: V,
    mode: "segment",
    sessionId: "synthetic-journal",
    language: "fr",
    nativeLanguage: "en",
    generation: 4,
    revision: 2,
    range: [8, 12],
    sourceLanguages: ["es"],
    words: ["ferretería", "Claude", "I", "said", "‘hardware store’"].map((w, i) => ({ w, i: i + 8 })),
  };
  const response = {
    v: V,
    sessionId: request.sessionId,
    generation: request.generation,
    revision: request.revision,
    range: request.range,
    spans: [
      { at: [8, 8], l: "u", said: "ferretería", sourceLanguage: "es" },
      { at: [9, 9], l: "u", said: "Claude" },
      { at: [10, 12], l: "u", said: "I said ‘hardware store’", aside: true },
    ],
  };
  assertEquals(segmentRequestProblems(request, V), []);
  assertEquals(segmentProblems(request, response, V), []);
  assert(segmentProblems(request, { ...response, revision: 1 }, V).some((p) => p.includes("scope")));
  assert(segmentProblems(request, { ...response, generation: 3 }, V).some((p) => p.includes("scope")));
  assert(segmentProblems(request, { ...response, range: [8, 11] }, V).some((p) => p.includes("scope")));
  assert(segmentRequestProblems({ ...request, sourceLanguages: ["en"] }, V).some((p) => p.includes("capability")));
  assert(segmentRequestProblems({ ...request, words: request.words.slice(1) }, V).some((p) => p.includes("range")));
  assert(segmentRequestProblems({ ...request, words: [null] }, V).some((p) => p.includes("words")));

  const span = response.spans[0];
  const validateSpan = (candidate: unknown) => segmentProblems(request, { ...response, spans: [candidate] }, V);
  assert(validateSpan({ ...span, sourceLanguage: "it" }).some((p) => p.includes("malformed")));
  assert(validateSpan({ ...span, said: "ferreteria" }).some((p) => p.includes("echo")));
  assert(validateSpan({ ...span, at: [8, Number.MAX_SAFE_INTEGER] }).some((p) => p.includes("echo")));
  assert(segmentProblems(request, { ...response, spans: [span, span] }, V).some((p) => p.includes("overlaps")));
});

Deno.test("analysis pairs conform; a hallucinated span or a grammar switch without a concept is refused", () => {
  const { cases } = fixtureJson("speak/analysis_v1.json");
  assertEquals(new Set(cases.map((c: { request: { language: string } }) => c.request.language)), new Set(["fr", "xx"]));
  for (const c of cases) assertEquals(analysisProblems(c.request, c.response, V), [], c.request.language);
  const kinds = new Set(cases.flatMap((c: { response: { switches: { kind: string }[] } }) => c.response.switches.map((s) => s.kind)));
  assertEquals(kinds, new Set(["word", "phrase", "grammar"]));
  const bad = clone(cases[0]);
  bad.response.issues[0].said = "not what was said";
  bad.response.switches[2].conceptId = null;
  bad.response.uses[0].m = "m-unsent";
  const problems = analysisProblems(bad.request, bad.response, V);
  assert(problems.some((p) => p.includes("issues[0]")));
  assert(problems.some((p) => p.includes("names a concept")));
  assert(problems.some((p) => p.startsWith("uses[0]")));
});

Deno.test("recap cards and transcribe states conform; a recap never opens on an error and never has a score", () => {
  for (const r of fixtureJson("speak/recap_v1.json").recaps) assertEquals(recapProblems(r, V), []);
  const job = fixtureJson("speak/transcribe_v1.json");
  assertEquals(transcribeStatusProblems(job.running, V), []);
  assertEquals(transcribeStatusProblems(job.done, V), []);
  const early = clone(job.running);
  early.missing = [0];
  assert(transcribeStatusProblems(early, V).some((p) => p.includes("missing only after done")));
  const wordsTooSoon = clone(job.running);
  wordsTooSoon.chunks[0].words = [];
  assert(transcribeStatusProblems(wordsTooSoon, V).some((p) => p.includes("words only when done")));
  const bad = clone(fixtureJson("speak/recap_v1.json").recaps[0]);
  bad.items.reverse();
  bad.score = 80;
  const problems = recapProblems(bad, V);
  assert(problems.some((p) => p.includes("slot 1")));
  assert(problems.some((p) => p.includes("never a score")));
});

Deno.test("routing: the fixture's table IS CONFIG.speak.routing and every case resolves as the phone resolves it", () => {
  const doc = fixtureJson("speak/routing_v1.json");
  assertEquals(doc.table, routingTable());
  for (const c of doc.cases) {
    assertEquals(resolveRoute(c.language, c.nativeLanguage, c.activity as SpeakActivity, routingTable()),
      { route: c.route, recogniser: c.recogniser, liveBridges: c.liveBridges }, `${c.language}/${c.nativeLanguage}/${c.activity}`);
  }
  assertEquals(doc.modes, CONFIG.speak.modes);
  assertEquals(routeConfigBody(), { v: V, table: doc.table, modes: doc.modes });
});

Deno.test("routing rules: one recogniser choice per language; the agents for calls; the journal never on agents", () => {
  const t = routingTable();
  assertEquals(t.agentLanguages.length, 25);
  for (const code of ["ln", "ht", "ig"]) {
    assert(!t.agentLanguages.includes(code), code);
    assertEquals(t.recognisers[code], "chunked", code);
    for (const activity of ["kiriCall", "scenario", "journal"] as SpeakActivity[]) {
      assertEquals(resolveRoute(code, "en", activity, t), { route: "ownPipeline", recogniser: "chunked", liveBridges: false }, `${code}/${activity}`);
    }
  }
  assertEquals(t.recognisers.sw, "liveTarget", "Swahili: a live target-language recogniser (design §11.4)");
  for (const code of t.agentLanguages) assert(resolveRoute(code, "en", "journal", t).route !== "elevenLabsAgent", code);
  // Live bridges only where the recogniser tags both languages of the pair; every other pair runs target-only.
  for (const [code, tier] of Object.entries(t.recognisers)) {
    for (const native of ["en", "zh"]) {
      if (code === native) continue;
      const d = resolveRoute(code, native, "journal", t);
      assertEquals(d.route, "ownPipeline");
      assertEquals(d.liveBridges, tier === "liveTagged" && t.recognisers[native] === "liveTagged", `${code}/${native}`);
      assertEquals(d.recogniser, tier === "liveTagged" && !d.liveBridges ? "liveTarget" : tier, `${code}/${native}`);
    }
  }
  for (const activity of ["kiriCall", "scenario", "journal"] as SpeakActivity[]) {
    assertEquals(resolveRoute("xx", "en", activity, t).route, "unavailable");
  }
  assertEquals(baseLanguage(" fr-FR "), "fr");
  assertEquals(resolveRoute("fr_CA", "en-US", "journal", t), resolveRoute("fr", "en", "journal", t));
  // Every routed code is a plain ISO 639 code with a known tier, and each tier lists its languages once.
  assert(t.agentLanguages.every((c) => /^[a-z]{2,3}$/.test(c)));
  assertEquals(new Set(t.agentLanguages).size, t.agentLanguages.length);
  for (const [code, tier] of Object.entries(t.recognisers)) {
    assert(/^[a-z]{2,3}$/.test(code), code);
    assert(SPEAK_TIERS.includes(tier), `${code}: ${tier}`);
  }
  assertEquals(languagesInTier("chunked", t).sort(), ["ht", "ig", "ln"]);
});
