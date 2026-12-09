const F = new URL("../../../supabase/functions", import.meta.url).pathname;
const { CONFIG } = await import(`${F}/_shared/config.ts`);
const S = await import(`${F}/_shared/feed_v2_select.ts`);
const T = await import(`${F}/_shared/topics.ts`);
const tree = T.TOPIC_TREE;
const fixture = JSON.parse(Deno.readTextFileSync(`${F}/tests/fixtures/feed_v2_request.json`));
// find a taste level-2 node with a taste child
let parent = -1, child = -1;
for (const id of tree.nodes.keys()) {
  if (T.depthOf(tree, id) !== 2 || !T.isTasteNode(tree, id)) continue;
  const kids = T.childrenOf(tree, id).filter((k: number) => T.isTasteNode(tree, k));
  if (kids.length) { parent = id; child = kids[0]; break; }
}
console.log("parent", parent, tree.nodes.get(parent)?.slug, "child", child, tree.nodes.get(child)?.slug);
const base = { ...fixture, topics: [{ id: parent, a: 0.9 }, { id: child, a: -1 }], profileTopics: [], follows: { channels: [], outlets: [], topics: [] }, blocked: { topics: [], creators: [] } };
const r = S.parseFeedRequestV2(base, CONFIG.languages); if (!r.ok) throw r.error;
const plan = S.planRequest(tree, r.value, CONFIG.languages.fr, null);
console.log("disliked child in interest source:", plan.params.interest.find((t: { id: number }) => t.id === child));
const r2 = S.parseFeedRequestV2({ ...base, topics: [{ id: parent, a: -0.9 }], profileTopics: [{ id: parent, w: 0.6 }] }, CONFIG.languages); if (!r2.ok) throw r2.error;
console.log("sampled with session -0.9 but profile 0.6:", JSON.stringify(S.sampleTopics(tree, r2.value, 1)));
