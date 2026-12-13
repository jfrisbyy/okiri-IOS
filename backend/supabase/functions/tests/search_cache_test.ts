// Mount the deployed handler with the real Supabase client. No database or network is used.
import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";
import { CONFIG } from "../_shared/config.ts";

if (typeof Deno.serve === "function") {
  Deno.test("search cache: cached ids never bypass current public video eligibility", async () => {
    const original = { serve: Deno.serve, env: Deno.env.get, fetch: globalThis.fetch };
    let handler: ((request: Request) => Promise<Response>) | undefined;
    const database = "https://search-store.example";
    const queries: URLSearchParams[] = [];
    try {
      Object.assign(Deno, { serve: (fn: typeof handler) => handler = fn });
      Deno.env.get = (name) => {
        if (name === "SUPABASE_URL") return database;
        if (name === "SUPABASE_SERVICE_ROLE_KEY") return "synthetic-key";
      };
      globalThis.fetch = (input, init) => {
        const url = new URL(new Request(input, init).url);
        assertEquals(url.origin, database);
        switch (url.pathname) {
          case "/rest/v1/rpc/search_pool":
          case "/rest/v1/rpc/touch_search_cache":
            return Promise.resolve(Response.json([]));
          case "/rest/v1/search_cache":
            return Promise.resolve(Response.json([{ video_ids: ["aaaaaaaaaaa"] }]));
          case "/rest/v1/videos":
            queries.push(url.searchParams);
            return Promise.resolve(Response.json([]));
          default:
            throw new Error("unexpected search dependency");
        }
      };
      await import("../search/index.ts");
      assert(handler);
      const now = Date.now();
      const result = await handler(new Request("https://functions.example/search?q=bonjour"));
      assertEquals(await result.json(), { query: "bonjour", items: [], live: { status: "cache" } });
      assertEquals(queries.length, 1);
      const [params] = queries;
      const fields = Object.fromEntries(params);
      assertEquals(fields.id, "in.(aaaaaaaaaaa)");
      assertEquals(fields.language, "eq.fr");
      assertEquals(fields.pool_status, "in.(ready,candidate)");
      assertEquals(fields.pool_role, "eq.target");
      assertEquals(fields.visibility, "eq.all");
      assertEquals(fields.privacy_status, "eq.public");
      assertEquals(fields.made_for_kids, "not.is.true");
      assertEquals(fields.is_embeddable, "eq.true");
      assertEquals(fields.is_age_restricted, "eq.false");
      assertEquals(fields.or, "(region_allowed.is.null,region_allowed.neq.{})");
      assert(fields.metadata_refreshed_at.startsWith("gt."));
      assert(Date.parse(fields.metadata_refreshed_at.slice(3)) >= now - CONFIG.feedV2.metadataMaxAgeDays * 86_400_000);
    } finally {
      Object.assign(Deno, { serve: original.serve });
      Deno.env.get = original.env;
      globalThis.fetch = original.fetch;
    }
  });
}
