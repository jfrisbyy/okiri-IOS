// "Report this reply" (AS-2; _shared/ai_reports.ts).

import { assertEquals } from "jsr:@std/assert@1.0.13";
import { APP_STORE_CONFIG } from "../_shared/config.ts";
import { handleAiReport, parseAiReport } from "../_shared/ai_reports.ts";
import type { AiReportDeps, AiReportRow } from "../_shared/ai_reports.ts";

const USER = "11111111-2222-4333-8444-555555555555";
const HASH = "b".repeat(64);

function deps(rows: AiReportRow[], user: string | null = USER, allowed = true): AiReportDeps {
  return {
    userId: () => Promise.resolve(user),
    now: () => new Date("2026-12-08T12:00:00Z"),
    consume: () => Promise.resolve(allowed),
    insertReport: (row) => { rows.push(row); return Promise.resolve(); },
  };
}

function post(body: unknown): Request {
  return new Request("https://x.test/functions/v1/ai-report", { method: "POST", headers: { authorization: "Bearer t" }, body: JSON.stringify(body) });
}

Deno.test("ai-report: a hash only unless the learner includes the message (fr, xx)", async () => {
  for (const language of ["fr", "xx"]) {
    const rows: AiReportRow[] = [];
    const res = await handleAiReport(post({ v: 1, language, surface: "coach", reason: "unsafe", messageHash: HASH, appVersion: "1.0 (12)" }), deps(rows));
    assertEquals(res.status, 201);
    assertEquals(rows, [{ user_id: USER, language, surface: "coach", reason: "unsafe", message_hash: HASH, message_text: null, app_version: "1.0 (12)" }]);
    const withText: AiReportRow[] = [];
    await handleAiReport(post({ language, surface: "inCharacter", reason: "wrong", messageHash: HASH, message: "  the reply  " }), deps(withText));
    assertEquals(withText[0].message_text, "the reply");
  }
});

Deno.test("ai-report: validation, sign-in and the daily cap", async () => {
  const ok = { language: "fr", surface: "coach", reason: "other", messageHash: HASH };
  assertEquals(parseAiReport(ok).ok, true);
  assertEquals(parseAiReport({ ...ok, language: "French" }).ok, false);
  assertEquals(parseAiReport({ ...ok, surface: "feed" }).ok, false);
  assertEquals(parseAiReport({ ...ok, reason: "boring" }).ok, false);
  assertEquals(parseAiReport({ ...ok, messageHash: "abc" }).ok, false);
  assertEquals(parseAiReport({ ...ok, message: "x".repeat(APP_STORE_CONFIG.aiReports.maxMessageChars + 1) }).ok, false);
  assertEquals((await handleAiReport(post(ok), deps([], null))).status, 401);
  assertEquals((await handleAiReport(post(ok), deps([], USER, false))).status, 429);
  assertEquals((await handleAiReport(post({ ...ok, reason: "x" }), deps([]))).status, 400);
  assertEquals((await handleAiReport(new Request("https://x.test", { method: "POST", body: "{" }), deps([]))).status, 400);
});
