// ai_reports.ts — "Report this reply" on Kiri and scene replies (kit §10.2; package AS-2).
//
// Pure (no Deno or npm imports): the unit tests import it; ai-report/index.ts wires the database.
//
// POST /functions/v1/ai-report   (signed-in learners only: Kiri and the scenes need an account)
//   {"v": 1, "language": "fr", "surface": "coach" | "inCharacter" | "journal" | "lesson" | "other",
//    "reason": "unsafe" | "inappropriate" | "wrong" | "offensive" | "other",
//    "messageHash": "<sha256 hex of the reply>", "message"?: "<the reply>", "appVersion"?: "1.0 (12)"}
//   → 201 {"v": 1, "status": "received"}
// The reply's text is stored only when the learner ticked "include the message" (the app sends `message`
// only then). Reports are private: reviewed in the beta-ops triage, never shown to anyone else, and deleted
// with the account (ai_reports.user_id cascades, and delete_user_data sweeps it).

import { APP_STORE_CONFIG } from "./config.ts";

export interface AiReportRow {
  user_id: string;
  language: string;
  surface: string;
  reason: string;
  message_hash: string;
  message_text: string | null;
  app_version: string | null;
}

export interface AiReportDeps {
  userId(req: Request): Promise<string | null>;
  now(): Date;
  /** Per-user fixed-window counter (consume_proxy_allowance). Throws when the limiter fails. */
  consume(userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
  insertReport(row: AiReportRow): Promise<void>;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "POST, OPTIONS",
};

function respond(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

/** Validates a report body into the row to store (without the user id). */
export function parseAiReport(body: unknown): { ok: true; value: Omit<AiReportRow, "user_id"> } | { ok: false; error: string } {
  const c = APP_STORE_CONFIG.aiReports;
  if (!body || typeof body !== "object" || Array.isArray(body)) return { ok: false, error: "body must be a JSON object" };
  const b = body as Record<string, unknown>;
  if (b.v !== undefined && b.v !== 1) return { ok: false, error: "unsupported version" };
  if (typeof b.language !== "string" || !/^[a-z]{2,3}$/.test(b.language)) return { ok: false, error: "bad language" };
  if (typeof b.surface !== "string" || !c.surfaces.includes(b.surface)) return { ok: false, error: "bad surface" };
  if (typeof b.reason !== "string" || !c.reasons.includes(b.reason)) return { ok: false, error: "bad reason" };
  if (typeof b.messageHash !== "string" || !/^[0-9a-f]{64}$/.test(b.messageHash)) return { ok: false, error: "bad messageHash" };
  let message: string | null = null;
  if (b.message !== undefined && b.message !== null) {
    if (typeof b.message !== "string") return { ok: false, error: "bad message" };
    const trimmed = b.message.trim();
    if (trimmed.length > c.maxMessageChars) return { ok: false, error: "message too long" };
    message = trimmed.length > 0 ? trimmed : null;
  }
  let appVersion: string | null = null;
  if (typeof b.appVersion === "string") {
    const printable = b.appVersion.replace(/[^\x20-\x7e]/g, "").slice(0, 32);
    appVersion = printable.length > 0 ? printable : null;
  }
  return {
    ok: true,
    value: { language: b.language, surface: b.surface, reason: b.reason, message_hash: b.messageHash, message_text: message, app_version: appVersion },
  };
}

/** POST /functions/v1/ai-report. */
export async function handleAiReport(req: Request, deps: AiReportDeps): Promise<Response> {
  const c = APP_STORE_CONFIG.aiReports;
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return respond({ error: "method not allowed" }, 405);
  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > c.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let text: string;
  try {
    text = await req.text();
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  if (new TextEncoder().encode(text).length > c.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = JSON.parse(text);
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  const parsed = parseAiReport(body);
  if (!parsed.ok) return respond({ error: parsed.error }, 400);
  const userId = await deps.userId(req);
  if (!userId) return respond({ error: "sign in required" }, 401);
  const now = deps.now();
  const dayStart = new Date(Math.floor(now.getTime() / 86_400_000) * 86_400_000).toISOString();
  try {
    if (!(await deps.consume(userId, "ai_report", dayStart, 86_400, c.perUserDaily))) {
      return respond({ error: "rate limited" }, 429, { "retry-after": "3600" });
    }
    await deps.insertReport({ user_id: userId, ...parsed.value });
  } catch (e) {
    console.error(`ai-report: failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "report unavailable" }, 503);
  }
  return respond({ v: 1, status: "received" }, 201);
}
