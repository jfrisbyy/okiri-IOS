import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { buildIssue } from "../lib/issue.mjs";
import { renderHtml, renderText } from "../lib/template.mjs";
import { checklist } from "../lib/compliance.mjs";
import { BeehiivProvider, ButtondownProvider, DryRunProvider, makeProvider } from "../lib/provider.mjs";
import { prepare, send } from "../cli.mjs";
import { MemoryStore } from "../../site/lib/store.mjs";
import { cfg, langs, seeds, tmp } from "../../site/test/helpers.mjs";

const C = cfg();
const BASE = "https://okiri.app";
const ADDRESS = "Okiri Test, 1 Example Street, Testville";
const ENV = { OKIRI_POSTAL_ADDRESS: ADDRESS };
const DAY = "2026-12-08";
/** The French seeds, marked published for the test (the real ones are seeds and never publish). */
const published = () => seeds().map((p) => ({ ...p, status: "published", published_on: DAY }));
const provider = C.newsletter.providers[C.newsletter.provider];

test("the issue is built only from published pages: phrase, story, game, one more", () => {
  const issue = buildIssue({ cfg: C, lang: langs().fr, day: DAY, pages: published(), base: BASE });
  assert.equal(issue.id, "fr-2026-12-08");
  assert.ok(issue.phrase.t && issue.phrase.en);
  assert.ok(!issue.phrase.t.startsWith("[PLACEHOLDER]"));
  assert.ok(issue.sections.some((s) => s.kind === "story") && issue.sections.some((s) => s.kind === "game"));
  assert.ok(issue.subject.length <= C.newsletter.subject_max);
  assert.match(issue.cta.url, /^https:\/\/okiri\.app\/go\/fr-newsletter\/\?from=issue-2026-12-08$/);
  assert.ok(issue.sections.every((s) => s.url.includes("utm_source=newsletter")));
  assert.equal(buildIssue({ cfg: C, lang: langs().fr, day: DAY, pages: seeds(), base: BASE }), null, "seeds alone: nothing to send");
  assert.deepEqual(buildIssue({ cfg: C, lang: langs().fr, day: DAY, pages: published(), base: BASE }), issue, "deterministic per day");
});

test("HTML and text carry the phrase and a compliant footer", () => {
  const issue = buildIssue({ cfg: C, lang: langs().fr, day: DAY, pages: published(), base: BASE });
  const html = renderHtml(issue, { cfg: C, provider, postalAddress: ADDRESS });
  const text = renderText(issue, { cfg: C, provider, postalAddress: ADDRESS });
  assert.match(html, new RegExp(issue.phrase.t.replace(/[.*+?^${}()|[\]\\']/g, (c) => (c === "'" ? "&#39;" : `\\${c}`))));
  assert.ok(text.includes(issue.phrase.t));
  assert.ok(html.includes(provider.unsubscribe_tag) && text.includes(provider.unsubscribe_tag));
  assert.match(html, /lang="fr"/);
  const c = checklist(issue, { html, text, cfg: C, provider, postalAddress: ADDRESS, pages: published() });
  assert.equal(c.ok, true, JSON.stringify(c.items.filter((i) => !i.ok)));
});

test("the checklist blocks: no postal address, unpublished pages, already sent today, a fake reply subject", () => {
  const pages = published();
  const issue = buildIssue({ cfg: C, lang: langs().fr, day: DAY, pages, base: BASE });
  const html = renderHtml(issue, { cfg: C, provider, postalAddress: "" });
  const text = renderText(issue, { cfg: C, provider, postalAddress: "" });
  const fail = (c, id) => assert.equal(c.items.find((i) => i.id === id).ok, false, id);
  fail(checklist(issue, { html, text, cfg: C, provider, postalAddress: "", pages }), "postal_address");
  const ok = { html: renderHtml(issue, { cfg: C, provider, postalAddress: ADDRESS }), text: renderText(issue, { cfg: C, provider, postalAddress: ADDRESS }), cfg: C, provider, postalAddress: ADDRESS };
  fail(checklist(issue, { ...ok, pages: seeds() }), "gated_content");
  fail(checklist(issue, { ...ok, pages, sentToday: true }), "frequency");
  fail(checklist({ ...issue, subject: "Re: your phrase" }, { ...ok, pages }), "subject_honest");
  fail(checklist(issue, { ...ok, html: ok.html.replace("https://okiri.app/french/", "http://okiri.app/french/"), pages }), "links_https");
  fail(checklist(issue, { ...ok, html: ok.html.replaceAll(provider.unsubscribe_tag, "#"), pages }), "unsubscribe_html");
});

test("another language config: same code, its own list, folder and name", () => {
  const es = langs().es;
  const pages = [{ id: "es-ways-t", lang: "es", type: "ways", slug: "t", status: "published", published_on: DAY, title: "Test page", description: "Test.", body: { ways: [{ t: "test-token-1", en: "test meaning", register: "casual" }] } }];
  const issue = buildIssue({ cfg: C, lang: es, day: DAY, pages, base: BASE });
  assert.equal(issue.list, "es-daily");
  assert.match(issue.phrase.url, /^https:\/\/okiri\.app\/spanish\/how-to-say\/t\//);
  assert.match(issue.cta.url, /\/go\/es-newsletter\//);
  assert.doesNotMatch(renderHtml(issue, { cfg: C, provider, postalAddress: ADDRESS }), /French/);
});

test("send: dry run by default writes the outbox and records nothing; once per list per day when live", async () => {
  const store = new MemoryStore();
  const outbox = tmp("okiri-nl-");
  const prepared = await prepare({ cfg: C, lang: langs().fr, day: DAY, pages: published(), store, base: BASE, env: ENV });
  const dry = await send({ cfg: C, prepared, store, outbox });
  assert.equal(dry.sent, true);
  assert.equal(dry.dry_run, true);
  assert.ok(fs.existsSync(path.join(outbox, "fr-2026-12-08.html")));
  assert.equal((await store.all("issues")).length, 0);
  const calls = [];
  const fetchImpl = async (url, init) => (calls.push([url, init]), { ok: true, status: 201, json: async () => ({ id: "em_1" }) });
  const live = await send({ cfg: C, prepared, store, live: true, env: { BUTTONDOWN_API_KEY: "test-key" }, fetchImpl });
  assert.equal(live.provider_id, "em_1");
  assert.equal((await store.all("issues")).length, 1);
  const again = await prepare({ cfg: C, lang: langs().fr, day: DAY, pages: published(), store, base: BASE, env: ENV });
  assert.equal(again.check.ok, false);
  assert.match((await send({ cfg: C, prepared: again, store, live: true, env: { BUTTONDOWN_API_KEY: "k" }, fetchImpl })).why, /frequency/);
  assert.equal(calls.length, 1);
});

test("provider adapters: request shapes, keys only from env, dry run unless live", async () => {
  assert.ok(makeProvider(C.newsletter) instanceof DryRunProvider);
  assert.throws(() => makeProvider(C.newsletter, { live: true, env: {} }), /BUTTONDOWN_API_KEY/);
  const calls = [];
  const fetchImpl = async (url, init) => (calls.push({ url, init, body: JSON.parse(init.body) }), { ok: true, status: 201, json: async () => ({ data: { id: "post_1" } }) });
  const bd = new ButtondownProvider({ cfg: C.newsletter.providers.buttondown, env: { BUTTONDOWN_API_KEY: "k1" }, fetchImpl });
  await bd.subscribe("a@b.co", { lang: "fr", source: "fr-ways-were-going" });
  assert.equal(calls[0].url, "https://api.buttondown.com/v1/subscribers");
  assert.equal(calls[0].init.headers.authorization, "Token k1");
  assert.deepEqual(calls[0].body.tags, ["fr"]);
  const bh = new BeehiivProvider({ cfg: C.newsletter.providers.beehiiv, env: { BEEHIIV_API_KEY: "k2", BEEHIIV_PUBLICATION_ID: "pub_1" }, fetchImpl });
  const r = await bh.send({ subject: "S", preheader: "P", list: "fr" }, { html: "<p>x</p>" });
  assert.equal(calls[1].url, "https://api.beehiiv.com/v2/publications/pub_1/posts");
  assert.equal(calls[1].init.headers.authorization, "Bearer k2");
  assert.equal(r.provider_id, "post_1");
});
