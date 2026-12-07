// lexicon — resolve written words to opaque lemma ids and frequency bands (FE-5).
//
// POST /functions/v1/lexicon  { "language": "<code>", "forms": ["…"] }   (1…CONFIG.lexicon.functionMaxForms)
// Answer: { language, lexiconVersion, items: [{ form, lemmaId, band }] } — lexicon_api.ts.
//
// For words that reach the device outside a clip's `lex.forms` (tap-to-learn on
// news, the translator, search) and for stamping Okiri's own items at build
// time. Ids and bands only, never ranks (pass-3 evening decision). It stores
// nothing and logs no forms: errors are logged without the request.
// A language with no loaded lexicon answers every form with nulls and
// `lexiconVersion: null` (graceful degradation, build plan §2.15); an
// unconfigured language is refused with 400 (FE-21).
//
// Reads only; anyone with the app's key may call it.

import { answerForms, answerLookupForms, parseLexiconRequest } from "../_shared/lexicon_api.ts";
import { languagePlugin } from "../_shared/lang/index.ts";
import { resolveLanguage } from "../_shared/languages.ts";
import { LexiconCache, lexiconReady } from "../_shared/lexicon_store.ts";
import { adminClient, config, json, preflight } from "../_shared/runtime.ts";

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const cfg = config();
  const maxBodyBytes = cfg.lexicon.functionMaxBodyBytes;
  if (Number(req.headers.get("content-length") ?? 0) > maxBodyBytes) return json({ error: "body too large" }, 413);
  let body: unknown;
  try {
    const text = await req.text();
    if (text.length > maxBodyBytes) return json({ error: "body too large" }, 413);
    body = JSON.parse(text);
  } catch {
    return json({ error: "body must be JSON { language, forms }" }, 400);
  }
  const parsed = parseLexiconRequest(body, cfg.lexicon);
  if (!parsed.ok) return json({ error: parsed.error }, 400);
  const language = resolveLanguage(parsed.value.language, cfg);
  if (!language.ok) return json({ error: language.error }, 400);
  const lang = language.value;
  const plugin = languagePlugin(lang.code);
  const forms = parsed.value.forms;

  try {
    const db = adminClient();
    if (!(await lexiconReady(db, lang))) {
      return json({ language: lang.code, lexiconVersion: null, items: answerForms(forms, null, plugin, cfg.lexicon) });
    }
    const cache = new LexiconCache(db, lang.code, cfg.lexicon.lookupBatchSize);
    await cache.ensure(answerLookupForms(forms, plugin));
    return json({ language: lang.code, lexiconVersion: lang.lexiconVersion, items: answerForms(forms, cache, plugin, cfg.lexicon) });
  } catch (e) {
    // Never the forms: only the error's own message.
    console.error(`lexicon failed: ${e instanceof Error ? e.message : "unknown error"}`);
    return json({ error: "lexicon unavailable" }, 503);
  }
});
