// app_store_runtime.ts — wires the App Store packages' real dependencies (Deno only; not imported by the
// unit tests): account deletion (AS-1a), the AI consent check and the consent function (AS-2), and AI reports.

import { revokeAppleTokens } from "./apple_auth.ts";
import type { DeletionPorts } from "./account_deletion.ts";
import type { AiConsentPort, ConsentDeps, ConsentKind, ConsentRow } from "./ai_consent.ts";
import type { AiReportDeps } from "./ai_reports.ts";
import { adminClient, callerUserId, isScheduler } from "./runtime.ts";
import type { Db } from "./runtime.ts";

async function consumeAllowance(db: Db, userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean> {
  const { data, error } = await db.rpc("consume_proxy_allowance", {
    p_user_id: userId, p_service: service, p_window_start: windowStartIso, p_window_secs: windowSeconds, p_cap: cap,
  });
  if (error) throw new Error(error.message);
  return data === true;
}

async function listConsentRows(db: Db, userId: string): Promise<ConsentRow[]> {
  const { data, error } = await db.from("user_consents").select("kind, version, granted_at, withdrawn_at")
    .eq("user_id", userId).order("kind").order("version");
  if (error) throw new Error(error.message);
  return (data ?? []) as ConsentRow[];
}

async function withdraw(db: Db, userId: string, kind: ConsentKind): Promise<void> {
  const { error } = await db.from("user_consents").update({ withdrawn_at: new Date().toISOString() })
    .eq("user_id", userId).eq("kind", kind).is("withdrawn_at", null);
  if (error) throw new Error(error.message);
}

export function deletionPorts(): DeletionPorts {
  const db = adminClient();
  const deps = { secret: (name: string) => Deno.env.get(name), fetch: (i: RequestInfo | URL, init?: RequestInit) => fetch(i, init), now: () => new Date() };
  return {
    ...deps,
    userId: (req) => callerUserId(req, db),
    isScheduler: (req) => isScheduler(req),
    consume: (userId, service, start, secs, cap) => consumeAllowance(db, userId, service, start, secs, cap),
    async consumeAmount(kind, day, amount, cap) {
      const { data, error } = await db.rpc("consume_daily_amount", { p_kind: kind, p_day: day, p_amount: amount, p_cap: cap });
      if (error) throw new Error(error.message);
      return data === true;
    },
    async insertAudit(row) {
      const { data, error } = await db.from("account_deletions").insert(row).select("id").single();
      if (error) throw new Error(error.message);
      return Number(data.id);
    },
    async updateAudit(id, patch) {
      const { error } = await db.from("account_deletions").update(patch).eq("id", id);
      if (error) throw new Error(error.message);
    },
    async openAudits(beforeIso, limit) {
      const { data, error } = await db.from("account_deletions")
        .select("id, scope, retry_user_id, requested_at, status, attempts, detail")
        .in("status", ["pending", "worker_pending"]).lt("requested_at", beforeIso)
        .order("requested_at", { ascending: true }).limit(limit);
      if (error) throw new Error(error.message);
      return (data ?? []) as Awaited<ReturnType<DeletionPorts["openAudits"]>>;
    },
    async hasAppleIdentity(userId) {
      const { data, error } = await db.auth.admin.getUserById(userId);
      if (error || !data?.user) throw new Error(error?.message ?? "user not found");
      const providers = (data.user.app_metadata?.providers ?? []) as unknown[];
      return (data.user.identities ?? []).some((i) => i.provider === "apple") || providers.includes("apple") ||
        data.user.app_metadata?.provider === "apple";
    },
    revokeApple: (code) => revokeAppleTokens(deps, code),
    async rpc(name, args) {
      const { data, error } = await db.rpc(name, args);
      if (error) throw new Error(error.message);
      return (data ?? {}) as Record<string, unknown>;
    },
    async rpcInstall(args) {
      const { data, error } = await db.rpc("delete_install_data", args);
      if (error) throw new Error(error.message);
      return (data ?? {}) as Record<string, unknown>;
    },
    async removeObjects(bucket, names) {
      const { data, error } = await db.storage.from(bucket).remove(names);
      if (error) throw new Error(error.message);
      return (data ?? []).length;
    },
    async deleteAuthUser(userId) {
      // A hard delete (shouldSoftDelete false): identities and sessions go with the user.
      const { error } = await db.auth.admin.deleteUser(userId, false);
      if (error && !/not.?found/i.test(error.message)) throw new Error(error.message);
    },
    withdrawConsent: (userId, kind) => withdraw(db, userId, kind),
  };
}

export function consentDeps(): ConsentDeps {
  const db = adminClient();
  return {
    userId: (req) => callerUserId(req, db),
    now: () => new Date(),
    consume: (userId, service, start, secs, cap) => consumeAllowance(db, userId, service, start, secs, cap),
    listConsents: (userId) => listConsentRows(db, userId),
    async grantConsent(userId, kind, version) {
      const { error } = await db.from("user_consents").upsert(
        { user_id: userId, kind, version, granted_at: new Date().toISOString(), withdrawn_at: null },
        { onConflict: "user_id,kind,version" },
      );
      if (error) throw new Error(error.message);
    },
    withdrawConsent: (userId, kind) => withdraw(db, userId, kind),
  };
}

/** The key proxies' dependencies plus the consent lookup (`aiConsentGate` reads `aiConsent`). */
export function withAiConsent<T extends { secret(name: string): string | undefined }>(deps: T): T & AiConsentPort {
  const db = adminClient();
  return {
    ...deps,
    async aiConsent(userId: string, minVersion: number): Promise<boolean> {
      const { data, error } = await db.from("user_consents").select("version")
        .eq("user_id", userId).eq("kind", "third_party_ai").is("withdrawn_at", null).gte("version", minVersion).limit(1);
      if (error) throw new Error(error.message);
      return (data ?? []).length > 0;
    },
  };
}

export function aiReportDeps(): AiReportDeps {
  const db = adminClient();
  return {
    userId: (req) => callerUserId(req, db),
    now: () => new Date(),
    consume: (userId, service, start, secs, cap) => consumeAllowance(db, userId, service, start, secs, cap),
    async insertReport(row) {
      const { error } = await db.from("ai_reports").insert(row);
      if (error) throw new Error(error.message);
    },
  };
}
