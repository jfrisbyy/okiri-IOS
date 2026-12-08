// Questions viewers asked in comments. Another package (Listener / Publisher analytics) appends
// them to state/comments/<lang>.jsonl, one per line, shaped by contracts/comment-question.schema.json.
// This scout only reads that file. Questions become ideas that answer them in a reply video.
import fs from "node:fs";
import { resolvePath } from "../config.mjs";
import { mockFinds } from "./common.mjs";

const DEFAULTS = { type: "phrase", rights_tier: "original", audio: { third_party: "none", music: "none" } };

export default {
  name: "comments",
  network: false,
  async find(ctx) {
    const c = ctx.cfg.scouts.comments;
    const file = resolvePath(c.file, ctx.lang, ctx.marketingDir);
    if (!fs.existsSync(file)) {
      if (ctx.mode === "live") return [];
      return mockFinds(ctx, "comments", DEFAULTS, () => ({ published_at: new Date(ctx.now - 7_200_000).toISOString() })).slice(0, 2);
    }
    const sinceMs = ctx.now - ctx.cfg.trend_window_days * 86_400_000;
    const rows = fs.readFileSync(file, "utf8").split("\n").filter((l) => l.trim()).map((l) => JSON.parse(l));
    return rows
      .filter((q) => q.is_question !== false && (q.likes ?? 0) >= c.min_likes && Date.parse(q.at) >= sinceMs)
      .sort((a, b) => (b.likes ?? 0) - (a.likes ?? 0))
      .slice(0, ctx.cfg.scouts.per_scout_max)
      .map((q) => ({
        scout: "comments", lang: ctx.lang, type: "phrase", source_language: ctx.lang, key: `comment:${q.platform}:${q.id}`,
        source: { url: q.post_url ?? null, thumbnail: null, title: q.text_en ?? "Viewer question", outlet: q.platform, published_at: q.at, credit: null },
        signal: Math.min(1, 0.4 + Math.log10(1 + (q.likes ?? 0)) / 4), rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio,
        summary_en: q.text_en ?? null, comment_text: q.text,
      }));
  },
};
