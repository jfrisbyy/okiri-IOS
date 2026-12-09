// Real Chromium smoke for the normal teacher and projector entry points.
// Run only against a disposable stack with generated fixture accounts.
import assert from "node:assert/strict";
import { createHmac } from "node:crypto";
import { mkdir } from "node:fs/promises";
import { setTimeout as wait } from "node:timers/promises";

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
  const classID = required("LIVE_BROWSER_CLASS_ID");
  await classrooms.selectOption(classID);
  const prompt = "Synthetic room poll";
  const studentTokens = [process.env.LIVE_BROWSER_STUDENT_TOKEN_A, process.env.LIVE_BROWSER_STUDENT_TOKEN_B];
  const full = studentTokens.every(Boolean);
  const drafts = (kind) => host.locator(`.draft[data-kind="${kind}"]`);
  const button = (name) => host.getByRole("button", { name, exact: true });
  const poll = { kind: "poll", prompt };
  const questions = [1, 2].map((index) => ({ kind: "quiz", prompt: `Synthetic quiz ${index}` }));
  const exit = [1, 2, 3].map((index) => ({ kind: "exit", prompt: `Synthetic exit ${index}` }));
  const card = { kind: "card" };
  const steps = full ? [card, poll, ...questions, ...exit] : [poll];
  if (full) {
    await drafts("poll").getByRole("button", { name: "Remove step" }).click();
    await button("Add shared card").click();
    await drafts("card").getByLabel("Approved source ID").fill(required("LIVE_BROWSER_SOURCE_ID"));
    await drafts("card").getByLabel("Source revision").fill(required("LIVE_BROWSER_SOURCE_REVISION"));
    await button("Add poll").click();
  }
  for (const step of steps) {
    if (step.kind === "card") continue;
    if (step.kind === "quiz") await button("Add quiz question").click();
    if (step.kind === "exit") await button("Add exit question").click();
    const editor = drafts(step.kind).last();
    await editor.getByLabel("Prompt", { exact: true }).fill(step.prompt);
    await editor.getByLabel("Option 1", { exact: true }).fill("Blue");
    await editor.getByLabel("Option 2", { exact: true }).fill("Green");
    if (step.kind !== "poll") await editor.getByLabel("Teacher approved").check();
  }
  const started = host.waitForResponse((response) =>
    response.url().endsWith("/teacher/live/api") && response.request().postDataJSON()?.operation === "start"
  );
  await button("Start live class").press("Enter");
  const startResponse = await started;
  assert.equal(startResponse.status(), 200, "Teacher starts the authored plan");
  const { sessionID } = await startResponse.json();
  async function learner(token, operation, fields = {}) {
    const response = await context.request.post(required("LIVE_API_URL"), {
      headers: { authorization: `Bearer ${token}`, apikey: required("LIVE_SUPABASE_PUBLIC_KEY") },
      data: { operation, classID, sessionID, ...fields },
    });
    assert.equal(response.status(), 200, `Signed-in learner ${operation}`);
    const result = await response.json();
    assert.equal(result.role, "student");
    assert.equal(result.sessionID, sessionID);
    return result;
  }
  if (full) assert.equal((await learner(studentTokens[0], "snapshot")).phase, "lobby");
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
  for (const label of ["End session", "Open step", "Pair projector", "Correct option"]) {
    assert.equal(await display.getByRole("button", { name: label, exact: true }).count(), 0);
  }
  assert.equal(await display.getByText(required("LIVE_BROWSER_EMAIL"), { exact: false }).count(), 0);
  const captureDir = process.env.LIVE_BROWSER_CAPTURE_DIR;
  if (captureDir) await mkdir(captureDir, { recursive: true });
  async function capture(name) {
    if (!captureDir) return;
    await display.screenshot({ path: `${captureDir}/projector-${name}.png` });
    await host.screenshot({ path: `${captureDir}/staff-${name}.png`, mask: [host.locator("#display-code")] });
  }
  const displayPrompt = display.locator("#display-prompt");
  let pollingDisplay;
  let releaseRetry;
  for (const [index, step] of steps.entries()) {
    await button("Open step").click();
    await button("Close step").waitFor();
    let active;
    if (full) {
      active = await learner(studentTokens[0], "snapshot");
      const late = await learner(studentTokens[1], "snapshot");
      assert.equal(active.phase, "open");
      assert.equal(late.step?.id, active.step?.id);
      assert.equal(active.step?.kind, step.kind);
      assert.equal(active.result, undefined);
      assert.equal(active.step?.correctOptionID, undefined);
      if (step.kind === "card") assert(active.step.caption, "The approved shared card has captions");
    }
    const text = step.prompt ?? active.step.prompt;
    await displayPrompt.filter({ hasText: text }).waitFor({ timeout: 15000 });
    assert.equal(await display.getByText("Correct answer", { exact: false }).count(), 0);
    if (step.kind === "card") await display.getByText(active.step.caption, { exact: true }).waitFor();
    const stage = `${String(index + 1).padStart(2, "0")}-${step.kind}`;
    await capture(`${stage}-open`);
    if (full && index === 1) {
      let failures = 0;
      const retryRelease = new Promise((resolve) => { releaseRetry = resolve; });
      let retryConnected;
      const retry = new Promise((resolve) => { retryConnected = resolve; });
      pollingDisplay = await context.newPage();
      await pollingDisplay.route("**/teacher/live/api", async (route) => {
        if (route.request().headers().accept !== "text/event-stream") return route.continue();
        if (++failures === 2) {
          retryConnected();
          await retryRelease;
        }
        return route.abort("connectionreset");
      });
      await pollingDisplay.goto(new URL("/teacher/live/display", url).href);
      const pairingCode = pollingDisplay.getByLabel("Display code");
      await pairingCode.fill(await host.locator("#display-code").inputValue());
      await pairingCode.press("Enter");
      await Promise.race([
        retry,
        wait(10000, undefined, { ref: false }).then(() => { throw new Error("Projector did not retry its stream"); }),
      ]);
    }
    if (full && step.kind !== "card") {
      for (const token of studentTokens) {
        const ballot = await learner(token, "submit", { stepID: active.step.id, optionID: "option-1" });
        assert.equal(ballot.submission?.status, "accepted");
      }
    }
    await button("Close step").click();
    if (step.kind !== "card") {
      const reveal = button("Reveal results");
      await reveal.waitFor();
      // Receive through the authoritative close plus the 1.5-second grace window.
      await new Promise((resolve) => setTimeout(resolve, 1600));
      await reveal.click();
      if (full) {
        await display.getByText("2 responses", { exact: false }).waitFor({ timeout: 15000 });
        const revealed = await learner(studentTokens[0], "snapshot");
        assert.equal(revealed.phase, "revealed");
        assert.equal(revealed.result.counts["option-1"], 2);
        if (index === 1) {
          releaseRetry();
          await pollingDisplay.getByText("Updating every 2 seconds", { exact: true }).waitFor({ timeout: 15000 });
          await pollingDisplay.getByText("2 responses", { exact: false }).waitFor({ timeout: 15000 });
          await pollingDisplay.close();
        }
        await capture(`${stage}-reveal`);
      }
    }
    if (index + 1 < steps.length) await button("Next step").click();
  }

  host.once("dialog", (dialog) => dialog.accept());
  await host.getByRole("button", { name: "End session", exact: true }).click();
  await displayPrompt.filter({ hasText: steps.at(-1).prompt }).waitFor({ state: "hidden", timeout: 15000 });
  await capture("08-end");
  if (full) {
    assert.equal((await learner(studentTokens[0], "snapshot")).phase, "ended");
    console.log("Chromium and two signed-in learners: shared card, poll, two quizzes, three exit questions, projector polling recovery and end passed.");
  } else {
    console.log("Chromium: staff password and TOTP, class selection, paired display, poll and end passed.");
  }
} finally {
  await browser.close();
}
