import { json, preflight } from "./runtime.ts";

const UUID = /^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;
const LANGUAGE_CODE = /^[a-z]{2,3}$/;
const MAX_BODY_BYTES = 2048;
const REASONS = ["self_progress", "instruction", "educational_review", "support_case", "gradebook"] as const;
type Reason = typeof REASONS[number];

type ScopeRequest =
  | { action: "resolve"; workspaceId: string; targetLanguage: string; requireAdult: boolean }
  | { action: "read" | "export"; workspaceId: string; targetLanguage: string; subjectId: string; reason: Reason };

type ScopeRpc = (request: ScopeRequest) => Promise<{ data: unknown; error: { code: string } | null }>;
export type SchoolScopeConnection = (req: Request) => Promise<ScopeRpc | null>;

const DB_ERRORS: Record<string, [number, string]> = {
  OK401: [401, "authentication_required"],
  OK400: [400, "invalid_request"],
  OK403: [403, "scope_denied"],
  OK463: [403, "adult_required"],
  OK428: [403, "reauthentication_required"],
  OK550: [503, "audit_unavailable"],
  OK551: [503, "records_unavailable"],
};

function parse(body: unknown): ScopeRequest | null {
  if (!body || typeof body !== "object" || Array.isArray(body)) return null;
  const { v, action, workspaceId, targetLanguage, requireAdult, subjectId, reason, ...extra } = body as Record<string, unknown>;
  if (
    Object.keys(extra).length || v !== 1 || typeof targetLanguage !== "string" || !LANGUAGE_CODE.test(targetLanguage) ||
    typeof workspaceId !== "string"
  ) return null;
  const classWorkspace = UUID.test(workspaceId);
  if (
    action === "resolve" && (workspaceId === "personal" || classWorkspace) && subjectId === undefined && reason === undefined &&
    (requireAdult === undefined || typeof requireAdult === "boolean")
  ) {
    return { action, workspaceId, targetLanguage, requireAdult: requireAdult === true };
  }
  if (
    (action === "read" || action === "export") && classWorkspace && requireAdult === undefined && typeof subjectId === "string" &&
    UUID.test(subjectId) && REASONS.includes(reason as Reason)
  ) {
    return { action, workspaceId, targetLanguage, subjectId, reason: reason as Reason };
  }
  return null;
}

export async function handleSchoolScope(req: Request, connect: SchoolScopeConnection): Promise<Response> {
  const preflightResponse = preflight(req);
  if (preflightResponse) return preflightResponse;
  const respond = (body: unknown, status: number) => json(body, status, { "cache-control": "no-store" });
  const fail = (status: number, error: string) => respond({ v: 1, error }, status);
  if (req.method !== "POST") return fail(405, "method_not_allowed");
  if (Number(req.headers.get("content-length") ?? 0) > MAX_BODY_BYTES) return fail(413, "invalid_request");

  let request: ScopeRequest | null;
  try {
    const body = await req.text();
    if (new TextEncoder().encode(body).length > MAX_BODY_BYTES) return fail(413, "invalid_request");
    request = parse(JSON.parse(body));
  } catch {
    return fail(400, "invalid_request");
  }
  if (!request) return fail(400, "invalid_request");

  try {
    const rpc = await connect(req);
    if (!rpc) return fail(401, "authentication_required");
    const result = await rpc(request);
    if (result.error) {
      const [status, error] = DB_ERRORS[result.error.code] ?? [503, "scope_unavailable"];
      return fail(status, error);
    }
    if (result.data === null || result.data === undefined) return fail(503, "scope_unavailable");
    return respond(result.data, 200);
  } catch {
    return fail(503, "scope_unavailable");
  }
}
