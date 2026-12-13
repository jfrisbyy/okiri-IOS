import { deepStrictEqual, equal, ok, throws } from "node:assert/strict";
import { createHash } from "node:crypto";
import { type ImportFile } from "../lesson_import/validate.ts";
import { draw } from "./q3.ts";

// Local candidates are test data. They cannot establish a stored item review.
function fixture() {
  const items = new URL("../lesson_import/items/fr-en/", import.meta.url);
  const rows = [...Deno.readDirSync(items)].filter((f) => f.name.endsWith(".json")).map((f) => {
    const { item, writerModel, judge }: ImportFile = JSON.parse(Deno.readTextFileSync(new URL(f.name, items)));
    return {
      id: item.id, item, type: item.type, level: item.level, native_language: item.nativeLanguage,
      writer_model: writerModel, judge_model: judge.model,
    };
  });
  return { at: "2026-12-09T00:00:00Z", seed: "85222d2a-c534-4000-8080-242211887777", count: rows.length, rows };
}

Deno.test("Q3 draws exactly 50 without replacement, reproducibly, and hides writers, ids and verdicts", () => {
  const input = fixture();
  const { review, manifest } = draw(input);
  equal(review.length, 50);
  equal(new Set(manifest.sample.map((s) => s.id)).size, 50);
  deepStrictEqual(draw({ ...input, rows: input.rows.reverse() }).manifest, manifest);
  const visible = JSON.stringify(review);
  for (const row of manifest.sample) {
    ok(!visible.includes(row.id) && !visible.includes(row.writer_model) && !visible.includes(row.judge_model));
    ok(review[row.number - 1].user.includes("questions"));
  }
  ok(!visible.includes("judge_score") && !visible.includes("judge_issues"));
  equal(createHash("sha256").update(JSON.stringify(review, null, 2) + "\n").digest("hex"), manifest.reviewSha256);
  ok(draw({ ...input, seed: "09222d2a-c534-4000-8080-242211887777" }).manifest.reviewSha256 !== manifest.reviewSha256);
});

Deno.test("a selected comprehension check requires its exact source on the same draw", () => {
  const input = fixture();
  const selected = draw(input).manifest.sample[0];
  const row = input.rows.find((r) => r.id === selected.id)!;
  row.type = row.item.type = "comprehension_check";
  const text = "Example source for test";
  row.item.source = { kind: "article", ref: "article:fixture", textHash: createHash("sha256").update(text).digest("hex") };
  throws(() => draw(input));
  throws(() => draw(input, { [row.id]: "changed" }));
  const { review, manifest } = draw(input, { [row.id]: text });
  equal(manifest.sample[0].id, selected.id);
  ok(review[0].user.includes(text));
});

Deno.test("Q3 refuses short, partial, duplicate, personal or unattributed populations", () => {
  const input = fixture();
  throws(() => draw({ ...input, rows: input.rows.slice(0, 49), count: 49 }));
  throws(() => draw({ ...input, count: input.count + 1 }));
  throws(() => draw({ ...input, rows: [...input.rows, input.rows[0]], count: input.count + 1 }));
  input.rows[0].item.personal = true;
  throws(() => draw(input));
  input.rows[0].item.personal = false;
  input.rows[0].writer_model = "";
  throws(() => draw(input));
});
