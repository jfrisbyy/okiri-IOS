import { test } from "node:test";
import assert from "node:assert/strict";
import vm from "node:vm";
import { renderBoard, boardCardView } from "../board.mjs";
import { buildBoard, pitchFinds, runScouts } from "../pipeline.mjs";
import { langs, testCtx } from "./helpers.mjs";

async function boardFor(lang = "fr") {
  const ctx = testCtx({ langs: { [lang]: langs()[lang] }, cfgOverrides: { curation: { curated_languages: [lang] } } });
  await runScouts(ctx);
  await pitchFinds(ctx);
  return buildBoard(ctx, { day: "2026-12-09" });
}

function scripts(html) {
  return [...html.matchAll(/<script([^>]*)>([\s\S]*?)<\/script>/g)].map((m) => ({ attrs: m[1], body: m[2] }));
}

test("board page: one self-contained phone page with the cards as data and a valid script", async () => {
  for (const lang of ["fr", "es"]) {
    const { board, cards } = await boardFor(lang);
    const html = renderBoard(board, cards, { endpoint: "http://127.0.0.1:8787/picks", langNames: { [lang]: lang } });
    assert.match(html, /<meta name="viewport"/);
    assert.match(html, /prefers-color-scheme: dark/);
    assert.ok(!/<script[^>]+src=/.test(html), "no external scripts");
    const [data, code] = scripts(html);
    const parsed = JSON.parse(data.body);
    assert.equal(parsed.endpoint, "http://127.0.0.1:8787/picks");
    assert.equal(parsed.languages[0].cards.length, board.languages[lang].card_ids.length);
    for (const c of parsed.languages[0].cards) {
      for (const k of ["type", "source", "teaching_moment", "hook_line", "rights_tier", "sensitivity", "promotable", "expires_at", "predicted_score"]) assert.ok(k in c, k);
    }
    assert.doesNotThrow(() => new vm.Script(code.body), "the page script parses");
    assert.ok(code.body.includes("okiri.picks/1"));
    assert.ok(code.body.includes("textContent"), "card text is set as text, never as HTML");
    assert.ok(!code.body.includes("innerHTML"));
  }
});

test("hostile card text cannot break out of the data block", async () => {
  const { board, cards } = await boardFor("es");
  const id = board.languages.es.card_ids[0];
  cards[id] = { ...cards[id], hook_line: "</script><script>alert(1)</script>", teaching_moment: "<img src=x onerror=alert(1)> " };
  const html = renderBoard(board, cards, {});
  assert.equal(scripts(html).length, 2);
  const data = JSON.parse(scripts(html)[0].body);
  assert.equal(data.languages[0].cards[0].hook_line, "</script><script>alert(1)</script>");
});

test("board view drops internal fields", () => {
  const v = boardCardView({ id: "x", dedupe_key: "k", language_check: { status: "passed" }, sensitivity: [], source: {} });
  assert.ok(!("dedupe_key" in v) && !("language_check" in v));
});
