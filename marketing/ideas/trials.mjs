// The trial-Reels plan (plan section 11): Instagram trial Reels, shown to non-followers only, are
// the format lab. Each day the top ideas of each account's order get 2-3 variants that differ in
// one or two dimensions (hook, cut, format, ending: loop vs question). Variants share one narration
// track, so the extra voice cost is small.
//
// Which dimension values to try comes from trial-stats: a Beta(win, loss) count per value, updated
// from each idea's winning variant. The control uses the best-known values; challengers change one
// dimension to the runner-up, or to a random value with probability `explore`.

import { shortHash } from "./card.mjs";

export function emptyStats(cfg) {
  const dims = {};
  for (const [dim, values] of Object.entries(cfg.trial.dimensions)) {
    dims[dim] = Object.fromEntries(values.map((v) => [v, { a: 1, b: 1 }]));
  }
  return { version: 1, ideas: 0, dims };
}

function mean(c) {
  return c.a / (c.a + c.b);
}

/** Values of a dimension, best posterior mean first (config order breaks ties). */
export function ranked(stats, dim, cfg) {
  const values = cfg.trial.dimensions[dim];
  return values
    .map((v, i) => ({ v, m: mean(stats.dims[dim]?.[v] ?? { a: 1, b: 1 }), i }))
    .sort((x, y) => y.m - x.m || x.i - y.i)
    .map((x) => x.v);
}

function rand01(...parts) {
  return parseInt(shortHash(parts.join("|")).slice(0, 8), 16) / 0xffffffff;
}

function challenger(stats, dim, control, cfg, seed) {
  const others = ranked(stats, dim, cfg).filter((v) => v !== control);
  if (!others.length) return control;
  if (rand01(seed, dim, "explore") < cfg.trial.explore) return others[Math.floor(rand01(seed, dim, "pick") * others.length)];
  return others[0];
}

/** Variants for one idea. `n` is 2 or 3. Only variant A carries the idea's reviewed hook line. */
export function variantsFor(entry, stats, cfg, n, day) {
  const control = Object.fromEntries(Object.keys(cfg.trial.dimensions).map((d) => [d, ranked(stats, d, cfg)[0]]));
  const seed = `${entry.idea_id}|${day}`;
  const plans = [{ label: "A", changes: [], dims: { ...control } }];
  plans.push({ label: "B", changes: ["hook"], dims: { ...control, hook: challenger(stats, "hook", control.hook, cfg, seed) } });
  if (n >= 3) {
    const flip = rand01(seed, "c-dim") < 0.5 ? "ending" : "format";
    const second = flip === "ending" ? "cut" : "ending";
    plans.push({
      label: "C",
      changes: [flip, second],
      dims: { ...control, [flip]: challenger(stats, flip, control[flip], cfg, seed), [second]: challenger(stats, second, control[second], cfg, `${seed}|2`) },
    });
  }
  return plans.map((p, i) => ({
    variant_id: `${entry.idea_id}-v${i + 1}`,
    label: p.label,
    changes: p.changes,
    dims: p.dims,
    hook_line: p.changes.includes("hook") ? null : entry.card.hook_line,
    hook_brief: p.changes.includes("hook") ? `Write a ${p.dims.hook.replace("_", " ")} hook for the same teaching moment; it goes through the two-review language check before render.` : null,
    narration: "shared",
    channel: "instagram_trial",
  }));
}

/** Adds `trial` plans to the order's ideas, per language, in place. */
export function planTrials(order, stats, cfg, day) {
  const s = stats ?? emptyStats(cfg);
  for (const lang of Object.values(order.languages)) {
    const chosen = lang.ideas.slice(0, cfg.trial.ideas_per_day);
    const top = Math.ceil(chosen.length * cfg.trial.top_share);
    chosen.forEach((entry, i) => {
      const n = i < top ? cfg.trial.variants_top : cfg.trial.variants_other;
      entry.trial = { variants: variantsFor(entry, s, cfg, n, day) };
    });
  }
  return order;
}

/** results: one array per idea of {dims, label}. The best label wins that idea. */
export function updateTrialStats(stats, results, cfg) {
  const s = stats ? structuredClone(stats) : emptyStats(cfg);
  for (const [dim, values] of Object.entries(cfg.trial.dimensions)) {
    s.dims[dim] ??= {};
    for (const v of values) s.dims[dim][v] ??= { a: 1, b: 1 };
  }
  for (const variants of results) {
    if (variants.length < 2) continue;
    const best = variants.reduce((x, y) => (y.label > x.label ? y : x));
    s.ideas += 1;
    for (const dim of Object.keys(cfg.trial.dimensions)) {
      const win = best.dims[dim];
      const losers = new Set(variants.filter((v) => v !== best && v.dims[dim] !== win).map((v) => v.dims[dim]));
      if (losers.size === 0) continue; // this dimension was not tested on this idea
      s.dims[dim][win].a += 1;
      for (const l of losers) s.dims[dim][l].b += 1;
    }
  }
  return s;
}
