// The comment rules: links, promo, competitor claims, mocking the poster, no reuse (exact and near),
// length caps per platform, hashtags/mentions, banned phrases, the example bank, language routing.
import test from "node:test";
import assert from "node:assert/strict";
import { checkOption, needsLanguageReview } from "../checker.mjs";
import { sameLine } from "../text.mjs";
import { allCfg, sensitive, voice } from "./helpers.mjs";

const CFG = allCfg().engage;
const V = voice("fr");
const TT = { platform: "tiktok", category: "complaint", asks_for_app_recs: false };
const IG = { platform: "instagram", category: "complaint", asks_for_app_recs: false };
const run = (text, { target = TT, lang = "en", history = [], today = [] } = {}) => checkOption({ text, lang }, { target, voice: V, cfg: CFG, sensitive: sensitive(), history, today });
const codes = (r) => r.reasons.map((x) => x.split(":")[0]);

test("good comments pass, including the owner's style of joke", () => {
  for (const s of ["the streak owl could never guilt me this hard 😭", "honestly the waiter should have read the script", "day 100?? we're throwing you a parade", "smh the audio lesson voice has never ordered a coffee in its life"]) {
    const r = run(s);
    assert.ok(r.ok, `${s}: ${r.reasons}`);
    assert.equal(r.needs_language_review, false);
  }
});

test("no links of any kind", () => {
  for (const s of ["see https://okiri.app", "www.okiri.app has this", "go to okiri.app lol", "link in bio 👀", "linktr.ee/okiri"]) assert.deepEqual(codes(run(s)).includes("link"), true, s);
  // even on a post asking for app recommendations
  assert.ok(codes(run("try okiri.app", { target: { ...TT, asks_for_app_recs: true } })).includes("link"));
});

test("no 'download us' or app-store talk unless the post asks for app recommendations", () => {
  for (const s of ["download us and never cry again", "we're on the App Store btw", "try Okiri, trust", "follow us for more", "sign up free"]) assert.ok(codes(run(s)).includes("promo"), s);
  const r = run("not to self-promo but okiri is built for exactly this, it's on the app store", { target: { ...TT, asks_for_app_recs: true } });
  assert.ok(!codes(r).includes("promo"), r.reasons.join());
});

test("comparative jokes stay about the shared experience; no factual claims about competitors", () => {
  assert.ok(run("the owl could never guilt me like this").ok, "naming the shared experience is fine");
  assert.ok(run("duolingo notifications at 2am hit different").ok, "a name without a claim is fine");
  for (const s of ["duolingo doesn't work, sorry", "babbel is a waste of money", "other apps don't work, we do", "90% of duolingo users quit", "studies show the owl is worse than us", "busuu is trash fr"]) {
    assert.ok(codes(run(s)).includes("competitor"), s);
  }
  for (const s of ["that's a scam", "total rip-off"]) assert.ok(codes(run(s)).includes("competitor"), `${s} even without a name`);
});

test("never mock the poster", () => {
  for (const s of ["skill issue tbh", "your accent is rough lol", "you're so lazy", "ratio", "imagine not knowing this 🤡", "who taught you that", "embarrassing"]) {
    assert.ok(codes(run(s)).includes("mocks_poster"), s);
  }
  assert.ok(run("the waiter went rogue and that's on him").ok, "a joke about the situation is fine");
});

test("length caps per platform", () => {
  const long = "this is a very long comment ".repeat(6).trim(); // 167 chars
  assert.ok(codes(run(long)).includes("length"), "TikTok caps at 150");
  assert.ok(run(long, { target: IG }).ok, "Instagram allows our longer cap");
  assert.ok(codes(run("x".repeat(301), { target: IG })).includes("length"));
  const r = run("short one");
  assert.equal(r.max_chars, 150);
});

test("no hashtags, mentions, banned phrases, or too many emoji", () => {
  assert.ok(codes(run("so real #languagelearning")).includes("hashtag"));
  assert.ok(codes(run("@someone look at this")).includes("mention"));
  assert.ok(codes(run("this is a game changer")).includes("banned_phrase"));
  assert.ok(codes(run("oh la la the drama")).includes("banned_phrase"), "the French voice's own banned phrase");
  assert.ok(codes(run("lol 😭😭😭")).includes("emoji"));
  assert.ok(codes(run("rip to everyone who died in that exam")).includes("sensitive"));
  assert.ok(run("i'm dead 😭 this is too real").ok, "slang is not a death");
});

test("no reused line: exact and near duplicates of the account's history, today's drafts and the example bank", () => {
  const history = [{ text: "the waiter went off-script and honestly that's on HIM!!", at: "2026-11-02T10:00:00Z" }];
  const exact = run("The waiter went off script, and honestly that's on him", { history });
  assert.ok(codes(exact).includes("reused"), exact.reasons.join());
  assert.match(exact.reasons.join(), /already posted on 2026-11-02/);
  const near = run("the waiter went off-script and honestly that is on him fr", { history });
  assert.match(near.reasons.join(), /too close/);
  assert.ok(run("the barista went off-script and that's on her", { history: [] }).ok);
  assert.ok(codes(run("streak owl ate my homework again", { today: [{ id: "x~o1", text: "streak owl ate my homework again!" }] })).includes("reused"));
  const ex = run("smh can't relate over on this side 🙂 we don't do guilt trips, we do Netflix in French and call it studying");
  assert.match(ex.reasons.join(), /example bank/);
  assert.equal(sameLine("a b c d e", "f g h i j", CFG.checker.near_duplicate), null);
});

test("target-language lines are routed to the two language reviews; English-only lines skip them", () => {
  assert.equal(needsLanguageReview({ text: "nonante gang", lang: "mixed" }), true);
  assert.equal(needsLanguageReview({ text: "plain english", lang: "target" }), true);
  assert.equal(needsLanguageReview({ text: "this is fine 🙂", lang: "en" }), false);
  const r = run("ça c'est la vie", { lang: "en" });
  assert.equal(r.needs_language_review, true, "accents catch a line declared English");
  assert.match(r.warnings.join(), /declared English/);
  assert.ok(codes(checkOption({ text: "hi there", lang: "klingon" }, { target: TT, voice: V, cfg: CFG })).includes("lang"));
});
