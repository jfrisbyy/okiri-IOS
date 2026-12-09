// R3 (production audit): LLM failures are visible. A failed model call (e.g. OpenRouter's HTTP 402 for
// hours) is logged, carried as the failure's reason (`llm_error:402`) and counted by reason in the
// batch jobs' stats (`failedByReason`); a scheduled run that throws closes its `ingest_runs` row with
// status 'error' and the message. (`lesson_rejections.stage` only allows parse, rules and judge, so LLM
// failures are not stored as rejection rows.) Deterministic stubs only: no live API is called.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import type { LessonNeed } from "../_shared/lesson_contract.ts";
import { generateItem, llmFailureReason, runStarterSet } from "../_shared/lesson_library.ts";
import { LlmError } from "../_shared/llm.ts";
import { BudgetExceeded } from "../_shared/metered_llm.ts";
import { MemoryCorePacks } from "../_shared/core_packs.ts";
import { runPackPregen } from "../_shared/pack_pregen.ts";
import { closingRun, errorMessage } from "../_shared/run_log.ts";
import type { RunStatus } from "../_shared/run_log.ts";
import { fixtureWriter, harness, JUDGE_OK } from "./support/lesson_stub.ts";

const LANGS = ["fr", "xx"];

function need(language: string): LessonNeed {
  return { type: "micro_lesson", language, nativeLanguage: "en", level: "A2", conceptId: "passe-compose-avoir", targets: [], theme: null, source: null };
}

const PAYMENT_REQUIRED = () => {
  throw new LlmError("openrouter 402: Payment Required", 402);
};

/** Runs `fn` with console.error captured. */
async function capturingErrors<T>(fn: () => Promise<T>): Promise<{ result: T; lines: string[] }> {
  const lines: string[] = [];
  const original = console.error;
  console.error = (...args: unknown[]) => {
    lines.push(args.map(String).join(" "));
  };
  try {
    return { result: await fn(), lines };
  } finally {
    console.error = original;
  }
}

Deno.test("generateItem: an LLM 402 is logged once per attempt and returned as the failure's reason", async () => {
  for (const language of LANGS) {
    const h = harness({ piece: PAYMENT_REQUIRED, judge: JUDGE_OK });
    const { result, lines } = await capturingErrors(() =>
      generateItem(h.deps, { need: need(language), nativeLanguage: "en", recurringErrors: [], sourceText: null, source: null, personal: false })
    );
    assertEquals(result, { ok: false, error: "generation_failed", reason: "llm_error:402" });
    const attempts = h.stub.calls.length;
    assert(attempts >= 1);
    assertEquals(lines.length, attempts, "one concise line per failed call");
    assert(lines.every((l) => l.includes("llm_error:402") && l.includes(language) && !l.includes("\n")), lines.join(" | "));
    assertEquals(h.store.rejections, [], "stage 'llm' is not allowed by lesson_rejections (0016): logged, not stored");
    assertEquals(h.store.items.size, 0);
  }
});

Deno.test("generateItem: a network failure and a judge failure carry their own reasons", async () => {
  const net = harness({ piece: () => { throw new LlmError("timeout"); }, judge: JUDGE_OK });
  const n = await capturingErrors(() =>
    generateItem(net.deps, { need: need("fr"), nativeLanguage: "en", recurringErrors: [], sourceText: null, source: null, personal: false })
  );
  assertEquals(n.result, { ok: false, error: "generation_failed", reason: "llm_error:network" });

  const judge = harness({ piece: fixtureWriter(), judge: () => { throw new LlmError("unavailable", 503); } });
  const j = await capturingErrors(() =>
    generateItem(judge.deps, { need: need("fr"), nativeLanguage: "en", recurringErrors: [], sourceText: null, source: null, personal: false })
  );
  assertEquals(j.result, { ok: false, error: "generation_failed", reason: "judge_error:503" });
  assert(j.lines.length >= 1 && j.lines.every((l) => l.includes("judge_error:503")));

  assertEquals(llmFailureReason(new BudgetExceeded()), "budget");
  assertEquals(llmFailureReason(new TypeError("fetch failed")), "llm_error:network");
});

Deno.test("generateItem: a spent budget stops at once with reason budget", async () => {
  const h = harness(undefined, { budget: 0 });
  const got = await generateItem(h.deps, { need: need("fr"), nativeLanguage: "en", recurringErrors: [], sourceText: null, source: null, personal: false });
  assertEquals(got, { ok: false, error: "budget", reason: "budget" });
});

Deno.test("pack pregen and the starter job count failures by reason", async () => {
  for (const language of LANGS) {
    const h = harness({ piece: PAYMENT_REQUIRED, judge: JUDGE_OK });
    h.deps.corePacks = new MemoryCorePacks({
      [language]: ["tgt-a", "tgt-b", "tgt-c", "tgt-d"].map((w, i) => ({ id: 101 + i, lemma: w, band: 1 })),
    });
    const { result: stats } = await capturingErrors(() => runPackPregen(h.deps, { language, bands: [1] }, () => 100_000));
    assertEquals(stats.failed, 1);
    assertEquals(stats.failedByReason, { "llm_error:402": 1 });
    assertEquals(stats.stopped, "done");

    const s = harness({ piece: PAYMENT_REQUIRED, judge: JUDGE_OK });
    const plan = { language, concepts: [{ id: "negation", level: "A1" as const }], natives: ["en", "hi"] };
    const { result: starter } = await capturingErrors(() => runStarterSet(s.deps, plan, () => 1_000));
    assertEquals(starter.failed, 2);
    assertEquals(starter.failedByReason, { "llm_error:402": 2 });

    const mixed = harness({ piece: "not json", judge: JUDGE_OK });
    const m = await runStarterSet(mixed.deps, { ...plan, natives: ["en"] }, () => 1_000);
    assertEquals(m.failedByReason, { unreadable_reply: 1 });
  }
});

Deno.test("a scheduled run that throws closes its run row with status error and the message", async () => {
  const rows: { status: RunStatus; stats: Record<string, unknown> }[] = [];
  const finish = (status: RunStatus, stats: Record<string, unknown>) => {
    rows.push({ status, stats });
    return Promise.resolve();
  };
  let thrown: unknown = null;
  try {
    await closingRun(finish, () => Promise.reject(new LlmError("openrouter 402: Payment Required", 402)), () => "ok");
  } catch (e) {
    thrown = e;
  }
  assert(thrown instanceof LlmError && thrown.status === 402, "the error is rethrown for runScheduled to log");
  assertEquals(rows, [{ status: "error", stats: { error: "openrouter 402: Payment Required" } }]);

  const ok = await closingRun(finish, () => Promise.resolve({ inserted: 0, stopped: "budget" }), (s) => s.stopped === "budget" ? "partial" : "ok");
  assertEquals(ok, { inserted: 0, stopped: "budget" });
  assertEquals(rows[1], { status: "partial", stats: { inserted: 0, stopped: "budget" } });

  assertEquals(errorMessage("plain"), "plain");
  assertEquals(errorMessage(new Error("x".repeat(600))).length, 500);
});
