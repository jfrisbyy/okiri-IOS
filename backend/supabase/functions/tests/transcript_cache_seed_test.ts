// Wave 4 integration: enrich seeds transcript-proxy's shared cache, so the app's first view of a pool video is a
// cache hit (no Supadata credit, no per-user allowance). French and the synthetic "xx" language.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { handleTranscript } from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { seedTranscriptCache, transcriptCacheBody, transcriptCacheLang } from "../_shared/transcript_cache_seed.ts";
import type { TranscriptCacheWriter } from "../_shared/transcript_cache_seed.ts";
import { budgetStub } from "./support/budget_stub.ts";

const NOW = new Date("2026-12-08T10:00:00Z");
const SEGMENTS = [{ text: "tgt-line-one", start: 1.25, duration: 2.5 }, { text: "tgt-line-two", start: 4, duration: 1 }];

function memoryCache() {
  const rows = new Map<string, { status: number; body: string; fetchedAt: string }>();
  const writer: TranscriptCacheWriter = {
    upsertTranscriptCache(row) {
      rows.set(`${row.endpoint}|${row.video_id}|${row.lang}`, { status: row.status, body: row.body, fetchedAt: row.fetched_at });
      return Promise.resolve();
    },
  };
  return { rows, writer };
}

for (const code of ["fr", "xx"]) {
  Deno.test(`transcript cache seed (${code}): the body is the provider reply the app decodes, in milliseconds`, () => {
    const body = JSON.parse(transcriptCacheBody(SEGMENTS, code));
    assertEquals(body.lang, code);
    assertEquals(body.content, [
      { text: "tgt-line-one", offset: 1250, duration: 2500 },
      { text: "tgt-line-two", offset: 4000, duration: 1000 },
    ]);
    assertEquals(transcriptCacheLang(`${code}-CA`), code);
  });

  Deno.test(`transcript cache seed (${code}): a seeded video is served by transcript-proxy with no credit, allowance or upstream call`, async () => {
    const { rows, writer } = memoryCache();
    assert(await seedTranscriptCache(writer, "dQw4w9WgXcQ", code, SEGMENTS, code, NOW));
    const b = budgetStub();
    let allowances = 0;
    let upstreamCalls = 0;
    const deps: ProxyDeps = {
      ...b.deps,
      userId: () => Promise.resolve("viewer-1"),
      consume: () => {
        allowances++;
        return Promise.resolve(true);
      },
      secret: (n) => (n === "SUPADATA_API_KEY" ? "k" : undefined),
      fetch: () => {
        upstreamCalls++;
        return Promise.resolve(new Response("{}", { status: 500 }));
      },
      now: () => NOW,
      transcriptCacheGet: (e, v, l) => Promise.resolve(rows.get(`${e}|${v}|${l}`) ?? null),
      transcriptCachePut: () => Promise.resolve(),
    };
    const req = new Request(`https://x.test/transcript-proxy?endpoint=transcript&videoId=dQw4w9WgXcQ&lang=${code}`, { method: "GET" });
    const res = await handleTranscript(req, deps);
    assertEquals(res.status, 200);
    assertEquals((await res.json()).content.length, 2);
    assertEquals(upstreamCalls, 0);
    assertEquals(allowances, 0);
    assertEquals(b.counters.size, 0, "no Supadata credit counted");
  });
}

Deno.test("transcript cache seed: bad ids, empty segments and a failing write are skipped, never thrown", async () => {
  const { rows, writer } = memoryCache();
  assertEquals(await seedTranscriptCache(writer, "short", "fr", SEGMENTS, "fr", NOW), false);
  assertEquals(await seedTranscriptCache(writer, "dQw4w9WgXcQ", "fr", [], "fr", NOW), false);
  assertEquals(await seedTranscriptCache(writer, "dQw4w9WgXcQ", "f1", SEGMENTS, "fr", NOW), false);
  assertEquals(rows.size, 0);
  const failing: TranscriptCacheWriter = { upsertTranscriptCache: () => Promise.reject(new Error("db down")) };
  assertEquals(await seedTranscriptCache(failing, "dQw4w9WgXcQ", "fr", SEGMENTS, "fr", NOW), false);
});
