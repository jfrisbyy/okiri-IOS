// Run the Edge Function handlers with the repository's in-memory Supabase ports.
import { strict as assert } from "node:assert";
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
db.setResolver((table, calls) => {
  if (table === "ingest_runs") return { data: { id: 1 }, error: null };
  if (table === "lesson_library") lessonQueries.push(calls);
  return { data: [], count: 100, error: null };
});
db.setRpcResolver(() => ({ data: [], error: null }));
await import(new URL("feed/index.ts", bundle));
const feed = handler;
await import(new URL("lesson_starter/index.ts", bundle));
const starter = handler;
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
} else {
  assert.equal(db.log.length, 0);
}

const fallback = await feed(new Request("https://fixture.invalid/feed?level=A1"));
assert.equal(fallback.status, 200);
assert.equal(db.log.find(({ rpc }) => rpc === "feed_candidates")?.args.p_language, "fr");
console.log(JSON.stringify({ phase, feed: feedResult.status, starter: starterResult.status }));
