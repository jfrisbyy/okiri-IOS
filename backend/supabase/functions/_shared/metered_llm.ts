// metered_llm.ts — wraps any LlmClient so every call is checked against the
// day's LLM budget first and written to the ledger afterwards.
//
// M2 (security audit, 8 December 2026): when the CapStore can reserve atomically (SupabaseCaps:
// `try_reserve_llm_spend`, an advisory lock per day), the task's estimate is booked BEFORE the
// call, so concurrent requests cannot all pass one check; after the call the ledger is corrected
// to the real cost OpenRouter reports (`usage.cost`), or kept at the estimate when none is
// reported. The backend pool excludes llm-proxy's own line (task `proxy`, its own sub-budget).

import { CONFIG } from "./config.ts";
import type { LlmClient, LlmRequest, LlmResponse } from "./llm.ts";
import type { CapStore } from "./originals_ports.ts";

export class BudgetExceeded extends Error {
  constructor() {
    super("daily LLM budget reached");
    this.name = "BudgetExceeded";
  }
}

export class MeteredLlm implements LlmClient {
  private inner: LlmClient;
  private caps: CapStore;
  private day: () => string;
  private budget: number;
  constructor(inner: LlmClient, caps: CapStore, day: () => string, budgetMicroUsd: number = CONFIG.costCaps.llmDailyBudgetMicroUsd) {
    this.inner = inner;
    this.caps = caps;
    this.day = day;
    this.budget = budgetMicroUsd;
  }

  async complete(req: LlmRequest): Promise<LlmResponse> {
    const day = this.day();
    const estimate = CONFIG.llm.estimatedMicroUsd[req.task] ?? 0;
    if (this.caps.reserveLlm) {
      if (!(await this.caps.reserveLlm(day, req.task, estimate, this.budget))) throw new BudgetExceeded();
      // A failed call keeps its reservation: a timed-out request may still have been billed.
      const res = await this.inner.complete(req);
      const real = res.usage.costMicroUsd;
      const delta = real === undefined ? 0 : real - estimate;
      await this.caps.settleLlm?.(day, req.task, delta, res.usage.promptTokens, res.usage.completionTokens);
      return res;
    }
    if ((await this.caps.spentMicroUsd(day)) + estimate > this.budget) throw new BudgetExceeded();
    const res = await this.inner.complete(req);
    await this.caps.recordLlm(day, req.task, res.usage.costMicroUsd ?? estimate, res.usage.promptTokens, res.usage.completionTokens);
    return res;
  }
}
