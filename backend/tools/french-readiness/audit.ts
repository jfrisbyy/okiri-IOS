// Offline launch evidence. No database client, network, credentials or writes.
import { deepStrictEqual } from "node:assert/strict";
import { availabilityParams, countryCode } from "../../supabase/functions/_shared/availability.ts";
import { type CefrBand, CONFIG, FIRST_OPEN_CONFIG } from "../../supabase/functions/_shared/config.ts";
import { feedV2ItemProblems } from "../../supabase/functions/_shared/feed_v2_contract.ts";
import { type NewsCandidateRow, newsItemV2 } from "../../supabase/functions/_shared/feed_v2_select.ts";
import { type DiscoverCandidateRow, discoverItemV2 } from "../../supabase/functions/_shared/first_open.ts";
import { FEED_TOPICS, TOPIC_TREE } from "../../supabase/functions/_shared/topics.ts";
import { fileProblems, type ImportFile, type PlanCase } from "../lesson_import/validate.ts";
import { rehearse } from "./guest.ts";

function params(country: string) {
  const region = countryCode(country);
  if (!region) throw new Error("Specify an ISO country, e.g. US.");
  const lessons = CONFIG.lessonLibrary;
  return {
    ...availabilityParams(region),
    language: "fr",
    kinds: ["short", "clip"],
    bandLo: 1,
    bandHi: 6,
    allowedVarieties: CONFIG.languages.fr.allowedVarieties,
    metadataDays: CONFIG.feedV2.metadataMaxAgeDays,
    refreshDays: CONFIG.refresh.metadataMaxAgeDays,
    expiryDays: CONFIG.refresh.metadataHardLimitDays,
    promptVersion: lessons.promptVersion,
    contractVersion: lessons.contractVersion,
    minScore: lessons.judge.minScore,
    blockingIssues: lessons.judge.blockingIssues,
  };
}

type Video = {
  pool_role: string;
  topic: string;
  band_rank: number | null;
  starter_band: string | null;
  privacy_status: string | null;
  made_for_kids: boolean | null;
  audio_match: string;
  requires_target_transcript: boolean;
  seconds: number | null;
  profiled: boolean | null;
  caption_rights: boolean;
  completed: string[] | null;
  a1_completed: string[] | null;
};
type TextRow = NewsCandidateRow & DiscoverCandidateRow & {
  level: CefrBand;
  lexicon_version: number | null;
  judged: boolean | null;
  tapped: boolean;
};
type Teaching = { type: string; level: string; concept_id: string | null; pack_id: string | null; items: number };
type Snapshot = {
  at: string;
  params: ReturnType<typeof params>;
  store_mode: boolean | null;
  news: boolean | null;
  lexicon: number | null;
  allLanguagesMadeForKids: number;
  officialLiveInApp: number;
  inventory: { language: string; pool_role: string; pool_status: string; total: number }[];
  videos: Video[];
  texts: TextRow[];
  teaching: Teaching[];
  globalSmoke: unknown;
};

function floor(count: number, minimum: number) {
  return { count, minimum, missing: Math.max(0, minimum - count) };
}

function topics(rows: Video[]) {
  const byTopic: Record<string, number> = Object.create(null);
  for (const v of rows) byTopic[v.topic] = (byTopic[v.topic] ?? 0) + 1;
  return byTopic;
}

function supply(s: Snapshot) {
  // FirstSessionBand.level requests A1, A2 and B1 exactly. No credit for untagged fallback items.
  const eligible = s.videos.filter((v) => v.pool_role === "target");
  const confirmed = eligible.filter((v) =>
    v.privacy_status === "public" && v.made_for_kids === false &&
    v.audio_match === "target" && !v.requires_target_transcript
  );
  const starters = ["A1", "A2", "B1"].map((band, index) => {
    const tagged = confirmed.filter((v) => v.starter_band === band);
    const inWindow = tagged.filter((v) =>
      v.band_rank === null ||
      (v.band_rank >= index + 1 - CONFIG.feed.bandsBelow && v.band_rank <= index + 1 + CONFIG.feed.bandsAbove)
    );
    const short = inWindow.filter((v) => v.seconds !== null && v.seconds > 0 && v.seconds <= 45);
    const counts = topics(short);
    return {
      band,
      tagged: tagged.length,
      inWindow: inWindow.length,
      upTo45s: floor(short.length, 36),
      topicsWithThree: floor(FEED_TOPICS.filter((topic) => counts[topic] >= 3).length, 12),
      topics: counts,
    };
  });

  // One original is one supply item regardless of how many versions it has.
  const stories = new Map<string, { kind: string; profiled: boolean; judged: boolean; a1: boolean; tapped: boolean }>();
  let validVersions = 0;
  for (const row of s.texts) {
    if (row.kind !== "news" && !FIRST_OPEN_CONFIG.discoverKinds.includes(row.kind)) continue;
    if (!row.version_paragraphs?.every((p) => typeof p === "string" && p.trim())) continue;
    const item = row.kind === "news"
      ? newsItemV2(TOPIC_TREE, row, 1, "fr", row.level)
      : discoverItemV2(TOPIC_TREE, row, 1, "fr", row.level);
    if (!item || !item.title.trim() || !/\p{L}/u.test(item.news!.summary) || feedV2ItemProblems(item).length) continue;
    validVersions++;
    const prev = stories.get(row.original_id);
    stories.set(row.original_id, {
      kind: row.kind,
      a1: row.level === "A1" || !!prev?.a1,
      tapped: row.tapped || !!prev?.tapped,
      profiled: (prev?.profiled ?? true) && s.lexicon !== null && row.lexicon_version === s.lexicon && !!item.lex?.lemmaIds.length,
      judged: (prev?.judged ?? true) && row.judged === true,
    });
  }
  const texts = [...stories.values()];
  const profiledVideos = confirmed.filter((v) => v.profiled);
  const profiledTexts = texts.filter((t) => t.profiled).length;
  const denominator = confirmed.length + texts.length;
  const credited = profiledTexts + profiledVideos.filter((v) => s.store_mode === false || v.caption_rights).length;
  const lastWeek = Array.from({ length: 7 }, (_, i) => {
    const day = new Date(Date.parse(s.at) - (7 - i) * 86400000).toISOString().slice(0, 10);
    const seen = confirmed.filter((v) => v.a1_completed?.includes(day));
    return { day, distinctCompletedVideos: seen.length, topics: topics(seen) };
  });
  return {
    at: s.at,
    country: s.params.country,
    storeMode: s.store_mode,
    news: s.news,
    G04: {
      inventory: s.inventory,
      allLanguagesMadeForKids: s.allLanguagesMadeForKids,
      officialLiveInApp: s.officialLiveInApp,
      madeForKidsInGuestRPC: s.videos.filter((v) => v.made_for_kids).length,
      unconfirmedPublicInGuestRPC: s.videos.filter((v) => v.privacy_status !== "public").length,
      refreshDueDays: s.params.refreshDays,
      expiryDays: s.params.expiryDays,
    },
    Q1: {
      loadedLexiconVersion: s.lexicon,
      configuredVersion: CONFIG.languages.fr.lexiconVersion,
      profiledVideos: profiledVideos.length,
      profiledTexts,
      denominator,
      credited,
      percent: denominator ? 100 * credited / denominator : null,
      neededFor80Percent: denominator ? Math.max(0, Math.ceil(denominator * 0.8) - credited) : null,
    },
    Q6: {
      rawReadyTargetVideos: s.inventory.filter((r) => r.language === "fr" && r.pool_role === "target" && r.pool_status === "ready")
        .reduce((n, r) => n + r.total, 0),
      eligibleTargetVideos: eligible.length,
      confirmedPublicTargetAudio: confirmed.length,
      withRecentCompletionAnyCountry: confirmed.filter((v) => v.completed?.length).length,
      starters,
      lastWeekA1CompletionsAnyCountry: lastWeek,
      validVersions,
      distinctTextCandidates: floor(texts.length, 30),
      textsByKind: Object.fromEntries(["news", "discover", "story"].map((kind) => [kind, texts.filter((t) => t.kind === kind).length])),
      textsWithRecentWordTapAnyCountry: texts.filter((t) => t.tapped).length,
      judgedAllVersions: texts.filter((t) => t.judged).length,
      a1Texts: texts.filter((t) => t.a1).length,
      readyCandidates: floor(denominator, 150),
      globalSmokeOnly: s.globalSmoke,
    },
  };
}

type Skill = {
  id: string;
  probes: { id: string; fr: string; en: string; options: string[] }[];
  items: { id: string; testable?: boolean }[];
};

function json(path: string) {
  return JSON.parse(Deno.readTextFileSync(new URL(path, import.meta.url)));
}

async function teaching(rows?: Teaching[]) {
  const { skills }: { skills: Skill[] } = json("../../../ios/Okiri/Resources/FoundationContent.json");
  const briefs: Record<string, string[]> = json("../../supabase/functions/_shared/concept_briefs.json").languages.fr;
  const { cases }: { cases: PlanCase[] } = json("../lesson_import/plan-fr-en.json");
  const plan = new Map(cases.map((c) => [c.id, c]));
  if (plan.size !== cases.length) throw new Error("Duplicate plan case");
  const accepted = new Map<string, ImportFile>();
  const items = "../lesson_import/items/fr-en/";
  for (const entry of Deno.readDirSync(new URL(items, import.meta.url))) {
    if (!entry.name.endsWith(".json")) continue;
    const f: ImportFile = json(items + entry.name);
    const problems = fileProblems(f, plan.get(f.case));
    if (problems.length || accepted.has(f.case)) throw new Error("Invalid or duplicate import " + entry.name + " " + problems);
    accepted.set(f.case, f);
  }

  const byId = new Map(skills.map((s) => [s.id, s]));
  const entries = skills.flatMap((s) => [...s.probes, ...s.items]);
  if (byId.size !== skills.length || new Set(entries.map((x) => x.id)).size !== entries.length) {
    throw new Error("Duplicate skill or content id");
  }
  // Mirrors FoundationProbeContent.isUsable and FoundationItemContent.isTestable.
  const probes = (s: Skill) =>
    s.probes.filter((p) =>
      p.fr && p.en && p.options.length &&
      new Set([p.en, ...p.options].map((x) => x.toLowerCase())).size === p.options.length + 1
    ).length;
  const practice = (s: Skill) => s.items.filter((x) => x.testable !== false).length;
  const concepts = Object.entries(briefs).filter(([, [, level]]) => ["A1", "A2"].includes(level)).map(([id, [, level, category]]) => {
    const skill = byId.get(id);
    const count = (type: string) =>
      rows?.filter((r) => r.concept_id === id && r.type === type && r.level === level)
        .reduce((n, r) => n + r.items, 0) ?? null;
    return {
      id,
      level,
      category,
      probes: skill ? probes(skill) : 0,
      testable: skill ? practice(skill) : 0,
      planned: plan.has("ml-" + id),
      offline: accepted.has("ml-" + id),
      libraryMicro: count("micro_lesson"),
      librarySets: count("lesson_set"),
    };
  });
  const packs = [1, 2].map((band) => {
    const needs = cases.filter((c) => c.id.startsWith("pack-b" + band + "-"));
    const missing = needs.filter((c) => !accepted.has(c.id)).map((c) => c.id);
    return {
      band,
      planned: needs.length,
      accepted: needs.length - missing.length,
      missing,
      missingFromLibrary: rows
        ? needs.filter((c) =>
          !rows.some((r) =>
            r.type === "word_pack" &&
            r.level === c.need.level && r.pack_id === c.need.packId
          )
        ).map((c) => c.id)
        : null,
    };
  });
  return {
    bundledAllLevels: {
      skills: skills.length,
      usableProbes: skills.reduce((n, s) => n + probes(s), 0),
      testableItems: skills.reduce((n, s) => n + practice(s), 0),
    },
    offline: {
      planned: cases.length,
      accepted: accepted.size,
      guest: await rehearse(cases, accepted, json("../lesson_import/data/lemmas_fr_bands1-2.json")),
      packs,
      microLessons: concepts.filter((c) => c.offline).length,
      missingMicro: concepts.filter((c) => c.planned && !c.offline).map((c) => c.id),
      outsidePlan: concepts.filter((c) => !c.planned).map((c) => c.id),
    },
    a1a2Concepts: concepts.length,
    byLevel: ["A1", "A2"].map((level) => {
      const target = concepts.filter((c) => c.level === level);
      return {
        level,
        concepts: target.length,
        bundled: target.filter((c) => byId.has(c.id)).length,
        usableProbes: target.reduce((n, c) => n + c.probes, 0),
        testableItems: target.reduce((n, c) => n + c.testable, 0),
        offlineMicro: target.filter((c) => c.offline).length,
        libraryMicro: rows ? target.filter((c) => c.libraryMicro).length : null,
      };
    }),
    insufficientPracticeOrProbes: concepts.filter((c) => c.probes < 3 || !c.testable).map((c) => c.id),
    missingBothBundleAndOfflineMicro: concepts.filter((c) => !byId.has(c.id) && !c.offline).map((c) => c.id),
    missingLibraryMicro: rows ? concepts.filter((c) => !c.libraryMicro).map((c) => c.id) : null,
    concepts,
  };
}

if (Deno.args[0] === "--params" && Deno.args.length === 2) {
  console.log(JSON.stringify(params(Deno.args[1])));
} else {
  if (Deno.args.length && (Deno.args.length !== 1 || Deno.args[0] !== "--snapshot")) {
    throw new Error("Usage: audit.ts [--params COUNTRY | --snapshot]");
  }
  const snapshot: Snapshot | undefined = Deno.args.length ? JSON.parse(await new Response(Deno.stdin.readable).text()) : undefined;
  if (
    Deno.args.length && (!snapshot || !Number.isFinite(Date.parse(snapshot.at)) ||
      !snapshot.params.country || !snapshot.params.language || !snapshot.inventory || !snapshot.teaching)
  ) {
    throw new Error("Incomplete or invalid snapshot");
  }
  if (snapshot) {
    deepStrictEqual(snapshot.params, params(snapshot.params.country!), "Snapshot does not match the current French feed settings");
  }
  console.log(JSON.stringify(
    {
      status: "Evidence only. Launch checks remain open.",
      snapshot: snapshot ? supply(snapshot) : null,
      Q2: await teaching(snapshot?.teaching),
      pending: {
        G04: "Refresh history, exclusions across every source, rights and a timed withdrawal drill",
        Q1: "Lexicon licence and approved profile or caption-free level signal under the chosen policy",
        Q2: "Judged probes and proving items, live pack alignment and deployed lesson flows",
        Q3: "80% per writer type, independent 50-item key audit with at most one error, form attestation",
        Q4: "20 French voice round trips with word error rate at most 10%",
        Q5: "Public recognition benchmark and 40 synthetic lines",
        Q6: "Device playback, rights and taps on owned items, starter review and 48 green hourly French checks",
      },
    },
    null,
    2,
  ));
}
