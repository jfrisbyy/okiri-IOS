// metered_llm.ts — wraps any LlmClient so every call is checked against the
// day's estimated-spend budget first and written to the ledger afterwards.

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
    if ((await this.caps.spentMicroUsd(day)) + estimate > this.budget) throw new BudgetExceeded();
    const res = await this.inner.complete(req);
    await this.caps.recordLlm(day, req.task, estimate, res.usage.promptTokens, res.usage.completionTokens);
    return res;
  }
}
