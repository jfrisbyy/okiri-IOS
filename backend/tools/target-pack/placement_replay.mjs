// Exercise the real decision against snapshots of the active authority.
import assert from "node:assert/strict";
import { copyFileSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { pathToFileURL } from "node:url";

const work = process.argv[2];
const authorityModule = join(work, "edge/_shared/target_pack.ts");
const load = (name) => JSON.parse(readFileSync(join(work, name), "utf8"));

async function authority(name, artifact) {
  const directory = join(work, name);
  mkdirSync(directory);
  copyFileSync(authorityModule, join(directory, "target_pack.ts"));
  writeFileSync(join(directory, "active_target_packs.json"), JSON.stringify(artifact));
  return import(pathToFileURL(join(directory, "target_pack.ts")));
}

// Only this test port simulates a trusted authority for fixture probes. The actual
// CLI artifacts retain their synthetic marker and deny grading in production.
function withFixtureAuthority(artifact) {
  const scoped = artifact.targets.find(({ target }) => target.code === "eo");
  return {
    schemaVersion: artifact.schemaVersion,
    targets: [scoped].map(({ target, schemaVersion, contentVersion, concepts }) => ({
      target,
      schemaVersion,
      contentVersion,
      concepts,
      synthetic: false,
    })),
  };
}

const versionOne = load("placement-active-v1.json");
const versionTwo = load("placement-active-v2.json");
const withdrawn = load("placement-withdrawn.json");
const foundation = load("FoundationContent.eo.standard.json");
const quiz = Object.freeze({
  target: foundation.target.code,
  variety: foundation.target.variety,
  contentVersion: foundation.version,
});
assert.deepEqual(quiz, { target: "eo", variety: "standard", contentVersion: 1 });

const before = await authority("placement-missing", { schemaVersion: 1, targets: [] });
assert.equal(before.packedPlacementDecision(quiz).reason, "inactive_target");
assert.equal(before.packedPlacementDecision(undefined).reason, "invalid_pack_ref");

const synthetic = await authority("placement-synthetic", versionOne);
assert.equal(synthetic.packedPlacementDecision(quiz).reason, "synthetic_pack");

const first = await authority("placement-trusted-fixture", withFixtureAuthority(versionOne));
assert.deepEqual(first.packedPlacementDecision(quiz), { v: 1, pack: quiz, eligible: true });
assert.equal(first.packedPlacementDecision({ ...quiz, variety: "other" }).reason, "variety_mismatch");
assert.equal(first.packedPlacementDecision({ ...quiz, contentVersion: 0 }).reason, "invalid_pack_ref");
assert.equal(first.packedPlacementDecision({ ...quiz, contentVersion: 2 }).reason, "revision_mismatch");
assert.equal(first.packedPlacementDecision({ ...quiz, target: "fr" }).reason, "inactive_target");
assert.deepEqual(first.packedStarterConcepts("eo"), [{ id: "greetings", level: "A1" }]);
assert.equal(first.packedFeedLanguages({}).eo.code, "eo");

const unmeasured = withFixtureAuthority(versionOne);
delete unmeasured.targets[0].target.admission;
const old = await authority("placement-no-evidence", unmeasured);
assert.equal(old.packedPlacementDecision(quiz).reason, "placement_unavailable");
assert.equal(old.packedFeedLanguages({}).eo.code, "eo");

let credits = 0;
function grade(currentAuthority, snapshot) {
  const decision = currentAuthority.packedPlacementDecision(snapshot);
  if (decision.eligible) credits++;
  return decision;
}
const latest = await authority("placement-disabled-fixture", withFixtureAuthority(versionTwo));
assert.equal(grade(latest, quiz).reason, "revision_mismatch");
assert.equal(grade(latest, { ...quiz, contentVersion: 2 }).reason, "placement_unavailable");
const removed = await authority("placement-withdrawn-fixture", withFixtureAuthority(withdrawn));
assert.equal(grade(removed, quiz).reason, "revision_mismatch");
assert.equal(grade(removed, { ...quiz, contentVersion: 3 }).reason, "placement_unavailable");
assert.equal(credits, 0);
assert.equal(grade(first, quiz).eligible, true);
assert.equal(credits, 1);
console.log("Exact pack identity authorizes fixture grading only until the active revision changes; stale and disabled requests wrote no credit");
