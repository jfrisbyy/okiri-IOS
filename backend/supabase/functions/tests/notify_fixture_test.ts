// RL-1 (wave 4): the notification policy's shared fixture. The device runs every case (NotificationPlannerTests); the
// server's notify_policy.ts runs the same file when RL-3 lands (wave 5). Until then this keeps the two copies identical
// and the cases well-formed.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { fixtureBytes, fixtureJson, IOS_FIXTURES_DIR } from "./support/fixtures.ts";

const NAME = "notify/policy_cases_v1.json";
const TYPES = ["streak_saver", "review_due", "weekly_recap", "open_week_ending", "stories_episode", "friend_joined", "winback_push", "billing_problem"];
const OUTCOMES = ["allow", "quietHours", "nudgeCap", "contentCap", "dailyCap", "weeklyCap", "minGap", "everyOtherDay", "fatigueNudgesOff"];

Deno.test("notify fixture: the iOS copy is byte-identical", () => {
  assertEquals(fixtureBytes(NAME, IOS_FIXTURES_DIR), fixtureBytes(NAME));
});

Deno.test("notify fixture: every case is well-formed and every rule is covered", () => {
  const doc = fixtureJson(NAME) as { v: number; cases: { name: string; timeZone: string; candidate: { type: string; fireAt: string }; ledger: { type: string; at: string }[]; expect: string }[] };
  assertEquals(doc.v, 1);
  for (const c of doc.cases) {
    assert(TYPES.includes(c.candidate.type), c.name);
    assert(Number.isFinite(Date.parse(c.candidate.fireAt)), c.name);
    assert(OUTCOMES.includes(c.expect), c.name);
    new Intl.DateTimeFormat("en", { timeZone: c.timeZone });   // throws on an unknown zone
    for (const e of c.ledger) assert(TYPES.includes(e.type) && Number.isFinite(Date.parse(e.at)), c.name);
  }
  for (const o of OUTCOMES) assert(doc.cases.some((c) => c.expect === o), `a case for ${o}`);
});
