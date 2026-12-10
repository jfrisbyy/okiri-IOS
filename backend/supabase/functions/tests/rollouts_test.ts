// HQ v1.1 rollouts (docs/okiri-hq-v11.md §1): the FNV-1a bucket against the shared vectors (the Swift tests check the
// same file), rule validation (every bad shape), the evaluation precedence, and the wire's rule-by-rule sanitising.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import {
  evaluateRollout, fnv1a32, ROLLOUTS_CONFIG, rolloutBucket, sanitizeRollouts, validOverride, validRolloutName, validRolloutRule,
  validRollouts,
} from "../_shared/rollouts.ts";

// ---------------------------------------------------------------------------
// The bucket

Deno.test("rollouts: fnv1a32 matches the published FNV-1a 32-bit values", () => {
  assertEquals(fnv1a32(""), 2166136261);
  assertEquals(fnv1a32("a"), 0xe40c292c);
  assertEquals(fnv1a32("foobar"), 0xbf9cf968);
});

Deno.test("rollouts: every shared test vector reproduces (hash and bucket)", () => {
  const vectors = JSON.parse(Deno.readTextFileSync(new URL("./support/rollout_vectors.json", import.meta.url))) as Array<{ name: string; installId: string; hash: number; bucket: number }>;
  assert(vectors.length >= 10, "the vector file has vectors");
  for (const v of vectors) {
    assertEquals(fnv1a32(`${v.name}:${v.installId}`), v.hash, `${v.name}:${v.installId} hash`);
    assertEquals(rolloutBucket(v.name, v.installId), v.bucket, `${v.name}:${v.installId} bucket`);
    assertEquals(v.bucket, v.hash % 100);
  }
});

Deno.test("rollouts: the bucket is an integer from 0 to 99 and roughly uniform", () => {
  const counts = new Array(10).fill(0);
  for (let i = 0; i < 5_000; i++) {
    const b = rolloutBucket("talk_v2", `install-${i}`);
    assert(Number.isInteger(b) && b >= 0 && b <= 99);
    counts[Math.floor(b / 10)]++;
  }
  for (const c of counts) assert(c > 350 && c < 650, `decile count ${c}`);
});

// ---------------------------------------------------------------------------
// Validation

Deno.test("rollouts: names follow the pattern and the reserved names are refused", () => {
  for (const ok of ["a", "kiri_chat", "talk_v2", "x".repeat(64)]) assert(validRolloutName(ok), ok);
  for (const bad of ["", "A", "1abc", "_a", "a-b", "a b", "x".repeat(65), "store_mode", "player_identity", 5, null]) {
    assert(!validRolloutName(bad), String(bad));
  }
});

Deno.test("rollouts: overrides need on and/or pct, well typed, nothing else", () => {
  for (const ok of [{ on: true }, { on: false }, { pct: 0 }, { pct: 100 }, { on: true, pct: 50 }]) assert(validOverride(ok), JSON.stringify(ok));
  const bad: unknown[] = [
    {}, null, [], "on", 1, { on: "true" }, { on: 1 }, { pct: -1 }, { pct: 101 }, { pct: 50.5 }, { pct: "50" }, { pct: null },
    { on: true, extra: 1 }, { off: true },
  ];
  for (const b of bad) assert(!validOverride(b), JSON.stringify(b));
});

Deno.test("rollouts: a valid rule in every allowed shape", () => {
  const ok: unknown[] = [
    { on: true, pct: 100 },
    { on: false, pct: 0 },
    { on: true, pct: 100, apps: {} },
    { on: true, pct: 100, langs: {} },
    { on: true, pct: 100, apps: { okiri: { on: true, pct: 50 }, kids: { on: false } }, langs: { fr: { pct: 100 }, es: { on: false }, "pt-BR": { pct: 10 }, "zh-Hant": { on: true }, haw: { pct: 1 } } },
  ];
  for (const r of ok) assert(validRolloutRule(r), JSON.stringify(r));
});

Deno.test("rollouts: every bad rule shape is refused", () => {
  const langs61: Record<string, unknown> = {};
  for (let i = 0; i < 61; i++) langs61[String.fromCharCode(97 + Math.floor(i / 26)) + String.fromCharCode(97 + (i % 26))] = { pct: 1 };
  const langs60 = Object.fromEntries(Object.entries(langs61).slice(0, 60));
  assert(validRolloutRule({ on: true, pct: 1, langs: langs60 }), "60 languages is the limit");
  const bad: Array<[string, unknown]> = [
    ["null", null], ["array", [true, 1]], ["string", "on"], ["number", 1],
    ["missing on", { pct: 100 }], ["missing pct", { on: true }],
    ["on not boolean", { on: "true", pct: 100 }], ["on number", { on: 1, pct: 100 }],
    ["pct negative", { on: true, pct: -1 }], ["pct over", { on: true, pct: 101 }], ["pct fraction", { on: true, pct: 9.5 }],
    ["pct string", { on: true, pct: "10" }], ["pct null", { on: true, pct: null }],
    ["unknown key", { on: true, pct: 100, note: "x" }],
    ["apps array", { on: true, pct: 100, apps: [] }], ["apps null", { on: true, pct: 100, apps: null }],
    ["unknown app", { on: true, pct: 100, apps: { web: { on: true } } }],
    ["empty app override", { on: true, pct: 100, apps: { okiri: {} } }],
    ["bad app override", { on: true, pct: 100, apps: { kids: { pct: 200 } } }],
    ["app override not object", { on: true, pct: 100, apps: { kids: true } }],
    ["langs array", { on: true, pct: 100, langs: ["fr"] }],
    ["lang upper", { on: true, pct: 100, langs: { FR: { pct: 1 } } }],
    ["lang region lower", { on: true, pct: 100, langs: { "pt-br": { pct: 1 } } }],
    ["lang too long", { on: true, pct: 100, langs: { abcd: { pct: 1 } } }],
    ["lang underscore", { on: true, pct: 100, langs: { pt_BR: { pct: 1 } } }],
    ["lang script lower", { on: true, pct: 100, langs: { "zh-hant": { pct: 1 } } }],
    ["empty lang override", { on: true, pct: 100, langs: { fr: {} } }],
    ["lang override extra", { on: true, pct: 100, langs: { fr: { pct: 1, x: 1 } } }],
    ["61 languages", { on: true, pct: 1, langs: langs61 }],
  ];
  for (const [label, rule] of bad) assert(!validRolloutRule(rule), label);
});

Deno.test("rollouts: the whole object: at most 100 rules, valid names, at most 32,768 bytes", () => {
  assert(validRollouts({}));
  assert(validRollouts({ kiri_chat: { on: true, pct: 50 } }));
  assert(!validRollouts([]));
  assert(!validRollouts(null));
  assert(!validRollouts({ store_mode: { on: true, pct: 100 } }), "store mode is not rollout-able");
  assert(!validRollouts({ player_identity: { on: true, pct: 100 } }));
  assert(!validRollouts({ ok: { on: true, pct: 100 }, bad: { on: true } }));
  const many: Record<string, unknown> = {};
  for (let i = 0; i < 101; i++) many[`f${i}`] = { on: true, pct: 1 };
  assert(!validRollouts(many));
  delete many.f100;
  assert(validRollouts(many));
});

// ---------------------------------------------------------------------------
// Evaluation

/** An install id whose bucket for `name` is exactly `b`. */
function installWithBucket(name: string, b: number): string {
  for (let i = 0; i < 100_000; i++) if (rolloutBucket(name, `i${i}`) === b) return `i${i}`;
  throw new Error("no install found");
}

Deno.test("rollouts: no rule (or an invalid one) is no opinion", () => {
  const ctx = { app: "okiri", language: "fr", installId: "x" };
  assertEquals(evaluateRollout(undefined, ctx, "talk_v2"), null);
  assertEquals(evaluateRollout(null, ctx, "talk_v2"), null);
  assertEquals(evaluateRollout({ on: true }, ctx, "talk_v2"), null);
});

Deno.test("rollouts: the precedence table (rule off, overrides off, language pct over app pct over rule pct)", () => {
  const name = "talk_v2";
  const at = (b: number) => installWithBucket(name, b);
  const i10 = at(10);
  assertEquals(rolloutBucket(name, i10), 10);
  const rule = {
    on: true,
    pct: 50,
    apps: { okiri: { pct: 5 }, kids: { on: false } },
    langs: { fr: { pct: 11 }, es: { on: false }, de: { on: true }, it: { pct: 10 } },
  };
  type Row = [string, unknown, { app: string; language: string | null }, string, boolean];
  const rows: Row[] = [
    ["rule off beats everything", { ...rule, on: false }, { app: "okiri", language: "fr" }, i10, false],
    ["app off", rule, { app: "kids", language: "fr" }, i10, false],
    ["language off", rule, { app: "okiri", language: "es" }, i10, false],
    ["language pct beats app pct (10 < 11)", rule, { app: "okiri", language: "fr" }, i10, true],
    ["language pct is exclusive (10 < 10 is false)", rule, { app: "okiri", language: "it" }, i10, false],
    ["language override without pct: app pct (10 < 5 false)", rule, { app: "okiri", language: "de" }, i10, false],
    ["no language override: app pct", rule, { app: "okiri", language: "pt" }, i10, false],
    ["no language: app pct", rule, { app: "okiri", language: null }, i10, false],
    ["no app override: rule pct (10 < 50)", { on: true, pct: 50 }, { app: "okiri", language: "fr" }, i10, true],
    ["unknown app: rule pct", { on: true, pct: 50, langs: rule.langs }, { app: "web", language: null }, i10, true],
    ["pct 0 never", { on: true, pct: 0 }, { app: "okiri", language: null }, at(0), false],
    ["pct 100 always", { on: true, pct: 100 }, { app: "okiri", language: null }, at(99), true],
    ["bucket 49 under 50", { on: true, pct: 50 }, { app: "kids", language: null }, at(49), true],
    ["bucket 50 not under 50", { on: true, pct: 50 }, { app: "kids", language: null }, at(50), false],
    ["kids off even with a language pct 100", { on: true, pct: 100, apps: { kids: { on: false } }, langs: { fr: { pct: 100 } } }, { app: "kids", language: "fr" }, at(0), false],
    ["language on:false even with app pct 100", { on: true, pct: 100, apps: { okiri: { pct: 100 } }, langs: { fr: { on: false } } }, { app: "okiri", language: "fr" }, at(0), false],
    ["prototype keys are not overrides", { on: true, pct: 100 }, { app: "constructor", language: "toString" }, at(5), true],
  ];
  for (const [label, r, ctx, installId, want] of rows) {
    assertEquals(evaluateRollout(r, { ...ctx, installId }, name), want, label);
  }
});

Deno.test("rollouts: evaluation uses the rule's own name in the bucket", () => {
  const id = "3F2504E0-4F89-11D3-9A0C-0305E82C3301";
  const rule = { on: true, pct: 47 };
  // kiri_chat → bucket 46 (in the vectors): on at 47; the bucket of another name may differ.
  assertEquals(evaluateRollout(rule, { app: "okiri", language: null, installId: id }, "kiri_chat"), rolloutBucket("kiri_chat", id) < 47);
  assertEquals(rolloutBucket("kiri_chat", id), 46);
});

// ---------------------------------------------------------------------------
// The wire's sanitising

Deno.test("rollouts: sanitize keeps valid rules, drops invalid ones rule by rule, refuses reserved names", () => {
  const raw = {
    kiri_chat: { on: true, pct: 50, apps: { kids: { on: false } } },
    broken: { on: true },
    store_mode: { on: true, pct: 100 },
    player_identity: { on: false, pct: 0 },
    "Bad-Name": { on: true, pct: 1 },
    talk_v2: { on: true, pct: 10, langs: { fr: { pct: 100 }, "pt-BR": { on: false } } },
    extra_key: { on: true, pct: 1, note: "no" },
  };
  assertEquals(sanitizeRollouts(raw), {
    kiri_chat: { on: true, pct: 50, apps: { kids: { on: false } } },
    talk_v2: { on: true, pct: 10, langs: { fr: { pct: 100 }, "pt-BR": { on: false } } },
  });
});

Deno.test("rollouts: sanitize of a non-object is empty, and the copy shares nothing with the input", () => {
  for (const raw of [null, undefined, [], "x", 3, true]) assertEquals(sanitizeRollouts(raw), {});
  const raw = { a: { on: true, pct: 5, apps: { okiri: { pct: 1 } } } };
  const out = sanitizeRollouts(raw);
  raw.a.apps.okiri.pct = 99;
  assertEquals(out.a.apps?.okiri.pct, 1);
});

Deno.test("rollouts: sanitize keeps at most 100 rules (the first valid ones)", () => {
  const raw: Record<string, unknown> = { bad0: { on: 1, pct: 1 } };
  for (let i = 0; i < 130; i++) raw[`f${i}`] = { on: true, pct: i % 101 };
  const out = sanitizeRollouts(raw);
  assertEquals(Object.keys(out).length, ROLLOUTS_CONFIG.maxRules);
  assertEquals(Object.keys(out)[0], "f0");
  assertEquals(Object.keys(out)[99], "f99");
  assert(validRollouts(out));
});

Deno.test("rollouts: sanitize stays within 32,768 bytes", () => {
  const langs: Record<string, unknown> = {};
  for (let i = 0; i < 60; i++) langs[String.fromCharCode(97 + Math.floor(i / 26)) + String.fromCharCode(97 + (i % 26)) + "-BR"] = { on: true, pct: 100 };
  const raw: Record<string, unknown> = {};
  for (let i = 0; i < 40; i++) raw[`feature_${i}`] = { on: true, pct: 100, langs };
  const out = sanitizeRollouts(raw);
  assert(Object.keys(out).length < 40, "some rules dropped for size");
  assert(new TextEncoder().encode(JSON.stringify(out)).length <= ROLLOUTS_CONFIG.maxBytes);
  assert(validRollouts(out));
});
