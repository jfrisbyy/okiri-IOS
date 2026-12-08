import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { loadExamples, matchOrder } from "../produce.mjs";
import { carouselRequest, pinRequest, variantRequests, videoRequests } from "../requests.mjs";
import { validateAgainst } from "../../ideas/schema.mjs";
import { MARKETING_DIR } from "../daily.mjs";

const entry = (id, type, lane = "picked", rank = 1, extra = {}) => ({ idea_id: id, lane, rank, card: { id, type, mock: false, ...extra }, trial: null });
const ex = (id, type) => ({ id, type, lang: "fr" });

test("matchOrder: same type first, then any example left, each example once", () => {
  const order = { ideas: [entry("a", "dub", "picked", 1), entry("b", "viral", "picked", 2), entry("c", "phrase", "spare", 3), entry("d", "news", "autofill-evergreen", 4)] };
  const m = matchOrder(order, [ex("x-viral", "viral"), ex("x-story", "story"), ex("x-phrase", "phrase")]);
  const by = Object.fromEntries(m.produced.map((p) => [p.entry.idea_id, [p.example.id, p.stand_in]]));
  assert.deepEqual(by.b, ["x-viral", false]);
  assert.deepEqual(by.c, ["x-phrase", false]);
  assert.deepEqual(by.a, ["x-story", true]);
  assert.deepEqual(m.unproduced.map((u) => u.idea_id), ["d"]);
  assert.match(m.unproduced[0].why, /no rendered example left/);
});

test("matchOrder: a language without examples produces nothing and says why", () => {
  const m = matchOrder({ ideas: [entry("a", "viral")] }, []);
  assert.equal(m.produced.length, 0);
  assert.match(m.unproduced[0].why, /no rendered examples for this language/);
});

test("loadExamples reads the engine's review queue and drops missing scripts", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "okiri-ex-"));
  fs.writeFileSync(path.join(dir, "review-queue.json"), JSON.stringify({ items: [
    { id: "fr-04-phrase", type: "phrase", lang: "fr", script: "content/fr/04-phrase/script.json", video: path.join(dir, "missing.mp4") },
    { id: "fr-99-none", type: "viral", lang: "fr", script: "content/fr/99-none/script.json" },
  ] }));
  const r = loadExamples({ examplesDir: dir, workroot: null, marketingDir: MARKETING_DIR });
  assert.deepEqual(r.byLang.fr.map((x) => x.id), ["fr-04-phrase"]);
  assert.equal(r.byLang.fr[0].video, null);
  assert.match(loadExamples({ examplesDir: null }).why, /OKIRI_EXAMPLES_DIR/);
});

const passRep = { id: "fr-04-phrase", lang: "fr", type: "phrase", status: "pass", publishable: false, mode: "mock", promotable: true, rights_tier: "original", item: "content/fr/04-phrase/script.json" };

test("requests follow contracts/publish-request.schema.json and can never go live", () => {
  const now = Date.parse("2026-12-09T06:30:00Z");
  const idea = entry("fr-x", "phrase");
  const reqs = [
    ...videoRequests(passRep, { video: "/v.mp4", title: "Hook", duration: 20, channels: ["tiktok", "instagram"], day: "2026-12-09", now, idea }),
    ...variantRequests({ ...passRep, id: "fr-x-v1" }, { video: "/v.mp4", title: "Hook", duration: 20, day: "2026-12-09", now, idea, variant: { id: "fr-x-v1", dims: { cut: "fast" } } }),
    carouselRequest({ ...passRep, id: "deck", type: "carousel" }, { platform: "tiktok", photos: ["/a.jpg"], title: "Hook", alt: "Hook", day: "2026-12-09", now }),
    pinRequest({ ...passRep, id: "pin", type: "pin" }, { pin: { image: "/p.png", title: "T", description: "D", link: "https://x.test/", alt: "A" }, day: "2026-12-09", now }),
  ];
  for (const r of reqs) {
    assert.deepEqual(validateAgainst("publish-request.schema.json", r), [], r.id);
    assert.equal(r.order_mode, "dry-run");
    assert.equal(r.report.mode, "mock");
    assert.equal(r.report.simulated_publishable, true);
  }
  assert.equal(new Set(reqs.map((r) => r.id)).size, reqs.length);
  assert.equal(reqs.find((r) => r.platform === "instagram_trial").variant_id, "fr-x-v1");
  assert.equal(reqs[0].music, "none");
});

test("a failed report is never made publishable, and copyrighted music is unknown (not promotable)", () => {
  const [r] = videoRequests({ ...passRep, status: "fail" }, { video: "/v.mp4", title: "H", channels: ["tiktok"], day: "2026-12-09", now: 0 });
  assert.equal(r.report.publishable, false);
  const [s] = videoRequests({ ...passRep, rights_tier: "copyrighted_music" }, { video: "/v.mp4", title: "H", channels: ["tiktok"], day: "2026-12-09", now: 0 });
  assert.equal(s.music, null);
});
