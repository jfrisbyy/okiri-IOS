import { deepStrictEqual as assertEquals } from "node:assert/strict";
import { handleSchoolScope } from "../_shared/school_scope_api.ts";
import type { SchoolScopeConnection } from "../_shared/school_scope_api.ts";

const workspaceId = "a0000000-0000-4000-8000-00000000000a";
const subjectId = "a0000000-0000-4000-8000-000000000001";
const resolve = { v: 1, action: "resolve", workspaceId, targetLanguage: "fr" };
const record = { ...resolve, action: "export", subjectId, reason: "gradebook" };

function post(body: unknown, connect: SchoolScopeConnection): Promise<Response> {
  const req = new Request("https://test.invalid/school-scope", { method: "POST", body: JSON.stringify(body) });
  return handleSchoolScope(req, connect);
}

Deno.test("school scope passes exact workspace, target and adult requirement to the verified connection", async () => {
  const scope = { v: 1, workspaceId, targetLanguage: "fr", effectiveRole: "student", ageTier: "18_plus" };
  const response = await post({ ...resolve, requireAdult: true }, async () => async (request) => {
    assertEquals(request, { action: "resolve", workspaceId, targetLanguage: "fr", requireAdult: true });
    return { data: scope, error: null };
  });
  assertEquals(response.status, 200);
  assertEquals(response.headers.get("cache-control"), "no-store");
  assertEquals(await response.json(), scope);
});

Deno.test("school scope rejects injected identity, unscoped routes and Personal record actions before the DB", async () => {
  const noConnection = (): never => {
    throw new Error("should not connect");
  };
  for (
    const invalid of [
      { ...resolve, actorId: subjectId },
      { ...resolve, schoolId: subjectId },
      { ...resolve, workspaceId: undefined },
      { ...record, workspaceId: "personal" },
      { ...record, reason: "https://test.invalid/private-link" },
      { ...record, assurance: "aal2" },
    ]
  ) {
    const response = await post(invalid, noConnection);
    assertEquals(response.status, 400);
    assertEquals(await response.json(), { v: 1, error: "invalid_request" });
  }
});

Deno.test("school scope rejects missing verified identity", async () => {
  const response = await post(resolve, async () => null);
  assertEquals(response.status, 401);
  assertEquals(await response.json(), { v: 1, error: "authentication_required" });
});

Deno.test("school scope maps stable SQL errors without leaking payloads, JWTs or database messages", async () => {
  for (
    const [code, status, error] of [
      ["OK403", 403, "scope_denied"],
      ["OK463", 403, "adult_required"],
      ["OK428", 403, "reauthentication_required"],
      ["OK550", 503, "audit_unavailable"],
      ["OK551", 503, "records_unavailable"],
      ["unexpected", 503, "scope_unavailable"],
    ] as const
  ) {
    const response = await post(record, async () => async (request) => {
      assertEquals(request, { action: "export", workspaceId, targetLanguage: "fr", subjectId, reason: "gradebook" });
      return { data: { transcript: "private" }, error: { code, message: "sensitive details" } };
    });
    assertEquals(response.status, status);
    assertEquals(response.headers.get("cache-control"), "no-store");
    assertEquals(await response.json(), { v: 1, error });
  }
});
