import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import type { Db } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { publicTypedCatalogue } from "../_shared/typed_search_store.ts";
import {
  type CatalogueDependencies,
  type CatalogueRecord,
  type CatalogueRequest,
  type CatalogueResponse,
  type CatalogueSnapshot,
  normalizeCatalogueHashtag,
  parseCatalogueRequest,
  type ReviewedTag,
  searchCatalogue,
  type VerifiedAccess,
} from "../_shared/typed_search.ts";

type Case = { name: string; request: CatalogueRequest; response?: CatalogueResponse; sameResponseAs?: string };
type Fixture = { languages: string[]; cases: Case[]; tags: Record<string, ReviewedTag[]>; records: CatalogueRecord[] };
const fixture: Fixture = JSON.parse(
  Deno.readTextFileSync(
    new URL(
      "../../../../ios/OkiriTests/Fixtures/typed_catalogue_v1.json",
      import.meta.url,
    ),
  ),
);
const languages = new Set(fixture.languages);
const httpRequest = new Request("https://functions.example/typed-search", { method: "POST" });

function catalogue(language: string): CatalogueSnapshot {
  return {
    tags: fixture.tags[language],
    records: fixture.records.map((record) => ({
      ...record,
      visibility: record.visibility ?? { kind: "personal" },
      availability: record.availability ?? "available",
      rights: record.rights ?? "allowed",
    })),
  };
}

function runner(initialAccess: VerifiedAccess | null) {
  const calls = { authorize: 0, personal: 0, classroom: 0 };
  let access = initialAccess;
  const deps: CatalogueDependencies = {
    timeoutMs: 100,
    authorize: () => {
      calls.authorize++;
      return Promise.resolve(access);
    },
    personal: (context) => {
      calls.personal++;
      return Promise.resolve(catalogue(context.language));
    },
    classroom: (context) => {
      assert(context.principalId);
      calls.classroom++;
      return Promise.resolve(catalogue(context.language));
    },
  };
  const run = (body: CatalogueRequest) => {
    const parsed = parseCatalogueRequest(body, languages);
    assert(parsed);
    return searchCatalogue(httpRequest, parsed, deps);
  };
  return {
    calls,
    deps,
    run,
    revoke: () => {
      access = null;
    },
  };
}

for (const test of fixture.cases) {
  Deno.test(`typed catalogue: ${test.name}`, async () => {
    const expected = test.response ?? fixture.cases.find((entry) => entry.name === test.sameResponseAs)?.response;
    assert(expected);
    const { language, scope } = test.request;
    const { calls, deps, run, revoke } = runner({ scope, language, principalId: "synthetic-learner" });
    if (test.name.endsWith("timeout")) {
      deps.timeoutMs = 5;
      deps.classroom = (_context, signal) => {
        calls.classroom++;
        return new Promise((resolve) => signal.addEventListener("abort", () => resolve(null), { once: true }));
      };
    }
    if (test.name.endsWith("revoked")) {
      const read = deps.classroom!;
      deps.classroom = async (context, signal) => {
        const snapshot = await read(context, signal);
        revoke();
        return snapshot;
      };
    }
    if (scope.kind === "personal") {
      assertEquals(await run(test.request), expected);
    } else {
      const fetchOriginal = globalThis.fetch;
      let outgoingRequests = 0;
      globalThis.fetch = () => {
        outgoingRequests++;
        return Promise.reject(new Error("Unexpected outbound fetch from classroom retrieval"));
      };
      try {
        assertEquals(await run(test.request), expected);
        assertEquals(outgoingRequests, 0);
      } finally {
        globalThis.fetch = fetchOriginal;
      }
      assertEquals(calls.personal, 0);
      assertEquals(calls.classroom, 1);
      assertEquals(calls.authorize, test.name.endsWith("timeout") ? 1 : 2);
    }
  });
}

Deno.test("typed catalogue: class failures cannot downgrade to personal or another class", async () => {
  const scope = { kind: "class", id: "B" } as const;
  const { calls, deps, run } = runner({ scope, language: "fr", principalId: "synthetic-learner" });
  const base = { v: 1, language: "fr", query: { kind: "text", value: "écoute" } } as const;
  assertEquals((await run({ ...base, scope: { kind: "personal" } })).status, "forbidden");
  assertEquals((await run({ ...base, scope: { kind: "class", id: "A" } })).status, "forbidden");
  assertEquals((await run({ ...base, language: "xx", scope })).status, "forbidden");
  deps.authorize = undefined;
  assertEquals((await run({ ...base, scope })).status, "forbidden");
  assertEquals(calls.classroom + calls.personal, 0);
});

Deno.test("typed catalogue: preview and deep-open resolve only current eligible targets", async () => {
  const scope = { kind: "class", id: "B" } as const;
  const { calls, run, revoke } = runner({ scope, language: "fr", principalId: "synthetic-learner" });
  const base = { v: 1, language: "fr", scope } as const;
  const topic = { kind: "topic", id: 1104 } as const;
  const preview = await run({ ...base, purpose: "preview", target: topic });
  assertEquals(preview.hits[0].target, topic);
  assertEquals(preview.hits[0].follow, undefined);
  assertEquals((await run({ ...base, purpose: "open", target: { kind: "video", id: "aaaaaaaaaaa" } })).status, "empty");
  revoke();
  const opened = await run({ ...base, purpose: "open", target: topic });
  assertEquals(opened.status, "forbidden");
  assertEquals(opened.hits, []);
  assertEquals(calls.personal, 0);
});

Deno.test("typed catalogue: malformed intent and missing adapters are distinct from empty", async () => {
  const scope = { kind: "personal" } as const;
  const { deps, run } = runner({ scope, language: "fr", principalId: null });
  const base = { v: 1, language: "fr", scope } as const;
  assertEquals(parseCatalogueRequest({ ...base, query: { kind: "hashtag", value: "C#" } }, languages), null);
  assertEquals(parseCatalogueRequest({ ...base, query: { kind: "text", value: "C#" }, userId: "untrusted" }, languages), null);
  assertEquals(parseCatalogueRequest({ ...base, target: { kind: "topic", id: "1104" }, purpose: "open" }, languages), null);
  assertEquals(normalizeCatalogueHashtag("#écoute note"), null);
  assertEquals(normalizeCatalogueHashtag("#\u0301accent"), null);
  assertEquals(normalizeCatalogueHashtag("#ΛΌΓΟς"), "#λόγοσ");
  assertEquals((await run({ ...base, query: { kind: "lookup", value: "écoute" } })).status, "unsupported");
  deps.personal = undefined;
  assertEquals((await run({ ...base, query: { kind: "text", value: "C#" } })).status, "unsupported");
});

type QueryResult = { data: { id: string }[]; error: null };
function catalogueStoreQuery(result: (filters: Map<string, unknown[]>) => QueryResult) {
  const filters = new Map<string, unknown[]>();
  const builder = { then: (resolve: (result: QueryResult) => void) => resolve(result(filters)) };
  for (const name of ["eq", "neq", "not", "is", "or", "like", "ilike", "in", "select", "order", "limit", "abortSignal"]) {
    Object.assign(builder, {
      [name]: (...args: unknown[]) => {
        filters.set(name, args);
        return builder;
      },
    });
  }
  return builder;
}

Deno.test("typed public pool: current video and channel rejection also gate target open", async () => {
  const channel = "UCaaaaaaaaaaaaaaaaaaaaaa";
  const video = "aaaaaaaaaaa";
  let rejectedVideo = false;
  let rejectedChannel = false;
  const poolRow = { id: video, title: "C# catalogue", channel_id: channel, channel_title: "C# channel" };
  const db = {
    rpc(name: string) {
      assertEquals(name, "feed_v2_eligible");
      return catalogueStoreQuery(() => ({ data: [poolRow], error: null }));
    },
    from(table: string) {
      return catalogueStoreQuery((filters) => {
        if (table === "news_sources" || table === "originals") return { data: [], error: null };
        if (table === "rejected_videos") {
          assertEquals(filters.get("in"), ["id", [video]]);
          return { data: rejectedVideo ? [{ id: video }] : [], error: null };
        }
        assertEquals(table, "channels");
        assertEquals(filters.get("eq"), ["status", "rejected"]);
        assertEquals(filters.get("in"), ["id", [channel]]);
        return { data: rejectedChannel ? [{ id: channel }] : [], error: null };
      });
    },
  } as unknown as Db;
  const scope = { kind: "personal" } as const;
  const { deps, run } = runner({ scope, language: "fr", principalId: null });
  deps.personal = (access, selector, signal) => publicTypedCatalogue(httpRequest, access.language, selector, CONFIG, signal, () => db);
  const base = { v: 1, language: "fr", scope } as const;
  const sourceOpen = { ...base, purpose: "open", target: { kind: "source", source: { kind: "video", id: channel } } } as const;
  const videoOpen = { ...base, purpose: "open", target: { kind: "video", id: video } } as const;
  const search = { ...base, query: { kind: "text", value: "C#" } } as const;
  assertEquals((await run(search)).hits.map(({ kind }) => kind), ["video", "source"]);
  assertEquals((await run(sourceOpen)).status, "matched");
  rejectedVideo = true;
  assertEquals((await run(videoOpen)).status, "empty");
  rejectedVideo = false;
  rejectedChannel = true;
  assertEquals((await run(search)).status, "empty");
  assertEquals((await run(videoOpen)).status, "empty");
  assertEquals((await run(sourceOpen)).status, "empty");
});

Deno.test("typed public publishers: canonical source and original require current eligible news and owner approval", async () => {
  const outlet = "demo.example";
  const id = "10000000-0000-4000-8000-000000000001";
  const publisher = { id: outlet, name: "Journal Démo" };
  const article = { id, outlet_id: outlet, outlet_name: publisher.name, headline: "Cité en pratique" };
  const translatedId = "10000000-0000-4000-8000-000000000002";
  const translatedHeadline = "Version en français";
  const translation = {
    ...article,
    id: translatedId,
    headline: "Foreign source wording",
    target_versions: [{ headline: translatedHeadline }],
  };
  let canServePublisher = true;
  let canServeArticle = true;
  let canServeTranslation = true;
  const db = {
    rpc(name: string) {
      assertEquals(name, "feed_v2_eligible");
      return catalogueStoreQuery(() => ({ data: [], error: null }));
    },
    from(table: string) {
      return catalogueStoreQuery((filters) => {
        if (table === "originals") {
          const columns = filters.get("select")?.[0];
          assert(typeof columns === "string" && columns.startsWith("id,headline,outlet_id,outlet_name:provenance->>outletName"));
          assertEquals(filters.get("like"), ["provenance->>url", "https://%"]);
          const field = filters.get("eq")?.[0];
          if (field === "id" || field === "outlet_id") {
            const publication = filters.get("or")?.[0];
            assert(typeof publication === "string" && publication.startsWith("published_at.is.null,published_at.lte."));
          }
          if (columns.includes("target_versions")) return { data: canServeTranslation ? [translation] : [], error: null };
          return { data: canServeArticle ? [article] : [], error: null };
        }
        assertEquals(table, "news_sources");
        assertEquals(filters.get("eq"), ["approved", true]);
        return { data: canServePublisher ? [publisher] : [], error: null };
      });
    },
  } as unknown as Db;
  const scope = { kind: "personal" } as const;
  const { deps, run } = runner({ scope, language: "fr", principalId: null });
  deps.personal = (access, selector, signal) => publicTypedCatalogue(httpRequest, access.language, selector, CONFIG, signal, () => db);
  const base = { v: 1, language: "fr", scope } as const;
  const source = { kind: "source", source: { kind: "news", id: outlet } } as const;
  const item = { kind: "publisherItem", id } as const;
  const targets = (response: CatalogueResponse) => response.hits.map(({ target }) => target);
  assertEquals(targets(await run({ ...base, query: { kind: "text", value: "journal démo" } })), [source]);
  assertEquals(targets(await run({ ...base, query: { kind: "text", value: "cité en pratique" } })), [item]);
  assertEquals(targets(await run({ ...base, target: source, purpose: "open" })), [source]);
  assertEquals(targets(await run({ ...base, target: item, purpose: "preview" })), [item]);
  const translatedTarget = { kind: "publisherItem", id: translatedId } as const;
  const translatedHits = await run({ ...base, query: { kind: "text", value: translatedHeadline } });
  assertEquals(targets(translatedHits), [translatedTarget]);
  assertEquals(translatedHits.hits[0]?.title, translatedHeadline);
  assertEquals((await run({ ...base, query: { kind: "text", value: translation.headline } })).status, "empty");
  canServeTranslation = false;
  assertEquals((await run({ ...base, target: translatedTarget, purpose: "open" })).status, "empty");
  canServePublisher = false;
  assertEquals((await run({ ...base, target: item, purpose: "open" })).status, "empty");
  canServePublisher = true;
  canServeArticle = false;
  assertEquals((await run({ ...base, target: source, purpose: "open" })).status, "empty");
});
