// Run the Edge Function handlers with the repository's in-memory Supabase ports.
import { strict as assert } from "node:assert";
import { readFileSync } from "node:fs";
import { register } from "node:module";
import { pathToFileURL } from "node:url";
import * as db from "../node-test-shim/fake_supabase.mjs";

register("../node-test-shim/hooks.mjs", import.meta.url);
const [bundlePath, phase] = process.argv.slice(2);
const bundle = pathToFileURL(bundlePath + "/");
const enabled = phase === "active";
const environment = {
  SUPABASE_URL: "https://fixture.invalid",
  SUPABASE_SERVICE_ROLE_KEY: "fixture",
  CLIP_POOL_CRON_SECRET: "fixture",
  OPENROUTER_API_KEY: "fixture",
};
let handler;
globalThis.Deno = { serve: (fn) => { handler = fn; }, env: { get: (name) => environment[name] } };
globalThis.fetch = () => { throw new Error("unexpected provider call in target-pack replay"); };

const lessonQueries = [];
const lemmaQueries = [];
const lemmaRows = ["tgt-a", "tgt-b", "tgt-c", "tgt-d"].map((lemma, index) => ({ id: 101 + index, lemma, band: 1 }));
const packId = "core:eo:101.102.103.104";
const fixture = JSON.parse(readFileSync(new URL("../../supabase/functions/tests/fixtures/lessons/library_responses.json", import.meta.url)));
const { item } = fixture.responses.find((response) => response.item.type === "word_pack");
const savedPack = { item: { ...item, language: "eo", packId, personal: false }, status: "active", judge_score: 1 };
db.setResolver((table, calls) => {
  if (table === "ingest_runs") return { data: { id: 1 }, error: null };
  if (table === "lesson_library") lessonQueries.push(calls);
  if (table === "lemmas") {
    lemmaQueries.push(calls);
    const target = calls.find(([op, [field]]) => op === "eq" && field === "language")?.[1][1];
    return { data: target === "eo" ? lemmaRows : [], error: null };
  }
  return { data: [], count: 100, error: null };
});
db.setRpcResolver((name, args) => ({
  data: name === "lesson_candidates" && args.p_language === "eo" && args.p_type === "word_pack" ? [savedPack] : [],
  error: null,
}));
await import(new URL("feed/index.ts", bundle));
const feed = handler;
await import(new URL("lesson_starter/index.ts", bundle));
const starter = handler;
await import(new URL("lessons/index.ts", bundle));
const lessons = handler;
const { isTargetLanguage, resolveLanguage } = await import(new URL("_shared/languages.ts", bundle));
const { CONFIG } = await import(new URL("_shared/config.ts", bundle));

const request = (endpoint, body) => new Request("https://fixture.invalid/" + endpoint, {
  method: "POST",
  headers: { "x-okiri-cron-secret": "fixture" },
  body: JSON.stringify(body),
});
const feedResult = await feed(request("feed", {
  v: 2,
  requestId: "f2954c01-8a24-4b89-8466-ae67ad8c3c13",
  language: "eo",
  nativeLanguage: "en",
  level: "A1",
  kinds: ["short"],
}));
const starterResult = await starter(request("lesson_starter?wait=1", {
  language: "eo",
  natives: ["en"],
  types: ["micro_lesson"],
}));
assert.equal(feedResult.status, enabled ? 200 : 400, await feedResult.clone().text());
assert.equal(starterResult.status, enabled ? 200 : 400, await starterResult.clone().text());
assert.equal(isTargetLanguage("eo"), false, "starter registration changed originals target admission");

const trackResult = await lessons(request("lessons", { v: 1, op: "track", language: "eo", band: 1 }));
const get = (need) => lessons(request("lessons", {
  v: 1,
  op: "get",
  requestId: "f2954c01-8a24-4b89-8466-ae67ad8c3c13",
  need: { language: "eo", nativeLanguage: "en", level: "A1", ...need },
}));
const packResult = await get({ type: "word_pack", packId });
assert.equal(trackResult.status, enabled ? 200 : 400, await trackResult.clone().text());
assert.equal(packResult.status, enabled ? 200 : 400, await packResult.clone().text());

if (enabled) {
  const registration = resolveLanguage("eo", CONFIG);
  assert.equal(registration.value.targetProfile.code, "eo");
  assert.equal(registration.value.targetProfile.packVersion, "1");
  assert.equal(db.log.find(({ rpc }) => rpc === "feed_candidates_v2")?.args.p.language, "eo");
  assert.deepEqual((await starterResult.json()).result, { generated: 0, present: 1, failed: 0, stopped: "done" });
  assert(lessonQueries[0].some(([op, [field, value]]) => op === "eq" && field === "concept_id" && value === "greetings"));
  const outside = await starter(request("lesson_starter?wait=1", {
    language: "eo",
    concepts: [{ id: "foreign-concept", level: "A1" }],
  }));
  assert.equal(outside.status, 400);
  assert.equal((await outside.json()).error, "concept is outside the active target pack");
  const { packs } = await trackResult.json();
  assert.deepEqual(packs, [{ packId, kind: "word", band: 1, ordinal: 0, lemmaIds: [101, 102, 103, 104] }]);
  const pack = await packResult.json();
  assert.equal(pack.item.language, "eo");
  assert.equal(pack.reused, true);
  assert.deepEqual(pack.pack, { packId, lemmas: lemmaRows.map(({ id, lemma, band }) => ({ lemmaId: id, target: lemma, band })) });
  assert(lemmaQueries.every((calls) => calls.some(([op, [field, language]]) => op === "eq" && field === "language" && language === "eo")));
  const wrongPack = await get({ type: "word_pack", language: "fr", packId });
  assert.equal(wrongPack.status, 400);
  const wrongConcept = await get({ type: "micro_lesson", conceptId: "foreign-concept" });
  assert.equal(wrongConcept.status, 400);
  assert.equal((await wrongConcept.json()).error, "concept is outside the active target pack");
  const knownConcept = await get({ type: "micro_lesson", conceptId: "greetings" });
  assert.equal(knownConcept.status, 404);
  assert.equal((await knownConcept.json()).error, "no_shared_item");
} else {
  assert.equal(db.log.length, 0);
}

const fallback = await feed(new Request("https://fixture.invalid/feed?level=A1"));
assert.equal(fallback.status, 200);
assert.equal(db.log.find(({ rpc }) => rpc === "feed_candidates")?.args.p_language, "fr");
const frenchTrack = await lessons(request("lessons", { v: 1, op: "track", language: "fr", band: 1 }));
assert.equal(frenchTrack.status, 200);
assert.deepEqual((await frenchTrack.json()).packs, []);
console.log(JSON.stringify({
  phase, feed: feedResult.status, starter: starterResult.status, lessonTrack: trackResult.status, lessonPack: packResult.status,
}));
