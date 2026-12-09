import { CONFIG } from "./config.ts";
import type { OriginalImage } from "./originals_types.ts";

interface FileInfo {
  thumburl?: string; thumbwidth?: number; thumbheight?: number; descriptionurl?: string;
  extmetadata?: Record<string, { value?: string }>;
}

function fileTitle(image: OriginalImage): string | null {
  try {
    const page = new URL(image.creditUrl ?? "");
    if (page.origin !== "https://commons.wikimedia.org" || !page.pathname.startsWith("/wiki/File:")) return null;
    const title = decodeURIComponent(page.pathname.slice("/wiki/".length)).replaceAll("_", " ");
    return title.length <= 255 && !/[|\u0000-\u001f]/.test(title) ? title : null;
  } catch {
    return null;
  }
}

function creditText(html: string): string {
  return html.replace(/<[^>]*>/g, "").replace(/&amp;/g, "&").replace(/&quot;/g, '"')
    .replace(/&#39;|&apos;/g, "'").replace(/&nbsp;/g, " ").replace(/\s+/g, " ").trim();
}

/** Only Commons may supply the delivered URL, licence and attribution. Missing files fall through to stock. */
export async function verifiedCommonsImages(hints: OriginalImage[], request: typeof fetch = fetch): Promise<OriginalImage[]> {
  const titles = [...new Set(hints.map(fileTitle).filter((t): t is string => t !== null))].slice(0, CONFIG.discover.maxImages);
  if (!titles.length) return [];
  const api = new URL("https://commons.wikimedia.org/w/api.php");
  api.search = new URLSearchParams({
    action: "query", format: "json", formatversion: "2", prop: "imageinfo", titles: titles.join("|"),
    iiprop: "url|extmetadata|size", iiurlwidth: "960", iiextmetadatafilter: "Artist|Attribution|LicenseShortName",
  }).toString();
  const headers = { "User-Agent": "Okiri/1.0 (https://github.com/jfrisbyy/okiri-IOS)" };
  try {
    const res = await request(api, { headers, signal: AbortSignal.timeout(5000), redirect: "error" });
    if (!res.ok) return [];
    const data = await res.json() as { query?: { pages?: { title: string; imageinfo?: FileInfo[] }[] } };
    const pages = new Map((data.query?.pages ?? []).map(p => [p.title, p.imageinfo?.[0]]));
    const checked = await Promise.all(titles.map(async (title): Promise<OriginalImage | null> => {
      const info = pages.get(title);
      const license = info?.extmetadata?.LicenseShortName?.value ?? "";
      const artist = creditText(info?.extmetadata?.Attribution?.value || info?.extmetadata?.Artist?.value || "");
      if (!info?.thumburl || !info.descriptionurl || !artist || artist.length > 200 ||
          !/^(?:Public domain|CC0|CC BY(?:-SA)? [1-4]\.0|CC BY(?:-SA)? 2\.5)$/i.test(license)) return null;
      const thumb = new URL(info.thumburl);
      if (!["https://upload.wikimedia.org", "https://thumb.wikimedia.org"].includes(thumb.origin) ||
          new URL(info.descriptionurl).origin !== "https://commons.wikimedia.org") return null;
      try {
        const photo = await request(thumb, { headers: { ...headers, Range: "bytes=0-63" }, redirect: "error", signal: AbortSignal.timeout(5000) });
        const visible = photo.ok && /^image\/(jpeg|png|webp)\b/i.test(photo.headers.get("content-type") ?? "");
        await photo.body?.cancel();
        if (!visible) return null;
      } catch { return null; }
      return { url: thumb.href, creditUrl: info.descriptionurl, credit: artist, license, origin: "wikimedia",
        width: info.thumbwidth ?? null, height: info.thumbheight ?? null, alt: null, lead: false, afterParagraph: null };
    }));
    return checked.filter((i): i is OriginalImage => i !== null)
      .map((image, index) => ({ ...image, lead: index === 0, afterParagraph: index || null }));
  } catch { return []; }
}
