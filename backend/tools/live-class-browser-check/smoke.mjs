// Real Chromium smoke for the normal teacher and projector entry points.
// Run only against a disposable stack with generated fixture accounts.
import assert from "node:assert/strict";
import { createHmac } from "node:crypto";
import { mkdir } from "node:fs/promises";

const required = (name) => {
  const value = process.env[name];
  if (!value) throw new Error(`Missing ${name}`);
  return value;
};

function totp(secret, now = Date.now()) {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes = [];
  let bits = 0;
  let pending = 0;
  for (const character of secret.toUpperCase().replace(/=+$/, "")) {
    const digit = alphabet.indexOf(character);
    assert(digit >= 0, "Fixture MFA secret is base32");
    pending = (pending << 5) | digit;
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      bytes.push((pending >> bits) & 255);
    }
  }
  const counter = Buffer.alloc(8);
  counter.writeBigUInt64BE(BigInt(Math.floor(now / 30000)));
  const hash = createHmac("sha1", Buffer.from(bytes)).update(counter).digest();
  return String((hash.readUInt32BE(hash.at(-1) & 15) & 0x7fffffff) % 1000000).padStart(6, "0");
}

const url = new URL(required("LIVE_BROWSER_URL"));
assert(["127.0.0.1", "localhost"].includes(url.hostname), "Use only the isolated local stack");
const { chromium } = await import(process.env.LIVE_PLAYWRIGHT_MODULE || "playwright-core");
const browser = await chromium.launch({ executablePath: process.env.LIVE_CHROMIUM || "/usr/bin/chromium" });
try {
  const context = await browser.newContext();
  const host = await context.newPage();
  await host.goto(new URL("/teacher/live", url).href);
  await host.getByLabel("Email", { exact: true }).fill(required("LIVE_BROWSER_EMAIL"));
  await host.getByLabel("Password", { exact: true }).fill(required("LIVE_BROWSER_PASSWORD"));
  await host.getByRole("button", { name: "Sign in", exact: true }).click();
  const mfa = host.getByLabel("Authentication code", { exact: true });
  await mfa.waitFor({ timeout: 15000 });
  const classrooms = host.getByLabel("Class", { exact: true });
  for (let attempt = 0; attempt < 2; attempt++) {
    await mfa.fill(totp(required("LIVE_BROWSER_TOTP")));
    await host.getByRole("button", { name: "Verify code", exact: true }).click();
    try {
      await classrooms.waitFor({ timeout: 5000 });
      break;
    } catch (error) {
      if (attempt || !await host.getByText("That code did not verify.", { exact: false }).isVisible()) throw error;
      // The fixture enrolls its authenticator just before this browser signs in.
      // A provider enforcing one use per interval needs the next synthetic code.
      await new Promise((resolve) => setTimeout(resolve, 30_100 - Date.now() % 30_000));
    }
  }
  await classrooms.waitFor({ timeout: 15000 });
  await classrooms.selectOption(required("LIVE_BROWSER_CLASS_ID"));
  const prompt = "Synthetic room poll";
  await host.getByLabel("Prompt", { exact: true }).first().fill(prompt);
  await host.getByLabel("Option 1", { exact: true }).first().fill("Blue");
  await host.getByLabel("Option 2", { exact: true }).first().fill("Green");
  await host.getByRole("button", { name: "Start live class", exact: true }).click();
  await host.getByRole("button", { name: "Pair projector", exact: true }).click();

  const [display] = await Promise.all([
    context.waitForEvent("page"),
    host.getByRole("link", { name: "Open projector", exact: true }).click(),
  ]);
  await display.waitForURL((current) => current.pathname === "/teacher/live/display" && !current.hash);
  const displayURL = new URL(display.url());
  assert.equal(displayURL.search, "");
  assert.equal(displayURL.hash, "");
  assert.equal(await display.evaluate(() => window.opener === null), true);
  const observed = display.locator("#display-prompt").filter({ hasText: prompt });
  await host.getByRole("button", { name: "Open step", exact: true }).click();
  await observed.waitFor({ timeout: 15000 });
  for (const label of ["End session", "Open step", "Pair projector", "Correct option"]) {
    assert.equal(await display.getByRole("button", { name: label, exact: true }).count(), 0);
  }
  assert.equal(await display.getByText(required("LIVE_BROWSER_EMAIL"), { exact: false }).count(), 0);
  if (process.env.LIVE_BROWSER_CAPTURE_DIR) {
    await mkdir(process.env.LIVE_BROWSER_CAPTURE_DIR, { recursive: true });
    await display.screenshot({ path: `${process.env.LIVE_BROWSER_CAPTURE_DIR}/projector-poll.png` });
  }

  await host.getByRole("button", { name: "Close step", exact: true }).click();
  const reveal = host.getByRole("button", { name: "Reveal results", exact: true });
  await reveal.waitFor();
  // Receive through the authoritative close plus the 1.5-second grace window.
  await new Promise((resolve) => setTimeout(resolve, 1600));
  await reveal.click();
  host.once("dialog", (dialog) => dialog.accept());
  await host.getByRole("button", { name: "End session", exact: true }).click();
  await observed.waitFor({ state: "hidden", timeout: 15000 });
  console.log("Chromium: staff password and TOTP, class selection, paired display, poll and end passed.");
} finally {
  await browser.close();
}
