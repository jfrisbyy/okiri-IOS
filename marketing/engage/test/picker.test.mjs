// The target picker: safety skips (possible minors, sensitive and tragic topics, politics, pile-ons,
// nothing to judge), categories, the mix quota, owner-pasted links first, the seen list.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { classify, pickTargets, safetySkip, sensitivityKeywords } from "../picker.mjs";
import { postKey } from "../sources/common.mjs";
import { parseLinks } from "../sources/pasted.mjs";
import { TasteModel } from "../../ideas/taste.mjs";
import { MARKETING_DIR } from "../../ideas/config.mjs";
import { NOW, allCfg } from "./helpers.mjs";

const ALL = allCfg();
const CFG = ALL.engage;
const SENS = sensitivityKeywords(ALL);
const H = 3_600_000;
const post = (text, extra = {}) => ({ source: "instagram", lang: "fr", platform: "instagram", url: `https://www.instagram.com/p/${Buffer.from(text ?? "x").toString("hex").slice(0, 16)}/`, open_url: "x", link_kind: "post", text, published_at: new Date(NOW - 5 * H).toISOString(), signal: 0.5, ...extra });
const skip = (text, extra) => safetySkip(post(text, extra), { cfg: CFG, sensitive: SENS, now: NOW });

test("possible minors are skipped; when unsure, skip", () => {
  for (const s of ["im 14 and this app hates me", "I'm 15 years old and learning French", "8th grade French class be like", "middle school French was a crime against me", "my mom made me do my French lesson",
    "French homework due tomorrow and I'm crying", "my teacher gave us a quiz today", "learning French with my kids"]) {
    assert.equal(skip(s)?.reason, "minor", s);
  }
  assert.equal(skip("cute", { author_hint: { minor: true } })?.reason, "minor");
  assert.equal(skip(null)?.reason, "no_text", "nothing to judge: skip");
  // adults talking about school in the past, or about their study time, are not minors
  for (const s of ["3 years of French in high school and I froze when the waiter talked", "I'm 3 months into French and finally dreaming in it", "took French class in college, remember nothing"]) {
    assert.equal(skip(s), null, s);
  }
});

test("sensitive, tragic and political posts are skipped; slang is not a tragedy", () => {
  assert.equal(skip("praying for the flood victims")?.reason, "sensitive");
  assert.equal(skip("RIP to the legend who died yesterday")?.reason, "sensitive");
  assert.equal(skip("the election debate but in French")?.reason, "political");
  assert.equal(skip("what the president said in French")?.reason, "political");
  assert.equal(skip("learning French because of the war")?.reason, "sensitive");
  assert.equal(skip("cute", { sensitivity: ["religion"] })?.reason, "sensitive", "the Scout's own flags count");
  assert.equal(skip("i'm dead 💀 this audio lesson"), null);
  assert.equal(skip("killed it at my oral exam!!"), null);
});

test("posts where a comment would pile on a person are skipped", () => {
  assert.equal(skip("this guy's accent is so embarrassing")?.reason, "pile_on");
  assert.equal(skip("ratio this clown")?.reason, "pile_on");
  assert.equal(skip("my pronunciation attempt, be nice", { metrics: { likes: 40, comments: 800 } })?.reason, "pile_on");
  assert.equal(skip("my pronunciation attempt, be nice", { metrics: { likes: 4000, comments: 800 } }), null);
});

test("old posts are skipped, but owner-pasted links and Scout leads are not judged by age", () => {
  assert.equal(skip("streak guilt", { published_at: new Date(NOW - 100 * H).toISOString() })?.reason, "stale");
  assert.equal(skip("streak guilt", { published_at: new Date(NOW - 100 * H).toISOString(), owner_pasted: true }), null);
  assert.equal(skip("famous clip", { published_at: "2013-03-06T00:00:00Z", link_kind: "search" }), null);
});

test("categories from English keywords, hashtags and hints; app-recommendation posts are flagged", () => {
  assert.equal(classify(post("400 day streak and I still can't order a coffee"), CFG).category, "complaint");
  assert.equal(classify(post("pov: you finally get the joke"), CFG).category, "meme");
  assert.equal(classify(post("day 100 and I understood a whole podcast"), CFG).category, "learner_win");
  assert.equal(classify(post("this street interview clip and the slang"), CFG).category, "viral_clip");
  assert.equal(classify(post("hello", { hashtag: "languagememes" }), CFG).category, "meme");
  assert.equal(classify(post("a cat"), CFG), null);
  assert.equal(classify(post("x", { category_hint: "learner_win" }), CFG).category, "learner_win");
});

test("the fixture day: every skip the fixture expects, 15-25 targets, the mix quota, pasted first", () => {
  const fx = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, CFG.sources.instagram.fixture), "utf8"));
  const posts = fx.posts.map((p, i) => post(p.caption?.replaceAll("{name}", "French") ?? null, { url: `https://www.instagram.com/p/fx${i}/`, published_at: new Date(NOW - p.age_hours * H).toISOString(), metrics: { likes: p.likes, comments: p.comments }, expect: p.expect }));
  posts.push({ ...post("the owl guilt-tripped me", { source: "pasted", platform: "tiktok", url: "https://www.tiktok.com/@a/video/1", owner_pasted: true, signal: 0.9 }) });
  const model = new TasteModel(ALL.ideas.taste);
  const r = pickTargets(posts, { cfg: CFG, allCfg: ALL, lang: "fr", model, now: NOW });
  const skippedUrls = new Map(r.skipped.map((s) => [s.url, s.reason]));
  for (const p of posts) {
    if (!p.expect?.startsWith("skip")) continue;
    assert.ok(skippedUrls.has(p.url), `${p.text} should be skipped (${p.expect})`);
  }
  for (const p of posts.filter((x) => x.expect && !x.expect.startsWith("skip"))) assert.ok(!skippedUrls.has(p.url), `${p.text} kept`);
  const n = r.primary.length;
  assert.ok(n >= CFG.per_day.min && n <= CFG.per_day.max, `${n} targets`);
  assert.equal(r.primary[0].source, "pasted");
  const sum = Object.values(r.quota).reduce((a, b) => a + b, 0);
  assert.equal(sum, n);
  const by = {};
  for (const t of r.primary) by[t.category] = (by[t.category] ?? 0) + 1;
  for (const [c, q] of Object.entries(r.quota)) {
    if (c !== "viral_clip") assert.ok(by[c] >= q, `${c}: ${by[c]} of quota ${q}`);
  }
  assert.ok(r.primary.every((t) => t.why.length >= 2 && Number.isInteger(t.score)));
  const recs = r.primary.find((t) => /what app should I use/.test(t.text));
  assert.equal(recs.asks_for_app_recs, true);
  // the seen list: the same posts are not targeted again
  const again = pickTargets(posts, { cfg: CFG, allCfg: ALL, lang: "fr", model, now: NOW, seen: new Set(r.primary.map(postKey)) });
  assert.ok(again.primary.every((t) => !r.primary.some((x) => x.id === t.id)));
  assert.equal(again.skipped_counts.seen, r.primary.length);
});

test("owner-pasted links file: TikTok and Instagram only, notes and categories", () => {
  const { rows, errors } = parseLinks([
    "# my links", "https://www.tiktok.com/@a/video/1 | complains about streak guilt | added=2026-12-08",
    "https://www.instagram.com/reel/xyz/ | day 100 post | category=learner_win", "https://youtube.com/watch?v=1 | nope", "https://vm.tiktok.com/abc/",
  ].join("\n"));
  assert.equal(rows.length, 3);
  assert.deepEqual(rows.map((r) => r.platform), ["tiktok", "instagram", "tiktok"]);
  assert.equal(rows[0].note, "complains about streak guilt");
  assert.equal(rows[1].category, "learner_win");
  assert.match(errors[0].why, /not a TikTok or Instagram link/);
});
