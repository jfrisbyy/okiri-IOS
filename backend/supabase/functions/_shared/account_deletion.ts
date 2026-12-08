// account_deletion.ts — account and guest data deletion (App Store 5.1.1(v); kit §5, package AS-1a).
//
// Pure handlers (no Deno or npm imports): the unit tests drive them with fake ports, and
// account_deletion_runtime.ts wires the real ones (service-role client, Deno.env, fetch).
//
// POST /functions/v1/delete-account   (a signed-in learner's own JWT; the id comes ONLY from the token)
//   {"scope": "account" | "recordings", "appleAuthorizationCode"?: "<code from the Apple sheet>"}
//   → 200 {"v": 1, "status": "deleted" | "finishing", "completesWithinDays": 0 | 7, "appleRevocation": "..."}
//   → 401 without a session, 429 past the hourly cap, 503 when nothing could be deleted ("try again").
//   The same function, called by the scheduler with x-okiri-cron-secret and {"action": "retry"}, finishes
//   deletions whose storage, speech-worker or auth step did not complete (daily, for up to 7 days).
//
// POST /functions/v1/delete-install-data   (anonymous: a guest's "Delete my data")
//   {"installId": "<the install's random UUID>"}   → 200 {"v": 1, "status": "deleted", "counts": {...}}
//   The install id is a random secret UUID, so knowing it is the proof. Rate-limited per IP and globally.
//
// Order for scope "account" (kit §5.4): audit row → Apple revocation (never blocking) → delete_user_data →
// storage objects → speech worker (when enabled) → auth user (hard delete) → audit row done.
// delete_user_data runs in one transaction, so a failure there deletes nothing and the app is told so.
// After it, every later step is retried until done: the learner's data is already gone, and the app says
// the rest finishes within 7 days.

import { APP_STORE_CONFIG } from "./config.ts";
import type { AppleRevokeOutcome } from "./apple_auth.ts";

export type DeletionScope = "account" | "recordings" | "install";
export type DeletionStatus = "pending" | "worker_pending" | "done" | "failed";
/** The steps that may still be owed after the data itself is gone. */
export type PendingStep = "objects" | "worker" | "auth";

export interface AuditRow {
  id: number;
  scope: DeletionScope;
  retry_user_id: string | null;
  requested_at: string;
  status: DeletionStatus;
  attempts: number;
  detail: Record<string, unknown>;
}

export interface DeletionPorts {
  /** The signed-in user's id from the request, or null (no token, anon key, invalid, anonymous user). */
  userId(req: Request): Promise<string | null>;
  /** True when the request carries the scheduler's secret header. */
  isScheduler(req: Request): boolean;
  secret(name: string): string | undefined;
  fetch: typeof fetch;
  now(): Date;
  /** Per-user fixed-window counter (consume_proxy_allowance). Throws when the limiter fails. */
  consume(userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
  /** Daily counter (consume_daily_amount). Throws when the counter fails. */
  consumeAmount(kind: string, day: string, amount: number, cap: number): Promise<boolean>;
  insertAudit(row: { user_hash: string; scope: DeletionScope; retry_user_id: string | null; status: DeletionStatus; detail: Record<string, unknown> }): Promise<number>;
  updateAudit(id: number, patch: Partial<Omit<AuditRow, "id">> & { completed_at?: string | null }): Promise<void>;
  /** Unfinished rows (pending or worker_pending) requested before `beforeIso`, oldest first. */
  openAudits(beforeIso: string, limit: number): Promise<AuditRow[]>;
  /** Whether the user signed in with Apple (auth.identities). Throws on failure. */
  hasAppleIdentity(userId: string): Promise<boolean>;
  revokeApple(code: string | null): Promise<AppleRevokeOutcome>;
  rpc(name: "delete_user_data" | "delete_user_recordings", args: { p_user: string }): Promise<Record<string, unknown>>;
  rpcInstall(args: { p_install: string }): Promise<Record<string, unknown>>;
  /** Removes storage objects; returns how many were removed. Throws on failure. */
  removeObjects(bucket: string, names: string[]): Promise<number>;
  /** Hard-deletes the auth user (identities and sessions go with it). Throws on failure. */
  deleteAuthUser(userId: string): Promise<void>;
  /** Marks every version of a consent kind withdrawn (scope "recordings" withdraws audio_training). */
  withdrawConsent(userId: string, kind: "audio_training"): Promise<void>;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "POST, OPTIONS",
};

export function deletionJson(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;

export function isUuid(value: unknown): value is string {
  return typeof value === "string" && UUID.test(value.toLowerCase()) && value === value.toLowerCase();
}

/** Lowercase hex SHA-256 of the text. */
export async function sha256Hex(text: string): Promise<string> {
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text)));
  return Array.from(digest, (b) => b.toString(16).padStart(2, "0")).join("");
}

/** The audit row's subject hash: sha256(pepper || ":" || id). Not reversible; proves a deletion happened. */
export function subjectHash(ports: Pick<DeletionPorts, "secret">, id: string): Promise<string> {
  const pepper = ports.secret(APP_STORE_CONFIG.deletion.hashPepperSecret)?.trim() ?? "";
  return sha256Hex(`${pepper}:${id}`);
}

function utcDay(now: Date): string {
  return now.toISOString().slice(0, 10);
}

function windowStart(now: Date, seconds: number): string {
  const ms = seconds * 1000;
  return new Date(Math.floor(now.getTime() / ms) * ms).toISOString();
}

async function readBody(req: Request, maxBytes: number): Promise<Record<string, unknown> | "too_large" | null> {
  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > maxBytes) return "too_large";
  let text: string;
  try {
    text = await req.text();
  } catch {
    return null;
  }
  if (new TextEncoder().encode(text).length > maxBytes) return "too_large";
  if (text.trim() === "") return {};
  try {
    const parsed = JSON.parse(text);
    return parsed && typeof parsed === "object" && !Array.isArray(parsed) ? parsed as Record<string, unknown> : null;
  } catch {
    return null;
  }
}

/** Whether the speech worker's delete endpoint is called (AS-1c), and where. Null when off or not configured. */
export function speechWorker(ports: Pick<DeletionPorts, "secret">): { url: string; token: string } | null {
  const c = APP_STORE_CONFIG.deletion;
  const flag = ports.secret(c.speechWorkerSecret)?.trim().toLowerCase();
  const on = flag === "on" || flag === "true" || flag === "1" ? true : flag === "off" || flag === "false" || flag === "0" ? false : c.speechWorkerEnabled;
  if (!on) return null;
  const url = ports.secret("OKIRI_SPEECH_URL")?.trim();
  const token = ports.secret("OKIRI_SPEECH_TOKEN")?.trim();
  if (!url || !token) return null;
  return { url: url.replace(/\/+$/, ""), token };
}

async function callWorker(ports: DeletionPorts, userId: string): Promise<"done" | "skipped" | "failed"> {
  const worker = speechWorker(ports);
  if (!worker) return "skipped";
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), APP_STORE_CONFIG.deletion.speechWorkerTimeoutMs);
  try {
    const res = await ports.fetch(`${worker.url}/v1/users/${userId}/delete`, {
      method: "POST", headers: { authorization: `Bearer ${worker.token}` }, signal: controller.signal,
    });
    return res.ok ? "done" : "failed";
  } catch {
    return "failed";
  } finally {
    clearTimeout(timer);
  }
}

/** Storage object names from an rpc answer (only plain `<sha256>.<format>` names; anything else is ignored). */
export function clipObjects(answer: Record<string, unknown>): string[] {
  const raw = answer.clip_objects;
  if (!Array.isArray(raw)) return [];
  return raw.filter((n): n is string => typeof n === "string" && /^[0-9a-f]{64}\.[a-z0-9]{1,8}$/.test(n));
}

/** Row counts from an rpc answer, without the object list (the audit row keeps counts, never content). */
function counts(answer: Record<string, unknown>): Record<string, number> {
  const out: Record<string, number> = {};
  for (const [k, v] of Object.entries(answer)) if (typeof v === "number") out[k] = v;
  return out;
}

async function removeAll(ports: DeletionPorts, names: string[]): Promise<boolean> {
  const c = APP_STORE_CONFIG.deletion;
  for (let i = 0; i < names.length; i += c.storageBatch) {
    try {
      await ports.removeObjects(c.speechBucket, names.slice(i, i + c.storageBatch));
    } catch (e) {
      console.error(`delete: storage removal failed: ${e instanceof Error ? e.message : String(e)}`);
      return false;
    }
  }
  return true;
}

export interface DeletionResult {
  status: "deleted" | "finishing";
  appleRevocation: AppleRevokeOutcome | "not_apple" | "unknown";
  pending: PendingStep[];
}

/**
 * The steps after the data itself is gone: storage objects, the speech worker and (scope account) the auth
 * user. Returns the steps still owed. Idempotent: each step can run again safely.
 */
async function finishSteps(ports: DeletionPorts, userId: string, scope: DeletionScope, objects: string[]): Promise<PendingStep[]> {
  const pending: PendingStep[] = [];
  if (objects.length > 0 && !(await removeAll(ports, objects))) pending.push("objects");
  if ((await callWorker(ports, userId)) === "failed") pending.push("worker");
  if (scope === "account") {
    try {
      await ports.deleteAuthUser(userId);
    } catch (e) {
      console.error(`delete: auth user delete failed: ${e instanceof Error ? e.message : String(e)}`);
      pending.push("auth");
    }
  }
  return pending;
}

function statusFor(pending: PendingStep[]): DeletionStatus {
  if (pending.length === 0) return "done";
  return pending.every((s) => s === "worker") ? "worker_pending" : "pending";
}

/** Runs a learner's deletion. Throws only when nothing was deleted (the caller answers 503). */
export async function runDeletion(ports: DeletionPorts, userId: string, scope: "account" | "recordings", appleCode: string | null): Promise<DeletionResult> {
  const now = ports.now().toISOString();
  const auditId = await ports.insertAudit({
    user_hash: await subjectHash(ports, userId), scope, retry_user_id: userId, status: "pending", detail: { requestedAt: now },
  });

  // Apple revocation first, while the identity still exists. Never blocks the deletion.
  let apple: DeletionResult["appleRevocation"] = "not_apple";
  if (scope === "account") {
    let isApple: boolean | null;
    try {
      isApple = await ports.hasAppleIdentity(userId);
    } catch {
      isApple = null; // unknown: try with whatever code the app sent
    }
    if (isApple !== false) {
      const outcome = await ports.revokeApple(appleCode);
      apple = isApple === null && outcome === "no_code" ? "unknown" : outcome;
    }
  }

  let answer: Record<string, unknown>;
  try {
    answer = await ports.rpc(scope === "account" ? "delete_user_data" : "delete_user_recordings", { p_user: userId });
  } catch (e) {
    console.error(`delete: ${scope} data delete failed: ${e instanceof Error ? e.message : String(e)}`);
    // One transaction: nothing was deleted. No retry: the app tells the learner to try again.
    await ports.updateAudit(auditId, { status: "failed", retry_user_id: null, detail: { requestedAt: now, apple, failedAt: "data" } })
      .catch(() => {});
    throw new Error("delete_failed");
  }
  if (scope === "recordings") {
    await ports.withdrawConsent(userId, "audio_training").catch((e) =>
      console.error(`delete: consent withdrawal failed: ${e instanceof Error ? e.message : String(e)}`)
    );
  }

  const objects = clipObjects(answer);
  const pending = await finishSteps(ports, userId, scope, objects);
  const status = statusFor(pending);
  await ports.updateAudit(auditId, {
    status,
    retry_user_id: status === "done" ? null : userId,
    completed_at: status === "done" ? ports.now().toISOString() : null,
    detail: { requestedAt: now, apple, rows: counts(answer), pending, ...(pending.includes("objects") ? { objects } : {}) },
  }).catch((e) => console.error(`delete: audit update failed: ${e instanceof Error ? e.message : String(e)}`));
  return { status: pending.length === 0 ? "deleted" : "finishing", appleRevocation: apple, pending };
}

/** The daily retry: finishes owed steps, and gives up (status failed, logged for the owner) after retryDays. */
export async function runRetry(ports: DeletionPorts): Promise<{ checked: number; done: number; failed: number; still: number }> {
  const c = APP_STORE_CONFIG.deletion;
  const now = ports.now();
  const before = new Date(now.getTime() - c.retryMinAgeMinutes * 60_000).toISOString();
  const rows = await ports.openAudits(before, c.retryBatch);
  const tally = { checked: rows.length, done: 0, failed: 0, still: 0 };
  for (const row of rows) {
    const userId = row.retry_user_id;
    const ageDays = (now.getTime() - Date.parse(row.requested_at)) / 86_400_000;
    if (!userId || !isUuid(userId) || ageDays > c.retryDays) {
      console.error(`delete: deletion ${row.id} could not be finished in ${c.retryDays} days; the owner must finish it by hand`);
      await ports.updateAudit(row.id, { status: "failed", retry_user_id: null, detail: { ...row.detail, gaveUpAt: now.toISOString() } });
      tally.failed++;
      continue;
    }
    // Rows the app may have written since (a last sync before the session ended) go again; it is idempotent.
    let objects: string[] = [];
    if (row.scope === "account" || row.scope === "recordings") {
      try {
        const answer = await ports.rpc(row.scope === "account" ? "delete_user_data" : "delete_user_recordings", { p_user: userId });
        objects = clipObjects(answer);
      } catch (e) {
        console.error(`delete: retry ${row.id} data step failed: ${e instanceof Error ? e.message : String(e)}`);
      }
    }
    const owed = Array.isArray(row.detail?.objects) ? (row.detail.objects as unknown[]).filter((n): n is string => typeof n === "string") : [];
    const pending = await finishSteps(ports, userId, row.scope, [...new Set([...owed, ...objects])]);
    const status = statusFor(pending);
    await ports.updateAudit(row.id, {
      status, attempts: row.attempts + 1,
      retry_user_id: status === "done" ? null : userId,
      completed_at: status === "done" ? now.toISOString() : null,
      detail: { ...row.detail, pending, retriedAt: now.toISOString() },
    });
    if (status === "done") tally.done++;
    else tally.still++;
  }
  return tally;
}

/** POST /functions/v1/delete-account. */
export async function handleDeleteAccount(req: Request, ports: DeletionPorts): Promise<Response> {
  const c = APP_STORE_CONFIG.deletion;
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return deletionJson({ error: "method not allowed" }, 405);
  const body = await readBody(req, c.maxBodyBytes);
  if (body === "too_large") return deletionJson({ error: "body too large" }, 413);
  if (body === null) return deletionJson({ error: "body must be a JSON object" }, 400);

  if (body.action === "retry") {
    if (!ports.isScheduler(req)) return deletionJson({ error: "scheduler only" }, 401);
    try {
      return deletionJson({ v: 1, retry: await runRetry(ports) });
    } catch (e) {
      console.error(`delete: retry failed: ${e instanceof Error ? e.message : String(e)}`);
      return deletionJson({ error: "retry unavailable" }, 503);
    }
  }

  const userId = await ports.userId(req);
  if (!userId) return deletionJson({ error: "sign in required" }, 401);
  const scope = body.scope === undefined ? "account" : body.scope;
  if (scope !== "account" && scope !== "recordings") return deletionJson({ error: "bad scope" }, 400);
  const code = typeof body.appleAuthorizationCode === "string" ? body.appleAuthorizationCode : null;

  // Five calls an hour per account. A limiter failure does not block a deletion (it costs nothing, and
  // Apple asks that deleting is never made unnecessarily difficult).
  const now = ports.now();
  try {
    if (!(await ports.consume(userId, "delete", windowStart(now, 3600), 3600, c.perUserHourly))) {
      return deletionJson({ error: "rate limited" }, 429, { "retry-after": "3600" });
    }
  } catch (e) {
    console.error(`delete: limiter failed (continuing): ${e instanceof Error ? e.message : String(e)}`);
  }

  let result: DeletionResult;
  try {
    result = await runDeletion(ports, userId, scope, code);
  } catch {
    return deletionJson({ error: "deletion unavailable", deleted: false }, 503);
  }
  return deletionJson({
    v: 1, scope, status: result.status,
    completesWithinDays: result.status === "deleted" ? 0 : c.finishingWithinDays,
    appleRevocation: result.appleRevocation,
  });
}

/** The caller's IP as the platform reports it (first x-forwarded-for hop), or "unknown". */
export function callerIp(req: Request): string {
  const forwarded = req.headers.get("x-forwarded-for")?.split(",")[0]?.trim();
  return forwarded || req.headers.get("cf-connecting-ip")?.trim() || req.headers.get("x-real-ip")?.trim() || "unknown";
}

/** POST /functions/v1/delete-install-data. */
export async function handleDeleteInstallData(req: Request, ports: DeletionPorts): Promise<Response> {
  const c = APP_STORE_CONFIG.deletion;
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return deletionJson({ error: "method not allowed" }, 405);
  const body = await readBody(req, c.maxBodyBytes);
  if (body === "too_large") return deletionJson({ error: "body too large" }, 413);
  if (body === null) return deletionJson({ error: "body must be a JSON object" }, 400);
  const installId = body.installId;
  if (!isUuid(installId)) return deletionJson({ error: "bad installId" }, 400);

  const day = utcDay(ports.now());
  const ipKind = `delete_install:${(await sha256Hex(callerIp(req))).slice(0, 24)}`;
  try {
    if (!(await ports.consumeAmount(ipKind, day, 1, c.perIpDaily)) || !(await ports.consumeAmount("delete_install", day, 1, c.globalInstallDaily))) {
      return deletionJson({ error: "rate limited" }, 429, { "retry-after": "3600" });
    }
  } catch (e) {
    console.error(`delete-install: limiter failed: ${e instanceof Error ? e.message : String(e)}`);
    return deletionJson({ error: "deletion unavailable", deleted: false }, 503); // anonymous: fail closed
  }

  let answer: Record<string, unknown>;
  try {
    answer = await ports.rpcInstall({ p_install: installId });
  } catch (e) {
    console.error(`delete-install: failed: ${e instanceof Error ? e.message : String(e)}`);
    return deletionJson({ error: "deletion unavailable", deleted: false }, 503);
  }
  await ports.insertAudit({
    user_hash: await subjectHash(ports, installId), scope: "install", retry_user_id: null, status: "done",
    detail: { rows: counts(answer) },
  }).catch((e) => console.error(`delete-install: audit failed: ${e instanceof Error ? e.message : String(e)}`));
  return deletionJson({ v: 1, status: "deleted", counts: counts(answer) });
}
