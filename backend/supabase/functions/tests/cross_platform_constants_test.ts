// Wave-1 integration: the constants the device and the server must agree on are
// written twice (Tuning.swift / TargetLanguageConfig.swift on the device,
// CONFIG / the v2 contract on the server). This reads the Swift sources and fails
// when a pair drifts. Values only: no target-language text is read or compared.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { MAX_TOPICS_PER_ITEM } from "../_shared/feed_v2_contract.ts";

const IOS = new URL("../../../../ios/Okiri/", import.meta.url);
const tuning = Deno.readTextFileSync(new URL("Services/Tuning.swift", IOS));
const languageConfig = Deno.readTextFileSync(new URL("Models/TargetLanguageConfig.swift", IOS));
const wire = Deno.readTextFileSync(new URL("Models/FeedWireV2.swift", IOS));

/** The literal value of `static let <name>: <Type> = <value>` in a Swift source. */
function swiftNumber(source: string, name: string): number {
  const m = new RegExp(`static let ${name}(?::\\s*[A-Za-z]+)?\\s*=\\s*([0-9_.* ]+)`).exec(source);
  assert(m, `${name} not found`);
  const parts = m[1].replaceAll("_", "").split("*").map((p) => Number(p.trim()));
  assert(parts.every(Number.isFinite), `${name}: not a plain number (${m[1]})`);
  return parts.reduce((a, b) => a * b, 1);
}

Deno.test("topic tree: spread shares and the per-item limit agree on device and server (FE-4)", () => {
  assertEquals(swiftNumber(tuning, "feedTasteParentShare"), CONFIG.topics.parentShare);
  assertEquals(swiftNumber(tuning, "feedTasteGrandShare"), CONFIG.topics.grandShare);
  assertEquals(swiftNumber(tuning, "feedTopicsMaxPerItem"), CONFIG.topics.maxPerItem);
  assertEquals(swiftNumber(wire, "maxTopicsPerItem"), MAX_TOPICS_PER_ITEM);
  assertEquals(CONFIG.topics.maxPerItem, MAX_TOPICS_PER_ITEM);
});

Deno.test("telemetry: the device queue respects the events function's limits (FE-2/FE-3)", () => {
  assertEquals(swiftNumber(tuning, "telemetryMaxBatchEvents"), CONFIG.events.maxBatchEvents);
  assertEquals(swiftNumber(tuning, "telemetryMaxEventAgeDays"), CONFIG.events.maxClientAgeDays);
});

Deno.test("band edges of every shipped language agree on device and server (FE-21/FE-5)", () => {
  // The device config's `bandEdges: [...]` inside the shipped language's block, matched by its code.
  for (const [code, lang] of Object.entries(CONFIG.languages)) {
    const block = new RegExp(`code:\\s*"${code}"[\\s\\S]*?bandEdges:\\s*\\[([0-9_,\\s]+)\\]`).exec(languageConfig);
    assert(block, `device config for ${code} has band edges`);
    const edges = block[1].split(",").map((s) => Number(s.replaceAll("_", "").trim())).filter((n) => Number.isFinite(n) && n > 0);
    assertEquals(edges, lang.bandEdges, code);
  }
});

Deno.test("languages wired behind the readiness gate: device and server agree, and none is served (STANDARD §4.2)", () => {
  // Every server gated language has a device config with the same band edges inside `gatedConfig(code: ...)`.
  for (const [code, lang] of Object.entries(CONFIG.gatedLanguages)) {
    assert(!(code in CONFIG.languages), `${code} is gated and served at once`);
    const block = new RegExp(`gatedConfig\\(code:\\s*"${code}"[\\s\\S]*?tokenizerId:\\s*"([^"]+)"[\\s\\S]*?bandEdges:\\s*\\[([0-9_,\\s]+)\\]`).exec(languageConfig);
    assert(block, `device gated config for ${code}`);
    assertEquals(block[1], lang.tokenizerId, code);
    const edges = block[2].split(",").map((s) => Number(s.replaceAll("_", "").trim())).filter((n) => Number.isFinite(n) && n > 0);
    assertEquals(edges, lang.bandEdges, code);
  }
  const deviceGated = [...languageConfig.matchAll(/gatedConfig\(code:\s*"([^"]+)"/g)].map((m) => m[1]).sort();
  assertEquals(deviceGated, Object.keys(CONFIG.gatedLanguages).sort());
});

Deno.test("speak-transcribe: the phone's chunks fit the server's safety caps (one journal path, chunked tier)", () => {
  const t = CONFIG.speak.transcribe;
  assertEquals(swiftNumber(tuning, "speakTranscribeMaxSessionSeconds"), t.maxSessionSeconds);
  assertEquals(swiftNumber(tuning, "speakTranscribeMaxChunkBytes"), t.maxChunkBytes);
  assertEquals(swiftNumber(tuning, "speakTranscribeMaxChunksPerSession"), t.maxChunksPerSession);
  assertEquals(swiftNumber(tuning, "speakTranscribeMaxSeqsPerPoll"), t.maxSeqsPerPoll);
  const min = swiftNumber(tuning, "speakTranscribeChunkMinSeconds");
  const max = swiftNumber(tuning, "speakTranscribeChunkMaxSeconds");
  assert(min >= 10 && max <= 20 && min <= swiftNumber(tuning, "speakTranscribeChunkTargetSeconds"), "about 10–20 s per chunk");
  assert(max <= t.maxChunkSeconds, "the longest planned chunk is accepted");
  assert(Math.ceil(t.maxSessionSeconds / min) + 1 <= t.maxChunksPerSession, "a full session fits the chunk cap");
  assert(/static let speakTranscribeFunction: String = "speak-transcribe"/.test(tuning));
});
