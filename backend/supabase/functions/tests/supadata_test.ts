// The Supadata transcript step: language checks (talkmedia-10-1), cleaning,
// the French-variant retry, and status mapping — with a stubbed fetch.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { captionLanguageMatches, cleanCaptionText, fetchNativeTranscript, readReply } from "../_shared/supadata.ts";
import { setReliabilitySink } from "../_shared/reliability.ts";

function stub(replies: Array<{ status: number; body?: unknown }>) {
  const urls: URL[] = [];
  const headers: Headers[] = [];
  let i = 0;
  const fetchFn = ((input: URL | string, init?: RequestInit) => {
    urls.push(new URL(String(input)));
    headers.push(new Headers(init?.headers));
    const r = replies[Math.min(i++, replies.length - 1)];
    return Promise.resolve(new Response(r.body === undefined ? null : JSON.stringify(r.body), { status: r.status }));
  }) as typeof fetch;
  return { client: { key: "test-key", timeoutMs: 1000, fetchFn }, urls, headers };
}

const frReply = {
  lang: "fr",
  availableLangs: ["fr", "en"],
  content: [
    { text: "Alpha &amp; w<b>1</b>.", offset: 1500, duration: 2000, lang: "fr" },
    { text: "   ", offset: 3500, duration: 1000, lang: "fr" },
  ],
};

Deno.test("caption language matching and cleaning", () => {
  assert(captionLanguageMatches("fr-CA", "fr"));
  assert(!captionLanguageMatches("en", "fr"));
  assert(!captionLanguageMatches(undefined, "fr"), "unreported is unverified, refused");
  assertEquals(cleanCaptionText("<i>Alpha</i>&nbsp;w&#39;1\nw2 "), "Alpha w'1 w2");
});

Deno.test("a reply in another language yields no lines", () => {
  assertEquals(readReply({ ...frReply, lang: "en" }, "fr").segments, []);
  const fr = readReply(frReply, "fr");
  assertEquals(fr.segments, [{ text: "Alpha & w1.", start: 1.5, duration: 2 }]);
});

Deno.test("native French: one request, the key in a header, native mode", async () => {
  const s = stub([{ status: 200, body: frReply }]);
  const r = await fetchNativeTranscript(s.client, "abcdefghijk", "fr");
  assertEquals(r.kind, "segments");
  assertEquals(r.credits, 1);
  assertEquals(s.urls.length, 1);
  assertEquals(s.urls[0].searchParams.get("mode"), "native");
  assertEquals(s.urls[0].searchParams.get("lang"), "fr");
  assertEquals(s.urls[0].searchParams.get("url"), "https://www.youtube.com/watch?v=abcdefghijk");
  assertEquals(s.headers[0].get("x-api-key"), "test-key");
  assert(!s.urls[0].search.includes("test-key"));
});

Deno.test("an empty French answer retries a listed French variant", async () => {
  const s = stub([
    { status: 200, body: { lang: "en", availableLangs: ["en", "fr-CA"], content: [{ text: "Alpha.", offset: 0, duration: 1000 }] } },
    { status: 200, body: { ...frReply, lang: "fr-CA" } },
  ]);
  const r = await fetchNativeTranscript(s.client, "abcdefghijk", "fr");
  assertEquals(r.kind, "segments");
  assertEquals(r.credits, 2);
  assertEquals(s.urls[1].searchParams.get("lang"), "fr-CA");
});

Deno.test("no French at all is 'none', not a failure", async () => {
  const english = await fetchNativeTranscript(stub([{ status: 200, body: { lang: "en", availableLangs: ["en"], content: [] } }]).client, "abcdefghijk", "fr");
  assertEquals(english.kind, "none");
  const unavailable = await fetchNativeTranscript(stub([{ status: 206 }]).client, "abcdefghijk", "fr");
  assertEquals(unavailable.kind, "none");
});

Deno.test("status codes map to outcomes", async () => {
  const kind = async (status: number) => (await fetchNativeTranscript(stub([{ status }]).client, "abcdefghijk", "fr")).kind;
  assertEquals(await kind(404), "gone");
  assertEquals(await kind(403), "restricted");
  assertEquals(await kind(429), "transient");
  assertEquals(await kind(503), "transient");
  assertEquals(await kind(202), "transient");
  assertEquals(await kind(401), "fatal");
});

Deno.test("a network error is transient and costs nothing", async () => {
  const fetchFn = (() => Promise.reject(new TypeError("offline"))) as typeof fetch;
  const r = await fetchNativeTranscript({ key: "k", timeoutMs: 1000, fetchFn }, "abcdefghijk", "fr");
  assertEquals(r.kind, "transient");
  assertEquals(r.credits, 0);
});

Deno.test("a 429 reports a supadata provider event (the rate-limit alert's signal)", async () => {
  const events: unknown[] = [];
  setReliabilitySink({ event: (e) => events.push(e) }, "test");
  try {
    await fetchNativeTranscript(stub([{ status: 429 }]).client, "abcdefghijk", "fr");
  } finally {
    setReliabilitySink(null);
  }
  assertEquals(events, [{ provider: "supadata", slot: "primary", source: "test", status: 429, outcome: "failed" }]);
});
