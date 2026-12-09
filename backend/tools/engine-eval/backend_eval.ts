// backend_eval.ts — offline golden-expectation evaluation of the backend learning engine.
//
// What it measures: for each audited behaviour of the feed assembly, the lexicon / lemmatiser, the
// news "never name the outlet" check and the lesson comprehensibility estimate, it runs the repo's
// own modules on a small fixed input and compares the result with the expected (golden) value.
// Findings are numbered as in the backend accuracy audit (D1 tail truncation, D2 œ/æ folding,
// D3 outlet names that are common phrases, D4 news bucket overlap, D6 dislikes in nomination,
// D8 object clitics, D10 OOV in lesson coverage, D12 elided fixed expressions, D15 tokenisation).
//
// Output: one line per metric, exactly
//   EVAL|<area>|<id>|PASS or FAIL|<value>|<golden>|<description>
// <value> is numeric with 4 decimals (booleans are 1.0000 / 0.0000). <golden> is the expected value,
// prefixed with ">=" when it is a lower bound. A check that throws prints FAIL with value -1.0000.
// It is a measurement tool: it always exits 0, whatever passes or fails. Many checks are expected
// to FAIL until the corresponding engine defects are fixed.
//
// How to run (from the repo root):
//   deno run --allow-read backend/tools/engine-eval/backend_eval.ts
// No database or network calls are made by the checks. D10 imports the lesson runtime, which pulls
// the npm Supabase client into Deno's module cache on the very first run; its database is a stub.

// deno-lint-ignore-file no-explicit-any

const F = new URL("../../supabase/functions/", import.meta.url);
const mod = (p: string) => import(new URL(p, F).href);

const { CONFIG } = await mod("_shared/config.ts");
const S = await mod("_shared/feed_v2_select.ts");
const { TOPIC_TREE } = await mod("_shared/topics.ts");
const T = await mod("_shared/topics.ts");
const FO = await mod("_shared/first_open.ts");
const RV = await mod("_shared/reverse.ts");
const OA = await mod("_shared/official_accounts.ts");
const L = await mod("_shared/lemmatise.ts");
const { InMemoryLexicon } = await mod("_shared/lexicon.ts");
const { fr } = await mod("_shared/lang/fr.ts");
const API = await mod("_shared/lexicon_api.ts");
const { namesOutlet } = await mod("_shared/rewrite_checks.ts");
const { expectedCoverage } = await mod("_shared/lesson_fit.ts");

const fixture = JSON.parse(Deno.readTextFileSync(new URL("tests/fixtures/feed_v2_request.json", F)));

// ---------------------------------------------------------------- output

type Cmp = "eq" | "ge";
function emit(area: string, id: string, value: number, golden: number, cmp: Cmp, description: string): void {
  const ok = Number.isFinite(value) && (cmp === "eq" ? Math.abs(value - golden) < 1e-6 : value >= golden - 1e-9);
  const v = Number.isFinite(value) ? value.toFixed(4) : "-1.0000";
  const g = (cmp === "ge" ? ">=" : "") + golden.toFixed(4);
  console.log(`EVAL|${area}|${id}|${ok ? "PASS" : "FAIL"}|${v}|${g}|${description}`);
}
async function check(area: string, id: string, golden: number, cmp: Cmp, description: string, fn: () => number | Promise<number>): Promise<void> {
  let value: number;
  try {
    value = await fn();
  } catch (e) {
    value = NaN;
    description += ` [error: ${(e instanceof Error ? e.message : String(e)).replace(/[|\n]/g, " ")}]`;
  }
  emit(area, id, value, golden, cmp, description);
}
const b = (x: boolean) => (x ? 1 : 0);

// ---------------------------------------------------------------- feed fixtures

function req(over: Record<string, unknown>) {
  const p = S.parseFeedRequestV2({ ...fixture, ...over }, CONFIG.languages);
  if (!p.ok) throw new Error(String(p.error));
  return p.value;
}
function poolRow(source: string, i: number) {
  const id = `${source.slice(0, 3)}${String(i).padStart(8, "0")}`;
  return {
    source, source_score: 1 - i / 100, id, kind: "clip", topic: "sports", title: "T",
    channel_id: `UC${String(i).padStart(22, "0")}${source.length}`.slice(0, 24),
    channel_title: "C", duration_seconds: 300, thumbnail_url: null, published_at: null, audio_match: "target",
    requires_target_transcript: false, clip_start: 10, clip_end: 40, estimated_band: "A1", difficulty_score: 0.1,
    words_per_second: 2, lemma_ids: null, lemma_counts: null, lemma_bands: null, form_map: null,
    syllables_per_second: null, lex_stats: null, starter_band: null, learner_friendly: true, topics: [],
    item_counts: null, channel_counts: null,
  };
}
function newsRow(i: number, bucket: string, id = `00000000-0000-4000-9000-${String(i).padStart(12, "0")}`) {
  return {
    bucket, source_score: 0.5, original_id: id, source_language: "en", source_headline: `H${i}`, published_at: null,
    countries: ["FR"], topic_ids: [1203], outlet_id: `outlet${i}.example.com`, outlet_name: `Outlet ${i}`,
    url: `https://example.com/${i}`, images: [], version_headline: `V${i}`, version_paragraphs: [`P${i}`], version_lex: null,
  };
}
function discoverRow(n: number) {
  return {
    source_score: 1, original_id: `00000000-0000-4000-8000-${String(n).padStart(12, "0")}`, kind: "discover",
    source_language: "en", source_headline: `D${n}`, published_at: null, topic_ids: [44],
    source_url: `https://en.example.org/${n}`, source_host: "en.example.org", images: [],
    version_headline: `DH${n}`, version_paragraphs: [`DB${n}`], version_lex: null,
  };
}
function officialRow(i: number, level: string) {
  return {
    account: "okiri", video_id: `off${String(i).padStart(8, "0")}`, channel_id: "UCokiriokiriokiriokiriok",
    duration_seconds: 40, is_short: true, title: `O${i}`, thumbnail_url: null, level, topics: null,
    target_language_audio: true, published_at: "2026-12-01T00:00:00Z", source_score: 1,
  };
}
function reverseRow(i: number) {
  return {
    id: `rev${String(i).padStart(8, "0")}`, title: "R", topic: "film", channel_id: `UCrev${String(i).padStart(19, "0")}`,
    channel_title: "R", duration_seconds: 60, thumbnail_url: null, published_at: null, source_score: 0.5,
  };
}
const countSources = (x: { items: { origin: { source: string } }[] }) => {
  const m: Record<string, number> = {};
  for (const i of x.items) m[i.origin.source] = (m[i.origin.source] ?? 0) + 1;
  return m;
};

// ---------------------------------------------------------------- D1: tail truncation by the merges

for (const level of ["A1", "B1"]) {
  const area = "backend-feed";
  let final: Record<string, number> | null = null, plan: any = null, len = NaN, err = "";
  try {
    const r = req({ level, limit: 30, kinds: ["short", "clip", "news"], starter: false, news: { intl: 1, country: 0, interests: 0, countryCode: null, outlets: [] } });
    plan = S.planRequest(TOPIC_TREE, r, CONFIG.languages.fr, null);
    const pool: unknown[] = [];
    for (const s of S.POOL_SOURCES) for (let i = 0; i < 60; i++) pool.push(poolRow(s, i));
    const news = Array.from({ length: 12 }, (_, i) => newsRow(i, "intl"));
    const { response } = S.buildResponse(TOPIC_TREE, r, plan, pool, news, null);
    // feed/index.ts order: official, then discover, then reverse.
    const a = OA.withOfficialItems(TOPIC_TREE, response, Array.from({ length: 5 }, (_, i) => officialRow(i, level)), r);
    const d = FO.withDiscoverItems(TOPIC_TREE, a, [1, 2, 3].map(discoverRow), r, plan.quotas);
    const c = RV.withReverseItems(d, Array.from({ length: 20 }, (_, i) => reverseRow(i)), r, plan.quotas);
    final = countSources(c);
    len = c.items.length;
  } catch (e) {
    err = ` [error: ${(e instanceof Error ? e.message : String(e)).replace(/[|\n]/g, " ")}]`;
  }
  const n = (s: string) => (final ? final[s] ?? 0 : NaN);
  const quota = plan ? Number(plan.quotas.news) : NaN;
  emit(area, `D1.${level}.news`, n("news"), quota, "eq", `${level} limit 30: news items after official+discover+reverse merges equal the planned news quota${err}`);
  emit(area, `D1.${level}.official`, n("official"), 1, "eq", `${level}: the official item supplied (5 rows) survives the later merges${err}`);
  emit(area, `D1.${level}.discover`, n("discover"), 1, "eq", `${level}: the discover item supplied (3 rows) survives the reverse merge${err}`);
  emit(area, `D1.${level}.vocab`, n("vocab"), 1, "ge", `${level}: the vocab source item (learner lemmas) is not cut from the tail${err}`);
  emit(area, `D1.${level}.search`, n("search"), 1, "ge", `${level}: the search source item is not cut from the tail${err}`);
  emit(area, `D1.${level}.length`, len, 30, "eq", `${level}: final page keeps the requested 30 items${err}`);
}

// ---------------------------------------------------------------- D4: one story in two news buckets

await check("backend-news", "D4.bucket_overlap", 6, "eq",
  "story S1 ranked in both country and intl buckets (slots 3+3, 6 distinct stories): distinct news items served", () => {
    const r = req({ level: "B1", limit: 40, kinds: ["short", "clip", "news"], starter: false, news: { intl: 1, country: 1, interests: 0, countryCode: "FR", outlets: [] } });
    const plan = S.planRequest(TOPIC_TREE, r, CONFIG.languages.fr, null);
    const shared = "00000000-0000-4000-9000-000000000001";
    const news = [newsRow(1, "country", shared), newsRow(2, "country"), newsRow(3, "country"), newsRow(1, "intl", shared), newsRow(4, "intl"), newsRow(5, "intl"), newsRow(6, "intl")];
    const { response } = S.buildResponse(TOPIC_TREE, r, plan, [], news, null);
    const ids = response.items.filter((i: any) => i.origin.source === "news").map((i: any) => String(i.id).split(":")[1]);
    return new Set(ids).size;
  });

// ---------------------------------------------------------------- D6: dislikes in server-side nomination

{
  let parent = -1, child = -1;
  for (const id of TOPIC_TREE.nodes.keys()) {
    if (T.depthOf(TOPIC_TREE, id) !== 2 || !T.isTasteNode(TOPIC_TREE, id)) continue;
    const kids = T.childrenOf(TOPIC_TREE, id).filter((k: number) => T.isTasteNode(TOPIC_TREE, k));
    if (kids.length) { parent = id; child = kids[0]; break; }
  }
  const base = { ...fixture, profileTopics: [], follows: { channels: [], outlets: [], topics: [] }, blocked: { topics: [], creators: [] } };
  await check("backend-feed", "D6.disliked_child", 0, "eq",
    `topics [${parent} a=0.9, child ${child} a=-1]: entries of the disliked child in the interest source params`, () => {
      if (parent < 0) throw new Error("no taste parent/child pair in topic tree");
      const r = S.parseFeedRequestV2({ ...base, topics: [{ id: parent, a: 0.9 }, { id: child, a: -1 }] }, CONFIG.languages);
      if (!r.ok) throw new Error(String(r.error));
      const plan = S.planRequest(TOPIC_TREE, r.value, CONFIG.languages.fr, null);
      return plan.params.interest.filter((t: { id: number }) => t.id === child).length;
    });
  await check("backend-feed", "D6.session_dislike_vs_profile", 0, "eq",
    `session affinity ${parent} a=-0.9 with profile weight 0.6: topics sampled (session dislike must win)`, () => {
      if (parent < 0) throw new Error("no taste parent/child pair in topic tree");
      const r = S.parseFeedRequestV2({ ...base, topics: [{ id: parent, a: -0.9 }], profileTopics: [{ id: parent, w: 0.6 }] }, CONFIG.languages);
      if (!r.ok) throw new Error(String(r.error));
      return S.sampleTopics(TOPIC_TREE, r.value, 1).length;
    });
}

// ---------------------------------------------------------------- D3: outlet names that are common phrases

{
  const cases: Array<[string, string, string, boolean, string]> = [
    ["D3.le_monde_common", "Tout le monde parle de ce match.", "Le Monde", false, "'tout le monde' is not a mention of Le Monde"],
    ["D3.lequipe_common", "L'équipe a gagné hier soir.", "L'Équipe", false, "the common noun 'l'équipe' is not a mention of L'Équipe"],
    ["D3.le_point_common", "Le point important est simple.", "Le Point", false, "'le point' is not a mention of Le Point"],
    ["D3.20_minutes_common", "Il a attendu 20 minutes.", "20 Minutes", false, "'20 minutes' is not a mention of 20 Minutes"],
    ["D3.liberation_common", "Le pays fête sa libération.", "Libération", false, "'libération' is not a mention of Libération"],
    ["D3.le_monde_mention", "Selon Le Monde, le match est fini.", "Le Monde", true, "a real 'Selon Le Monde' mention is detected"],
    ["D3.lequipe_typographic", "L’Équipe rapporte que le match est fini.", "L'Équipe", true, "a real mention with the typographic apostrophe (L’Équipe) is detected"],
  ];
  for (const [id, text, outlet, want, desc] of cases) {
    await check("backend-news", id, b(want), "eq", `namesOutlet: ${desc}`, () => b(namesOutlet(text, outlet)));
  }
}

// ---------------------------------------------------------------- lexicon fixtures

// Rows as ios/tools/build_frequency_resource.py writes them (œ folded to "oe", ’ to ').
let nextId = 1;
const row = (form: string, band: number, pos = "NOUN", share = 1) => ({ form, lemma_id: nextId++, share, pos, band, syllables: 1 });
const lexRows = [
  row("mon", 1, "DET"), row("coeur", 2), row("bat", 2, "VERB"), row("soeur", 2), row("oeuf", 2), row("pour", 1, "ADP"),
  row("ma", 1, "DET"), row("un", 1, "DET"), row("d'", 1, "ADP"), row("accord", 2), row("d'accord", 1, "ADV"),
  row("est", 1, "AUX"), row("à", 1, "ADP"), row("dire", 1, "VERB"), row("homme", 1),
];
const idOf = (form: string) => lexRows.find((r) => r.form === form)!.lemma_id;
const lex = new InMemoryLexicon(lexRows);
const prof = (texts: string[]) => L.lexicalProfile(texts, lex, { plugin: fr, cfg: CONFIG.lexicon, spanSeconds: null });
const resolve = (text: string, lexicon: unknown = lex) => L.resolveTokens(L.textTokens([text], fr.lexical), lexicon, fr.lexical, CONFIG.lexicon);

// ---------------------------------------------------------------- D2: œ words vs the stored lexicon

await check("backend-lexicon", "D2.profile_oe_resolved", 1, "eq",
  "'Mon cœur bat pour ma sœur. Un œuf.' with rows stored as coeur/soeur/oeuf: share of cœur, sœur, œuf resolved to their rows", () => {
    const p = prof(["Mon cœur bat pour ma sœur. Un œuf."]);
    const ids = new Set(Object.values(p.forms) as number[]);
    return [idOf("coeur"), idOf("soeur"), idOf("oeuf")].filter((x) => ids.has(x)).length / 3;
  });
await check("backend-lexicon", "D2.profile_oov", 0, "eq",
  "same text: stats.oov (every word is in the lexicon)", () => prof(["Mon cœur bat pour ma sœur. Un œuf."]).stats.oov);
await check("backend-lexicon", "D2.answer_forms_oe", 1, "eq",
  "answerForms(['cœur','Cœur','sœur','œuf']): share returning the stored lemma id", () => {
    const want = [idOf("coeur"), idOf("coeur"), idOf("soeur"), idOf("oeuf")];
    const got = API.answerForms(["cœur", "Cœur", "sœur", "œuf"], lex, fr, CONFIG.lexicon);
    return got.filter((g: { lemmaId: number | null }, i: number) => g.lemmaId === want[i]).length / want.length;
  });

// ---------------------------------------------------------------- D8: object clitic before a verb

{
  const clitLex = new InMemoryLexicon([
    { form: "on", lemma_id: 1, share: 1, pos: "PRON", band: 1, syllables: 1 },
    { form: "je", lemma_id: 6, share: 1, pos: "PRON", band: 1, syllables: 1 },
    { form: "le", lemma_id: 2, share: 0.8, pos: "DET", band: 1, syllables: 1 },
    { form: "le", lemma_id: 3, share: 0.2, pos: "PRON", band: 1, syllables: 1 },
    { form: "fait", lemma_id: 4, share: 0.9, pos: "VERB", band: 1, syllables: 1 },
    { form: "fait", lemma_id: 5, share: 0.1, pos: "NOUN", band: 2, syllables: 1 },
    { form: "porte", lemma_id: 7, share: 0.5, pos: "VERB", band: 1, syllables: 1 },
    { form: "porte", lemma_id: 8, share: 0.5, pos: "NOUN", band: 1, syllables: 1 },
  ]);
  const verbAfterClitic = (text: string, form: string, verbId: number) => {
    const t = resolve(text, clitLex).find((x: any) => x.form === form);
    return b(t?.reading?.lemmaId === verbId && t?.reading?.pos === "VERB");
  };
  await check("backend-lexicon", "D8.on_le_fait", 1, "eq", "'On le fait.': fait resolves to the verb reading (faire), not the noun",
    () => verbAfterClitic("On le fait.", "fait", 4));
  await check("backend-lexicon", "D8.je_le_porte", 1, "eq", "'Je le porte.': porte resolves to the verb reading (porter), not the noun",
    () => verbAfterClitic("Je le porte.", "porte", 7));
  await check("backend-lexicon", "D8.le_as_pron", 1, "eq", "'On le fait.': le is read as PRON (object clitic), not DET",
    () => b(resolve("On le fait.", clitLex).find((x: any) => x.form === "le")?.reading?.pos === "PRON"));
}

// ---------------------------------------------------------------- D12: elided fixed expressions

await check("backend-lexicon", "D12.profile_daccord", 1, "eq", "'D'accord.' with d'accord in the lexicon: resolves to the single d'accord lemma", () => {
  const p = prof(["D'accord."]);
  const ids = Object.values(p.forms) as number[];
  return b(ids.length === 1 && ids[0] === idOf("d'accord"));
});
await check("backend-lexicon", "D12.answer_daccord", 1, "eq", "answerForms(['d'accord']) returns the d'accord lemma id, not accord",
  () => b(API.answerForms(["d'accord"], lex, fr, CONFIG.lexicon)[0]?.lemmaId === idOf("d'accord")));

// ---------------------------------------------------------------- D15: tokenisation edge cases

// Hyphen compounds stay whole in textTokens and are split by expandCompounds when the lexicon does
// not list them (as with an ASCII "-"), so the split is checked after expandCompounds.
await check("backend-lexicon", "D15.nonascii_hyphen", 1, "eq", "'est‑à‑dire' (U+2011 hyphens) tokenises to est, à, dire", () => {
  const forms = L.expandCompounds(L.textTokens(["est‑à‑dire"], fr.lexical), lex, fr.lexical).map((t: { form: string }) => t.form.toLowerCase());
  return b(JSON.stringify(forms) === JSON.stringify(["est", "à", "dire"]));
});
await check("backend-lexicon", "D15.title_abbrev_name", 1, "eq", "'Bonjour M. Homme est là': Homme after the title abbreviation M. is a name",
  () => b(resolve("Bonjour M. Homme est là").find((x: any) => x.form === "homme")?.kind === "name"));

// ---------------------------------------------------------------- D10: OOV tokens in lesson coverage

await check("backend-lessons", "D10.lesson_coverage_oov", 9 / 11, "eq",
  "lesson bandProfiler + expectedCoverage, 9 band-1 tokens and 2 OOV, learner knows band 1 only: coverage", async () => {
    const lang = CONFIG.languages.fr;
    const saved = lang.lexiconVersion;
    const covLex = [
      { form: "on", lemma_id: 1, share: 1, pos: "PRON", band: 1, syllables: 1 },
      { form: "je", lemma_id: 2, share: 1, pos: "PRON", band: 1, syllables: 1 },
      { form: "le", lemma_id: 3, share: 1, pos: "PRON", band: 1, syllables: 1 },
      { form: "fait", lemma_id: 4, share: 1, pos: "VERB", band: 1, syllables: 1 },
      { form: "porte", lemma_id: 5, share: 1, pos: "VERB", band: 1, syllables: 1 },
      { form: "mon", lemma_id: 6, share: 1, pos: "DET", band: 1, syllables: 1 },
      { form: "homme", lemma_id: 7, share: 1, pos: "NOUN", band: 1, syllables: 1 },
      { form: "est", lemma_id: 8, share: 1, pos: "AUX", band: 1, syllables: 1 },
    ];
    // Stub database: the lexicon is loaded at this version and lexicon_lookup serves covLex.
    const db = {
      rpc: (name: string, args: { p_forms?: string[] }) => {
        if (name === "lexicon_loaded_version") return Promise.resolve({ data: 1, error: null });
        if (name === "lexicon_lookup") return Promise.resolve({ data: covLex.filter((r) => (args.p_forms ?? []).includes(r.form)), error: null });
        return Promise.resolve({ data: null, error: { message: `unexpected rpc ${name}` } });
      },
    };
    try {
      lang.lexiconVersion = 1;
      const { bandProfiler } = await mod("_shared/lesson_runtime.ts");
      const counts = await bandProfiler(db)("fr", ["on le fait, je le porte, mon homme est là, bonjour"]);
      const cov = expectedCoverage(counts, [1, 0, 0, 0, 0, 0, 0, 0]);
      if (cov === null) throw new Error("no coverage computed");
      return cov;
    } finally {
      lang.lexiconVersion = saved;
    }
  });

Deno.exit(0);
