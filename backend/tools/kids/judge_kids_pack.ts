// judge_kids_pack.ts — run the Okiri Kids suitability judge over the repo's content packs and write the review record
// the human reviewer completes (docs/okiri-kids-spec.md §3.2; _shared/kids_suitability.ts).
//
//   deno run --allow-read --allow-write backend/tools/kids/judge_kids_pack.ts                   # rules only, every pack
//   deno run --allow-read --allow-write --allow-env --allow-net backend/tools/kids/judge_kids_pack.ts --lang fr --llm
//
// Writes ios/tools/kids/review/KidsContent-<lang>.<packVersion>.review.json: the rules layer, the model layer (with --llm;
// needs OPENROUTER_API_KEY, judges OUR item texts only, zero-retention routing) and `human: {status: "pending"}`. The
// review queue is that folder: a reviewer reads the pack and the flags, then sets human.status to "approved" (with
// reviewer initials and the date) or "rejected" with a note. publish_kids_pack.ts refuses a pack whose report is not
// approved for that exact version. A re-run keeps an existing human block when the judges' results are unchanged.

import { OpenRouterClient } from "../../supabase/functions/_shared/llm.ts";
import { judgeKidsPack, type KidsPackText, type KidsReviewReport } from "../../supabase/functions/_shared/kids_suitability.ts";

function arg(name: string): string | null {
  const i = Deno.args.indexOf(name);
  return i >= 0 && i + 1 < Deno.args.length ? Deno.args[i + 1] : null;
}

const root = new URL("../../../", import.meta.url);
const resources = new URL("ios/OkiriKids/Resources/", root);
const reviews = new URL("ios/tools/kids/review/", root);
const onlyLang = arg("--lang");
const useLlm = Deno.args.includes("--llm");

const langs = onlyLang ? [onlyLang] : [...Deno.readDirSync(resources)]
  .map((e) => /^KidsContent-([a-z]{2,3})\.json$/.exec(e.name)?.[1])
  .filter((l): l is string => !!l)
  .sort();

const llm = useLlm
  ? new OpenRouterClient(Deno.env.get("OPENROUTER_API_KEY") ?? "", "https://okiri.app", fetch, { data_collection: "deny", zdr: true })
  : null;
if (useLlm && !Deno.env.get("OPENROUTER_API_KEY")) {
  console.error("--llm needs OPENROUTER_API_KEY");
  Deno.exit(2);
}

Deno.mkdirSync(reviews, { recursive: true });
let blocked = 0;
for (const lang of langs) {
  const pack = JSON.parse(Deno.readTextFileSync(new URL(`KidsContent-${lang}.json`, resources))) as KidsPackText;
  const report = await judgeKidsPack(pack, llm);
  const out = new URL(`KidsContent-${lang}.${pack.packVersion}.review.json`, reviews);
  let previous: KidsReviewReport | null = null;
  try {
    previous = JSON.parse(Deno.readTextFileSync(out)) as KidsReviewReport;
  } catch { /* first run for this version */ }
  const same = previous && JSON.stringify(previous.rules) === JSON.stringify(report.rules) &&
    JSON.stringify(previous.llm?.flags ?? null) === JSON.stringify(report.llm?.flags ?? null) && previous.llm?.verdict === report.llm?.verdict;
  if (previous && !useLlm && previous.llm) report.llm = previous.llm; // a rules-only re-run keeps the earlier model verdict
  if (previous && same) report.human = previous.human;
  Deno.writeTextFileSync(out, JSON.stringify(report, null, 2) + "\n");
  const flags = report.rules.flags.length + (report.llm?.flags.length ?? 0);
  console.log(`${lang} ${pack.packVersion}: rules ${report.rules.verdict}, model ${report.llm?.verdict ?? "not run"}, human ${report.human.status}; ${flags} flag(s) → ${out.pathname.replace(root.pathname, "")}`);
  for (const f of [...report.rules.flags, ...(report.llm?.flags ?? [])]) console.log(`  ${f.itemId}: ${f.rule}: ${f.detail}`);
  if (report.rules.verdict !== "pass" || (report.llm && report.llm.verdict !== "pass")) blocked++;
}
Deno.exit(blocked ? 1 : 0);
