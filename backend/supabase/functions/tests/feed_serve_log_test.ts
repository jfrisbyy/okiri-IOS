// Engine v3 item 1, server half: the serve log (`_shared/feed_serve_log.ts`), the feature snapshot step and
// migration 0071's promises (docs/engine-v3-design.md §6.3, §6.4; owner decision D2).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, ENGINE_V3_CONFIG } from "../_shared/config.ts";
import { armLabel, serveLogHints, serveLogRow } from "../_shared/feed_serve_log.ts";
import { buildResponse, parseFeedRequestV2, planRequest } from "../_shared/feed_v2_select.ts";
import type { PoolCandidateRow } from "../_shared/feed_v2_select.ts";
import { snapshotItemFeatures } from "../_shared/item_prior_store.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureJson } from "./support/fixtures.ts";

const L = ENGINE_V3_CONFIG.logging;
const VERSIONS = { priorVersion: ENGINE_V3_CONFIG.itemPrior.version, priorN: ENGINE_V3_CONFIG.itemPrior.pseudoImpressions };
const USER = "aaaaaaaa-0000-4000-8000-00000000000a";

function request(over: Record<string, unknown> = {}) {
  const parsed = parseFeedRequestV2({ ...fixtureJson("feed_v2_request.json"), ...over }, CONFIG.languages);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

function poolRow(source: PoolCandidateRow["source"], n: number): PoolCandidateRow {
  const id = `${source.slice(0, 3).toUpperCase()}${String(n).padStart(8, "0")}`;
  return {
    source, source_score: 1 - n / 50, id, kind: "clip", topic: "sports", title: "FIXTURE TITLE", channel_id: `UCserveLogChannel${String(n).padStart(7, "0")}`,
    channel_title: "Fixture Channel", duration_seconds: 300, thumbnail_url: null, published_at: "2026-12-06T12:00:00Z", audio_match: "target",
    requires_target_transcript: false, clip_start: 10, clip_end: 50, estimated_band: "A2", difficulty_score: 0.3, words_per_second: 2,
    lemma_ids: null, lemma_counts: null, lemma_bands: null, form_map: null, syllables_per_second: null, lex_stats: null, starter_band: null,
    learner_friendly: false, topics: [{ id: 1203, w: 1 }], item_counts: null, channel_counts: null, content_prior: 0.4,
  };
}

/** A small served page: the request planned, a few rows per source, the response built as the function builds it. */
function served(over: Record<string, unknown> = {}) {
  const req = request({ kinds: ["short", "clip"], limit: 12, ...over });
  const plan = planRequest(TOPIC_TREE, req, CONFIG.languages.fr, null);
  const rows: PoolCandidateRow[] = [];
  let n = 0;
  for (const source of ["follows", "interest", "adjacent", "trending", "fresh", "explore", "search", "vocab"] as const) {
    for (let i = 0; i < 4; i++) rows.push(poolRow(source, ++n));
  }
  const { response } = buildResponse(TOPIC_TREE, req, plan, rows, [], 3);
  return { req, plan, response };
}

Deno.test("the serve log row is the page as served: every item in order, with its source, score and propensity", () => {
  const { req, plan, response } = served();
  const row = serveLogRow(req, plan.quotas, response, USER, VERSIONS)!;
  assert(response.items.length >= 10, "the page has items");
  // Replay of the slate: the log alone gives back the served order and each item's origin.
  assertEquals(row.items, response.items.map((it) => ({ id: it.id, source: it.origin.source, score: it.origin.score, propensity: it.origin.propensity })));
  assertEquals(row.request_id, req.requestId);
  assertEquals([row.language, row.level, row.user_id, row.first_open_stage], ["fr", "A2", USER, null]);
  assertEquals(row.source_counts.filled, response.countsBySource);
  assertEquals(Object.values(row.source_counts.planned).reduce((s, x) => s + x, 0), req.limit, "the planned slots are the request's limit");
  // A source's share of the page is its propensity: the two agree.
  for (const it of row.items) {
    assertEquals(it.propensity, Math.round((row.source_counts.filled[it.source] / row.items.length) * 1e4) / 1e4);
  }
  assertEquals(row.config_version, CONFIG.feedV2.rankerConfigVersion);
  assertEquals(row.policy, { contract: 2, priorVersion: VERSIONS.priorVersion, priorN: VERSIONS.priorN, lexiconVersion: 3 });
  assertEquals(row.arm, "holdout=false");
});

Deno.test("the hints are counts and topic nodes: no lemma id, no followed or blocked creator, no excluded item, no country", () => {
  const { req, plan, response } = served();
  const row = serveLogRow(req, plan.quotas, response, null, VERSIONS)!;
  assertEquals(row.user_id, null, "a guest's row has no identifier");
  const hints = row.hints as Record<string, unknown>;
  assertEquals(hints.topics, [{ id: 1203, a: 0.82 }, { id: 12, a: 0.4 }]);
  assertEquals(hints.counts, {
    topics: 2, profileTopics: 1, domainSamples: 2, blockedTopics: 1, blockedCreators: 1, followChannels: 1, followOutlets: 1, followTopics: 1,
    searchTopics: 1, learningLemmas: 2, exclude: 1, newsOutlets: 2,
  });
  const text = JSON.stringify({ ...row, items: [] });
  for (const secret of ["UCfixtureChannel00000001", "UCfixtureChannel00000002", "fixture-outlet", "AAAAAAAAA01", "1877", '"US"', "learningLemmaIds", "installId"]) {
    assert(!text.includes(secret), `${secret} is not in the row`);
  }
  assertEquals(Object.keys(hints).sort(), ["blockedTopics", "counts", "entitlement", "followTopics", "kinds", "limit", "profileTopics", "searchTopics", "starter", "stretch", "topics"]);
  // Long lists are cut to the cap.
  const many = request({ topics: Array.from({ length: 40 }, (_, i) => ({ id: 1000 + i, a: 0.5 })) });
  assert((serveLogHints(many).topics as unknown[]).length <= L.serveLogMaxTopics);
});

Deno.test("first sessions, arms, caps and the switch", () => {
  const first = served({ starter: true, starterStage: 2 });
  assertEquals(serveLogRow(first.req, first.plan.quotas, first.response, null, VERSIONS)!.first_open_stage, 2);
  assertEquals(armLabel({}), null);
  assertEquals(armLabel({ b: 2, a: "x", c: true }), "a=x;b=2;c=true", "sorted, so the same arms always read the same");
  const { req, plan, response } = served();
  assertEquals(serveLogRow(req, plan.quotas, response, null, VERSIONS, { ...L, serveLogEnabled: false }), null, "switched off: nothing is written");
  assertEquals(serveLogRow(req, plan.quotas, response, null, VERSIONS, { ...L, serveLogMaxItems: 3 })!.items.length, 3);
  assertEquals(serveLogRow(request({ arms: {} }), plan.quotas, response, null, VERSIONS)!.arm, null);
});

Deno.test("the feed function writes the row without holding the page for it", () => {
  const source = Deno.readTextFileSync(new URL("../feed/index.ts", import.meta.url));
  assert(source.includes('db.from("feed_serve_log").upsert(logRow, { onConflict: "request_id", ignoreDuplicates: true })'));
  assert(source.includes("edge.waitUntil(write)"), "in the background where the platform allows");
  assert(source.includes("feed_serve_log insert failed"), "a failed write is logged, never thrown");
});

Deno.test("the enrich step snapshots item features (best effort)", async () => {
  const calls: Array<{ name: string; args: Record<string, unknown> }> = [];
  const db = {
    rpc(name: string, args: Record<string, unknown>) {
      calls.push({ name, args });
      return Promise.resolve({ data: 7, error: null });
    },
  };
  assertEquals(await snapshotItemFeatures(db, "fr"), { stored: 7 });
  assertEquals(calls[0], {
    name: "snapshot_item_features",
    args: { p: { language: "fr", version: L.featureSnapshotVersion, limit: L.featureSnapshotMaxPerRun, requirePrior: true } },
  });
  const failing = { rpc: () => Promise.resolve({ data: null, error: { message: "boom" } }) };
  const out = await snapshotItemFeatures(failing, "fr");
  assertEquals(out.stored, 0);
  assert(out.error?.includes("boom"));
  assertEquals(await snapshotItemFeatures(db, "fr", { ...L, featureSnapshotMaxPerRun: 0 }), { stored: 0 });
});

const SQL = Deno.readTextFileSync(new URL("../../../migrations/0071_feed_serve_log.sql", import.meta.url));
const CODE = SQL.replace(/--.*$/gm, "");

Deno.test("migration 0071: the SQL defaults are the configured retention, lag and batch", () => {
  assert(CODE.includes(`purge_feed_serve_log(p_retention_days integer default ${L.serveLogRetentionDays})`));
  assert(CODE.includes(`purge_feed_training_rows(p_retention_months integer default ${L.trainingRetentionMonths})`));
  assert(CODE.includes(`build_feed_training_days(p_lag_days integer default ${L.trainingLagDays}, p_max_days integer default ${L.trainingMaxDaysPerRun})`));
  assert(CODE.includes(`build_feed_training_rows(p_day date, p_kids_marker text default '${L.kidsMarker}')`));
  assertEquals(L.trainingRetentionMonths, 24, "owner decision D2");
  assertEquals(L.serveLogRetentionDays, CONFIG.stats.rawEventRetentionDays, "the serve log lives as long as the raw events");
});

Deno.test("migration 0071: training rows have no column that names a person, an install, a session or a request", () => {
  const table = CODE.slice(CODE.indexOf("create table if not exists public.feed_training_rows"), CODE.indexOf("create index if not exists feed_training_rows_day_idx"));
  const columns = [...table.matchAll(/^\s{2}([a-z_]+)\s+[a-z]/gm)].map((m) => m[1]);
  assert(columns.includes("pseudonym") && columns.includes("decision") && columns.length > 25);
  for (const c of columns) {
    assert(!/user|install|session_id|request|event_id|email|device|client_ts|received/.test(c), `${c} is not an identifier`);
  }
  assert(table.includes("references public.feed_training_keys (pseudonym) on delete cascade"), "a deleted key takes its rows");
  assert(CODE.includes("user_id    uuid not null references auth.users (id) on delete cascade"), "a deleted account takes its keys");
  assert(!/create or replace function public\.delete_user_data/.test(CODE), "delete_user_data is not redefined (the user_id sweep covers the new tables)");
  assert(!/create or replace function public\.user_data_coverage/.test(CODE));
});

Deno.test("migration 0071: additive and service role only", () => {
  assert(!/\bdrop\s+(table|column)\b/i.test(CODE), "nothing is dropped");
  assert(!/\balter\s+table\s+public\.events\b/i.test(CODE), "the events table is not altered (one index is added)");
  for (const t of ["feed_serve_log", "item_feature_snapshot", "feed_training_keys", "feed_training_rows", "feed_training_state"]) {
    assert(CODE.includes(`alter table public.${t} enable row level security`), t);
    assert(CODE.includes(`revoke all on public.${t} from public, anon, authenticated`), t);
  }
  for (const fn of ["purge_feed_serve_log(integer)", "snapshot_item_features(jsonb)", "build_feed_training_rows(date, text)",
    "build_feed_training_days(integer, integer)", "purge_feed_training_rows(integer)"]) {
    assert(CODE.includes(`revoke execute on function public.${fn} from public, anon, authenticated`), fn);
  }
  assert(!CODE.includes("item_prior ip where") || CODE.includes("to_regclass('public.item_prior')"), "0072's table is read only where it exists");
});
