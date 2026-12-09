// Probe: news starvation by tail truncation; news bucket overlap; misc.
const F = new URL("../../../supabase/functions", import.meta.url).pathname;
const { CONFIG } = await import(`${F}/_shared/config.ts`);
const S = await import(`${F}/_shared/feed_v2_select.ts`);
const { TOPIC_TREE } = await import(`${F}/_shared/topics.ts`);
const FO = await import(`${F}/_shared/first_open.ts`);
const RV = await import(`${F}/_shared/reverse.ts`);
const fixture = JSON.parse(Deno.readTextFileSync(`${F}/tests/fixtures/feed_v2_request.json`));

function req(over: Record<string, unknown>) {
  const p = S.parseFeedRequestV2({ ...fixture, ...over }, CONFIG.languages);
  if (!p.ok) throw new Error(p.error);
  return p.value;
}
function poolRow(source: string, i: number) {
  const id = `${source.slice(0, 3)}${String(i).padStart(8, "0")}`;
  return {
    source, source_score: 1 - i / 100, id, kind: "clip", topic: "sports", title: "T", channel_id: `UC${String(i).padStart(22, "0")}${source.length}`.slice(0, 24),
    channel_title: "C", duration_seconds: 300, thumbnail_url: null, published_at: null, audio_match: "target", requires_target_transcript: false,
    clip_start: 10, clip_end: 40, estimated_band: "A1", difficulty_score: 0.1, words_per_second: 2,
    lemma_ids: null, lemma_counts: null, lemma_bands: null, form_map: null, syllables_per_second: null, lex_stats: null,
    starter_band: null, learner_friendly: true, topics: [], item_counts: null, channel_counts: null,
  };
}
function newsRow(i: number, bucket: string, id = `00000000-0000-4000-9000-${String(i).padStart(12, "0")}`) {
  return {
    bucket, source_score: 0.5, original_id: id, source_language: "en", source_headline: `H${i}`, published_at: null,
    countries: ["FR"], topic_ids: [1203], outlet_id: `outlet${i}.example.com`, outlet_name: `Outlet ${i}`, url: `https://example.com/${i}`, images: [],
    version_headline: `V${i}`, version_paragraphs: [`P${i}`], version_lex: null,
  };
}
function discoverRow(n: number) {
  return {
    source_score: 1, original_id: `00000000-0000-4000-8000-${String(n).padStart(12, "0")}`, kind: "discover", source_language: "en",
    source_headline: `D${n}`, published_at: null, topic_ids: [44], source_url: `https://en.example.org/${n}`, source_host: "en.example.org", images: [],
    version_headline: `DH${n}`, version_paragraphs: [`DB${n}`], version_lex: null,
  };
}

// --- A: tail truncation removes news
for (const level of ["A1", "B1"]) {
  const r = req({ level, limit: 30, kinds: ["short", "clip", "news"], starter: false, news: { intl: 1, country: 0, interests: 0, countryCode: null, outlets: [] } });
  const plan = S.planRequest(TOPIC_TREE, r, CONFIG.languages.fr, null);
  const pool: unknown[] = [];
  for (const s of S.POOL_SOURCES) for (let i = 0; i < 60; i++) pool.push(poolRow(s, i));
  const news = Array.from({ length: 12 }, (_, i) => newsRow(i, "intl"));
  const { response } = S.buildResponse(TOPIC_TREE, r, plan, pool, news, null);
  const nNews = (x: { items: { kind: string; origin: { source: string } }[] }) => x.items.filter((i) => i.origin.source === "news").length;
  const afterDiscover = FO.withDiscoverItems(TOPIC_TREE, response, [1, 2, 3, 4, 5].map(discoverRow), r, plan.quotas);
  const revRows = Array.from({ length: 20 }, (_, i) => ({ id: `rev${String(i).padStart(8, "0")}`, title: "R", topic: "film", channel_id: `UCrev${String(i).padStart(19, "0")}`, channel_title: "R", duration_seconds: 60, thumbnail_url: null, published_at: null, source_score: 0.5 }));
  const afterReverse = RV.withReverseItems(afterDiscover, revRows, r, plan.quotas);
  console.log(`A ${level}: quotas=${JSON.stringify(plan.quotas)} news quota=${plan.quotas.news} reverseSlots=${RV.reverseSlots(r, plan.quotas)}`);
  console.log(`   news after build=${nNews(response)} afterDiscover=${nNews(afterDiscover)} afterReverse=${nNews(afterReverse)} len=${afterReverse.items.length}`);
  console.log(`   last 6 sources after build: ${response.items.slice(-6).map((i: { origin: { source: string } }) => i.origin.source).join(",")}`);
}

// --- B: one story in two buckets costs a news slot
{
  const r = req({ level: "B1", limit: 40, kinds: ["short", "clip", "news"], starter: false, news: { intl: 1, country: 1, interests: 0, countryCode: "FR", outlets: [] } });
  const plan = S.planRequest(TOPIC_TREE, r, CONFIG.languages.fr, null);
  const shared = "00000000-0000-4000-9000-000000000001";
  const news = [newsRow(1, "country", shared), newsRow(2, "country"), newsRow(3, "country"), newsRow(1, "intl", shared), newsRow(4, "intl"), newsRow(5, "intl"), newsRow(6, "intl")];
  const { response } = S.buildResponse(TOPIC_TREE, r, plan, [], news, null);
  console.log(`B: newsSlots=${JSON.stringify(plan.newsSlots)} quota=${plan.quotas.news} served news=${response.items.length} ids=${response.items.map((i: { id: string }) => i.id.split(":")[1].slice(-2)).join(",")}`);
}

// --- C: assemble - news items that fail newsItemV2 after assembly shorten the page
{
  const r = req({ level: "B1", limit: 20, kinds: ["news"], starter: false, news: { intl: 1, country: 0, interests: 0, countryCode: null, outlets: [] } });
  const plan = S.planRequest(TOPIC_TREE, r, CONFIG.languages.fr, null);
  const bad = { ...newsRow(1, "intl"), version_headline: "Outlet 1 says hello" };
  const noUrl = { ...newsRow(2, "intl"), url: null };
  const news = [bad, noUrl, ...Array.from({ length: 30 }, (_, i) => newsRow(i + 10, "intl"))];
  const { response } = S.buildResponse(TOPIC_TREE, r, plan, [], news, null);
  console.log(`C: limit=20 news quota=${plan.quotas.news} served=${response.items.length}`);
}

// --- D: full chain official → discover → reverse (the order feed/index.ts applies them)
{
  const OA = await import(`${F}/_shared/official_accounts.ts`);
  const r = req({ level: "A1", limit: 30, kinds: ["short", "clip", "news"], starter: false, news: { intl: 1, country: 0, interests: 0, countryCode: null, outlets: [] } });
  const plan = S.planRequest(TOPIC_TREE, r, CONFIG.languages.fr, null);
  const pool: unknown[] = [];
  for (const s of S.POOL_SOURCES) for (let i = 0; i < 60; i++) pool.push(poolRow(s, i));
  const news = Array.from({ length: 12 }, (_, i) => newsRow(i, "intl"));
  const { response } = S.buildResponse(TOPIC_TREE, r, plan, pool, news, null);
  const off = Array.from({ length: 5 }, (_, i) => ({ account: "okiri", video_id: `off${String(i).padStart(8, "0")}`, channel_id: "UCokiriokiriokiriokiriok", duration_seconds: 40, is_short: true, title: `O${i}`, thumbnail_url: null, level: "A1", topics: null, target_language_audio: true, published_at: "2026-12-01T00:00:00Z", source_score: 1 }));
  const a = OA.withOfficialItems(TOPIC_TREE, response, off, r);
  const b = FO.withDiscoverItems(TOPIC_TREE, a, [1, 2, 3].map(discoverRow), r, plan.quotas);
  const revRows = Array.from({ length: 20 }, (_, i) => ({ id: `rev${String(i).padStart(8, "0")}`, title: "R", topic: "film", channel_id: `UCrev${String(i).padStart(19, "0")}`, channel_title: "R", duration_seconds: 60, thumbnail_url: null, published_at: null, source_score: 0.5 }));
  const c = RV.withReverseItems(b, revRows, r, plan.quotas);
  const count = (x: { items: { origin: { source: string } }[] }) => { const m: Record<string, number> = {}; for (const i of x.items) m[i.origin.source] = (m[i.origin.source] ?? 0) + 1; return JSON.stringify(m); };
  console.log(`D officialSlots=${OA.officialSlots(r)} build:${count(response)}\n  +official:${count(a)}\n  +discover:${count(b)}\n  +reverse:${count(c)}`);
}
