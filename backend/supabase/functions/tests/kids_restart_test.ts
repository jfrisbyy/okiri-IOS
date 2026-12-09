import assert from "node:assert/strict";
import {
  activateKidsCatalogue,
  type KidsCatalogueEntry,
  type KidsCatalogueManifest,
  type KidsCatalogueSourceSnapshot,
  type KidsCatalogueStore,
  MemoryKidsCatalogueOrigin,
  MemoryKidsCatalogueStore,
  refreshKidsCatalogue,
  rollbackKidsCatalogue,
} from "../_shared/kids_catalogue.ts";
import { handleKidsRequest, type KidsServiceDeps } from "../_shared/kids_service.ts";

type CatalogueWrite =
  | { kind: "stage"; manifest: KidsCatalogueManifest }
  | { kind: "activate"; version: number; at: number; rollback: boolean };

// The disposable journal can outlive every service and store instance in the fixture.
// Replay goes through the actual catalogue implementation so its safety rules remain in force.
function restoreCatalogue(journal: { contents: string }): KidsCatalogueStore {
  const catalogue = new MemoryKidsCatalogueStore();
  const writes: CatalogueWrite[] = JSON.parse(journal.contents);
  function apply(write: CatalogueWrite) {
    if (write.kind === "stage") catalogue.stage(write.manifest);
    else catalogue.activate(write.version, write.at, write.rollback);
  }
  for (const write of writes) apply(write);

  function append(write: CatalogueWrite) {
    apply(write);
    writes.push(write);
    journal.contents = JSON.stringify(writes);
  }
  return {
    stage: (manifest) => append({ kind: "stage", manifest }),
    activate: (version, at, rollback) => append({ kind: "activate", version, at, rollback }),
    readActive: (at) => catalogue.readActive(at),
  };
}

const started = Date.parse("2026-01-01T00:00:00Z");
const validUntil = started + 60_000;

function entry(id: string, title: string): KidsCatalogueEntry {
  return {
    title,
    assetRef: `audio/${id}-r1.opus`,
    attribution: "Synthetic studio",
    item: {
      id,
      revision: "r1",
      kind: "rhyme",
      language: "fr",
      level: "A1",
      maturity: "all",
      flags: {},
      appeal: { little_kids: 1 },
      source: { kind: "first_party", channelId: "synthetic-studio" },
      rights: { status: "granted", expiresAt: validUntil, revision: "r1" },
      review: {
        status: "approved",
        version: "review-1",
        revision: "r1",
        language: "passed",
        suitability: "passed",
        human: "passed",
      },
      withdrawn: false,
    },
  };
}

Deno.test("restoring an interrupted Kids pack preserves withdrawal across activation and rollback", async () => {
  const withdrawn = entry("withdrawn", "The first rhyme");
  const retained = entry("retained", "The other rhyme");
  const staged = entry("staged", "The new rhyme");
  const downloadedBytes = new Uint8Array([79, 103, 103, 83]);
  const objects = new Map([
    [withdrawn.assetRef, downloadedBytes],
    [retained.assetRef, downloadedBytes],
    [staged.assetRef, downloadedBytes],
  ]);
  const assetReads: string[] = [];
  let now = started;
  function snapshot(
    version: number,
    rows: readonly KidsCatalogueEntry[],
    withdrawnAssetRefs: readonly string[] = [],
  ): KidsCatalogueSourceSnapshot {
    return { version, rows, withdrawnAssetRefs, withdrawnItemIds: [], publishedAt: now, validUntil };
  }

  let journal = { contents: "[]" };
  let catalogue = restoreCatalogue(journal);
  let request = bind(catalogue);
  const origin = new MemoryKidsCatalogueOrigin(snapshot(1, [withdrawn, retained]));
  await refreshKidsCatalogue(origin, catalogue, now);

  const download = await request("asset", withdrawn.item.id);
  assert.equal(download.status, 200);
  assert.equal(download.headers.get("cache-control"), "no-store");
  assert.deepEqual(new Uint8Array(await download.arrayBuffer()), downloadedBytes);
  assert.deepEqual(assetReads, [withdrawn.assetRef]);

  now++;
  origin.replace(snapshot(2, [retained, staged], [withdrawn.assetRef]));
  await assert.rejects(
    refreshKidsCatalogue(origin, catalogue, now, () => {
      throw new Error("Synthetic interruption before activation");
    }),
    /Synthetic interruption/,
  );

  // Both the service binding and the underlying store are recreated from serialized writes.
  journal = { contents: journal.contents };
  catalogue = restoreCatalogue(journal);
  request = bind(catalogue);
  const restoredFeed = await request("feed");
  assert.equal(restoredFeed.status, 200);
  assert.deepEqual(await restoredFeed.json(), { version: 1, safetyVersion: 2, rows: [retained] });
  await assertUnavailable(request, withdrawn);
  await assertUnavailable(request, staged);

  await activateKidsCatalogue(catalogue, 2, now);
  assert.equal((await request("asset", staged.item.id)).status, 200);

  now++;
  // Even an otherwise approved source snapshot without the old tombstone cannot restore delivery.
  const replacementOrigin = new MemoryKidsCatalogueOrigin(snapshot(3, [withdrawn, retained, staged]));
  await refreshKidsCatalogue(replacementOrigin, catalogue, now);
  await rollbackKidsCatalogue(catalogue, 1, now);
  catalogue = restoreCatalogue({ contents: journal.contents });
  request = bind(catalogue);

  const rolledBackFeed = await request("feed");
  assert.equal(rolledBackFeed.status, 200);
  assert.deepEqual(await rolledBackFeed.json(), { version: 1, safetyVersion: 3, rows: [retained] });
  await assertUnavailable(request, withdrawn);
  assert.equal((await request("asset", retained.item.id)).status, 200);
  assert.deepEqual(assetReads, [withdrawn.assetRef, staged.assetRef, retained.assetRef]);
  assert(objects.has(withdrawn.assetRef));

  function bind(store: KidsCatalogueStore) {
    const scope = { profileId: "synthetic-child", workspaceId: "synthetic-home", language: "fr", channel: "kids_home" } as const;
    const denyParent = () => Promise.resolve({ ok: false, code: "forbidden" } as const);
    const deps: KidsServiceDeps = {
      parents: { read: denyParent, update: denyParent, summary: denyParent },
      catalogue: store,
      authorizeChild: (token, selection) =>
        Promise.resolve(
          token === "synthetic-child-token" &&
            selection.profileId === scope.profileId && selection.workspaceId === scope.workspaceId &&
            selection.language === scope.language && selection.channel === scope.channel
            ? {
              scope: { ...scope, actorId: "synthetic-actor" },
              ageBand: "4-6",
              policy: { channel: "kids_home", newsEnabled: false, guidedTalkEnabled: false },
              grantVersion: "grant-1",
              policyVersion: "policy-1",
              grantExpiresAt: validUntil,
              policyExpiresAt: validUntil,
              timeZone: "UTC",
              deviceControls: null,
            }
            : null,
        ),
      readAsset: (assetRef) => {
        assetReads.push(assetRef);
        const bytes = objects.get(assetRef);
        return Promise.resolve(bytes ? { bytes: bytes.slice().buffer, mediaType: "audio/opus" } : null);
      },
      now: () => now,
    };
    return (action: "feed" | "asset", itemId?: string) =>
      handleKidsRequest(
        new Request("http://kids.test", {
          method: "POST",
          headers: { Authorization: "Bearer synthetic-child-token" },
          body: JSON.stringify({ action, scope, itemId, revision: itemId ? "r1" : undefined }),
        }),
        deps,
      );
  }

  async function assertUnavailable(request: ReturnType<typeof bind>, row: KidsCatalogueEntry): Promise<void> {
    const response = await request("asset", row.item.id);
    assert.equal(response.status, 404);
    assert.deepEqual(await response.json(), { code: "item_unavailable" });
  }
});
