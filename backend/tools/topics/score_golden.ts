// score_golden.ts — scores a set of topic tags against the hand-checked golden set (engine v3 backlog item 8,
// owner decision D4: "measure today's tags on 100 items; build the tagger only if a quarter or more are wrong").
//
//   deno run --allow-read backend/tools/topics/score_golden.ts \
//     backend/tools/topics/golden/topic_golden_fr_2026-12-10.json backend/tools/topics/golden/topic_tags_fr_2026-12-10.json
//
// The tags file is `{ tags: { <video id>: [{ id, w, source? }] } }`: the rows of `item_topics`, or a tagger's
// output for the same videos. No database or network is touched. To score the live tags again (after the
// tagger has re-tagged the pool), save the result of golden/export_golden_tags.sql and pass it as the tags file.
//
// How an item is judged. The feed serves an item's three heaviest taste tags (weight, then id: `wireTopics`).
// A tag is RIGHT when it is a golden node, an ancestor of one (right but coarser), a descendant of one, or
// one of the item's listed defensible nodes (or below one). Otherwise it is off the item's topic.
//   • wrong            the heaviest tag is off the item's topic. THE DECISION MEASURE: the heaviest tag gives
//                      the item its domain for the variety rules and takes most of the taste evidence.
//   • weightOff        the share of the served tags' weight that sits on off-topic nodes (mean over items).
//   • noneRight        no served tag is right at all.
//   • coarse           the heaviest tag is right but only a level-1 domain while the golden node is deeper.
//   • exact            the heaviest tag is a golden node (or below one).
// The same numbers are printed with the level-1 node "education" accepted for language lessons, because that
// one confusion (YouTube files language teaching under Knowledge) is a question of taste in the tree.

// deno-lint-ignore-file no-explicit-any

const [goldenPath, tagsPath, option] = Deno.args;
if (!goldenPath || !tagsPath || (option && option !== "--release") || Deno.args.length > 3) {
  console.error("usage: score_golden.ts <golden.json> <tags.json> [--release]");
  Deno.exit(2);
}
const tree = JSON.parse(Deno.readTextFileSync(new URL("../../supabase/functions/_shared/topic_tree_v1.json", import.meta.url)));
const golden = JSON.parse(Deno.readTextFileSync(goldenPath));
const snapshot = JSON.parse(Deno.readTextFileSync(tagsPath));
const tags = (snapshot.tags ?? {}) as Record<string, Array<{ id: number; w: number; source?: string }>>;

const parent = new Map<number, number | null>(tree.nodes.map((n: any) => [n.id, n.parent ?? null]));
const taste = new Set<number>(tree.nodes.filter((n: any) => n.taste !== false).map((n: any) => n.id));
const ancestors = (id: number): number[] => {
  const out: number[] = [];
  for (let p = parent.get(id) ?? null; p !== null; p = parent.get(p) ?? null) out.push(p);
  return out;
};
const depth = (id: number) => ancestors(id).length + 1;
const root = (id: number) => ancestors(id).at(-1) ?? id;
const isUnder = (id: number, top: number) => id === top || ancestors(id).includes(top);

const EDUCATION = 10, LANGUAGE_LEARNING = 11;

export interface Score {
  items: number; wrong: number; weightOff: number; noneRight: number; coarse: number; exact: number; untagged: number;
  wrongIds: string[];
}

export function score(lenientEducation: boolean): Score {
  const s: Score = { items: 0, wrong: 0, weightOff: 0, noneRight: 0, coarse: 0, exact: 0, untagged: 0, wrongIds: [] };
  for (const item of golden.items as Array<{ id: string; golden: number[]; ok: number[] }>) {
    for (const id of [...item.golden, ...item.ok]) if (!parent.has(id)) throw new Error(`${item.id}: ${id} is not a node of the tree`);
    s.items++;
    const served = (tags[item.id] ?? []).filter((t) => taste.has(t.id) && t.w > 0).sort((a, b) => b.w - a.w || a.id - b.id).slice(0, 3);
    if (served.length === 0) { s.untagged++; s.wrong++; s.noneRight++; s.weightOff += 1; s.wrongIds.push(item.id); continue; }
    const isLesson = item.golden.some((g) => root(g) === LANGUAGE_LEARNING);
    const right = (id: number) =>
      item.golden.some((g) => isUnder(g, id) || isUnder(id, g)) || item.ok.some((o) => isUnder(id, o)) ||
      (lenientEducation && isLesson && id === EDUCATION);
    const total = served.reduce((sum, t) => sum + t.w, 0);
    const off = served.filter((t) => !right(t.id)).reduce((sum, t) => sum + t.w, 0);
    s.weightOff += off / total;
    if (served.every((t) => !right(t.id))) s.noneRight++;
    const top = served[0].id;
    if (!right(top)) { s.wrong++; s.wrongIds.push(item.id); continue; }
    if (item.golden.some((g) => isUnder(top, g))) s.exact++;
    else if (depth(top) === 1 && item.golden.every((g) => depth(g) > 1)) s.coarse++;
  }
  s.weightOff = s.weightOff / s.items;
  return s;
}

function print(label: string, s: Score) {
  const pct = (n: number) => `${((100 * n) / s.items).toFixed(0)}%`;
  console.log(`${label}`);
  console.log(`  items ${s.items} | wrong (heaviest tag off topic) ${s.wrong} (${pct(s.wrong)}) | weight on off-topic nodes ${(100 * s.weightOff).toFixed(0)}%` +
    ` | no tag right ${s.noneRight} (${pct(s.noneRight)}) | right but only a domain ${s.coarse} (${pct(s.coarse)}) | heaviest tag is a golden node ${s.exact} (${pct(s.exact)})` +
    (s.untagged ? ` | untagged ${s.untagged}` : ""));
}

// The historical comparison remains useful even for partial exports. The release decision requires
// the original adjudication and a complete version-2 export from golden/export_golden_tags.sql.
function checkSnapshot() {
  const stop = (why: string): never => {
    console.error(`INCONCLUSIVE — ${why}`);
    Deno.exit(2);
  };
  const reference = JSON.parse(Deno.readTextFileSync(new URL("./golden/topic_golden_fr_2026-12-10.json", import.meta.url)));
  if (JSON.stringify(golden.items) !== JSON.stringify(reference.items)) stop("use the original 100 French examples");
  if (snapshot.videos !== 100 || snapshot.tagged_by?.["2"] !== 100 || Object.keys(snapshot.tagged_by).length !== 1) {
    stop("all 100 videos must be present and tagged by version 2");
  }
  if (Object.keys(tags).length !== 100) stop("expected tags for exactly 100 videos");
  for (const { id } of golden.items) {
    const rows = tags[id];
    if (!Array.isArray(rows) || !rows.some((t) => taste.has(t?.id)) ||
        rows.some((t) => !parent.has(t?.id) || !Number.isFinite(t.w) || t.w <= 0) ||
        new Set(rows.map((t) => t.id)).size !== rows.length) {
      stop(`missing or invalid tags for ${id}`);
    }
  }
}

if (import.meta.main) {
  if (option === "--release") checkSnapshot();
  const strict = score(false), lenient = score(true);
  print("as judged", strict);
  print("with `education` accepted for language lessons", lenient);
  if (option === "--release") {
    console.log(`wrong ids: ${strict.wrongIds.join(" ")}`);
    const pass = strict.wrong < 25;
    console.log(`${pass ? "PASS" : "HOLD"} — ${strict.wrong}/100 wrong, strict target below 25`);
    Deno.exit(pass ? 0 : 1);
  }
  console.log(`decision (a quarter or more wrong): ${strict.wrong / strict.items >= 0.25 ? "BUILD the tagger" : "stop here"}` +
    ` | under the lenient reading: ${lenient.wrong / lenient.items >= 0.25 ? "BUILD" : "stop"}`);
  console.log(`wrong ids: ${strict.wrongIds.join(" ")}`);
}
