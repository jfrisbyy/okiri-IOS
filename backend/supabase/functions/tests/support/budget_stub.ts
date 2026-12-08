// In-memory daily budgets for the key proxies' tests (security audit C1, M1, M2): the counters
// `consume_daily_amount` keeps, the YouTube quota ledger, the Supadata booking and the LLM ledger.

import type { ProxyDeps } from "../../_shared/proxy.ts";

export type BudgetDeps = Required<Pick<ProxyDeps, "consumeAmount" | "videoSeconds" | "reserveYouTube" | "bookSupadata" | "reserveLlm" | "settleLlm">>;

export interface BudgetStub {
  deps: BudgetDeps;
  /** Counter kind|day → amount used. */
  counters: Map<string, number>;
  /** YouTube units booked per quota day (kind `proxy`), plus units other consumers already spent. */
  youtube: { day: string; units: number; otherUnits: number; calls: number };
  supadataBooked: { day: string; credits: number }[];
  /** The proxy's LLM ledger line: micro-USD, calls, tokens. */
  llm: { microUsd: number; calls: number; promptTokens: number; completionTokens: number; reservations: number[]; settlements: number[] };
}

export function budgetStub(opts: { videoSeconds?: Record<string, number>; throws?: boolean } = {}): BudgetStub {
  const counters = new Map<string, number>();
  const youtube = { day: "", units: 0, otherUnits: 0, calls: 0 };
  const supadataBooked: { day: string; credits: number }[] = [];
  const llm = { microUsd: 0, calls: 0, promptTokens: 0, completionTokens: 0, reservations: [] as number[], settlements: [] as number[] };
  const deps: BudgetDeps = {
    consumeAmount(kind, day, amount, cap) {
      if (opts.throws) return Promise.reject(new Error("db down"));
      const k = `${kind}|${day}`;
      const used = counters.get(k) ?? 0;
      if (amount <= 0 || amount > cap || used + amount > cap) return Promise.resolve(false);
      counters.set(k, used + amount);
      return Promise.resolve(true);
    },
    videoSeconds: (id) => Promise.resolve(opts.videoSeconds?.[id] ?? null),
    reserveYouTube(day, units, kindCap, dayCeiling) {
      if (opts.throws) return Promise.reject(new Error("db down"));
      if (youtube.units + units > kindCap || youtube.units + youtube.otherUnits + units > dayCeiling) return Promise.resolve(false);
      youtube.day = day;
      youtube.units += units;
      youtube.calls++;
      return Promise.resolve(true);
    },
    bookSupadata(day, credits) {
      supadataBooked.push({ day, credits });
      return Promise.resolve();
    },
    reserveLlm(_day, microUsd, budget) {
      if (opts.throws) return Promise.reject(new Error("db down"));
      if (llm.microUsd + microUsd > budget) return Promise.resolve(false);
      llm.microUsd += microUsd;
      llm.calls++;
      llm.reservations.push(microUsd);
      return Promise.resolve(true);
    },
    settleLlm(_day, delta, promptTokens, completionTokens) {
      llm.microUsd = Math.max(0, llm.microUsd + delta);
      llm.promptTokens += promptTokens;
      llm.completionTokens += completionTokens;
      llm.settlements.push(delta);
      return Promise.resolve();
    },
  };
  return { deps, counters, youtube, supadataBooked, llm };
}
