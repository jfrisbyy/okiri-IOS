// HQ v1.1 approvals for producers (docs/okiri-hq-v11.md §3): requestApproval / approvalStatus / consumeApproval /
// cancelApproval map onto the service-role SQL functions with the contract's parameter names, and refuse bad input
// before the round trip.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import {
  ApprovalError, approvalArgs, approvalStatus, cancelApproval, consumeApproval, requestApproval,
} from "../_shared/approvals.ts";
import type { ApprovalRequest, ApprovalsRpc } from "../_shared/approvals.ts";

function fakeDb(answer: (name: string, args: Record<string, unknown>) => { data: unknown; error: { message: string } | null }) {
  const calls: Array<{ name: string; args: Record<string, unknown> }> = [];
  const db: ApprovalsRpc = {
    rpc(name, args = {}) {
      calls.push({ name, args });
      return Promise.resolve(answer(name, args));
    },
  };
  return { db, calls };
}

async function rejects(p: Promise<unknown>, pattern: RegExp): Promise<void> {
  try {
    await p;
  } catch (e) {
    assert(e instanceof ApprovalError, `an ApprovalError, got ${e}`);
    assert(pattern.test((e as Error).message), `"${(e as Error).message}" matches ${pattern}`);
    return;
  }
  throw new Error(`expected a rejection matching ${pattern}`);
}

const BASE: ApprovalRequest = { kind: "send", title: "  Send the weekly digest  ", source: "newsletter" };

Deno.test("approvals: requestApproval calls request_owner_approval with every contract parameter", async () => {
  const { db, calls } = fakeDb(() => ({ data: 42, error: null }));
  const id = await requestApproval(db, {
    ...BASE,
    summary: "1,204 subscribers, French list",
    payload: { list: "fr", issue: 17 },
    dedupeKey: "digest:2026-12-09",
    expiresAt: new Date("2026-12-10T08:00:00Z"),
    link: "/hq/#approvals",
  });
  assertEquals(id, 42);
  assertEquals(calls, [{
    name: "request_owner_approval",
    args: {
      p_kind: "send",
      p_title: "Send the weekly digest",
      p_summary: "1,204 subscribers, French list",
      p_payload: { list: "fr", issue: 17 },
      p_source: "newsletter",
      p_dedupe_key: "digest:2026-12-09",
      p_expires_at: "2026-12-10T08:00:00.000Z",
      p_link: "/hq/#approvals",
    },
  }]);
});

Deno.test("approvals: optional parameters default to the table's defaults (empty summary, {} payload, nulls)", () => {
  assertEquals(approvalArgs(BASE), {
    p_kind: "send", p_title: "Send the weekly digest", p_summary: "", p_payload: {}, p_source: "newsletter",
    p_dedupe_key: null, p_expires_at: null, p_link: null,
  });
  assertEquals(approvalArgs({ ...BASE, expiresAt: "2026-12-10T08:00:00+01:00" }).p_expires_at, "2026-12-10T07:00:00.000Z");
  assertEquals(approvalArgs({ ...BASE, link: "https://okiri.app/french/x" }).p_link, "https://okiri.app/french/x");
});

Deno.test("approvals: an id returned as a string (bigint) is a number; no id is an error", async () => {
  assertEquals(await requestApproval(fakeDb(() => ({ data: "9007", error: null })).db, BASE), 9007);
  await rejects(requestApproval(fakeDb(() => ({ data: null, error: null })).db, BASE), /no id/);
  await rejects(requestApproval(fakeDb(() => ({ data: null, error: { message: "permission denied" } })).db, BASE), /request_owner_approval failed: permission denied/);
});

Deno.test("approvals: bad input is refused before any call", async () => {
  const bad: Array<[string, ApprovalRequest, RegExp]> = [
    ["kind", { ...BASE, kind: "delete" as never }, /kind/],
    ["empty title", { ...BASE, title: "   " }, /title/],
    ["long title", { ...BASE, title: "x".repeat(201) }, /title/],
    ["long summary", { ...BASE, summary: "x".repeat(2001) }, /summary/],
    ["payload array", { ...BASE, payload: [] as never }, /payload/],
    ["payload too big", { ...BASE, payload: { blob: "x".repeat(16_400) } }, /payload/],
    ["empty source", { ...BASE, source: "" }, /source/],
    ["long source", { ...BASE, source: "s".repeat(81) }, /source/],
    ["empty dedupe key", { ...BASE, dedupeKey: "" }, /dedupe/],
    ["long dedupe key", { ...BASE, dedupeKey: "d".repeat(201) }, /dedupe/],
    ["http link", { ...BASE, link: "http://okiri.app/x" }, /link/],
    ["javascript link", { ...BASE, link: "javascript:alert(1)" }, /link/],
    ["long link", { ...BASE, link: "/" + "a".repeat(500) }, /link/],
    ["bad expiry", { ...BASE, expiresAt: "tomorrow" }, /expiresAt/],
    ["email in title", { ...BASE, title: "Reply to learner@example.com" }, /email/],
    ["email in summary", { ...BASE, summary: "from a.b@example.org" }, /email/],
    ["email in payload", { ...BASE, payload: { to: "x@y.co" } }, /email/],
  ];
  for (const [label, req, pattern] of bad) {
    const { db, calls } = fakeDb(() => ({ data: 1, error: null }));
    await rejects(requestApproval(db, req), pattern);
    assertEquals(calls.length, 0, label);
  }
  // The limits themselves are allowed (characters, not bytes).
  assertEquals(approvalArgs({ ...BASE, title: "é".repeat(200), summary: "日".repeat(2000), source: "s".repeat(80), link: "/" + "a".repeat(499) }).p_title, "é".repeat(200));
});

Deno.test("approvals: approvalStatus maps owner_approval_status (null for unknown)", async () => {
  for (const s of ["pending", "approved", "rejected", "expired", "cancelled"]) {
    const { db, calls } = fakeDb(() => ({ data: s, error: null }));
    assertEquals(await approvalStatus(db, 7), s);
    assertEquals(calls, [{ name: "owner_approval_status", args: { p_id: 7 } }]);
  }
  assertEquals(await approvalStatus(fakeDb(() => ({ data: null, error: null })).db, 7), null);
  await rejects(approvalStatus(fakeDb(() => ({ data: "weird", error: null })).db, 7), /unknown status/);
  await rejects(approvalStatus(fakeDb(() => ({ data: null, error: { message: "boom" } })).db, 7), /owner_approval_status failed/);
  await rejects(approvalStatus(fakeDb(() => ({ data: "pending", error: null })).db, 0), /positive integer/);
  await rejects(approvalStatus(fakeDb(() => ({ data: "pending", error: null })).db, 1.5), /positive integer/);
});

Deno.test("approvals: consumeApproval is true only when the database says true (exactly once)", async () => {
  let consumed = false;
  const { db, calls } = fakeDb(() => {
    const first = !consumed;
    consumed = true;
    return { data: first, error: null };
  });
  assertEquals(await consumeApproval(db, 3), true);
  assertEquals(await consumeApproval(db, 3), false);
  assertEquals(calls.map((c) => [c.name, c.args.p_id]), [["consume_owner_approval", 3], ["consume_owner_approval", 3]]);
  assertEquals(await consumeApproval(fakeDb(() => ({ data: "true", error: null })).db, 3), false, "only a real true");
  await rejects(consumeApproval(fakeDb(() => ({ data: null, error: { message: "x" } })).db, 3), /consume_owner_approval failed/);
});

Deno.test("approvals: cancelApproval maps cancel_owner_approval", async () => {
  const { db, calls } = fakeDb(() => ({ data: true, error: null }));
  assertEquals(await cancelApproval(db, 11), true);
  assertEquals(calls, [{ name: "cancel_owner_approval", args: { p_id: 11 } }]);
  assertEquals(await cancelApproval(fakeDb(() => ({ data: false, error: null })).db, 11), false);
});
