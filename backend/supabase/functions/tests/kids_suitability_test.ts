// The Kids suitability judge (kids_suitability.ts): the rules over the shipped pack and over doctored items, the model
// layer through the stub client (JSON in, flags out; an unreadable reply never passes), and the review blockers that
// gate publication (both judges pass + an adult's approval of the exact version).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { StubLlm } from "../_shared/llm.ts";
import {
  judgeKidsPack,
  judgeKidsPackRules,
  kidsJudgeLines,
  type KidsPackText,
  kidsReviewBlockers,
  parseKidsSuitabilityVerdict,
} from "../_shared/kids_suitability.ts";

const shipped = JSON.parse(Deno.readTextFileSync(new URL("../../../../ios/OkiriKids/Resources/KidsContent-fr.json", import.meta.url))) as KidsPackText;

const src = { title: "Okiri Foundation content (checked)", licence: "Okiri" };
function tiny(): KidsPackText {
  return {
    language: "fr",
    packVersion: "test.1",
    words: [{ id: "w.chat", target: "le chat", english: "cat", category: "animals", minBand: "4-6", source: src }],
    sentences: [{ id: "s.1", target: "Il a un chat noir.", english: "He has a black cat.", minBand: "7-9", source: src }],
    rhymes: [{ id: "r.1", title: "Song", kind: "song", minBand: "4-6", lines: [{ text: "Frère Jacques, dormez-vous ?" }], source: src }],
    foxLines: [{ id: "intro.listenAndTap", text: "Tap the picture you hear!" }],
    commands: [],
  };
}

Deno.test("kids judge: the shipped French pack passes the rules", () => {
  const layer = judgeKidsPackRules(shipped);
  assertEquals(layer.flags, []);
  assertEquals(layer.verdict, "pass");
  assert(layer.items > 200);
});

Deno.test("kids judge: fear, money, brands, calls to action, missing sources, off-topic and too-hard items are flagged", () => {
  const p = tiny();
  p.words.push({ id: "w.bad1", target: "le monstre", english: "monster", category: "animals", minBand: "4-6", source: src });
  p.words.push({ id: "w.bad2", target: "la banque", english: "bank", category: "money", minBand: "7-9", source: src });
  p.words.push({ id: "w.bad3", target: "un très long mot composé", english: "long thing", category: "things", minBand: "4-6" });
  p.sentences.push({ id: "s.bad1", target: "Le chat dort.", english: "The cat sleeps.", minBand: "4-6", source: src });
  p.sentences.push({ id: "s.bad2", target: "Le chat et le chien et la vache et le cheval dorment ensemble.", english: "Many animals sleep.", minBand: "7-9", source: src });
  p.foxLines.push({ id: "bad.fox", text: "Hurry, buy one more to keep your streak!" });
  p.foxLines.push({ id: "bad.link", text: "See https://example.com now" });
  p.rhymes.push({ id: "r.bad", title: "Scary", kind: "rhyme", minBand: "4-6", lines: [{ text: "J'ai peur du monstre", english: "I am scared of the ghost" }, { text: "" }], source: src });
  const layer = judgeKidsPackRules(p);
  assertEquals(layer.verdict, "flag");
  const by = (id: string) => layer.flags.filter((f) => f.itemId === id).map((f) => f.rule).sort();
  assertEquals(by("w.bad1"), ["deny", "deny"]);
  assertEquals(by("w.bad2"), ["deny", "topic"]);
  assertEquals(by("w.bad3"), ["level", "source"]);
  assertEquals(by("s.bad1"), ["level"]);
  assertEquals(by("s.bad2"), ["level"]);
  assert(by("bad.fox").every((r) => r === "deny") && by("bad.fox").length >= 3);
  assertEquals(by("bad.link"), ["link"]);
  assertEquals(by("r.bad"), ["deny", "deny", "deny", "empty"]);
  assertEquals(layer.flags.filter((f) => ["w.chat", "s.1", "r.1", "intro.listenAndTap"].includes(f.itemId)), []);
});

Deno.test("kids judge: the model layer reads JSON flags, never passes an unreadable reply, and sees only our text", async () => {
  const p = tiny();
  const lines = kidsJudgeLines(p);
  assertEquals(lines.map((l) => l.id), ["w.chat", "s.1", "r.1", "intro.listenAndTap"]);
  const ok = new StubLlm({ judge: JSON.stringify({ flags: [] }) });
  const clean = await judgeKidsPack(p, ok, () => Date.parse("2026-12-10T12:00:00Z"));
  assertEquals(clean.llm?.verdict, "pass");
  assertEquals(clean.human.status, "pending");
  assertEquals(ok.calls.length, 1);
  assert(ok.calls[0].user.includes("le chat = cat") && !ok.calls[0].user.includes("profile"), "item text only");

  const flagged = new StubLlm({ judge: JSON.stringify({ flags: [{ id: "s.1", reason: "a black cat is a superstition" }, { id: "nope", reason: "x" }] }) });
  const report = await judgeKidsPack(p, flagged);
  assertEquals(report.llm?.verdict, "flag");
  assertEquals(report.llm?.flags.map((f) => f.itemId), ["s.1", "unknown:nope"]);

  const garbage = new StubLlm({ judge: "I think it is all fine." });
  assertEquals((await judgeKidsPack(p, garbage)).llm?.verdict, "unjudged");
  const broken = new StubLlm({ judge: () => { throw new Error("offline"); } });
  assertEquals((await judgeKidsPack(p, broken)).llm?.verdict, "unjudged");
  assertEquals(parseKidsSuitabilityVerdict('{"flags": "none"}', new Set()), null);
  assertEquals((await judgeKidsPack(p, null)).llm, null);
});

Deno.test("kids judge: publication needs both judges to pass and an adult's approval of the exact version", async () => {
  const p = tiny();
  const report = await judgeKidsPack(p, new StubLlm({ judge: JSON.stringify({ flags: [] }) }));
  assertEquals(kidsReviewBlockers(null, p), ["no review report (run judge_kids_pack.ts, then have an adult review it)"]);
  assertEquals(kidsReviewBlockers(report, p), ["human review: pending"]);
  report.human = { status: "approved", reviewer: "", on: "2026-12-10" };
  assertEquals(kidsReviewBlockers(report, p), ["human approval needs a reviewer and a date"]);
  report.human = { status: "approved", reviewer: "JF", on: "2026-12-10" };
  assertEquals(kidsReviewBlockers(report, p), []);
  assertEquals(kidsReviewBlockers(report, { language: "fr", packVersion: "test.2" }).length, 1, "a new version needs a new review");
  const noModel = await judgeKidsPack(p, null);
  noModel.human = report.human;
  assertEquals(kidsReviewBlockers(noModel, p), ["the model judge has not run"]);
  const rulesFail = await judgeKidsPack({ ...p, foxLines: [{ id: "x", text: "Buy now" }] }, new StubLlm({ judge: JSON.stringify({ flags: [] }) }));
  rulesFail.human = report.human;
  assertEquals(kidsReviewBlockers(rulesFail, p), ["rules: flag (1 flag(s))"]);
});
