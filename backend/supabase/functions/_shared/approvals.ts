// approvals.ts — Okiri HQ v1.1 owner approvals for producers (docs/okiri-hq-v11.md §3): a job that needs the owner's
// go-ahead asks for it, checks it later, and consumes it exactly once. The queue is `public.hq_approvals`
// (migration 0081); these helpers call its service-role-only producer functions:
//
//   requestApproval  → request_owner_approval(p_kind, p_title, p_summary, p_payload, p_source, p_dedupe_key,
//                                             p_expires_at, p_link) returns bigint (the pending id; a pending row
//                                             with the same dedupe key is returned instead of a new one)
//   approvalStatus   → owner_approval_status(p_id) returns text (null for an unknown id; expires overdue rows first)
//   consumeApproval  → consume_owner_approval(p_id) returns boolean (true exactly once, for an approved row)
//   cancelApproval   → cancel_owner_approval(p_id) returns boolean (a pending row becomes cancelled)
//
// The client is anything with `rpc(name, args)` (supabase-js with the service role, or a fake in the tests). Input
// is checked here as the table checks it, so a bad request fails before the round trip with a clear message.
// Producers must never put learner text, emails or user ids in the title, summary or payload: the payload is shown to
// the owner verbatim. As a guard, text that looks like an email address is refused.

export type ApprovalKind = "content" | "job" | "send" | "other";
export type ApprovalStatus = "pending" | "approved" | "rejected" | "expired" | "cancelled";

export const APPROVAL_KINDS: readonly ApprovalKind[] = ["content", "job", "send", "other"];
export const APPROVAL_STATUSES: readonly ApprovalStatus[] = ["pending", "approved", "rejected", "expired", "cancelled"];

export const APPROVALS_CONFIG = {
  titleChars: 200,
  summaryChars: 2_000,
  sourceChars: 80,
  linkChars: 500,
  dedupeKeyChars: 200,
  /** The payload as JSON text, at most (the table checks pg_column_size(payload) <= 16384). */
  payloadBytes: 16_384,
} as const;

/** The minimal database surface (supabase-js's `rpc` fits; tests pass a fake). */
export interface ApprovalsRpc {
  rpc(name: string, args?: Record<string, unknown>): PromiseLike<{ data: unknown; error: { message: string } | null }>;
}

export interface ApprovalRequest {
  kind: ApprovalKind;
  /** 1–200 characters (trimmed). */
  title: string;
  /** Up to 2,000 characters. */
  summary?: string;
  /** A JSON object shown to the owner verbatim (≤ 16 KiB). */
  payload?: Record<string, unknown>;
  /** Who asks, 1–80 characters (e.g. "news_quality"). */
  source: string;
  /** While a pending row has this key, asking again returns that row's id. */
  dedupeKey?: string | null;
  expiresAt?: Date | string | null;
  /** Where the owner can look: `https://…` or a site path `/…`, up to 500 characters. */
  link?: string | null;
}

export class ApprovalError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "ApprovalError";
  }
}

const EMAIL = /[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}/;

function chars(s: string): number {
  return [...s].length;
}

function positiveId(id: unknown): number {
  const n = typeof id === "string" && /^\d+$/.test(id) ? Number(id) : id;
  if (typeof n !== "number" || !Number.isSafeInteger(n) || n <= 0) throw new ApprovalError("approval id must be a positive integer");
  return n;
}

/** The arguments of request_owner_approval for a request, or an ApprovalError naming the first problem. */
export function approvalArgs(req: ApprovalRequest): Record<string, unknown> {
  const c = APPROVALS_CONFIG;
  if (!req || typeof req !== "object") throw new ApprovalError("request must be an object");
  if (!APPROVAL_KINDS.includes(req.kind)) throw new ApprovalError(`kind must be one of ${APPROVAL_KINDS.join(", ")}`);
  const title = typeof req.title === "string" ? req.title.trim() : "";
  if (chars(title) < 1 || chars(title) > c.titleChars) throw new ApprovalError(`title must be 1 to ${c.titleChars} characters`);
  const summary = req.summary ?? "";
  if (typeof summary !== "string" || chars(summary) > c.summaryChars) throw new ApprovalError(`summary must be at most ${c.summaryChars} characters`);
  const payload = req.payload ?? {};
  if (!payload || typeof payload !== "object" || Array.isArray(payload)) throw new ApprovalError("payload must be a JSON object");
  let payloadText: string;
  try {
    payloadText = JSON.stringify(payload);
  } catch {
    throw new ApprovalError("payload must be JSON");
  }
  if (new TextEncoder().encode(payloadText).length > c.payloadBytes) throw new ApprovalError(`payload must be at most ${c.payloadBytes} bytes`);
  const source = typeof req.source === "string" ? req.source.trim() : "";
  if (chars(source) < 1 || chars(source) > c.sourceChars) throw new ApprovalError(`source must be 1 to ${c.sourceChars} characters`);
  const dedupe = req.dedupeKey ?? null;
  if (dedupe !== null && (typeof dedupe !== "string" || chars(dedupe) < 1 || chars(dedupe) > c.dedupeKeyChars)) {
    throw new ApprovalError(`dedupe key must be 1 to ${c.dedupeKeyChars} characters`);
  }
  const link = req.link ?? null;
  if (link !== null && (typeof link !== "string" || chars(link) > c.linkChars || !/^(https:\/\/|\/)/.test(link))) {
    throw new ApprovalError(`link must start with https:// or / and be at most ${c.linkChars} characters`);
  }
  let expires: string | null = null;
  if (req.expiresAt !== undefined && req.expiresAt !== null) {
    const d = req.expiresAt instanceof Date ? req.expiresAt : typeof req.expiresAt === "string" ? new Date(req.expiresAt) : null;
    if (!d || !Number.isFinite(d.getTime())) throw new ApprovalError("expiresAt must be a valid time");
    expires = d.toISOString();
  }
  if (EMAIL.test(title) || EMAIL.test(summary) || EMAIL.test(payloadText)) {
    throw new ApprovalError("title, summary and payload must not carry an email address");
  }
  return {
    p_kind: req.kind,
    p_title: title,
    p_summary: summary,
    p_payload: payload,
    p_source: source,
    p_dedupe_key: dedupe,
    p_expires_at: expires,
    p_link: link,
  };
}

async function call(db: ApprovalsRpc, name: string, args: Record<string, unknown>): Promise<unknown> {
  const { data, error } = await db.rpc(name, args);
  if (error) throw new ApprovalError(`${name} failed: ${error.message}`);
  return data;
}

/** Asks the owner; returns the pending approval's id (an existing pending one for the same dedupe key). */
export async function requestApproval(db: ApprovalsRpc, req: ApprovalRequest): Promise<number> {
  const data = await call(db, "request_owner_approval", approvalArgs(req));
  try {
    return positiveId(data);
  } catch {
    throw new ApprovalError("request_owner_approval returned no id");
  }
}

/** The approval's status (an overdue pending row reads `expired`), or null for an unknown id. */
export async function approvalStatus(db: ApprovalsRpc, id: number): Promise<ApprovalStatus | null> {
  const data = await call(db, "owner_approval_status", { p_id: positiveId(id) });
  if (data === null || data === undefined) return null;
  if (typeof data === "string" && (APPROVAL_STATUSES as readonly string[]).includes(data)) return data as ApprovalStatus;
  throw new ApprovalError(`owner_approval_status returned an unknown status`);
}

/** True exactly once, for an approved approval not consumed before; the producer may act only then. */
export async function consumeApproval(db: ApprovalsRpc, id: number): Promise<boolean> {
  return (await call(db, "consume_owner_approval", { p_id: positiveId(id) })) === true;
}

/** Withdraws a pending approval; true when it was pending. */
export async function cancelApproval(db: ApprovalsRpc, id: number): Promise<boolean> {
  return (await call(db, "cancel_owner_approval", { p_id: positiveId(id) })) === true;
}
