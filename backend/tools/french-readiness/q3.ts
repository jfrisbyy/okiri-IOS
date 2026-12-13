// Build the independent answer-key review packet. No network client or verdicts.
import { createHash } from "node:crypto";
import { ok } from "node:assert/strict";
import { isItemType, isUuid, type LibraryItem } from "../../supabase/functions/_shared/lesson_contract.ts";
import { lessonJudgePrompt } from "../../supabase/functions/_shared/lesson_prompts.ts";

type Stored = {
  id: string;
  writer_model: string;
  judge_model: string;
  item: LibraryItem;
  type: string;
  level: string;
  native_language: string | null;
};

function hash(text: string) {
  return createHash("sha256").update(text).digest("hex");
}

// Rank all ids by a digest of a single random seed and each distinct id.
// Reshuffling input cannot change the selection. A broken sample is a hold,
// never grounds for silently drawing a replacement.
export function draw(snapshot: { at: string; seed: string; rows: Stored[]; count: number }, sources: Record<string, string> = {}) {
  const { at, seed, rows, count } = snapshot;
  ok(Number.isFinite(Date.parse(at)) && isUuid(seed), "Missing snapshot timestamp or random seed");
  ok(Array.isArray(rows) && count === rows.length && count >= 50, "Need the complete population of at least 50 stored lessons");
  const seen = new Set<string>();
  for (const row of rows) {
    const item = row.item;
    ok(isUuid(row.id) && !seen.has(row.id.toLowerCase()), "Missing or duplicate stored id");
    seen.add(row.id.toLowerCase());
    ok(item?.id === row.id && item.personal === false && item.language === "fr" &&
      (row.native_language === "en" || row.native_language === null) && item.nativeLanguage === row.native_language &&
      ["A1", "A2", "B1"].includes(row.level) && item.level === row.level && isItemType(row.type) && item.type === row.type,
      "Record outside the shared French launch scope or inconsistent payload");
    ok(typeof row.writer_model === "string" && row.writer_model.trim() &&
      typeof row.judge_model === "string" && row.judge_model.trim(), "Missing writer or first judge provenance");
  }
  const ranked = rows.map((row) => ({ rank: hash(seed + "|" + row.id), row }))
    .sort((a, b) => a.rank < b.rank ? -1 : a.rank > b.rank ? 1 : 0);
  const sample = ranked.slice(0, 50).map(({ row }) => row);
  const review = sample.map(({ item }, i) => {
    let text: string | null = null;
    if (item.type === "comprehension_check") {
      text = sources[item.id];
      ok(item.source && typeof text === "string" && text.trim() && hash(text) === item.source.textHash,
        "Use the original draw and supply authorized source text matching the stored hash for item " + item.id);
    } else ok(item.source === null, "Unexpected source on item " + item.id);
    ok(Array.isArray(item.questions) && item.questions.length, "Missing questions in selected lesson");
    return { number: i + 1, ...lessonJudgePrompt(item, text) };
  });
  const manifest = {
    at, seed, count,
    populationSha256: hash(JSON.stringify(ranked)),
    reviewSha256: hash(JSON.stringify(review, null, 2) + "\n"),
    sample: sample.map(({ id, type, writer_model, judge_model }, i) => ({
      number: i + 1, id, type, writer_model, judge_model,
    })),
  };
  return { review, manifest };
}

if (import.meta.main) {
  ok(Deno.args.length === 1 || Deno.args.length === 2, "Usage: q3.ts PRIVATE_MANIFEST.json [SOURCES.json] < snapshot.json > review.json");
  const snapshot = JSON.parse(await new Response(Deno.stdin.readable).text());
  const sources = Deno.args[1] ? JSON.parse(Deno.readTextFileSync(Deno.args[1])) : {};
  const { review, manifest } = draw(snapshot, sources);
  Deno.writeTextFileSync(Deno.args[0], JSON.stringify(manifest, null, 2) + "\n", { createNew: true, mode: 0o600 });
  console.log(JSON.stringify(review, null, 2));
}
