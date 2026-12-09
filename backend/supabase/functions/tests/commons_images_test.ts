import { assertEquals } from "jsr:@std/assert@1.0.13";
import { verifiedCommonsImages } from "../_shared/commons_images.ts";
import type { OriginalImage } from "../_shared/originals_types.ts";

Deno.test("Commons supplies the actual photo and credit, and missing or broken files are excluded", async () => {
  const hint = (name: string): OriginalImage => ({ url: "https://upload.wikimedia.org/invented.jpg", lead: true, afterParagraph: null,
    credit: "invented", creditUrl: "https://commons.wikimedia.org/wiki/File:" + name + ".jpg", license: "invented",
    origin: "wikimedia", alt: null, width: null, height: null });
  const page = (name: string) => ({ title: "File:" + name + ".jpg", imageinfo: [{ thumburl: "https://thumb.wikimedia.org/" + name + ".jpg",
    descriptionurl: hint(name).creditUrl, thumbwidth: 960, thumbheight: 600,
    extmetadata: { Artist: { value: "<b>Photographer</b>" }, LicenseShortName: { value: "CC BY-SA 4.0" } } }] });
  const result = await verifiedCommonsImages([hint("Missing"), hint("Broken"), hint("Real")], (input) => {
    const url = String(input);
    if (url.startsWith("https://commons.wikimedia.org/w/api.php")) return Promise.resolve(Response.json({ query: { pages: [page("Real"), page("Broken")] } }));
    return Promise.resolve(new Response(null, { status: url.endsWith("/Real.jpg") ? 206 : 404, headers: { "Content-Type": "image/jpeg" } }));
  });
  assertEquals(result.map(i => [i.url, i.credit, i.license, i.lead]), [["https://thumb.wikimedia.org/Real.jpg", "Photographer", "CC BY-SA 4.0", true]]);
});
