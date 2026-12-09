import { availabilityParams, headerCountry } from "./availability.ts";
import type { Config } from "./config.ts";
import { CHANNEL_REF } from "./follows.ts";
import { languageConfig } from "./languages.ts";
import { adminClient } from "./runtime.ts";
import type { CatalogueRecord, CatalogueSelector, CatalogueSnapshot } from "./typed_search.ts";

/** The pinned public pool can serve eligible videos and the channels they explicitly name. */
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
  if ("query" in selector && selector.query.kind !== "text") return null;
  if (
    "target" in selector && selector.target.kind !== "video" &&
    !(selector.target.kind === "source" && selector.target.source.kind === "video")
  ) return null;

  const country = headerCountry(request.headers, cfg.availability);
  // Without a country, only unrestricted videos can be considered available here.
  const db = connect();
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
  }).eq("visibility", "all").eq("privacy_status", "public").not("made_for_kids", "is", true);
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
    .order("id").limit(Math.min(50, cfg.search.poolLimit)).abortSignal(signal);
  if (error) throw new Error("Public catalogue lookup failed");
  if (!data?.length) return { tags: [], records: [] };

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
    const eligibility = { language, visibility: { kind: "personal" }, rights: "allowed", availability: "available", topicIds: [] } as const;
    records.push({ ...eligibility, title: row.title, target: { kind: "video", id: row.id } });
    if (row.channel_id && row.channel_title && CHANNEL_REF.test(row.channel_id)) {
      records.push({
        ...eligibility,
        title: row.channel_title,
        target: { kind: "source", source: { kind: "video", id: row.channel_id } },
      });
    }
  }
  return { tags: [], records };
}
