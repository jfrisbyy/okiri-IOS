import { availabilityParams, headerCountry } from "./availability.ts";
import { type Config, NEWS_QUALITY_CONFIG, OFFICIAL_CONFIG } from "./config.ts";
import { CHANNEL_REF, OUTLET_REF } from "./follows.ts";
import { languageConfig } from "./languages.ts";
import { adminClient, type Db } from "./runtime.ts";
import type { CatalogueRecord, CatalogueSelector, CatalogueSnapshot } from "./typed_search.ts";

const OFFICIAL_REFS = new Set(Object.values(OFFICIAL_CONFIG.accounts).map(({ followRef }) => followRef));
const ORIGINAL_ID = /^[a-f0-9]{8}(?:-[a-f0-9]{4}){3}-[a-f0-9]{12}$/i;

/** Read public, current pool videos and approved publishers' eligible news metadata. */
export async function publicTypedCatalogue(
  request: Request,
  language: string,
  selector: CatalogueSelector,
  cfg: Config,
  signal: AbortSignal,
  connect = adminClient,
): Promise<CatalogueSnapshot | null> {
  const targetLanguage = languageConfig(cfg, language);
  if (!targetLanguage) return null;
  const limit = Math.min(50, cfg.search.poolLimit);
  const video = (db: Db) => publicVideoRecords(db, request, language, selector, targetLanguage, cfg, limit, signal);
  const publisher = (db: Db) => publicPublisherRecords(db, language, selector, cfg, limit, signal);
  if ("query" in selector) {
    if (selector.query.kind !== "text") return null;
    const db = connect();
    const results = await Promise.allSettled([video(db), publisher(db)]);
    const records = results.flatMap((result) => result.status === "fulfilled" ? result.value : []);
    if (records.length === 0 && results.some((result) => result.status === "rejected")) {
      throw new Error("Public catalogue lookup incomplete");
    }
    return { tags: [], records };
  }
  const { target } = selector;
  if (target.kind === "video" || (target.kind === "source" && target.source.kind === "video")) {
    return { tags: [], records: await video(connect()) };
  }
  if (target.kind === "publisherItem" || (target.kind === "source" && target.source.kind === "news")) {
    return { tags: [], records: await publisher(connect()) };
  }
  return null;
}

function publicRecord(language: string, title: string, target: CatalogueRecord["target"]): CatalogueRecord {
  return { language, title, target, visibility: { kind: "personal" }, rights: "allowed", availability: "available", topicIds: [] };
}

async function publicVideoRecords(
  db: Db,
  request: Request,
  language: string,
  selector: CatalogueSelector,
  targetLanguage: NonNullable<ReturnType<typeof languageConfig>>,
  cfg: Config,
  limit: number,
  signal: AbortSignal,
): Promise<CatalogueRecord[]> {
  const country = headerCountry(request.headers, cfg.availability);
  // Without a country, only unrestricted videos can be considered available here.
  let eligible = db.rpc("feed_v2_eligible", {
    p: {
      language,
      kinds: ["short", "clip"],
      bandLo: 1,
      bandHi: 6,
      allowedVarieties: targetLanguage.allowedVarieties,
      metadataDays: cfg.feedV2.metadataMaxAgeDays,
      ...availabilityParams(country, cfg.availability),
    },
  }).eq("visibility", "all").eq("privacy_status", "public").not("made_for_kids", "is", true)
    .eq("pool_role", "target").eq("is_embeddable", true).eq("is_age_restricted", false);
  if (country === null) eligible = eligible.is("region_allowed", null).is("region_blocked", null);
  if ("query" in selector) {
    // The typed parser strips SQL LIKE wildcards and PostgREST filter delimiters from text.
    const pattern = `*${selector.query.value}*`;
    eligible = eligible.or(`title.ilike.${pattern},channel_title.ilike.${pattern}`);
  } else if (selector.target.kind === "video") {
    eligible = eligible.eq("id", selector.target.id);
  } else if (selector.target.kind === "source") {
    eligible = eligible.eq("channel_id", selector.target.source.id);
  }

  const { data, error } = await eligible.select(
    "id,title,channel_id,channel_title,visibility,privacy_status,made_for_kids,region_allowed,region_blocked,published_at",
  ).order("published_at", { ascending: false, nullsFirst: false })
    .order("id").limit(limit).abortSignal(signal);
  if (error) throw new Error("Public catalogue lookup failed");
  if (!data?.length) return [];

  const channelIds = [...new Set(data.map((row) => row.channel_id).filter((id): id is string => typeof id === "string"))];
  // These reads are limited to the returned pool rows. The pool availability RPC checks
  // reports and regions, while rejection and channel curation can change independently.
  const [rejectedVideos, rejectedChannels] = await Promise.all([
    db.from("rejected_videos").select("id").in("id", data.map((row) => row.id)).abortSignal(signal),
    channelIds.length
      ? db.from("channels").select("id").eq("status", "rejected").in("id", channelIds).abortSignal(signal)
      : { data: [], error: null },
  ]);
  if (rejectedVideos.error || rejectedChannels.error) throw new Error("Public catalogue exclusion lookup failed");
  const blockedVideos = new Set(rejectedVideos.data?.map(({ id }) => id));
  const blockedChannels = new Set(rejectedChannels.data?.map(({ id }) => id));
  const records: CatalogueRecord[] = [];
  for (const row of data) {
    if (blockedVideos.has(row.id) || blockedChannels.has(row.channel_id)) continue;
    records.push(publicRecord(language, row.title, { kind: "video", id: row.id }));
    if (row.channel_id && row.channel_title && CHANNEL_REF.test(row.channel_id)) {
      records.push(publicRecord(language, row.channel_title, { kind: "source", source: { kind: "video", id: row.channel_id } }));
    }
  }
  return records;
}

function publisherDomain(id: string): boolean {
  return OUTLET_REF.test(id) && id.includes(".") && !OFFICIAL_REFS.has(id);
}

async function publicPublisherRecords(
  db: Db,
  language: string,
  selector: CatalogueSelector,
  cfg: Config,
  limit: number,
  signal: AbortSignal,
): Promise<CatalogueRecord[]> {
  // Only shared news metadata is selected. The existing publisher approval and block switches
  // and the news quality verdict apply at search, preview and open.
  const configuredApprovals = [...new Set(cfg.security.newsOutlets.allowedDomains)].filter(publisherDomain);
  const configuredBlocks = NEWS_QUALITY_CONFIG.outlets.blockedDomains.filter(publisherDomain);
  const approvedSources = () => {
    let sources = db.from("news_sources").select("id,name").eq("blocked", false);
    sources = configuredApprovals.length
      ? sources.or(`approved.is.true,id.in.(${configuredApprovals.join(",")})`)
      : sources.eq("approved", true);
    if (configuredBlocks.length) sources = sources.not("id", "in", `(${configuredBlocks.join(",")})`);
    return sources;
  };
  type PublisherRow = { id: string; headline: string; outlet_id: string; outlet_name: string; target_versions?: { headline: string }[] };
  const columns = "id,headline,outlet_id,outlet_name:provenance->>outletName";
  const now = new Date().toISOString();
  const eligible = (select: string) =>
    db.from("originals").select<string, PublisherRow>(select).eq("kind", "news").eq("quality_ok", true)
      .not("outlet_id", "is", null).neq("provenance->>outletName", "").like("provenance->>url", "https://%")
      .or(`expires_at.is.null,expires_at.gt.${now}`).or(`published_at.is.null,published_at.lte.${now}`);
  let authored = eligible(columns).eq("language", language);
  const translated = () =>
    eligible(`${columns},target_versions:original_level_versions!inner(headline,level)`)
      .neq("language", language).eq("target_versions.language", language).eq("target_versions.status", "ready")
      .neq("target_versions.headline", "").neq("target_versions.paragraphs", "[]")
      .order("level", { referencedTable: "target_versions" });
  const read = (query: ReturnType<typeof eligible>) =>
    query.order("published_at", { ascending: false, nullsFirst: false }).order("id").limit(limit).abortSignal(signal);
  const translatedQueries = [];
  if ("query" in selector) {
    const pattern = `*${selector.query.value}*`;
    const { data, error } = await approvedSources().ilike("name", pattern).order("id").limit(limit).abortSignal(signal);
    if (error) throw new Error("Publisher name lookup failed");
    const ids = (data ?? []).map(({ id }) => id).filter(publisherDomain);
    authored = ids.length ? authored.or(`headline.ilike.${pattern},outlet_id.in.(${ids.join(",")})`) : authored.ilike("headline", pattern);
    translatedQueries.push(translated().ilike("target_versions.headline", pattern));
    if (ids.length) translatedQueries.push(translated().in("outlet_id", ids));
  } else if (selector.target.kind === "publisherItem") {
    if (!ORIGINAL_ID.test(selector.target.id)) return [];
    authored = authored.eq("id", selector.target.id);
    translatedQueries.push(translated().eq("id", selector.target.id));
  } else if (selector.target.kind === "source" && selector.target.source.kind === "news") {
    const { id } = selector.target.source;
    if (!publisherDomain(id)) return [];
    authored = authored.eq("outlet_id", id);
    translatedQueries.push(translated().eq("outlet_id", id));
  }

  const results = await Promise.all([authored, ...translatedQueries].map(read));
  if (results.some(({ error }) => error)) throw new Error("Publisher item lookup failed");
  const rows = new Map<string, PublisherRow>();
  for (const { data } of results) {
    for (const row of data ?? []) {
      // A title match takes precedence over a second occurrence from the outlet-name match.
      if (!rows.has(row.id)) rows.set(row.id, row);
    }
  }
  if (rows.size === 0) return [];
  const { data: sources, error: sourceError } = await approvedSources().in("id", [
    ...new Set([...rows.values()].map(({ outlet_id }) => outlet_id)),
  ])
    .abortSignal(signal);
  if (sourceError) throw new Error("Publisher approval lookup failed");
  const names = new Map((sources ?? []).map(({ id, name }) => [id, name]));
  const records: CatalogueRecord[] = [];
  for (const { id, headline, outlet_id: outlet, outlet_name: credit, target_versions: versions } of rows.values()) {
    const name = names.get(outlet);
    const title = versions ? versions.find(({ headline }) => headline.trim())?.headline : headline;
    if (!name || !title || !credit?.trim() || !publisherDomain(outlet)) continue;
    records.push(publicRecord(language, title, { kind: "publisherItem", id }));
    records.push(publicRecord(language, name, { kind: "source", source: { kind: "news", id: outlet } }));
  }
  return records;
}
