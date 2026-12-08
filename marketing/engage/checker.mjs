// The comment checker: every drafted option must pass every rule before the owner sees it.
//
//   link            no links of any kind, ever (urls, bare domains, "link in bio")
//   promo           no "download us", no app-store talk, no "try Okiri", unless the post itself asks
//                   for app recommendations (and even then, never a link)
//   competitor      a comparative joke stays about the shared experience: naming another app (or
//                   "other apps") together with a factual claim ("doesn't work", "scam", stats, "better
//                   than") fails; "scam" / "fraud" / "rip-off" fail even without a name
//   mocks_poster    never laugh at the poster: insults, "skill issue", "ratio", their accent or level
//   reused          not the same line (exact or near-duplicate) as anything in the account's comment
//                   history, another option today, or the voice's example bank
//   length          within the platform's cap (TikTok 150, Instagram our own short cap)
//   hashtag/mention no #hashtags, no @mentions
//   banned_phrase   the persona's and config's banned phrases
//   sensitive       no sensitive-topic words in our own line
//   emoji           at most the persona's emoji per comment
// Lines with any target-language text are then sent to the two independent language reviews
// (engage/langcheck.mjs); English-only lines skip that step.

import { charCount, emojiCount, hasNonAsciiLetters, hits, removePhrases, sameLine } from "./text.mjs";

/** Does this option need the two language reviews? Declared language first, then a safety net. */
export function needsLanguageReview(option) {
  if (option.lang && option.lang !== "en") return true;
  if (/[«»]/.test(option.text ?? "")) return true;
  return hasNonAsciiLetters(option.text);
}

/**
 * option: {text, lang, style?}; ctx: {target, voice, cfg (engage), sensitive (topic -> words),
 * history: [{text}], today: [{text, id}]}. Returns {ok, reasons[], warnings[], needs_language_review}.
 */
export function checkOption(option, { target, voice, cfg, sensitive = {}, history = [], today = [] }) {
  const c = cfg.checker;
  const text = String(option.text ?? "").trim();
  const reasons = [];
  const warnings = [];
  const fail = (code, msg) => reasons.push(`${code}: ${msg}`);
  if (charCount(text) < c.min_chars) fail("empty", "no text");
  if (!["en", "target", "mixed"].includes(option.lang)) fail("lang", `declared language must be en, target or mixed (got ${option.lang})`);

  const link = hits(text, c.link_patterns, { max: 1 });
  if (link.length) fail("link", "no links in comments");

  const promo = hits(text, c.promo_patterns, { max: 1 });
  if (promo.length && !target.asks_for_app_recs) fail("promo", `no "download us" or app-store talk unless the post asks for app recommendations (${promo[0]})`);

  const always = hits(text, c.always_block, { max: 1 });
  if (always.length) fail("competitor", `never call anything a scam or fraud (${always[0]})`);
  const names = hits(text, c.competitors, { max: 1 });
  if (names.length) {
    const claims = hits(text, c.claim_patterns, { max: 1 });
    if (claims.length && !always.length) fail("competitor", `joke about the shared experience, never a claim about ${names[0]} (${claims[0]})`);
  }

  const mock = hits(text, c.mock_poster_patterns, { max: 1 });
  if (mock.length) fail("mocks_poster", `never mock the poster (${mock[0]})`);

  if (!c.allow_hashtags && /(^|\s)#[\p{L}\p{N}_]/u.test(text)) fail("hashtag", "no hashtags in comments");
  if (!c.allow_mentions && /(^|\s)@[\p{L}\p{N}_.]/u.test(text)) fail("mention", "no @mentions in comments");

  const cap = c.max_chars[target.platform] ?? Math.min(...Object.values(c.max_chars));
  const n = charCount(text);
  if (n > cap) fail("length", `${n} characters, ${target.platform} cap ${cap}`);

  const banned = hits(text, [...(c.banned_phrases ?? []), ...(voice?.banned_phrases ?? [])], { prefix: true, max: 1 });
  if (banned.length) fail("banned_phrase", `"${banned[0]}"`);

  const cleaned = removePhrases(text, cfg.safety?.slang_exceptions ?? []);
  for (const [topic, words] of Object.entries(sensitive)) {
    const h = hits(cleaned, words, { max: 1 });
    if (h.length) { fail("sensitive", `${topic} word in our line (${h[0]})`); break; }
  }

  const maxEmoji = voice?.emoji?.max_per_comment;
  if (maxEmoji != null && emojiCount(text) > maxEmoji) fail("emoji", `${emojiCount(text)} emoji, the voice allows ${maxEmoji}`);

  const nd = c.near_duplicate;
  for (const h of history) {
    const s = sameLine(text, h.text, nd);
    if (s) { fail("reused", `${s === "exact" ? "already posted" : "too close to a line already posted"}${h.at ? ` on ${String(h.at).slice(0, 10)}` : ""}: "${h.text}"`); break; }
  }
  for (const o of today) {
    const s = sameLine(text, o.text, nd);
    if (s) { fail("reused", `${s === "exact" ? "same as" : "too close to"} another draft today (${o.id})`); break; }
  }
  if (c.block_example_copies) {
    for (const ex of voice?.examples ?? []) {
      const s = sameLine(text, ex.text, nd);
      if (s) { fail("reused", `copies the example bank ("${ex.text}"): examples are for style, not to post`); break; }
    }
  }

  const review = needsLanguageReview(option);
  if (option.lang === "en" && review) warnings.push("declared English but has non-English letters: sent to the language reviews");
  return { ok: reasons.length === 0, reasons, warnings, needs_language_review: review, chars: n, max_chars: cap };
}
