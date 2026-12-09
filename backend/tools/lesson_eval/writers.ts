// writers.ts — the writer (and judge) behind one adapter, so the same golden set runs against any
// model (roadmap §10.2 item 6b, session 6, 9 December 2026).
//
// A model is named by a spec string:
//   offline:<label>       the reply is a file another process wrote (`<case>.reply.txt`): a Claude subagent
//                         during the push, or a reply pasted from a console. `<label>` names who wrote it.
//   openrouter:<model>    one OpenRouter chat completion with production's own settings for the task
//                         (CONFIG.llm temperature and max tokens, JSON mode, the privacy routing).
//                         Needs OPENROUTER_API_KEY; `<model>` is any OpenRouter id, e.g. openai/gpt-4o-mini.
//   stored:<label>        candidates stored by production (`lesson_rejections`); used by `eval.ts replay` only.
//
// Replies are always saved as files first, so `check`, `judge` and `report` read the same thing for every writer.

import fs from "node:fs";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";

export interface ModelCall {
  /** "piece" for the writer, "judge" for the judge: production's task kinds (temperature, max tokens). */
  task: "piece" | "judge";
  system: string;
  user: string;
}

export interface ModelAdapter {
  spec: string;
  kind: "offline" | "openrouter" | "stored";
  /** The model id recorded with results (and, on import, in `writer_model` / `judge_model`). */
  model: string;
  /** The reply for one call; null when an offline reply has not been written yet. */
  complete(call: ModelCall, replyPath: string): Promise<string | null>;
}

export function adapter(spec: string): ModelAdapter {
  const i = spec.indexOf(":");
  const kind = i < 0 ? spec : spec.slice(0, i);
  const model = i < 0 ? "" : spec.slice(i + 1);
  if (!model) throw new Error(`model spec "${spec}" needs a name after the colon`);
  if (kind === "offline" || kind === "stored") {
    return { spec, kind, model, complete: (_c, p) => Promise.resolve(fs.existsSync(p) ? fs.readFileSync(p, "utf8") : null) };
  }
  if (kind === "openrouter") {
    return {
      spec, kind, model,
      async complete(call, replyPath) {
        if (fs.existsSync(replyPath)) return fs.readFileSync(replyPath, "utf8");
        const key = process.env.OPENROUTER_API_KEY?.trim();
        if (!key) throw new Error("OPENROUTER_API_KEY is not set");
        const res = await fetch(`${CONFIG.llm.baseUrl}/chat/completions`, {
          method: "POST",
          headers: { authorization: `Bearer ${key}`, "content-type": "application/json" },
          body: JSON.stringify({
            model,
            messages: [{ role: "system", content: call.system }, { role: "user", content: call.user }],
            temperature: CONFIG.llm.temperature[call.task],
            max_tokens: CONFIG.llm.maxTokens[call.task],
            response_format: { type: "json_object" },
            usage: { include: true },
          }),
          signal: AbortSignal.timeout(CONFIG.llm.requestTimeoutMs),
        });
        if (!res.ok) throw new Error(`OpenRouter ${res.status}: ${(await res.text()).slice(0, 200)}`);
        // deno-lint-ignore no-explicit-any
        const data = await res.json() as any;
        const text = String(data?.choices?.[0]?.message?.content ?? "");
        fs.writeFileSync(replyPath, text);
        if (data?.usage) fs.writeFileSync(replyPath.replace(/\.txt$/, ".usage.json"), JSON.stringify(data.usage));
        return text;
      },
    };
  }
  throw new Error(`unknown model spec "${spec}" (offline:<label> | openrouter:<model> | stored:<label>)`);
}

// ---------------------------------------------------------------------------
// Cost

/**
 * List prices, USD per million tokens [input, output], as read on 9 December 2026. OpenAI and Google rows are
 * the providers' published list prices; Anthropic rows are the first-party API prices. OpenRouter passes
 * provider prices through and adds its fee when credit is bought. Check before a large run.
 */
export const PRICES: Record<string, [number, number]> = {
  "openai/gpt-4o-mini": [0.15, 0.6],
  "openai/gpt-4o": [2.5, 10],
  "anthropic/claude-haiku-5.5": [0.1, 0.5],
  "anthropic/claude-sonnet-5.5": [2, 10],
  "anthropic/claude-opus-5.5": [4, 20],
};

/** A rough token count for mixed English/French/JSON text (about 3.6 characters a token). */
export function roughTokens(chars: number): number {
  return Math.ceil(chars / 3.6);
}

export interface CostInput {
  /** Mean characters of one writer prompt, one writer reply, one judge prompt, one judge reply. */
  writerIn: number; writerOut: number; judgeIn: number; judgeOut: number;
  /** Share of first attempts that pass the rules (and so reach the judge), and that end up saved on the first attempt. */
  rulesPass: number; firstPass: number;
  /** Share of needs saved within the attempts production allows. */
  saved: number;
  /** Judge passes per item that reaches the judge (production: 1). */
  judges: number;
}

/**
 * Expected USD per 1,000 SAVED items for a writer and a judge model, with production's two attempts:
 * a need costs one writer call, a judge call when the rules pass, and the same again when the first attempt fails.
 */
export function costPerThousandSaved(writer: string, judge: string, c: CostInput): { perThousandNeeds: number; perThousandSaved: number } | null {
  const w = PRICES[writer], j = PRICES[judge];
  if (!w || !j) return null;
  const writerCall = (roughTokens(c.writerIn) * w[0] + roughTokens(c.writerOut) * w[1]) / 1e6;
  const judgeCall = (roughTokens(c.judgeIn) * j[0] + roughTokens(c.judgeOut) * j[1]) / 1e6;
  const attempt = writerCall + c.rulesPass * c.judges * judgeCall;
  const perNeed = attempt * (1 + (1 - c.firstPass));
  return { perThousandNeeds: perNeed * 1000, perThousandSaved: c.saved > 0 ? (perNeed * 1000) / c.saved : Infinity };
}
