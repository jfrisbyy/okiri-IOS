// The Instagram hashtag budget. A professional account can query at most 30 unique hashtags within a
// rolling 7-day window (Instagram Graph API, hashtag search). Once queried, a hashtag counts for 7
// days, and querying it again inside that window is free. This module is the only gate for hashtag
// queries: the adapter asks before every query and records every query, dry runs included, so the
// budget is exercised exactly as live.
//
// Rows live in the store log engage/hashtag-queries-<lang> (one Instagram account per language):
//   {at, lang, hashtag, call: "search" | "top_media" | "recent_media"}

const DAY = 86_400_000;

export function normTag(tag) {
  return String(tag ?? "").trim().replace(/^#/, "").toLowerCase();
}

export function logName(lang) {
  return `engage/hashtag-queries-${lang}`;
}

export class HashtagBudget {
  /** rows: the account's query log; cfg: engage.sources.instagram.budget */
  constructor({ lang, rows = [], cfg, now }) {
    this.lang = lang;
    this.cfg = cfg;
    this.now = now;
    this.since = now - cfg.window_days * DAY;
    this.rows = rows.filter((r) => Date.parse(r.at) > this.since);
    this.lastUsed = new Map();
    for (const r of this.rows) this.lastUsed.set(normTag(r.hashtag), Math.max(this.lastUsed.get(normTag(r.hashtag)) ?? 0, Date.parse(r.at)));
    this.pending = [];
  }

  /** The cap we hold ourselves to: the platform's 30 minus a spare. */
  get limit() {
    return Math.max(0, this.cfg.unique_hashtags - (this.cfg.keep_spare ?? 0));
  }

  /** Unique hashtags queried in the rolling window. */
  get used() {
    return new Set(this.lastUsed.keys());
  }

  inWindow(tag) {
    return this.lastUsed.has(normTag(tag));
  }

  canQuery(tag) {
    return this.inWindow(tag) || this.used.size < this.limit;
  }

  /** Records a query. Throws if it would break the budget: callers must ask canQuery first. */
  record(tag, call, at = this.now) {
    const t = normTag(tag);
    if (!this.canQuery(t)) throw new Error(`hashtag budget: #${t} would be unique hashtag ${this.used.size + 1} in ${this.cfg.window_days} days (limit ${this.limit})`);
    const row = { at: new Date(at).toISOString(), lang: this.lang, hashtag: t, call };
    this.rows.push(row);
    this.pending.push(row);
    this.lastUsed.set(t, at);
    return row;
  }

  /** Free first (already in the window), then new hashtags while the budget allows, least recently used first. */
  plan(candidates, perRun) {
    const tags = [...new Set(candidates.map(normTag).filter(Boolean))];
    const free = tags.filter((t) => this.inWindow(t));
    const fresh = tags.filter((t) => !this.inWindow(t));
    const out = [];
    const refused = [];
    let room = this.limit - this.used.size;
    for (const t of free) if (out.length < perRun) out.push(t);
    for (const t of fresh) {
      if (out.length >= perRun) break;
      if (room > 0) { out.push(t); room -= 1; } else refused.push(t);
    }
    return { hashtags: out, refused };
  }

  summary() {
    return { used: this.used.size, limit: this.limit, platform_limit: this.cfg.unique_hashtags, window_days: this.cfg.window_days };
  }
}

export async function loadBudget(store, lang, cfg, now) {
  return new HashtagBudget({ lang, rows: await store.readLog(logName(lang)), cfg, now });
}

export async function saveBudget(store, budget) {
  if (budget.pending.length) await store.append(logName(budget.lang), budget.pending);
  budget.pending = [];
}
