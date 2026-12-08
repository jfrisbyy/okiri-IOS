// store_memory.ts — an in-memory EntitlementStore for the unit tests (MZ-1/MZ-4). It derives with the same pure
// function the SQL mirrors, so the tests exercise the real rule.

import { deriveEntitlement, rowIsLive } from "./entitlement_derive.ts";
import type { DeriveOptions, DerivedEntitlement, GrantRow, SubscriptionRow } from "./entitlement_derive.ts";
import type { EntitlementStore } from "./store_ports.ts";

export class MemoryEntitlementStore implements EntitlementStore {
  grants = new Map<string, GrantRow[]>();
  subscriptions = new Map<string, SubscriptionRow[]>();
  rows = new Map<string, DerivedEntitlement>();
  /** Every recompute, in order (the tests check who wrote and when). */
  recomputed: string[] = [];
  /** Set to make every call throw (a database failure). */
  failing = false;

  private clock: () => Date;
  private options: DeriveOptions;

  constructor(clock: () => Date = () => new Date(), options: DeriveOptions = {}) {
    this.clock = clock;
    this.options = options;
  }

  private check() {
    if (this.failing) throw new Error("database unavailable");
  }

  read(userId: string): Promise<DerivedEntitlement | null> {
    this.check();
    return Promise.resolve(this.rows.get(userId) ?? null);
  }

  recompute(userId: string): Promise<void> {
    this.check();
    const derived = deriveEntitlement(
      { grants: this.grants.get(userId) ?? [], subscriptions: this.subscriptions.get(userId) ?? [] },
      this.clock(), this.options,
    );
    this.rows.set(userId, derived);
    this.recomputed.push(userId);
    return Promise.resolve();
  }

  async ensureBetaGrant(userId: string): Promise<boolean> {
    this.check();
    const now = this.clock().getTime();
    const list = this.grants.get(userId) ?? [];
    const live = list.some((g) => g.kind === "beta" && Date.parse(g.starts_at) <= now && (g.ends_at === null || Date.parse(g.ends_at) > now));
    if (!live) {
      list.push({ kind: "beta", plan: "beta", starts_at: new Date(now).toISOString(), ends_at: null });
      this.grants.set(userId, list);
    }
    await this.recompute(userId);
    return !live;
  }

  planOf(userId: string | null): Promise<string> {
    if (userId === null || this.failing) return Promise.resolve("free");
    const row = this.rows.get(userId);
    return Promise.resolve(row && rowIsLive(row, this.clock()) ? row.plan : "free");
  }
}
