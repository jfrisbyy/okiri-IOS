// The editorial taste model: an online logistic regression over one-hot card features, trained
// with AdaGrad (each feature's step shrinks as it collects evidence, so the weights settle).
// It learns from the owner's board actions (post / star / skip) and from how posts perform.
// Explainable: every feature's weight is its additive log-odds contribution, and the board shows
// the top contributions of each card.
//
// predicted_score (0-100) blends the model with the scout's own popularity signal. While the model
// has little data the signal dominates: alpha = n / (n + prior_strength).

export function hookShape(hook) {
  const h = String(hook ?? "");
  if (/\?\s*$|\?\*\*/.test(h) || h.includes("?")) return "question";
  if (/\d/.test(h)) return "number";
  return "plain";
}

export function signalBin(signal, bins) {
  if (signal < bins[0]) return "low";
  if (signal < bins[1]) return "mid";
  return "high";
}

/** One-hot feature names for a card. Language-neutral: the language code is just a value. */
export function featurize(card, tasteCfg) {
  return [
    "bias",
    `type:${card.type}`,
    `scout:${card.scout}`,
    `dir:${card.source_language === "en" && card.lang !== "en" ? "en_source" : "target"}`,
    `fresh:${card.freshness}`,
    `rights:${card.rights_tier}`,
    `sensitive:${card.sensitivity?.length ? "yes" : "no"}`,
    `promotable:${card.promotable ? "yes" : "no"}`,
    `hook:${hookShape(card.hook_line)}`,
    `signal:${signalBin(card.signal ?? 0.5, tasteCfg.signal_bins)}`,
    `lang:${card.lang}`,
  ];
}

const sigmoid = (z) => 1 / (1 + Math.exp(-z));

export class TasteModel {
  constructor(tasteCfg, state = null) {
    this.cfg = tasteCfg;
    this.w = { ...(state?.weights ?? {}) };
    this.g2 = { ...(state?.grad_sq ?? {}) };
    this.n = state?.n ?? 0;
    this.nPerf = state?.n_perf ?? 0;
    this.updatedAt = state?.updated_at ?? null;
  }

  logit(features) {
    let z = 0;
    for (const f of features) z += this.w[f] ?? 0;
    return z;
  }

  predictFeatures(features) {
    return sigmoid(this.logit(features));
  }

  predict(card) {
    return this.predictFeatures(featurize(card, this.cfg));
  }

  /** One AdaGrad step on the log-loss with a soft label in [0,1]. */
  update(features, label, weight = 1, at = null) {
    const p = this.predictFeatures(features);
    const g = (label - p) * weight;
    const lr = this.cfg.learning_rate;
    for (const f of features) {
      const w = this.w[f] ?? 0;
      const grad = g - (f === "bias" ? 0 : this.cfg.l2 * w);
      this.g2[f] = (this.g2[f] ?? 0) + grad * grad;
      this.w[f] = w + (lr * grad) / Math.sqrt(1e-6 + this.g2[f]);
    }
    if (at) this.updatedAt = at;
    return p;
  }

  learnPick(card, action, at = null) {
    const label = this.cfg.labels[action];
    if (label == null) return null;
    this.n += 1;
    return this.update(card.features ?? featurize(card, this.cfg), label, this.cfg.pick_weight, at);
  }

  learnPerformance(features, label, at = null) {
    this.n += 1;
    this.nPerf += 1;
    return this.update(features, label, this.cfg.perf_weight, at);
  }

  alpha() {
    return this.n / (this.n + this.cfg.prior_strength);
  }

  /** Top contributions, largest absolute first. */
  explain(card, k = 4) {
    return featurize(card, this.cfg)
      .filter((f) => f !== "bias")
      .map((f) => ({ feature: f, weight: round3(this.w[f] ?? 0) }))
      .filter((e) => e.weight !== 0)
      .sort((a, b) => Math.abs(b.weight) - Math.abs(a.weight))
      .slice(0, k);
  }

  score(card) {
    const p = this.predict(card);
    const a = this.alpha();
    const s = a * p + (1 - a) * (card.signal ?? 0.5);
    return { score: Math.round(100 * s), p_owner: round3(p), alpha: round3(a), explain: this.explain(card) };
  }

  toJSON() {
    const weights = {};
    const gradSq = {};
    for (const k of Object.keys(this.w).sort()) {
      if (Math.abs(this.w[k]) < 1e-6) continue;
      weights[k] = round3(this.w[k], 5);
      gradSq[k] = round3(this.g2[k] ?? 0, 4);
    }
    return { version: 1, n: this.n, n_perf: this.nPerf, updated_at: this.updatedAt, weights, grad_sq: gradSq };
  }
}

function round3(x, d = 3) {
  const m = 10 ** d;
  return Math.round(x * m) / m;
}

/** Scores cards in place with the model. */
export function scoreCards(cards, model) {
  for (const c of cards) {
    const s = model.score(c);
    c.predicted_score = s.score;
    c.score_explain = s.explain;
  }
  return cards;
}

// ---- performance → soft label ----

const RATE_KEYS = ["completion_rate", "share_rate", "save_rate", "follow_rate"];

export function rates(metrics) {
  const views = Math.max(1, Number(metrics.views) || 0);
  return {
    completion_rate: Number(metrics.completion_rate ?? 0),
    share_rate: (Number(metrics.shares) || 0) / views,
    save_rate: (Number(metrics.saves) || 0) / views,
    follow_rate: (Number(metrics.follows) || 0) / views,
  };
}

function percentile(sorted, x) {
  if (sorted.length === 0) return 0.5;
  let below = 0;
  let equal = 0;
  for (const v of sorted) {
    if (v < x) below += 1;
    else if (v === x) equal += 1;
  }
  return (below + 0.5 * equal) / sorted.length;
}

/**
 * Label in [0,1]: weighted mean of each rate's percentile against the language's recent posts.
 * `baseline` is {rate: [recent values]} and is updated in place (window = tasteCfg.baseline_window).
 */
export function performanceLabel(metrics, baseline, tasteCfg) {
  const r = rates(metrics);
  let sum = 0;
  let wsum = 0;
  for (const k of RATE_KEYS) {
    const w = tasteCfg.engagement_weights[k] ?? 0;
    if (!w) continue;
    const hist = (baseline[k] ?? []).slice().sort((a, b) => a - b);
    sum += w * percentile(hist, r[k]);
    wsum += w;
    baseline[k] = [...(baseline[k] ?? []), r[k]].slice(-tasteCfg.baseline_window);
  }
  return wsum ? sum / wsum : 0.5;
}
