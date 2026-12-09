// Real CLI and a temporary SQLite store. Every source, review and grant below is synthetic.
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { copyFileSync, cpSync, mkdtempSync, mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { projectPackMedia } from "../../supabase/functions/_shared/captions.ts";
import { projectStarterMediaExcerpt } from "../../supabase/functions/_shared/starter_transforms.ts";

const local = (path) => new URL(path, import.meta.url);
const legacy = JSON.parse(readFileSync(local("./fixtures/eo-v1/manifest.json")));
const tone = local("./fixtures/eo-v1/tone.wav");
const expiry = 10_000;
const scope = { targetLanguage: "eo", audience: "personal", storefront: "GB", playbackCountry: "GB", nowMs: expiry - 1 };
const primary = legacy.cues[0].id;
const secondary = "second-cue";

function prepare(revision, uses) {
  const pack = structuredClone(legacy);
  pack.contentVersion = revision;
  const [item] = pack.items;
  const [source] = pack.sources;
  const [assetRow] = pack.assets;
  const [probe] = pack.probes;
  item.revision = revision;
  probe.example = "Fixture usage example";
  probe.exampleTranslation = "Fixture explanation";
  const cueRow = { ...pack.cues[0], startMs: 45, endMs: 130 };
  pack.cues = [cueRow, { ...cueRow, id: secondary, startMs: 150, endMs: 260 }];
  pack.senses.push({ ...pack.senses[0], id: "second-sense", cueId: secondary });
  pack.target.refs.cueIds.push(secondary);
  pack.target.refs.senseIds.push("second-sense");
  const asset = {
    id: assetRow.id, provider: "fixture", providerId: "synthetic-audio",
    canonicalUrl: "https://fixture.invalid/media/audio.wav", sha256: assetRow.sha256,
    window: { startMs: 30, endMs: 270 },
  };
  const evidence = {
    itemId: item.id, revision, editionId: `fixture-edition-${revision}`, targetLanguage: "eo", sourceLanguage: "eo",
    source: { kind: "story", id: source.id, canonicalUrl: "https://fixture.invalid/source", seriesId: source.seriesId },
    creator: { id: "fixture-creator", role: "creator", displayName: "Fixture Creator" },
    publisher: { id: "fixture-publisher", role: "publisher", displayName: "Fixture Publisher" },
    attribution: "Synthetic media rights replay",
    review: { status: "approved", evidence: "Synthetic cue and asset review for this test only" },
    rights: {
      status: "cleared", licence: "CC0-1.0", evidence: "Synthetic, scoped grant for this test only",
      uses, storefrontBlocks: [], audiences: ["personal"], audienceGrants: { personal: expiry },
    },
    asset,
    playback: {
      status: "verified", assetId: asset.id, providerId: asset.providerId, durationMs: 300,
      evidence: "Synthetic fixture WAV duration and synthetic reviewed window",
      region_allowed: null, region_blocked: null,
    },
  };
  const cues = pack.cues.map((cue, index) => ({
    ...cue, itemRevision: revision, revision, editionId: evidence.editionId, language: "eo",
    text: index === 0 ? "𐐀 cue" : "𐐀 next", evidence: "Synthetic cue revision and UTF-16 review",
    annotations: [{ start: 3, end: index === 0 ? 6 : 7, senseId: pack.senses[index].id, exampleProbeIds: [probe.id] }],
  }));
  const bundle = { evidence, cues };
  const excerpts = cues.map(({ id }) => projectStarterMediaExcerpt(bundle, id, scope));
  for (const excerpt of excerpts) {
    assert(excerpt, "starter projection required before creating importer input");
    assert.equal(excerpt.reference.itemId, item.id);
    assert.equal(excerpt.reference.assetSha256, assetRow.sha256);
    assert.deepEqual(excerpt.reference.window, asset.window);
  }
  item.media = bundle;
  return { pack, excerpts };
}

const scratch = mkdtempSync(join(tmpdir(), "okiri-media-pack-"));
const store = join(scratch, "packs.sqlite");
const output = join(scratch, "active.json");
const cli = (args, errorCode) => {
  const result = spawnSync("python3", [fileURLToPath(local("./import_pack.py")), ...args], {
    encoding: "utf8", env: { ...process.env, PYTHONDONTWRITEBYTECODE: "1" },
  });
  if (result.error) throw result.error;
  assert.equal(result.status, errorCode ? 2 : 0, result.stderr || result.stdout);
  const receipt = JSON.parse(errorCode ? result.stderr : result.stdout);
  if (errorCode) assert.equal(receipt.code, errorCode);
  return receipt;
};
function materialize(name, pack) {
  const path = join(scratch, name);
  mkdirSync(path);
  writeFileSync(join(path, "manifest.json"), JSON.stringify(pack));
  if (pack.assets.length) copyFileSync(tone, join(path, "tone.wav"));
  return path;
}
function active() {
  cli(["export", store, output, "--allow-synthetic"]);
  return JSON.parse(readFileSync(output));
}
async function bindAuthority(name, artifact) {
  const directory = join(scratch, name);
  cpSync(fileURLToPath(local("../../supabase/functions/_shared/")), directory, { recursive: true });
  writeFileSync(join(directory, "active_target_packs.json"), JSON.stringify(artifact));
  const { readActiveStarterMediaExcerpt } = await import(pathToFileURL(join(directory, "starter_transforms.ts")));
  return (reference, { nowMs, ...request }) => {
    const clock = Date.now;
    try {
      Date.now = () => nowMs;
      return readActiveStarterMediaExcerpt(reference, request);
    } finally {
      Date.now = clock;
    }
  };
}
function reviewedArtifactSimulation(exported) {
  // This test-only copy simulates the authority signal. The CLI fixture, original export and checked-in artifact retain their real flags.
  const copy = structuredClone(exported);
  copy.targets[0].synthetic = false;
  return copy;
}

try {
  const v1 = prepare(1, ["excerpt", "caption_overlay"]);
  const v2 = prepare(2, ["excerpt", "caption_overlay", "annotation", "return"]);
  const v1Bundle = v1.pack.items[0].media;
  assert.deepEqual(projectPackMedia(v1Bundle.evidence, { ...scope, use: "annotation" }, v1Bundle.cues[0]), {
    ok: false, reason: "use_not_permitted",
  });
  const v2Bundle = v2.pack.items[0].media;
  const onlyReturn = { ...v2Bundle.evidence, rights: { ...v2Bundle.evidence.rights, uses: ["return"] } };
  const returnOnly = projectPackMedia(onlyReturn, { ...scope, use: "return" }, v2Bundle.cues[0]);
  assert(returnOnly.ok && returnOnly.locator);
  assert.equal(returnOnly.cue, null);
  assert.equal(projectPackMedia(onlyReturn, { ...scope, use: "caption_overlay" }, v2Bundle.cues[0]).ok, false);
  const onlyAnnotation = { ...onlyReturn, rights: { ...onlyReturn.rights, uses: ["annotation"] } };
  const annotationOnly = projectPackMedia(onlyAnnotation, { ...scope, use: "annotation" }, v2Bundle.cues[0]);
  assert(annotationOnly.ok && annotationOnly.annotations.length);
  assert.equal(annotationOnly.cue, null);
  assert.equal(projectPackMedia(onlyAnnotation, { ...scope, use: "caption_overlay" }, v2Bundle.cues[0]).ok, false);
  assert.equal(projectPackMedia(onlyAnnotation, { ...scope, use: "return" }, v2Bundle.cues[0]).ok, false);

  const bad = structuredClone(v1.pack);
  bad.items[0].media.cues[0].annotations[0].exampleProbeIds = ["missing-example"];
  const invalid = cli(["stage", store, materialize("bad", bad)], "BROKEN_REFERENCE");
  assert.match(invalid.path, /exampleProbeIds/);
  const badOffset = structuredClone(v1.pack);
  badOffset.items[0].media.cues[0].annotations[0].start = 1;
  assert.match(cli(["dry-run", materialize("bad-offset", badOffset)], "INVALID_FIELD").path, /annotations/);
  const badText = structuredClone(v1.pack);
  badText.items[0].media.cues[0].text = "\ud800 cue";
  assert.match(cli(["stage", store, materialize("bad-text", badText)], "INVALID_FIELD").path, /cues\[0\]\.text$/);
  const v1Path = materialize("v1", v1.pack);
  assert.equal(cli(["stage", store, v1Path]).status, "staged");
  assert.equal(cli(["stage", store, v1Path]).status, "already_staged");
  assert.equal(cli(["activate", store, "eo", "1"]).status, "activated");
  cli(["export", store, output], "SYNTHETIC_EXPORT");
  const phase1 = active();
  assert.deepEqual(phase1.targets[0].items[0].media, v1Bundle);
  const readSynthetic = await bindAuthority("synthetic-authority", phase1);
  assert.equal(readSynthetic(v1.excerpts[0].reference, scope), null);
  const missingProvenance = structuredClone(phase1);
  delete missingProvenance.targets[0].synthetic;
  const readMissingProvenance = await bindAuthority("missing-provenance-authority", missingProvenance);
  assert.equal(readMissingProvenance(v1.excerpts[0].reference, scope), null);
  const readV1 = await bindAuthority("reviewed-v1-simulation", reviewedArtifactSimulation(phase1));
  for (const excerpt of v1.excerpts) {
    const reread = readV1(excerpt.reference, scope);
    assert.deepEqual(reread, excerpt);
    assert.deepEqual(reread.permissions, { overlay: true, annotation: false, return: false });
    assert(reread.displayCue);
    assert.equal(reread.displayCue.annotations, undefined);
    assert.deepEqual(reread.annotations, []);
    assert.equal(reread.returnTarget, null);
  }

  const staleItem = structuredClone(v1.pack);
  staleItem.contentVersion = 9;
  staleItem.items[0].media.cues[0].text = "𐐀 old";
  assert.equal(cli(["stage", store, materialize("stale-item", staleItem)]).status, "staged");
  cli(["activate", store, "eo", "9"], "STALE_REVISION");
  assert.deepEqual(active(), phase1);

  assert.equal(cli(["stage", store, materialize("v2", v2.pack)]).status, "staged");
  assert.equal(cli(["activate", store, "eo", "2"]).status, "activated");
  const phase2 = active();
  const readV2 = await bindAuthority("reviewed-v2-simulation", reviewedArtifactSimulation(phase2));
  const current = v2.excerpts.map(({ reference }) => readV2(reference, scope));
  assert.deepEqual(current, v2.excerpts);
  assert.deepEqual(current.map(({ reference }) => reference.cueId), [primary, secondary]);
  for (let index = 0; index < current.length; index++) {
    const excerpt = current[index];
    assert.deepEqual(excerpt.permissions, { overlay: true, annotation: true, return: true });
    assert.deepEqual(excerpt.annotations, v2Bundle.cues[index].annotations);
    assert.deepEqual(excerpt.returnTarget.cueRange, excerpt.reference.cueRange);
    assert.equal(excerpt.returnTarget.cueRevision, 2);
    assert.equal(excerpt.returnTarget.assetSha256, excerpt.reference.assetSha256);
    assert.equal(excerpt.returnTarget.text, undefined);
    assert.equal(readV2(v1.excerpts[index].reference, scope), null);
    assert.equal(readV2(excerpt.reference, { ...scope, nowMs: expiry }), null);
    for (const use of ["caption_overlay", "annotation", "return"]) {
      assert.deepEqual(projectPackMedia(v2Bundle.evidence, { ...scope, use, nowMs: expiry }, v2Bundle.cues[index]), {
        ok: false, reason: "audience_grant_expired",
      });
    }
  }
  assert.equal(readV2({ ...current[0].reference, cueRevision: 1 }, scope), null);
  assert.equal(readV2({ ...current[0].reference, window: { startMs: 0, endMs: 270 } }, scope), null);
  assert.equal(readV2({ ...current[0].reference, audience: "other" }, scope), null);
  const retiredSense = reviewedArtifactSimulation(phase2);
  retiredSense.targets[0].target.refs.senseIds = ["second-sense"];
  const readRetiredSense = await bindAuthority("reviewed-retired-sense-simulation", retiredSense);
  assert.deepEqual(readRetiredSense(current[0].reference, scope).permissions, { overlay: true, annotation: false, return: true });
  assert.deepEqual(readRetiredSense(current[0].reference, scope).annotations, []);

  const withdrawal = JSON.parse(readFileSync(local("./fixtures/eo-v2-withdrawn/manifest.json")));
  withdrawal.contentVersion = 3;
  withdrawal.items[0].revision = 3;
  assert.equal(cli(["stage", store, materialize("withdrawal", withdrawal)]).status, "staged");
  assert.equal(cli(["activate", store, "eo", "3"]).status, "activated");
  const readV3 = await bindAuthority("reviewed-withdrawn-simulation", reviewedArtifactSimulation(active()));
  for (const excerpt of [...v1.excerpts, ...v2.excerpts]) {
    assert.equal(readV3(excerpt.reference, scope), null);
  }
  cli(["asset", store, legacy.assets[0].sha256, join(scratch, "withdrawn.wav")], "INACTIVE_ASSET");
  cli(["rollback", store, "eo", "2"], "WITHDRAWN_ITEM");
  console.log(JSON.stringify({
    evidence: "synthetic source, reviewed-artifact simulation and real registry, captions, starter projection and Python SQLite CLI",
    item: v1.excerpts[0].reference.itemId,
    cues: [primary, secondary],
    v1: "display-only; duplicate stage preserved bindings; synthetic and missing-provenance artifacts refused",
    v2: "old edition denied for both excerpts; distinct permissions and exact grant expiry verified",
    v3: "both editions denied; asset export and rollback refused after withdrawal",
  }));
} finally {
  rmSync(scratch, { recursive: true, force: true });
}
