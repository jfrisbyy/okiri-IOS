import assert from "node:assert/strict";
import {
  activateKidsCatalogue,
  exportKidsCatalogue,
  importKidsCatalogue,
  type KidsCatalogueEntry,
  type KidsCatalogueSourceSnapshot,
  MemoryKidsCatalogueOrigin,
  MemoryKidsCatalogueStore,
  readKidsCatalogue,
  refreshKidsCatalogue,
  rollbackKidsCatalogue,
} from "../_shared/kids_catalogue.ts";
import type { KidsCatalogueRow } from "../_shared/kids_eligibility.ts";

const NOW = Date.parse("2026-01-01T00:00:00Z");

function entry(id: string, overrides: Partial<KidsCatalogueRow> = {}): KidsCatalogueEntry {
  return {
    assetRef: `audio/${id}-r1.opus`,
    title: id,
    attribution: "Synthetic Okiri recording",
    item: {
      id,
      revision: "r1",
      kind: "rhyme",
      language: "fr",
      level: "A1",
      maturity: "all",
      flags: {},
      appeal: { little_kids: 1 },
      source: { kind: "first_party", channelId: "okiri-kids" },
      rights: { status: "granted", expiresAt: null, revision: "r1" },
      review: {
        status: "approved",
        version: "review-1",
        revision: "r1",
        language: "passed",
        suitability: "passed",
        human: "passed",
      },
      withdrawn: false,
      ...overrides,
    },
  };
}

function snapshot(
  version: number,
  rows: readonly KidsCatalogueEntry[],
  overrides: Partial<KidsCatalogueSourceSnapshot> = {},
): KidsCatalogueSourceSnapshot {
  return { version, publishedAt: NOW, validUntil: NOW + 60_000, rows, withdrawnAssetRefs: [], withdrawnItemIds: [], ...overrides };
}

Deno.test("a repeated import keeps stable reviewed assets and allowlists transfer fields", async () => {
  const clean = entry("approved");
  const extra = {
    ...clean,
    household: { profile: "fixture-user", progress: 6 },
    item: {
      ...clean.item,
      privateFile: "fixture-private-file",
      review: { ...clean.item.review, reviewerId: "fixture-reviewer" },
      source: { ...clean.item.source, workspaceId: "fixture-workspace" },
    },
  };
  const origin = new MemoryKidsCatalogueOrigin(snapshot(1, [
    extra,
    entry("pending", { review: { ...clean.item.review, status: "pending" } }),
    entry("expired", { rights: { ...clean.item.rights, expiresAt: NOW } }),
    entry("unclear", { rights: { ...clean.item.rights, status: "unclear" } }),
    entry("fixture-private-class-post", { source: { kind: "classroom_upload", channelId: "fixture-class" } }),
    { ...entry("external"), assetRef: "https://example.invalid/file" },
  ]));
  const kids = new MemoryKidsCatalogueStore();
  const manifest = await exportKidsCatalogue(origin, NOW);
  assert.deepEqual(manifest.rows, [clean]);
  assert.doesNotMatch(
    JSON.stringify(manifest),
    /fixture-(?:user|private|class|reviewer|workspace)|pending|expired|unclear|external|https:/,
  );
  await importKidsCatalogue(kids, manifest, NOW);
  await importKidsCatalogue(kids, manifest, NOW + 1);
  assert.equal(await readKidsCatalogue(kids, NOW + 1), null);
  await activateKidsCatalogue(kids, 1, NOW + 1);
  assert.deepEqual(await readKidsCatalogue(kids, NOW + 1), { version: 1, safetyVersion: 1, validUntil: NOW + 60_000, rows: [clean] });
  await assert.rejects(importKidsCatalogue(kids, { ...manifest, rows: [entry("replacement")] }, NOW + 1), /conflicting/);
  assert.deepEqual((await readKidsCatalogue(kids, NOW + 1))?.rows, [clean]);
});

Deno.test("an interrupted activation leaves the previous permitted version and applies withdrawals before rollback", async () => {
  const rhyme = entry("rhyme");
  const story = entry("story", { kind: "story", maturity: "10+", appeal: { tweens: 1 } });
  const origin = new MemoryKidsCatalogueOrigin(snapshot(1, [rhyme, story]));
  const kids = new MemoryKidsCatalogueStore();
  await refreshKidsCatalogue(origin, kids, NOW);
  assert.deepEqual((await readKidsCatalogue(kids, NOW))?.rows, [rhyme, story]);

  origin.replace(snapshot(2, [rhyme, entry("second-rhyme")], { publishedAt: NOW + 1, withdrawnAssetRefs: [story.assetRef] }));
  await assert.rejects(
    refreshKidsCatalogue(origin, kids, NOW + 1, () => {
      throw new Error("interrupted");
    }),
    /interrupted/,
  );
  assert.deepEqual(await readKidsCatalogue(kids, NOW + 1), { version: 1, safetyVersion: 2, validUntil: NOW + 60_000, rows: [rhyme] });

  await refreshKidsCatalogue(origin, kids, NOW + 2);
  assert.equal((await readKidsCatalogue(kids, NOW + 2))?.version, 2);
  const originWithoutTombstone = new MemoryKidsCatalogueOrigin(snapshot(3, [rhyme, story], { publishedAt: NOW + 3 }));
  await refreshKidsCatalogue(originWithoutTombstone, kids, NOW + 3);
  await rollbackKidsCatalogue(kids, 1, NOW + 3);
  assert.deepEqual(await readKidsCatalogue(kids, NOW + 3), { version: 1, safetyVersion: 3, validUntil: NOW + 60_000, rows: [rhyme] });
  assert.equal(await readKidsCatalogue(kids, NOW + 60_000), null);
});

Deno.test("a refreshed full snapshot applies omissions and current review on older packs", async () => {
  const initial = entry("retained");
  const edited = entry("retained", { maturity: "10+", appeal: { tweens: 1 } });
  const oldAsset = entry("asset-swap");
  const swapWithoutReview = { ...oldAsset, assetRef: "audio/asset-swap-new.opus" };
  const assetSwap = {
    ...swapWithoutReview,
    title: "Revised asset title",
    item: {
      ...oldAsset.item,
      revision: "r2",
      rights: { ...oldAsset.item.rights, revision: "r2" },
      review: { ...oldAsset.item.review, revision: "r2" },
    },
  };
  const origin = new MemoryKidsCatalogueOrigin(snapshot(1, [initial, entry("omitted"), oldAsset]));
  const kids = new MemoryKidsCatalogueStore();
  await refreshKidsCatalogue(origin, kids, NOW);
  origin.replace(snapshot(2, [edited, swapWithoutReview]));
  await assert.rejects(refreshKidsCatalogue(origin, kids, NOW + 1), /conflicting Kids catalogue revision asset/);
  assert.equal((await readKidsCatalogue(kids, NOW + 1))?.safetyVersion, 1);
  origin.replace(snapshot(3, [edited, { ...oldAsset, title: "Unreviewed title change" }]));
  await assert.rejects(refreshKidsCatalogue(origin, kids, NOW + 1), /conflicting Kids catalogue revision title/);
  assert.deepEqual((await readKidsCatalogue(kids, NOW + 1))?.rows.find((row) => row.item.id === oldAsset.item.id), oldAsset);
  origin.replace(snapshot(4, [edited, assetSwap]));
  await refreshKidsCatalogue(origin, kids, NOW + 1, async () => {
    assert.deepEqual((await readKidsCatalogue(kids, NOW + 1))?.rows, [edited]);
  });
  assert.deepEqual((await readKidsCatalogue(kids, NOW + 1))?.rows, [assetSwap, edited]);
  await rollbackKidsCatalogue(kids, 1, NOW + 1);
  assert.deepEqual((await readKidsCatalogue(kids, NOW + 1))?.rows, [edited]);
});

Deno.test("item removals survive missed versions and a refresh cannot race a newer activation", async () => {
  const rhyme = entry("rhyme");
  const origin = new MemoryKidsCatalogueOrigin(snapshot(1, [rhyme]));
  const kids = new MemoryKidsCatalogueStore();
  await refreshKidsCatalogue(origin, kids, NOW);
  origin.replace(snapshot(2, [entry("rhyme", { withdrawn: true })]));
  origin.replace(snapshot(3, [entry("new-rhyme"), rhyme]));
  const manifest = await exportKidsCatalogue(origin, NOW + 1);
  assert.deepEqual(manifest.withdrawnItemIds, [rhyme.item.id]);
  assert.deepEqual(manifest.rows, [entry("new-rhyme")]);

  await assert.rejects(
    refreshKidsCatalogue(origin, kids, NOW + 1, async () => {
      origin.replace(snapshot(4, [entry("new-rhyme")]));
      await refreshKidsCatalogue(origin, kids, NOW + 1);
    }),
    /stale/,
  );
  assert.equal((await readKidsCatalogue(kids, NOW + 1))?.version, 4);
  await rollbackKidsCatalogue(kids, 1, NOW + 1);
  assert.deepEqual((await readKidsCatalogue(kids, NOW + 1))?.rows, []);
});

Deno.test("newer rights expiry remains effective during rollback and same-version refresh", async () => {
  const rhyme = entry("rhyme");
  const kids = new MemoryKidsCatalogueStore();
  const origin = new MemoryKidsCatalogueOrigin(snapshot(1, [rhyme]));
  await refreshKidsCatalogue(origin, kids, NOW);
  const expiresAt = NOW + 5;
  origin.replace(snapshot(2, [{ ...rhyme, item: { ...rhyme.item, rights: { ...rhyme.item.rights, expiresAt } } }]));
  await refreshKidsCatalogue(origin, kids, NOW + 1);
  await rollbackKidsCatalogue(kids, 1, NOW + 2);
  assert.equal((await readKidsCatalogue(kids, NOW + 2))?.rows[0].item.rights.expiresAt, expiresAt);
  assert.deepEqual((await readKidsCatalogue(kids, expiresAt))?.rows, []);
  await refreshKidsCatalogue(origin, kids, expiresAt);
  assert.deepEqual((await readKidsCatalogue(kids, expiresAt))?.rows, []);
});
