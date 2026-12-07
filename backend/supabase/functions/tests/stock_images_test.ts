import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CachedStockProvider, PexelsProvider, pickStockImage, StubStockProvider, stockCredit, stockQuery, stockQueryForGenre, UnsplashProvider, usableLead } from "../_shared/stock_images.ts";

function fakeFetch(body: unknown, status = 200, seen: { url: string; headers: Record<string, string> }[] = []) {
  return (url: string, init?: RequestInit) => {
    seen.push({ url, headers: (init?.headers ?? {}) as Record<string, string> });
    return Promise.resolve(new Response(JSON.stringify(body), { status }));
  };
}

Deno.test("Unsplash: parses results, sends the access key, asks for landscape", async () => {
  const seen: { url: string; headers: Record<string, string> }[] = [];
  const p = new UnsplashProvider("KEY", fakeFetch({
    results: [
      { id: "u1", width: 4000, height: 2500, alt_description: "stadium", urls: { regular: "https://images.unsplash.com/photo-1" }, user: { name: "Ana Foto", links: { html: "https://unsplash.com/@ana" } }, links: { html: "https://unsplash.com/photos/u1", download_location: "https://api.unsplash.com/photos/u1/download" } },
      { id: "bad", urls: { regular: "http://insecure.example.test/x.jpg" }, user: { name: "x" }, links: { html: "h" } },
    ],
  }, 200, seen));
  const photos = await p.search("stadium", 10);
  assertEquals(photos.length, 1);
  assertEquals(photos[0].photographer, "Ana Foto");
  assertEquals(stockCredit(photos[0]), "Photo: Ana Foto / Unsplash");
  assert(seen[0].url.includes("orientation=landscape"));
  assertEquals(seen[0].headers["authorization"], "Client-ID KEY");
});

Deno.test("Unsplash: trackUse calls the download-tracking endpoint once", async () => {
  const seen: { url: string; headers: Record<string, string> }[] = [];
  const p = new UnsplashProvider("KEY", fakeFetch({ url: "x" }, 200, seen));
  await p.trackUse({ provider: "unsplash", id: "u1", url: "https://i.test/1", width: 1, height: 1, alt: null, photographer: "A", photographerUrl: null, pageUrl: "https://p", downloadLocation: "https://api.unsplash.com/photos/u1/download" });
  assertEquals(seen.length, 1);
});

Deno.test("Pexels: parses photos, key in the Authorization header", async () => {
  const seen: { url: string; headers: Record<string, string> }[] = [];
  const p = new PexelsProvider("PKEY", fakeFetch({ photos: [{ id: 7, width: 3000, height: 2000, alt: "forest", photographer: "Lee", photographer_url: "https://pexels.com/@lee", url: "https://pexels.com/photo/7", src: { large2x: "https://images.pexels.com/7.jpeg" } }] }, 200, seen));
  const photos = await p.search("forest", 5);
  assertEquals(photos[0].url, "https://images.pexels.com/7.jpeg");
  assertEquals(stockCredit(photos[0]), "Photo: Lee / Pexels");
  assertEquals(seen[0].headers["authorization"], "PKEY");
});

Deno.test("provider errors surface as exceptions; pickStockImage falls through to the next provider", async () => {
  const failing = new UnsplashProvider("K", fakeFetch({}, 500));
  let threw = false;
  try {
    await failing.search("x", 3);
  } catch {
    threw = true;
  }
  assert(threw);
  const stub = new StubStockProvider();
  const picked = await pickStockImage([failing, stub], "stadium", "seed-1");
  assert(picked);
  assertEquals(picked.image.origin, "stock");
  assertEquals(picked.image.lead, true);
  assert(picked.image.credit.startsWith("Photo: Stub Photographer"));
  assertEquals(stub.used.length, 1);
});

Deno.test("no provider result means no image; seeds spread picks across results", async () => {
  assertEquals(await pickStockImage([], "q", "s"), null);
  assertEquals(await pickStockImage([new StubStockProvider(0)], "q", "s"), null);
  const stub = new StubStockProvider(3);
  const urls = new Set<string>();
  for (const seed of ["a", "b", "c", "d", "e", "f"]) urls.add((await pickStockImage([stub], "q", seed))!.image.url);
  assert(urls.size > 1);
});

Deno.test("usableLead rejects logos, narrow and tall images and http", () => {
  assert(usableLead({ url: "https://i.test/a.jpg", width: 1200, height: 700 }));
  assert(usableLead({ url: "https://i.test/a.jpg", width: null, height: null }));
  assert(!usableLead({ url: "https://i.test/site-logo.png", width: 1200, height: 700 }));
  assert(!usableLead({ url: "https://i.test/a.jpg", width: 300, height: 200 }));
  assert(!usableLead({ url: "https://i.test/a.jpg", width: 800, height: 2000 }));
  assert(!usableLead({ url: "http://i.test/a.jpg", width: 1200, height: 700 }));
});

Deno.test("topic and genre queries have generic fallbacks", () => {
  assertEquals(stockQuery(["sports"]), "stadium");
  assertEquals(stockQuery(["nonsense"]), "newspaper");
  assertEquals(stockQueryForGenre("sci-fi"), "galaxy night sky");
  assertEquals(stockQueryForGenre("unknown"), "open book");
});

Deno.test("CachedStockProvider reads the cache first and stores misses", async () => {
  const stub = new StubStockProvider(2);
  const mem = new Map<string, unknown[]>();
  const cached = new CachedStockProvider(stub, (p, q) => Promise.resolve(mem.get(`${p}|${q}`) ?? null), (p, q, photos) => {
    mem.set(`${p}|${q}`, photos);
    return Promise.resolve();
  });
  await cached.search("forest", 5);
  await cached.search("forest", 5);
  assertEquals(stub.calls.length, 1);
});
