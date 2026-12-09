import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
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
  await Deno.readTextFile(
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
