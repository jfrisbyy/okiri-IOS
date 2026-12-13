// deno test --allow-read --allow-write --allow-run=deno backend/tools/topics/score_golden_test.ts
import { strict as assert } from "node:assert";
import { fileURLToPath } from "node:url";

const score = fileURLToPath(new URL("./score_golden.ts", import.meta.url));
const goldenPath = fileURLToPath(new URL("./golden/topic_golden_fr_2026-12-10.json", import.meta.url));
const golden: { items: { id: string; golden: number[] }[] } = JSON.parse(Deno.readTextFileSync(goldenPath));

function run(exported: unknown) {
  const tmp = Deno.makeTempFileSync();
  try {
    Deno.writeTextFileSync(tmp, JSON.stringify(exported));
    const out = new Deno.Command("deno", {
      args: ["run", "--no-config", "--allow-read", score, goldenPath, tmp, "--release"],
    }).outputSync();
    return { code: out.code, output: new TextDecoder().decode(out.stdout) + new TextDecoder().decode(out.stderr) };
  } finally {
    Deno.removeSync(tmp);
  }
}

function complete() {
  return {
    videos: 100,
    tagged_by: { "2": 100 },
    tags: Object.fromEntries(golden.items.map((x) => [x.id, [{ id: x.golden[0], w: 1 }]])),
  };
}

Deno.test("release scoring rejects partial, mixed, missing and invalid tags", () => {
  const row = complete();
  for (const invalid of [{ ...row, videos: 99 }, { ...row, tagged_by: { "1": 1, "2": 99 } }, { tags: row.tags }]) {
    assert.equal(run(invalid).code, 2);
  }
  const id = golden.items[0].id;
  for (const tags of [[], [{ id: 44, w: 0 }], [{ id: 999999, w: 1 }], [{ id: 44, w: "1" }]]) {
    assert.equal(run({ ...row, tags: { ...row.tags, [id]: tags } }).code, 2);
  }
});

Deno.test("release uses the strict count and stops at 25 mistakes", () => {
  const row = complete();
  const right = run(row);
  assert.equal(right.code, 0, right.output);
  assert.match(right.output, /PASS/);
  // Use examples the original strict scorer found wrong, so the test follows the actual tree.
  const legacy = JSON.parse(Deno.readTextFileSync(new URL("./golden/topic_tags_fr_2026-12-10.json", import.meta.url)));
  const original = run({ ...row, tags: legacy.tags });
  assert.equal(original.code, 1, original.output);
  const wrong = original.output.match(/wrong ids: (.*)/)?.[1].split(" ") ?? [];
  assert.equal(wrong.length, 43);
  for (const id of wrong.slice(0, 24)) row.tags[id] = legacy.tags[id];
  assert.equal(run(row).code, 0);
  row.tags[wrong[24]] = legacy.tags[wrong[24]];
  assert.equal(run(row).code, 1);
});
