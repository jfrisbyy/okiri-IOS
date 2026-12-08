// Renders built pages in headless Chromium at phone width, saves full-page screenshots and
// returns the console errors and failed same-origin requests per page. The build check.
import path from "node:path";
import fs from "node:fs";
import { loadPlaywright } from "./raster.mjs";
import { startServer } from "./serve.mjs";

export async function screenshots(root, urls, outDir, { width = 390, height = 844, fullPage = true, interact = null } = {}) {
  const pw = await loadPlaywright();
  if (!pw) throw new Error("Playwright is not available");
  const srv = await startServer(root, { sink: { append: async () => {} } });
  const browser = await pw.chromium.launch();
  const results = [];
  try {
    for (const u of urls) {
      const ctx = await browser.newContext({ viewport: { width, height }, deviceScaleFactor: 2, isMobile: true, hasTouch: true });
      const page = await ctx.newPage();
      const errors = [];
      page.on("pageerror", (e) => errors.push(`pageerror: ${e.message}`));
      page.on("console", (m) => m.type() === "error" && !/net::ERR|Failed to load resource/.test(m.text()) && errors.push(`console: ${m.text()}`));
      page.on("requestfailed", (r) => r.url().startsWith(srv.url) && errors.push(`requestfailed: ${r.url()}`));
      page.on("response", (r) => r.url().startsWith(srv.url) && r.status() >= 400 && errors.push(`http ${r.status()}: ${r.url()}`));
      await page.goto(`${srv.url}${u}`, { waitUntil: "networkidle" }).catch((e) => errors.push(`goto: ${e.message}`));
      if (interact) await interact(page, u).catch((e) => errors.push(`interact: ${e.message}`));
      const overflow = await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
      const file = path.join(outDir, `${u.replace(/^\/|\/$/g, "").replace(/\//g, "_") || "home"}.png`);
      fs.mkdirSync(outDir, { recursive: true });
      await page.screenshot({ path: file, fullPage });
      results.push({ url: u, file, errors, horizontal_overflow_px: overflow });
      await ctx.close();
    }
  } finally {
    await browser.close();
    await srv.close();
  }
  return results;
}
