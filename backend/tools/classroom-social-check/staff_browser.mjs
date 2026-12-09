import assert from "node:assert/strict";
import { createHmac } from "node:crypto";
import { createRequire } from "node:module";

const fromHere = createRequire(import.meta.url);
const { chromium } = fromHere(process.env.OKIRI_PLAYWRIGHT_PATH || "playwright");
const chunks = [];
for await (const chunk of process.stdin) chunks.push(chunk);
const input = JSON.parse(Buffer.concat(chunks));

function code(secret) {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bits = [...secret.replace(/=+$/, "")].map((character) => {
    const digit = alphabet.indexOf(character);
    assert.ok(digit >= 0);
    return digit.toString(2).padStart(5, "0");
  }).join("");
  const key = Buffer.from((bits.match(/.{8}/g) ?? []).map((group) => parseInt(group, 2)));
  const counter = Buffer.alloc(8);
  counter.writeBigUInt64BE(BigInt(Math.floor(Date.now() / 30_000)));
  const bytes = createHmac("sha1", key).update(counter).digest();
  return String((bytes.readUInt32BE(bytes[bytes.length - 1] & 15) & 0x7fffffff) % 1_000_000).padStart(6, "0");
}

const browser = await chromium.launch({
  ...(process.env.OKIRI_CHROMIUM ? { executablePath: process.env.OKIRI_CHROMIUM } : {}),
  headless: true,
  args: ["--no-sandbox"],
});
try {
  const page = await browser.newPage({ viewport: { width: 1200, height: 910 } });
  page.on("response", (response) => {
    if (response.status() >= 400) console.error("Staff request rejected", {
      path: new URL(response.url()).pathname, method: response.request().method(), status: response.status(),
    });
  });
  page.setDefaultTimeout(12_000);
  await page.goto(input.url);
  await page.getByLabel("School email").fill(input.email);
  await page.getByLabel("Password").fill(input.password);
  await page.getByRole("button", { name: "Sign in", exact: true }).click();
  await page.getByLabel("Authenticator code").fill(code(input.totp));
  await page.getByRole("button", { name: "Verify", exact: true }).click();
  await page.getByRole("heading", { name: "Your classes" }).waitFor();
  assert.equal(await page.getByRole("combobox", { name: "Class", exact: true }).locator("option").count(), 2);
  await page.getByRole("combobox", { name: "Class", exact: true }).selectOption({ label: "Fixture A · fr" });
  await page.getByRole("button", { name: "Controls", exact: true }).click();
  await page.getByLabel("Student posting").selectOption("approval");
  await page.getByLabel("Recorded video", { exact: true }).check();
  await page.getByRole("button", { name: "Save controls" }).click();
  await page.getByText("Class controls saved.", { exact: true }).waitFor();
  await page.getByRole("button", { name: "Discussion", exact: true }).click();
  await page.getByLabel("Post type").selectOption("announcement");
  await page.getByLabel("Post text").fill("Bienvenue au séminaire de français");
  await page.getByRole("button", { name: "Submit", exact: true }).click();
  const post = page.locator("article").filter({ hasText: "Bienvenue au séminaire de français" });
  await post.getByRole("button", { name: "Pin", exact: true }).click();
  await post.getByRole("button", { name: "Unpin", exact: true }).waitFor();
  await page.getByLabel("Post type").selectOption("prompt");
  await page.getByLabel("Post text").fill("Quel passage avez-vous choisi pour notre discussion ?");
  await page.getByRole("button", { name: "Submit", exact: true }).click();
  await page.locator("article").filter({ hasText: "Quel passage avez-vous choisi" }).waitFor();
  if (process.env.CLASSROOM_STAFF_SCREENSHOT) {
    await page.screenshot({ path: process.env.CLASSROOM_STAFF_SCREENSHOT, fullPage: true });
  }
  await page.getByLabel("Post text").fill("Une courte vidéo pour notre discussion");
  await page.getByLabel("Photo or recorded video").setInputFiles(input.video);
  await page.getByLabel("Media description").fill("Un exemple vidéo synthétique");
  await page.getByLabel("Video caption").fill("[Sans parole]");
  await page.getByLabel("Caption end (seconds)").fill("1");
  await page.getByRole("button", { name: "Submit", exact: true }).click();
  await page.getByText("Attachment is held. Retry after the required scan or approval.", { exact: true }).waitFor();
  await page.getByRole("button", { name: "Discard draft attachment" }).click();
  await page.getByText("Draft attachment discarded.", { exact: true }).waitFor();
  await page.getByRole("button", { name: "Polls and messages" }).click();
  await page.getByLabel("Question", { exact: true }).fill("Quel texte allons-nous lire ?");
  await page.getByLabel("Option 1").fill("Un article");
  await page.getByLabel("Option 2").fill("Un extrait");
  const closes = new Date(Date.now() + 86_400_000);
  const local = new Date(closes.getTime() - closes.getTimezoneOffset() * 60000);
  await page.getByLabel("Poll closes at").fill(local.toISOString().slice(0, 16));
  await page.getByRole("button", { name: "Open poll" }).click();
  await page.getByText("Poll opened.", { exact: true }).waitFor();
  assert.equal(await page.getByLabel("Teacher-student messaging").isDisabled(), true);
  await page.getByRole("button", { name: "Review queue" }).click();
  await page.getByText("There are no items awaiting review.", { exact: true }).waitFor();
  await page.getByRole("button", { name: "Sign out" }).click();
  await page.getByRole("heading", { name: "Staff sign-in" }).waitFor();
  console.log("Chromium staff route: actual Auth password/TOTP, A-only grant directory, control update, announcement pin, prompt, scanner-unconfigured video hold/discard, poll, restricted messaging, moderation queue and sign-out passed.");
} finally {
  await browser.close();
}
