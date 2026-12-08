// Learning for the engagement digest, on the idea board's taste model (ideas/taste.mjs, config
// ideas.taste: AdaGrad logistic regression over one-hot features, explainable weights). Two models,
// each with its own weights in the engage store, because comment targets are not video ideas and a
// shared bias would skew the idea board:
//   engage/taste-targets   which posts are worth a comment   (posted 1, picked 0.75, skipped 0)
//   engage/taste-options   which drafted styles the owner picks (picked 1, edited pick edit_label,
//                          the other options of that post 0 at a lower weight, a skip 0 at skip weight)
// Attribution (profile visits / follows credited to a comment) trains both, once per target and source.

import { TasteModel } from "../ideas/taste.mjs";
import { charCount, emojiCount } from "./text.mjs";

export const TARGET_DOC = "engage/taste-targets";
export const OPTION_DOC = "engage/taste-options";

export async function loadModels(store, tasteCfg) {
  return {
    targets: new TasteModel(tasteCfg, await store.getDoc(TARGET_DOC)),
    options: new TasteModel(tasteCfg, await store.getDoc(OPTION_DOC)),
  };
}

export async function saveModels(store, models) {
  await store.setDoc(TARGET_DOC, models.targets.toJSON());
  await store.setDoc(OPTION_DOC, models.options.toJSON());
}

export function optionFeatures(o, target, slot) {
  const n = charCount(o.text);
  return [
    "bias", `style:${String(o.style ?? "none").toLowerCase()}`, `olang:${o.lang}`, `len:${n <= 50 ? "short" : n <= 100 ? "mid" : "long"}`,
    `emoji:${emojiCount(o.text) ? "yes" : "no"}`, `category:${target.category}`, `platform:${target.platform}`, `slot:${slot}`,
  ];
}

/** Model probability blended toward 0.5 while the option model has little data. */
export function scoreOption(model, features) {
  const a = model.alpha();
  return Math.round(100 * (a * model.predictFeatures(features) + (1 - a) * 0.5));
}

function step(model, features, label, weight, at) {
  model.n += 1;
  model.update(features, label, weight, at);
}

/** Teaches the models one decision. `already` lists the actions learned before for this target. */
export function learnDecision(models, { target, decision, already = [], cfg, tasteCfg, at }) {
  const t = cfg.taste;
  const done = [];
  const action = decision.action;
  const label = { posted: t.target_labels.posted, pick: t.target_labels.picked, skip: t.target_labels.skipped }[action];
  if (label == null || already.includes(action)) return done;
  step(models.targets, target.features, label, tasteCfg.pick_weight, at);
  done.push(action);
  const optionsTaught = already.includes("pick") || already.includes("posted");
  if (action === "skip") {
    for (const o of target.options) step(models.options, o.features, t.unpicked_option_label, t.skip_option_weight, at);
  } else if (!optionsTaught) {
    for (const o of target.options) {
      if (o.id === decision.option_id) step(models.options, o.features, decision.edited ? t.edit_label : 1, 1, at);
      else step(models.options, o.features, t.unpicked_option_label, t.unpicked_option_weight, at);
    }
  }
  return done;
}

function percentile(sorted, x) {
  if (!sorted.length) return 0.5;
  let below = 0;
  let equal = 0;
  for (const v of sorted) { if (v < x) below += 1; else if (v === x) equal += 1; }
  return (below + 0.5 * equal) / sorted.length;
}

/** Soft label from attributed follows / profile visits, ranked against the account's recent values. */
export function attributionLabel(rec, baseline, acfg) {
  const w = acfg.weights;
  const value = (Number(rec.follows) || 0) * w.follows + (Number(rec.profile_visits) || 0) * w.profile_visits;
  const label = percentile([...baseline].sort((a, b) => a - b), value);
  baseline.push(value);
  while (baseline.length > acfg.baseline_window) baseline.shift();
  return { label, value };
}

export function learnAttribution(models, { row, label, cfg, at }) {
  models.targets.n += 1;
  models.targets.nPerf += 1;
  models.targets.update(row.target_features, label, cfg.taste.attribution_weight, at);
  if (row.option_features) step(models.options, row.option_features, label, cfg.taste.attribution_weight, at);
}
