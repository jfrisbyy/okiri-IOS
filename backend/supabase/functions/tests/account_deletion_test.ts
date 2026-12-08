// Account and guest data deletion (AS-1a; docs/app-store-submission-kit.md §5.4–5.6), with fake ports.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { APP_STORE_CONFIG } from "../_shared/config.ts";
import {
  callerIp, clipObjects, handleDeleteAccount, handleDeleteInstallData, isUuid, runRetry, sha256Hex, speechWorker, subjectHash,
} from "../_shared/account_deletion.ts";
import type { AuditRow, DeletionPorts } from "../_shared/account_deletion.ts";
import type { AppleRevokeOutcome } from "../_shared/apple_auth.ts";

const USER = "11111111-2222-4333-8444-555555555555";
const INSTALL = "aaaaaaaa-bbbb-4ccc-8ddd-eeeeeeeeeeee";
const CLIP = "a".repeat(64) + ".m4a";

interface Fake {
  ports: DeletionPorts;
  calls: string[];
  audits: Map<number, AuditRow & { user_hash?: string; completed_at?: string | null }>;
  removed: string[];
}

function fake(over: Partial<DeletionPorts> & {
  user?: string | null; apple?: boolean | "error"; revoke?: AppleRevokeOutcome; rpcFails?: boolean; storageFails?: boolean;
  authFails?: boolean; worker?: "ok" | "down"; secrets?: Record<string, string>; limiter?: boolean | "error"; objects?: string[];
} = {}): Fake {
  const calls: string[] = [];
  const audits = new Map<number, AuditRow & { user_hash?: string; completed_at?: string | null }>();
  const removed: string[] = [];
  let nextId = 1;
  const secrets: Record<string, string> = over.secrets ?? {};
  const ports: DeletionPorts = {
    userId: () => Promise.resolve(over.user === undefined ? USER : over.user),
    isScheduler: (req) => req.headers.get("x-okiri-cron-secret") === "cron",
    secret: (name) => secrets[name],
    fetch: (input) => {
      const url = String(input);
      calls.push(`worker:${url}`);
      if (over.worker === "down") return Promise.reject(new Error("unreachable"));
      return Promise.resolve(new Response("{}", { status: 200 }));
    },
    now: () => new Date("2026-12-08T12:00:00Z"),
    consume: () => {
      calls.push("limit");
      if (over.limiter === "error") return Promise.reject(new Error("limiter down"));
      return Promise.resolve(over.limiter ?? true);
    },
    consumeAmount: (kind) => {
      calls.push(`amount:${kind.startsWith("delete_install:") ? "ip" : kind}`);
      if (over.limiter === "error") return Promise.reject(new Error("limiter down"));
      return Promise.resolve(over.limiter ?? true);
    },
    insertAudit: (row) => {
      calls.push(`audit:${row.status}`);
      const id = nextId++;
      audits.set(id, { id, attempts: 1, requested_at: "2026-12-08T12:00:00Z", ...row });
      return Promise.resolve(id);
    },
    updateAudit: (id, patch) => {
      calls.push(`audit:${patch.status ?? "update"}`);
      audits.set(id, { ...audits.get(id)!, ...patch } as AuditRow);
      return Promise.resolve();
    },
    openAudits: () => Promise.resolve([...audits.values()].filter((a) => a.status === "pending" || a.status === "worker_pending")),
    hasAppleIdentity: () => {
      calls.push("identity");
      if (over.apple === "error") return Promise.reject(new Error("auth down"));
      return Promise.resolve(over.apple ?? false);
    },
    revokeApple: (code) => {
      calls.push(`revoke:${code ?? "none"}`);
      return Promise.resolve(over.revoke ?? "revoked");
    },
    rpc: (name, args) => {
      calls.push(`rpc:${name}`);
      assertEquals(args.p_user, USER);
      if (over.rpcFails) return Promise.reject(new Error("db down"));
      return Promise.resolve({ "public.events": 12, "public.user_follows": 3, clip_objects: over.objects ?? [] });
    },
    rpcInstall: (args) => {
      calls.push("rpc:delete_install_data");
      assertEquals(args.p_install, INSTALL);
      if (over.rpcFails) return Promise.reject(new Error("db down"));
      return Promise.resolve({ "public.events": 4, "public.rewrite_usage": 1 });
    },
    removeObjects: (bucket, names) => {
      calls.push(`storage:${bucket}:${names.length}`);
      if (over.storageFails) return Promise.reject(new Error("storage down"));
      removed.push(...names);
      return Promise.resolve(names.length);
    },
    deleteAuthUser: (id) => {
      calls.push("auth-delete");
      assertEquals(id, USER);
      return over.authFails ? Promise.reject(new Error("auth down")) : Promise.resolve();
    },
    withdrawConsent: (_id, kind) => {
      calls.push(`withdraw:${kind}`);
      return Promise.resolve();
    },
    ...over,
  };
  return { ports, calls, audits, removed };
}

function post(body: unknown, headers: Record<string, string> = {}): Request {
  return new Request("https://x.test/functions/v1/delete-account", {
    method: "POST", headers: { "content-type": "application/json", authorization: "Bearer user", ...headers },
    body: JSON.stringify(body),
  });
}

Deno.test("delete-account: the call order is audit → revoke → rpc → storage → worker → auth delete → done", async () => {
  const f = fake({ apple: true, objects: [CLIP], worker: "ok", secrets: { OKIRI_SPEECH_DELETE_ENABLED: "on", OKIRI_SPEECH_URL: "https://speech.test/", OKIRI_SPEECH_TOKEN: "t" } });
  const res = await handleDeleteAccount(post({ scope: "account", appleAuthorizationCode: "c0de.1" }), f.ports);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(body, { v: 1, scope: "account", status: "deleted", completesWithinDays: 0, appleRevocation: "revoked" });
  assertEquals(f.calls, [
    "limit", "audit:pending", "identity", "revoke:c0de.1", "rpc:delete_user_data", `storage:${APP_STORE_CONFIG.deletion.speechBucket}:1`,
    `worker:https://speech.test/v1/users/${USER}/delete`, "auth-delete", "audit:done",
  ]);
  const audit = f.audits.get(1)!;
  assertEquals(audit.status, "done");
  assertEquals(audit.retry_user_id, null, "the id leaves the audit row once the deletion is complete");
  assert(/^[0-9a-f]{64}$/.test(audit.user_hash!));
  assert(!JSON.stringify(audit).includes(USER), "the audit row never keeps the user id after completion");
  assertEquals((audit.detail as { rows: Record<string, number> }).rows["public.events"], 12);
});

Deno.test("delete-account: a failed revocation never blocks deletion; a non-Apple account is not revoked", async () => {
  const failed = fake({ apple: true, revoke: "exchange_failed" });
  const res = await handleDeleteAccount(post({ appleAuthorizationCode: "abc" }), failed.ports);
  assertEquals(res.status, 200);
  assertEquals((await res.json()).appleRevocation, "exchange_failed");
  assert(failed.calls.includes("auth-delete"));

  const google = fake({ apple: false });
  const r2 = await handleDeleteAccount(post({}), google.ports);
  assertEquals((await r2.json()).appleRevocation, "not_apple");
  assert(!google.calls.some((c) => c.startsWith("revoke:")));

  // The identity lookup failing: try with whatever code came; a learner who cancelled the sheet still deletes.
  const unknown = fake({ apple: "error", revoke: "no_code" });
  const r3 = await handleDeleteAccount(post({}), unknown.ports);
  assertEquals(r3.status, 200);
  assertEquals((await r3.json()).appleRevocation, "unknown");
  assert(unknown.calls.includes("auth-delete"));
});

Deno.test("delete-account: an unreachable speech worker leaves worker_pending and says 7 days", async () => {
  const f = fake({ worker: "down", secrets: { OKIRI_SPEECH_DELETE_ENABLED: "on", OKIRI_SPEECH_URL: "https://speech.test", OKIRI_SPEECH_TOKEN: "t" } });
  const res = await handleDeleteAccount(post({}), f.ports);
  const body = await res.json();
  assertEquals(body.status, "finishing");
  assertEquals(body.completesWithinDays, APP_STORE_CONFIG.deletion.finishingWithinDays);
  const audit = f.audits.get(1)!;
  assertEquals(audit.status, "worker_pending");
  assertEquals(audit.retry_user_id, USER, "kept only so the retry can finish");
  assert(f.calls.includes("auth-delete"), "the auth user still goes");
});

Deno.test("delete-account: the worker step is off until AS-1c (no secret), and needs URL and token", () => {
  assertEquals(speechWorker({ secret: () => undefined }), null);
  assertEquals(speechWorker({ secret: (n) => ({ OKIRI_SPEECH_DELETE_ENABLED: "on" } as Record<string, string>)[n] }), null);
  const on = speechWorker({ secret: (n) => ({ OKIRI_SPEECH_DELETE_ENABLED: "on", OKIRI_SPEECH_URL: "https://w.test//", OKIRI_SPEECH_TOKEN: "k" } as Record<string, string>)[n] });
  assertEquals(on, { url: "https://w.test", token: "k" });
});

Deno.test("delete-account: 401 without a session; scheduler-only retry; bad scope; wrong method", async () => {
  const anon = fake({ user: null });
  assertEquals((await handleDeleteAccount(post({}), anon.ports)).status, 401);
  assertEquals(anon.calls.length, 0, "nothing is touched without a session");
  assertEquals((await handleDeleteAccount(post({ action: "retry" }), fake().ports)).status, 401);
  assertEquals((await handleDeleteAccount(post({ scope: "everything" }), fake().ports)).status, 400);
  assertEquals((await handleDeleteAccount(new Request("https://x.test", { method: "GET" }), fake().ports)).status, 405);
  assertEquals((await handleDeleteAccount(new Request("https://x.test", { method: "POST", body: "[1]" }), fake().ports)).status, 400);
});

Deno.test("delete-account: a data failure deletes nothing, is not retried, and answers 503", async () => {
  const f = fake({ rpcFails: true, apple: true });
  const res = await handleDeleteAccount(post({}), f.ports);
  assertEquals(res.status, 503);
  assertEquals((await res.json()).deleted, false);
  assert(!f.calls.includes("auth-delete"));
  assertEquals(f.audits.get(1)!.status, "failed");
  assertEquals(f.audits.get(1)!.retry_user_id, null);
});

Deno.test("delete-account: past the hourly cap is 429; a limiter failure does not block deletion", async () => {
  assertEquals((await handleDeleteAccount(post({}), fake({ limiter: false }).ports)).status, 429);
  const down = fake({ limiter: "error" });
  assertEquals((await handleDeleteAccount(post({}), down.ports)).status, 200);
  assert(down.calls.includes("auth-delete"));
});

Deno.test("delete-account: scope recordings removes clips, withdraws training consent, keeps the account", async () => {
  const f = fake({ objects: [CLIP, "../../etc/passwd"] });
  const res = await handleDeleteAccount(post({ scope: "recordings" }), f.ports);
  assertEquals(res.status, 200);
  assertEquals((await res.json()).status, "deleted");
  assert(f.calls.includes("rpc:delete_user_recordings"));
  assert(f.calls.includes("withdraw:audio_training"));
  assert(!f.calls.includes("auth-delete"), "the account stays");
  assert(!f.calls.includes("identity"), "no Apple revocation for recordings");
  assertEquals(f.removed, [CLIP], "only well-formed object names are removed");
});

Deno.test("delete-account retry: finishes owed steps, then gives up after the retry window", async () => {
  // First attempt: the auth delete and storage fail.
  const first = fake({ authFails: true, storageFails: true, objects: [CLIP] });
  const r = await handleDeleteAccount(post({}), first.ports);
  assertEquals((await r.json()).status, "finishing");
  const audit = first.audits.get(1)!;
  assertEquals(audit.status, "pending");
  assertEquals((audit.detail as { pending: string[] }).pending, ["objects", "auth"]);

  // The daily retry, with everything back: done, the id leaves the row.
  const second = fake({ objects: [] });
  second.audits.set(1, { ...audit });
  const res = await handleDeleteAccount(post({ action: "retry" }, { "x-okiri-cron-secret": "cron" }), second.ports);
  assertEquals((await res.json()).retry, { checked: 1, done: 1, failed: 0, still: 0 });
  assertEquals(second.removed, [CLIP], "the owed objects are removed");
  assertEquals(second.audits.get(1)!.status, "done");
  assertEquals(second.audits.get(1)!.retry_user_id, null);
  assertEquals(second.audits.get(1)!.attempts, 2);

  // Too old: marked failed for the owner, the id cleared.
  const old = fake();
  old.audits.set(7, { id: 7, scope: "account", retry_user_id: USER, requested_at: "2026-11-20T00:00:00Z", status: "pending", attempts: 5, detail: {} });
  const tally = await runRetry(old.ports);
  assertEquals(tally, { checked: 1, done: 0, failed: 1, still: 0 });
  assertEquals(old.audits.get(7)!.status, "failed");
  assertEquals(old.audits.get(7)!.retry_user_id, null);
  assert(!old.calls.includes("auth-delete"));
});

Deno.test("delete-install-data: deletes a guest's rows by install id, limited per IP; bad ids refused", async () => {
  const f = fake({ user: null });
  const req = (body: unknown) => new Request("https://x.test/functions/v1/delete-install-data", {
    method: "POST", headers: { "content-type": "application/json", "x-forwarded-for": "203.0.113.9, 10.0.0.1" }, body: JSON.stringify(body),
  });
  const res = await handleDeleteInstallData(req({ installId: INSTALL }), f.ports);
  assertEquals(res.status, 200);
  assertEquals(await res.json(), { v: 1, status: "deleted", counts: { "public.events": 4, "public.rewrite_usage": 1 } });
  assertEquals(f.calls, ["amount:ip", "amount:delete_install", "rpc:delete_install_data", "audit:done"]);
  assertEquals(f.audits.get(1)!.scope, "install");
  assert(!JSON.stringify(f.audits.get(1)).includes(INSTALL), "the audit row keeps a hash, not the install id");

  assertEquals((await handleDeleteInstallData(req({ installId: "not-a-uuid" }), fake().ports)).status, 400);
  assertEquals((await handleDeleteInstallData(req({ installId: INSTALL.toUpperCase() }), fake().ports)).status, 400);
  assertEquals((await handleDeleteInstallData(req({ installId: INSTALL }), fake({ limiter: false }).ports)).status, 429);
  assertEquals((await handleDeleteInstallData(req({ installId: INSTALL }), fake({ limiter: "error" }).ports)).status, 503);
  assertEquals((await handleDeleteInstallData(req({ installId: INSTALL }), fake({ rpcFails: true }).ports)).status, 503);
  assertEquals(callerIp(req({})), "203.0.113.9");
});

Deno.test("helpers: uuids, object names, hashes", async () => {
  assert(isUuid(USER));
  assert(!isUuid("x"));
  assertEquals(clipObjects({ clip_objects: [CLIP, 3, "a.m4a", null] }), [CLIP]);
  assertEquals(clipObjects({}), []);
  assertEquals(await sha256Hex("abc"), "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
  const peppered = await subjectHash({ secret: (n) => (n === APP_STORE_CONFIG.deletion.hashPepperSecret ? "p" : undefined) }, USER);
  const plain = await subjectHash({ secret: () => undefined }, USER);
  assert(peppered !== plain);
  assertEquals(plain, await sha256Hex(`:${USER}`));
});
