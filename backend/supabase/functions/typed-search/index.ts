// Catalogue discovery is separate from legacy search and web-search.
import { configuredLanguages } from "../_shared/languages.ts";
import { config, json, preflight } from "../_shared/runtime.ts";
import { parseCatalogueRequest, searchCatalogue } from "../_shared/typed_search.ts";
import { publicTypedCatalogue } from "../_shared/typed_search_store.ts";

const noStore = { "cache-control": "private, no-store" };

Deno.serve(async (request) => {
  const pre = preflight(request);
  if (pre) return pre;
  if (request.method !== "POST") return json({ error: "method not allowed" }, 405, noStore);
  const cfg = config();
  const languages = new Set(configuredLanguages(cfg));
  const parsed = parseCatalogueRequest(await request.json().catch(() => null), languages);
  if (!parsed) return json({ error: "invalid catalogue request" }, 400, noStore);

  // This public endpoint grants no class authority. Bind the server-verified session resolver
  // and class-only catalogue here together when their owners supply them.
  const result = await searchCatalogue(request, parsed, {
    timeoutMs: 2_000,
    authorize: (_request, language) => Promise.resolve({ language, scope: { kind: "personal" }, principalId: null }),
    personal: (access, selector, signal) => publicTypedCatalogue(request, access.language, selector, cfg, signal),
  });
  return json(result, 200, noStore);
});
