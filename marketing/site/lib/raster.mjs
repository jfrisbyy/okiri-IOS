// Headless Chromium through Playwright, used for PNG cards (OG images, pins), worksheet PDFs
// and the build's screenshot check. Optional: when Playwright is not installed the build skips
// rasterising and says so. Looks for a local install, then the global npm root.
import { createRequire } from "node:module";
import { execSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";

let cached;

export async function loadPlaywright() {
  if (cached !== undefined) return cached;
  cached = null;
  const req = createRequire(import.meta.url);
  const candidates = ["playwright"];
  try { candidates.push(path.join(execSync("npm root -g", { stdio: ["ignore", "pipe", "ignore"] }).toString().trim(), "playwright")); } catch { /* no npm */ }
  candidates.push("/opt/node22/lib/node_modules/playwright", "/usr/local/lib/node_modules/playwright");
  for (const c of candidates) {
    try {
      cached = req(c);
      break;
    } catch { /* next */ }
  }
  return cached;
}

/** OKIRI_OFFLINE=1 (the dry-run day sets it): pages may load only local files and localhost (the build's own
 * preview server); remote requests are aborted and listed. */
function offline() {
  return process.env.OKIRI_OFFLINE === "1";
}

async function guard(page) {
  if (!offline()) return;
  await page.route("**/*", (route) => {
    const url = route.request().url();
    if (/^(file|data|blob|about):/.test(url) || /^https?:\/\/(127\.0\.0\.1|localhost|\[::1\])(:\d+)?\//.test(url)) return route.continue();
    Raster.blocked.push(url);
    return route.abort();
  });
}

export class Raster {
  static blocked = [];

  static async open() {
    const pw = await loadPlaywright();
    if (!pw) return null;
    try {
      const browser = await pw.chromium.launch({ args: ["--allow-file-access-from-files"] });
      return new Raster(browser);
    } catch {
      return null;
    }
  }
  constructor(browser) { this.browser = browser; }

  async png(html, out, width, height) {
    const page = await this.browser.newPage({ viewport: { width, height }, deviceScaleFactor: 1 });
    await guard(page);
    const tmp = `${out}.tmp.html`;
    fs.mkdirSync(path.dirname(out), { recursive: true });
    fs.writeFileSync(tmp, html);
    await page.goto(`file://${tmp}`);
    await page.evaluate(() => document.fonts.ready);
    await page.screenshot({ path: out, type: "png" });
    await page.close();
    fs.unlinkSync(tmp);
    return out;
  }

  /** Prints a built page (served from file:// or http) to an A4 PDF. */
  async pdf(url, out) {
    const page = await this.browser.newPage();
    await guard(page);
    await page.goto(url, { waitUntil: "load" });
    await page.emulateMedia({ media: "print" });
    fs.mkdirSync(path.dirname(out), { recursive: true });
    await page.pdf({ path: out, format: "A4", printBackground: true, margin: { top: "14mm", bottom: "14mm", left: "14mm", right: "14mm" } });
    await page.close();
    return out;
  }

  async close() { await this.browser.close(); }
}
