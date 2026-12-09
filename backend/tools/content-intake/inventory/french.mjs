#!/usr/bin/env node
import { readFileSync, readdirSync } from "node:fs";
import { packedStarterMediaTarget } from "../../../supabase/functions/_shared/target_pack.ts";
import { projectPackMedia } from "../../../supabase/functions/_shared/captions.ts";
import {
  projectStarterMediaExcerpt,
  readActiveStarterMediaExcerpt,
} from "../../../supabase/functions/_shared/starter_transforms.ts";

const root = new URL("../../../../", import.meta.url);
const read = (path) => readFileSync(new URL(path, root), "utf8");
const json = (path) => JSON.parse(read(path));
const target = "fr";
const frozenEvaluationTime = "2026-12-09T07:38:29.000Z";
const uses = ["ordinaryPlayRead", "captionDisplay", "contextualAnnotation", "exactReturn"];
const unknown = "unknown";

function count(values) {
  const counts = new Map();
  for (const value of values) counts.set(value, (counts.get(value) ?? 0) + 1);
  return Object.fromEntries([...counts].sort(([a], [b]) => a.localeCompare(b, "en")));
}

function distinct(rows, key, source) {
  const keys = new Set(rows.map(key));
  if (keys.size !== rows.length || keys.has(undefined)) throw new Error(`Invalid or repeated identity in ${source}`);
  return rows;
}

function summary(rows) {
  return {
    distinctItems: rows.length,
    formats: count(rows.flatMap(({ formats }) => formats)),
    roughDifficulty: count(rows.map(({ level }) => level)),
    formatDifficulty: count(rows.flatMap(({ formats, level }) => formats.map((format) => `${format} / ${level}`))),
    contentRegions: count(rows.map(({ region }) => region)),
    audience: count(rows.map(({ audience }) => audience)),
  };
}

function capabilities(ordinaryPlayRead, captionDisplay, contextualAnnotation, exactReturn) {
  const counts = [ordinaryPlayRead, captionDisplay, contextualAnnotation, exactReturn];
  return Object.fromEntries(uses.map((use, index) => [use, counts[index]]));
}
const zero = capabilities(0, 0, 0, 0);
const unmeasured = capabilities(unknown, unknown, unknown, unknown);

const cataloguePath = "backend/seed/catalogue/";
const catalogueFiles = readdirSync(new URL(cataloguePath, root)).filter((file) => file.endsWith(".jsonl")).sort();
const editions = [];
const catalogue = catalogueFiles.map((filename) => {
  const path = cataloguePath + filename;
  const rows = read(path).trim().split("\n").map((line) => JSON.parse(line));
  const french = rows.filter(({ language }) => language === target).map((row) => ({
    ...row,
    level: unknown,
    region: unknown,
    audience: unknown,
  }));
  editions.push(...french);
  return {
    path,
    rowsAllLanguages: rows.length,
    ...summary(french),
    listedLicences: count(french.map(({ licence }) => licence)),
    listedStrictPD: count(french.map(({ strict_pd_pass }) => String(strict_pd_pass))),
    listedStorefrontBlockCombinations: count(french.map(({ storefront_blocks }) => storefront_blocks.join(",") || "none listed")),
    kidsSuitabilityHints: count(french.map(({ kids_suitable }) => kids_suitable)),
    eligibility: french.length > 0 ? unknown : "empty",
    firstAdmissionBlocker: french.length > 0 ? "no verified edition-asset rights record" : null,
    verifiedEligible: zero,
  };
});
distinct(editions, ({ collection, id }) => JSON.stringify([collection, id]), cataloguePath);

const seeds = [
  ["channels", "channels", (row) => row.handle_or_url?.toLowerCase() ?? row.name, (row) => row.audience],
  ["news", "outlets", (row) => row.domain?.toLowerCase() ?? row.name, (row) => row.reuse],
  ["texts", "collections", (row) => row.collection, (row) => `${row.media} / tier ${row.tier}`],
].map(([file, field, key, group]) => {
  const path = `backend/seed/content_seeds/${file}.json`;
  const input = json(path);
  const rows = distinct(input[field].filter(({ language }) => language === target), key, path);
  return {
    path,
    sourceRowsAllLanguages: input[field].length,
    distinctFrenchSources: rows.length,
    frenchGroups: count(rows.map(group)),
    enumeratedFrenchItems: null,
  };
});

function swiftRows(path, type, pattern, fields) {
  const lines = read(path).split("\n").filter((line) => line.trimStart().startsWith(`${type}(id: "`));
  if (lines.length === 0) throw new Error(`No ${type} literals in ${path}`);
  const rows = lines.map((line) => {
    const match = line.match(pattern);
    if (!match) throw new Error(`Unsupported ${type} literal in ${path}`);
    return { ...Object.fromEntries(fields.map((field) => [field, match.groups[field]])), audience: "normal app" };
  });
  return distinct(rows, ({ id }) => id, path);
}

const readingPath = "ios/Okiri/Models/ReadingContent.swift";
const reading = swiftRows(readingPath, "ReadingPiece",
  /id: "(?<id>[^"]+)".*category: \.(?<category>\w+), region: \.(?<region>\w+), difficulty: \.(?<difficulty>\w+), minutes: \d+, level: \.(?<level>A1|A2|B1|B2|C1|C2)/,
  ["id", "category", "region", "difficulty", "level"],
).map((row) => ({ ...row, formats: [`text/${row.category}`] }));
const bridgeMax = read("ios/Okiri/Services/Tuning.swift").match(/static let readingBridgeMaxLevel: CEFRLevel = \.(\w+)/)?.[1];
const bands = ["A1", "A2", "B1", "B2", "C1", "C2"];
if (!bands.includes(bridgeMax)) throw new Error("Reading bridge limit missing");
const bridge = reading.filter(({ level }) => bands.indexOf(level) <= bands.indexOf(bridgeMax));
const watchPath = "ios/Okiri/Models/WatchCatalog.swift";
if (!/static let curatedEntries: \[String: \[CuratedEntry\]\] = \[:\]/.test(read(watchPath))) {
  throw new Error("Watch fallback changed; enumerate and check its entries before recounting");
}

const newsPath = "ios/Okiri/Services/NewsService.swift";
const news = swiftRows(newsPath, "NewsArticle",
  /id: "(?<id>[^"]+)".*source: "Okiri \(sample\)", category: \.(?<category>\w+), region: \.(?<region>\w+).*level: \.(?<level>A1|A2|B1|B2|C1|C2)/,
  ["id", "category", "region", "level"],
).map((row) => ({ ...row, formats: ["text/news sample"] }));
if (!/static var feedMayUseSamples: Bool \{ !ProxyClient\.isAvailable \}/.test(read(newsPath))) {
  throw new Error("Personal feed sample gate changed; review its eligibility");
}

const draftsPath = "marketing/content/fr/";
const drafts = distinct(readdirSync(new URL(draftsPath, root), { recursive: true })
  .filter((path) => path.endsWith("/script.json")).sort().map((path) => json(draftsPath + path)),
({ id }) => id, draftsPath).filter(({ lang }) => lang === target).map(({ id, type, level }) => ({
  id, formats: [type], level: bands.includes(level) ? level : unknown, region: unknown, audience: unknown,
}));

const registryPath = "backend/supabase/functions/_shared/active_target_packs.json";
const registry = json(registryPath);
const active = packedStarterMediaTarget(target);
const items = distinct(active?.items ?? [], ({ id }) => id, registryPath);
const allowed = new Set(active?.target.refs.starterItemIds ?? []);
const sourceIds = new Set(active?.target.refs.sourceIds ?? []);
const clearedSources = new Set(active?.sources.filter(({ rights }) => rights.status === "cleared").map(({ id }) => id) ?? []);
const packEligible = active?.target.capabilities.lessonStarter
  ? items.filter(({ id, sourceId, readiness, media }) =>
    allowed.has(id) && sourceIds.has(sourceId) && clearedSources.has(sourceId) && readiness === "playable" && media)
  : [];

function evaluatePackScope(audience, storefront, playbackCountry) {
  const scope = { targetLanguage: target, audience, storefront, playbackCountry };
  const eligible = { ...zero };
  const starter = { ...zero };
  for (const { media } of packEligible) {
    const { evidence, cues } = media;
    const request = { ...scope, nowMs: Date.parse(frozenEvaluationTime) };
    for (const [use, mediaUse] of [["ordinaryPlayRead", "embed"], ["captionDisplay", "caption_overlay"],
      ["contextualAnnotation", "annotation"], ["exactReturn", "return"]]) {
      if ((cues.length ? cues : [null]).some((cue) => projectPackMedia(evidence, { ...request, use: mediaUse }, cue).ok)) {
        eligible[use]++;
      }
    }
    const projected = cues.flatMap(({ id }) => {
      const result = projectStarterMediaExcerpt(media, id, request);
      // The reader uses the server clock. Freeze it to the dated snapshot for repeatable counts.
      const originalNow = Date.now;
      try {
        Date.now = () => request.nowMs;
        const live = result ? readActiveStarterMediaExcerpt(result.reference, scope) : null;
        return live ? [live] : [];
      } finally {
        Date.now = originalNow;
      }
    });
    if (projected.length) starter.ordinaryPlayRead++;
    if (projected.some(({ permissions }) => permissions.overlay)) starter.captionDisplay++;
    if (projected.some(({ permissions }) => permissions.annotation)) starter.contextualAnnotation++;
    if (projected.some(({ permissions }) => permissions.return)) starter.exactReturn++;
  }
  return { ...scope, evaluatedItems: packEligible.length, packMedia: eligible, starterExcerpt: starter };
}

const storefronts = ["FR", "BE", "CA", "SN", "US", "ES", "MX", null];
const audiences = ["personal", "class", "kids"];
const pathCounts = {
  "Pool videos: starter/trending/explore/personalized/follows": "videos and feed_candidates_v2; live serving, language, playback, caption and learner filters",
  "News": "originals, ready original_level_versions and news_candidates_v2; judged source and beginner tone",
  "Discover and stories": "originals, ready original_level_versions and discover_candidates_v2; approved sourced pieces",
  "Official Okiri": "official_items and official_candidates; published in-app rights tier",
  "Reverse videos": "reverse_candidates; separately checked target subtitles and native-language scope",
  "Direct YouTube fallback": "live chart/search response; per-video metadata and required transcript checks",
};

const output = {
  anchor: "0d19055578be35a8f4bad5be8c12d103cec221ca",
  frozenEvaluationTime,
  language: target,
  catalogue: {
    identity: "collection + edition ID; possible same-work matches across collections are not merged",
    ...summary(editions),
    rowsAllLanguages: catalogue.reduce((total, { rowsAllLanguages }) => total + rowsAllLanguages, 0),
    eligibility: unknown,
    verifiedEligible: zero,
    collections: catalogue,
  },
  discoverySeeds: seeds,
  officialDrafts: { path: draftsPath, ...summary(drafts), firstAdmissionBlocker: "no checked-in published official item record", verifiedEligible: zero },
  native: {
    readingLibrary: {
      path: readingPath,
      ...summary(reading),
      eligibleByReadingGate: { locked: zero, foundation: capabilities(bridge.length, 0, 0, 0), unlocked: capabilities(reading.length, 0, 0, 0) },
      foundation: summary(bridge),
      items: reading,
    },
    offlineNews: {
      path: newsPath,
      ...summary(news),
      eligibleOfflineSamplePool: capabilities(news.length, 0, 0, 0),
      eligibleConfiguredPersonalFeed: zero,
      items: news,
    },
    curatedWatch: { path: watchPath, distinctItems: 0, verifiedEligible: zero },
  },
  activeRegistry: {
    path: registryPath,
    allTargetEntries: registry.targets.length,
    frenchTargetEntries: registry.targets.filter(({ target: item }) => item.code === target).length,
    approvedExportItems: items.length,
    starterItemsWithClearedSourceAndEvidence: packEligible.length,
    firstAdmissionBlocker: active ? null : "no non-synthetic active French target",
    audienceScopes: audiences,
    storefrontAndPlaybackCountryScopes: storefronts,
    noItemsInEveryScope: packEligible.length === 0 ? { packMedia: zero, starterExcerpt: zero } : null,
    scopesWithItemsToEvaluate: packEligible.length > 0
      ? audiences.flatMap((audience) => storefronts.map((country) => evaluatePackScope(audience, country, country))) : [],
  },
  configuredPersonalFeed: {
    checkedInEligibleBefore: zero,
    checkedInEligibleAfterDocumentedIntake: zero,
    deployedEligible: unmeasured,
    runtimePaths: Object.fromEntries(Object.entries(pathCounts).map(([path, origin]) => [path, {
      origin, checkedInItemRows: 0, deployedItems: null, deployedEligible: unmeasured,
    }])),
  },
};
process.stdout.write(JSON.stringify(output, null, 2) + "\n");
