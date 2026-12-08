// Idea cards: the unit the board, backlog, auto-fill, taste model and Studio hand-off share.
// Shape: marketing/contracts/idea-card.schema.json. This file builds a card from a scout's find
// and a reviewed pitch, and owns the rules for expiry, rights, promotability and sensitivity.

import crypto from "node:crypto";

export const TYPES = ["viral", "news", "story", "phrase", "song", "understand", "dub", "sports", "pronunciation", "rhyme"];
export const SCOUTS = ["viral", "news", "discover", "dubs", "sports", "pronunciation", "frequency", "calendar", "comments", "rhymes"];
export const FRESHNESS = ["news", "trend", "evergreen"];
export const STATUSES = ["new", "boarded", "picked", "starred", "skipped", "kept", "ordered", "posted", "expired"];
export const AUDIO_THIRD_PARTY = ["none", "speech", "music"];
export const AUDIO_MUSIC = ["none", "cleared", "copyrighted"];

const HOUR = 3_600_000;

export function shortHash(s) {
  return crypto.createHash("sha1").update(s).digest("hex").slice(0, 10);
}

/** Normalised URL used for de-duplication: lower-case host, no fragment, no tracking params. */
export function normaliseUrl(url) {
  try {
    const u = new URL(url);
    u.hash = "";
    for (const k of [...u.searchParams.keys()]) if (/^(utm_|fbclid|gclid|si$|feature$)/i.test(k)) u.searchParams.delete(k);
    return `${u.protocol}//${u.host.toLowerCase().replace(/^www\./, "")}${u.pathname.replace(/\/$/, "")}${u.search}`;
  } catch {
    return String(url ?? "").trim().toLowerCase();
  }
}

export function dedupeKey(find) {
  if (find.key) return `${find.lang}|${find.key}`;
  return `${find.lang}|${find.source_language ?? find.lang}|${normaliseUrl(find.source?.url ?? "")}`;
}

export function freshnessOf(find, cfg, now) {
  if (find.scout === "news" || find.type === "news") return "news";
  if (find.freshness && FRESHNESS.includes(find.freshness)) return find.freshness === "evergreen" && find.expires_at ? "trend" : find.freshness;
  if (find.expires_at) return "trend";
  const published = find.source?.published_at ? Date.parse(find.source.published_at) : NaN;
  if (Number.isFinite(published) && now - published <= cfg.trend_window_days * 24 * HOUR && ["viral", "comments", "sports"].includes(find.scout)) {
    return "trend";
  }
  return "evergreen";
}

export function expiryOf(freshness, find, cfg, now) {
  const hours = cfg.expiry_hours[freshness];
  let exp = null;
  if (hours != null) {
    const anchor = freshness === "news" && find.source?.published_at ? Date.parse(find.source.published_at) : now;
    exp = (Number.isFinite(anchor) ? anchor : now) + hours * HOUR;
  }
  if (find.expires_at) {
    const own = Date.parse(find.expires_at);
    if (Number.isFinite(own)) exp = exp == null ? own : Math.min(exp, own);
  }
  return exp == null ? null : new Date(exp).toISOString();
}

export function isPromotable(rightsTier, audio, cfg) {
  return cfg.rights.promotable_tiers.includes(rightsTier) && (audio?.third_party ?? "none") === "none" && (audio?.music ?? "none") !== "copyrighted";
}

/** Keyword flags from English text only, plus whatever the pitcher flagged. */
export function sensitivityFlags(englishText, pitchFlags, cfg) {
  const flags = new Set();
  const text = ` ${String(englishText ?? "").toLowerCase()} `;
  for (const [flag, words] of Object.entries(cfg.sensitivity.keywords)) {
    for (const w of words) {
      const re = new RegExp(`[^a-z]${w.toLowerCase().replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}[^a-z]`);
      if (re.test(text)) {
        flags.add(flag);
        break;
      }
    }
  }
  for (const f of pitchFlags ?? []) if (cfg.sensitivity.flags.includes(f)) flags.add(f);
  return [...flags].sort();
}

export function isExpired(card, at) {
  return card.expires_at != null && Date.parse(card.expires_at) <= at;
}

/** Low risk = rights tier allowed for auto-fill and no sensitivity flags. */
export function isLowRisk(card, cfg) {
  return cfg.autofill.low_risk_rights_tiers.includes(card.rights_tier) && card.sensitivity.length === 0;
}

/** Never auto-filled: news (type or freshness) and anything sensitive. */
export function autofillAllowed(card, cfg) {
  if (cfg.autofill.never_types.includes(card.type)) return false;
  if (cfg.autofill.never_freshness.includes(card.freshness)) return false;
  return card.sensitivity.length === 0;
}

/**
 * Builds a card from a find (scout output) and a pitch that passed the two-review language check.
 * `check` is the language-check record ({status, reviews, ref?}).
 */
export function buildCard(find, pitch, check, cfg, now = Date.now()) {
  const key = dedupeKey(find);
  const freshness = freshnessOf(find, cfg, now);
  const audio = {
    third_party: AUDIO_THIRD_PARTY.includes(find.audio?.third_party) ? find.audio.third_party : "none",
    music: AUDIO_MUSIC.includes(find.audio?.music) ? find.audio.music : "none",
  };
  const rights = cfg.rights.tiers.includes(find.rights_tier) ? find.rights_tier : cfg.rights.tiers.at(-1);
  const englishText = [pitch.summary_en, find.summary_en, find.source_language === "en" ? find.source?.title : ""].filter(Boolean).join(" \n ");
  const card = {
    id: `${find.lang}-${find.scout}-${shortHash(key)}`,
    lang: find.lang,
    type: find.type,
    scout: find.scout,
    source_language: find.source_language ?? find.lang,
    source: {
      url: find.source?.url ?? null,
      thumbnail: find.source?.thumbnail ?? null,
      title: find.source?.title ?? null,
      outlet: find.source?.outlet ?? null,
      published_at: find.source?.published_at ?? null,
      credit: find.source?.credit ?? null,
    },
    teaching_moment: pitch.teaching_moment,
    hook_line: pitch.hook_line,
    summary_en: pitch.summary_en ?? find.summary_en ?? null,
    rights_tier: rights,
    audio,
    promotable: isPromotable(rights, audio, cfg),
    // the pitcher's flags plus the scout's own (e.g. a rhyme whose origin is violent: ideas/data/rhymes)
    sensitivity: sensitivityFlags(englishText, [...(pitch.sensitivity ?? []), ...(find.flags ?? [])], cfg),
    freshness,
    found_at: new Date(now).toISOString(),
    expires_at: expiryOf(freshness, find, cfg, now),
    signal: clamp01(find.signal ?? 0.5),
    predicted_score: null,
    score_explain: [],
    language_check: check,
    status: "new",
    status_at: new Date(now).toISOString(),
    dedupe_key: key,
  };
  if (find.mock) card.mock = true;
  return card;
}

export function clamp01(x) {
  const n = Number(x);
  return Number.isFinite(n) ? Math.min(1, Math.max(0, n)) : 0.5;
}

/** Light structural validation against the contract (no dependency on a schema library). */
export function validateCard(card, cfg) {
  const errors = [];
  const req = (cond, msg) => { if (!cond) errors.push(msg); };
  req(typeof card.id === "string" && card.id.length > 0, "id");
  req(/^[a-z]{2,3}(-[A-Za-z]+)?$/.test(card.lang ?? ""), "lang");
  req(TYPES.includes(card.type), `type ${card.type}`);
  req(SCOUTS.includes(card.scout), `scout ${card.scout}`);
  req(typeof card.teaching_moment === "string" && card.teaching_moment.length > 0, "teaching_moment");
  req(typeof card.hook_line === "string" && card.hook_line.length > 0, "hook_line");
  req(card.source && "url" in card.source && "thumbnail" in card.source, "source preview");
  req(cfg.rights.tiers.includes(card.rights_tier), "rights_tier");
  req(Array.isArray(card.sensitivity), "sensitivity");
  req(typeof card.promotable === "boolean", "promotable");
  req(FRESHNESS.includes(card.freshness), "freshness");
  req(card.freshness === "evergreen" ? card.expires_at === null : typeof card.expires_at === "string", "expires_at vs freshness");
  req(card.predicted_score === null || (card.predicted_score >= 0 && card.predicted_score <= 100), "predicted_score");
  req(STATUSES.includes(card.status), "status");
  req(["reviewed", "passed"].includes(card.language_check?.status), "language_check must be reviewed or passed");
  return errors;
}
