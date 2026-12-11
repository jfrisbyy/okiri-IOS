// rollouts.ts — Okiri HQ v1.1 rollouts (docs/okiri-hq-v11.md §1): per-app and per-language feature switches with a
// rollout percentage, held in the `remote_config` row `rollouts` (migration 0081) and served by `remote-config`.
// Pure: no I/O. The app evaluates the rules; this file holds the same algorithm so the server, the tests and the
// shared vectors (tests/support/rollout_vectors.json, checked by the Swift tests too) agree.
//
// Validation mirrors `public.hq_rollouts_valid(jsonb)` rule by rule. The wire copies only the rules that pass it:
// an invalid rule is dropped and the rest are kept, at most ROLLOUTS_CONFIG.maxRules of them.

export const ROLLOUTS_CONFIG = {
  /** At most this many rules in the object. */
  maxRules: 100,
  /** The object's size as JSON text, at most (the SQL check uses length(value::text)). */
  maxBytes: 32_768,
  /** A rule's name. */
  namePattern: /^[a-z][a-z0-9_]{0,63}$/,
  /** Names that can never be rolled out (the app ignores them; hq_rollouts_valid refuses them). */
  reservedNames: ["store_mode", "player_identity"] as readonly string[],
  /** The apps a rule may override. */
  apps: ["okiri", "kids"] as readonly string[],
  /** A language override's key, and how many a rule may hold. */
  langPattern: /^[a-z]{2,3}(-[A-Z]{2}|-[A-Z][a-z]{3})?$/,
  maxLangs: 60,
} as const;

export interface RolloutOverride {
  on?: boolean;
  pct?: number;
}

export interface RolloutRule {
  on: boolean;
  pct: number;
  apps?: Record<string, RolloutOverride>;
  langs?: Record<string, RolloutOverride>;
}

export interface RolloutContext {
  app: "okiri" | "kids" | string;
  language: string | null | undefined;
  installId: string;
}

// ── The bucket ─────────────────────────────────────────────────────────────────────────────────────────────────

/** FNV-1a 32-bit of the UTF-8 bytes of `str` (offset basis 2166136261, prime 16777619), unsigned. */
export function fnv1a32(str: string): number {
  const bytes = new TextEncoder().encode(str);
  let h = 0x811c9dc5;
  for (const b of bytes) {
    h ^= b;
    h = Math.imul(h, 0x01000193);
  }
  return h >>> 0;
}

/** The install's bucket for a rule: fnv1a32(name + ":" + installId) mod 100, an integer from 0 to 99. */
export function rolloutBucket(name: string, installId: string): number {
  return fnv1a32(`${name}:${installId}`) % 100;
}

// ── Validation ─────────────────────────────────────────────────────────────────────────────────────────────────

function isPlainObject(v: unknown): v is Record<string, unknown> {
  return !!v && typeof v === "object" && !Array.isArray(v) && Object.getPrototypeOf(v) === Object.prototype;
}

function isPct(v: unknown): v is number {
  return typeof v === "number" && Number.isInteger(v) && v >= 0 && v <= 100;
}

/** An override: an object with `on` (boolean) and/or `pct` (integer 0–100), at least one, nothing else. */
export function validOverride(o: unknown): o is RolloutOverride {
  if (!isPlainObject(o)) return false;
  const keys = Object.keys(o);
  if (keys.length === 0 || keys.length > 2) return false;
  for (const k of keys) {
    if (k === "on") {
      if (typeof o.on !== "boolean") return false;
    } else if (k === "pct") {
      if (!isPct(o.pct)) return false;
    } else {
      return false;
    }
  }
  return true;
}

/** A rule name that may be rolled out. */
export function validRolloutName(name: unknown): name is string {
  return typeof name === "string" && ROLLOUTS_CONFIG.namePattern.test(name) && !ROLLOUTS_CONFIG.reservedNames.includes(name);
}

/** A rule (without its name): `on` and `pct` required, optional `apps` and `langs` overrides, no other keys. */
export function validRolloutRule(rule: unknown): rule is RolloutRule {
  if (!isPlainObject(rule)) return false;
  if (typeof rule.on !== "boolean" || !isPct(rule.pct)) return false;
  for (const k of Object.keys(rule)) {
    if (k !== "on" && k !== "pct" && k !== "apps" && k !== "langs") return false;
  }
  if ("apps" in rule) {
    if (!isPlainObject(rule.apps)) return false;
    for (const [app, o] of Object.entries(rule.apps)) {
      if (!ROLLOUTS_CONFIG.apps.includes(app) || !validOverride(o)) return false;
    }
  }
  if ("langs" in rule) {
    if (!isPlainObject(rule.langs)) return false;
    const entries = Object.entries(rule.langs);
    if (entries.length > ROLLOUTS_CONFIG.maxLangs) return false;
    for (const [lang, o] of entries) {
      if (!ROLLOUTS_CONFIG.langPattern.test(lang) || !validOverride(o)) return false;
    }
  }
  return true;
}

/** A whole `rollouts` object as hq_rollouts_valid sees it: every name and rule valid, ≤ 100 rules, ≤ 32,768 bytes. */
export function validRollouts(raw: unknown): raw is Record<string, RolloutRule> {
  if (!isPlainObject(raw)) return false;
  const entries = Object.entries(raw);
  if (entries.length > ROLLOUTS_CONFIG.maxRules) return false;
  if (new TextEncoder().encode(JSON.stringify(raw)).length > ROLLOUTS_CONFIG.maxBytes) return false;
  return entries.every(([name, rule]) => validRolloutName(name) && validRolloutRule(rule));
}

function copyOverrides(src: Record<string, RolloutOverride> | undefined): Record<string, RolloutOverride> | undefined {
  if (!src) return undefined;
  const out: Record<string, RolloutOverride> = {};
  for (const [k, o] of Object.entries(src)) {
    const c: RolloutOverride = {};
    if (typeof o.on === "boolean") c.on = o.on;
    if (typeof o.pct === "number") c.pct = o.pct;
    out[k] = c;
  }
  return out;
}

/**
 * The rules the wire may carry: from a raw `rollouts` value, every rule whose name and body pass validation, in
 * order, at most ROLLOUTS_CONFIG.maxRules and within ROLLOUTS_CONFIG.maxBytes. Anything that is not an object = {}.
 * The kept rules are fresh copies (nothing of the input is shared).
 */
export function sanitizeRollouts(raw: unknown): Record<string, RolloutRule> {
  const out: Record<string, RolloutRule> = {};
  if (!isPlainObject(raw)) return out;
  let count = 0;
  let bytes = 2; // "{}"
  const enc = new TextEncoder();
  for (const [name, rule] of Object.entries(raw)) {
    if (count >= ROLLOUTS_CONFIG.maxRules) break;
    if (!validRolloutName(name) || !validRolloutRule(rule)) continue;
    const copy: RolloutRule = { on: rule.on, pct: rule.pct };
    const apps = copyOverrides(rule.apps);
    const langs = copyOverrides(rule.langs);
    if (apps) copy.apps = apps;
    if (langs) copy.langs = langs;
    const size = enc.encode(JSON.stringify(name)).length + 1 + enc.encode(JSON.stringify(copy)).length + (count > 0 ? 1 : 0);
    if (bytes + size > ROLLOUTS_CONFIG.maxBytes) continue;
    bytes += size;
    out[name] = copy;
    count++;
  }
  return out;
}

// ── Evaluation ─────────────────────────────────────────────────────────────────────────────────────────────────

function own<T>(obj: Record<string, T> | undefined, key: string | null | undefined): T | undefined {
  if (!obj || typeof key !== "string" || !Object.prototype.hasOwnProperty.call(obj, key)) return undefined;
  return obj[key];
}

/**
 * Whether the feature `name` is on for `ctx` under `rule` (docs/okiri-hq-v11.md §1, "Evaluation"):
 * null = no opinion (no rule, or a rule that is not valid: the caller's own value stands); otherwise
 * off when the rule is off or the app's or the language's override says `on: false`; else
 * bucket(name, installId) < (language pct ?? app pct ?? rule pct).
 */
export function evaluateRollout(rule: unknown, ctx: RolloutContext, name: string): boolean | null {
  if (rule === undefined || rule === null || !validRolloutRule(rule)) return null;
  if (!rule.on) return false;
  const a = own(rule.apps, ctx.app);
  const l = ctx.language ? own(rule.langs, ctx.language) : undefined;
  if (a?.on === false || l?.on === false) return false;
  const pct = l?.pct ?? a?.pct ?? rule.pct;
  return rolloutBucket(name, ctx.installId) < pct;
}
