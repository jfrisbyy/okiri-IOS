// The brand voice per account: config/voice/_default.json merged with config/voice/<lang>.json
// (contracts/engage-voice.schema.json). Owner-editable and marked DRAFT until the owner signs it off.
// Merge rule: a language's fields replace the default's, except banned_phrases (union) and examples
// (the default's are added only when the language sets inherit_examples).

import fs from "node:fs";
import path from "node:path";
import { check, loadContract } from "../ideas/schema.mjs";

function readJson(f) {
  return JSON.parse(fs.readFileSync(f, "utf8"));
}

export function validateVoice(v, where = "voice") {
  return check(loadContract("engage-voice.schema.json"), v, where);
}

/** The merged persona for one language. Throws on a config that breaks the contract. */
export function loadVoice(dir, lang) {
  const defFile = path.join(dir, "_default.json");
  if (!fs.existsSync(defFile)) throw new Error(`no ${defFile}: the default brand voice is required`);
  const def = readJson(defFile);
  const errs = validateVoice(def, "_default.json");
  if (errs.length) throw new Error(`config/voice/_default.json: ${errs.slice(0, 3).join("; ")}`);
  const own = fs.existsSync(path.join(dir, `${lang}.json`)) ? readJson(path.join(dir, `${lang}.json`)) : null;
  if (own) {
    const e = validateVoice(own, `${lang}.json`);
    if (e.length) throw new Error(`config/voice/${lang}.json: ${e.slice(0, 3).join("; ")}`);
  }
  return mergeVoice(def, own, lang);
}

export function mergeVoice(def, own, lang) {
  const v = { ...structuredClone(def), ...(own ? structuredClone(own) : {}) };
  v.lang = lang;
  v.inherited_default = !own;
  v.persona = { ...(def.persona ?? {}), ...(own?.persona ?? {}) };
  v.by_category = { ...(def.by_category ?? {}), ...(own?.by_category ?? {}) };
  v.emoji = { ...(def.emoji ?? {}), ...(own?.emoji ?? {}) };
  v.banned_phrases = [...new Set([...(def.banned_phrases ?? []), ...(own?.banned_phrases ?? [])])];
  const ownEx = own?.examples ?? null;
  v.examples = ownEx == null ? [...(def.examples ?? [])] : own.inherit_examples ? [...ownEx, ...(def.examples ?? [])] : [...ownEx];
  v.status = own?.status ?? def.status ?? "draft";
  delete v._doc;
  return v;
}
