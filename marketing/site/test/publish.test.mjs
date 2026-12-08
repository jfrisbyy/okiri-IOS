import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { approve, publishDay } from "../lib/publish.mjs";
import { loadPages, savePage } from "../lib/model.mjs";
import { MemoryStore } from "../lib/store.mjs";
import { cfg, fullWaysPage, langs, runner, tmp } from "./helpers.mjs";

function dirWith(pages) {
  const dir = tmp();
  for (const p of pages) savePage(dir, p);
  return dir;
}
const variant = (i) => {
  const p = fullWaysPage(`fr-ways-v${i}`);
  p.slug = `v${i}`;
  p.title = `Variant ${i} of the complete test page`;
  p.body.intro_en += ` Variant ${i}: ${"distinct words for this variant number ".repeat(i + 1)}`;
  p.body.ways = [...p.body.ways.slice(i % 5), ...p.body.ways.slice(0, i % 5)];
  p.body.faq = [{ q_en: `Variant question ${i}?`, a_en: `Variant answer ${i}.` }, { q_en: `Second ${i}?`, a_en: `Second answer ${i}.` }];
  return p;
};

test("passing drafts publish within the quota; state records the first day", async () => {
  const store = new MemoryStore();
  const C = cfg({ site: { quality: { duplicate_jaccard: 0.99 } } });
  const dir = dirWith([0, 1, 2, 3, 4].map(variant));
  const res = await publishDay({ cfg: C, lang: "fr", langCfg: langs().fr, day: "2026-12-08", dir, store, runner: runner() });
  const ways = res.quota.mix.ways;
  assert.equal(res.published.length, ways, JSON.stringify(res.results.map((r) => [r.id, r.action, r.reasons?.[0]])));
  assert.equal(res.results.filter((r) => r.action === "waiting").length, 5 - ways);
  assert.equal((await store.getDoc("languages")).fr.first_day, "2026-12-08");
  assert.equal((await store.all("published")).length, ways);
  const after = loadPages(dir);
  assert.equal(after.filter((p) => p.status === "published" && p.published_on === "2026-12-08").length, ways);
  assert.ok(res.spot_check.length <= C.site.quota.sample_spot_check);
});

test("dry run writes nothing; mock reviews never publish", async () => {
  const store = new MemoryStore();
  const dir = dirWith([variant(1)]);
  const before = fs.readFileSync(path.join(dir, "fr-ways-v1.json"), "utf8");
  const dry = await publishDay({ cfg: cfg(), lang: "fr", langCfg: langs().fr, day: "2026-12-08", dir, store, runner: runner(), dryRun: true });
  assert.equal(dry.results[0].action, "published");
  assert.equal(fs.readFileSync(path.join(dir, "fr-ways-v1.json"), "utf8"), before);
  assert.equal((await store.all("published")).length, 0);
  const mock = await publishDay({ cfg: cfg(), lang: "fr", langCfg: langs().fr, day: "2026-12-08", dir, store, runner: runner({ live: false }) });
  assert.equal(mock.results[0].action, "failed");
});

test("never-auto pages wait for the owner, then publish", async () => {
  const store = new MemoryStore();
  const p = variant(2);
  p.body.intro_en += " Mentions the election.";
  const dir = dirWith([p]);
  const r1 = await publishDay({ cfg: cfg(), lang: "fr", langCfg: langs().fr, day: "2026-12-08", dir, store, runner: runner() });
  assert.equal(r1.results[0].action, "needs_owner");
  assert.equal(loadPages(dir)[0].status, "review");
  approve(dir, p.id, "owner");
  const r2 = await publishDay({ cfg: cfg(), lang: "fr", langCfg: langs().fr, day: "2026-12-08", dir, store, runner: runner() });
  assert.equal(r2.results[0].action, "published");
});

test("seeds are never candidates", async () => {
  const dir = dirWith([{ ...variant(3), status: "seed" }]);
  const r = await publishDay({ cfg: cfg(), lang: "fr", langCfg: langs().fr, day: "2026-12-08", dir, store: new MemoryStore(), runner: runner() });
  assert.equal(r.results.length, 0);
});
