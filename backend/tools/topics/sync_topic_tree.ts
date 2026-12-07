// sync_topic_tree.ts — keeps the topic tree's copies in step (FE-4).
//
//   node --experimental-strip-types --no-warnings backend/tools/topics/sync_topic_tree.ts          # write
//   node --experimental-strip-types --no-warnings backend/tools/topics/sync_topic_tree.ts --check  # verify only
//
// Source of truth: backend/supabase/functions/_shared/topic_tree_v1.json.
// Writes (after checking the tree's integrity):
//   • backend/seed/topics_v1.sql (rendered by _shared/topic_seed.ts);
//   • ios/FluentFrenchIOS/Resources/FeedTopicTree.json (a byte-identical copy).
// --check exits 1 when either copy is out of date. The backend tests make the
// same checks (tests/topics_test.ts).

import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { renderTopicSeedSql } from "../../supabase/functions/_shared/topic_seed.ts";
import { topicTreeProblems } from "../../supabase/functions/_shared/topics.ts";

const path = (rel: string) => fileURLToPath(new URL(rel, import.meta.url));
const SOURCE = path("../../supabase/functions/_shared/topic_tree_v1.json");
const SEED = path("../../seed/topics_v1.sql");
const IOS = path("../../../ios/FluentFrenchIOS/Resources/FeedTopicTree.json");

const check = process.argv.includes("--check");
const source = readFileSync(SOURCE, "utf8");
const problems = topicTreeProblems(JSON.parse(source));
if (problems.length > 0) {
  console.error(`topic tree has problems:\n  ${problems.join("\n  ")}`);
  process.exit(1);
}
const wanted: Array<[string, string]> = [[SEED, renderTopicSeedSql(JSON.parse(source))], [IOS, source]];
let stale = 0;
for (const [file, text] of wanted) {
  const current = existsSync(file) ? readFileSync(file, "utf8") : null;
  if (current === text) { console.log(`ok     ${file}`); continue; }
  if (check) { console.error(`stale  ${file}`); stale++; continue; }
  writeFileSync(file, text);
  console.log(`wrote  ${file}`);
}
process.exit(stale > 0 ? 1 : 0);
