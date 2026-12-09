import assert from "node:assert/strict";

import { replayStarterCatalog } from "../_shared/starter_transforms.ts";
import topicTree from "../_shared/topic_tree_v1.json" with { type: "json" };
import { frenchStory, imported, sameTag, withdrawn } from "./support/starter_catalog_replay.ts";

Deno.test("starter excerpts retain identity and credits across replay and withdrawal", async () => {
  const first = await replayStarterCatalog([imported, sameTag]);
  assert.deepEqual(await replayStarterCatalog([imported, imported, sameTag]), first);
  assert.equal(first.eligible.length, 3);
  assert.equal(new Set(first.eligible.map((row) => row.id)).size, 3);
  const wildlife = topicTree.nodes.find((node) => node.slug === "wildlife");
  assert.ok(wildlife);
  assert.ok(first.eligible.every((row) => row.topics[0].taxonomyId === wildlife.id));

  const replay = await replayStarterCatalog([imported, sameTag, withdrawn, imported, withdrawn]);
  assert.deepEqual(await replayStarterCatalog([withdrawn, sameTag, imported]), replay);
  assert.deepEqual(replay.eligible.map((row) => row.sourceId), [sameTag.source.sourceId]);
  const original = first.catalog.filter((row) => row.sourceId === frenchStory.sourceId);
  const removed = replay.catalog.filter((row) => row.sourceId === frenchStory.sourceId);
  assert.deepEqual(removed, original.map((row) => ({ ...row, eligible: false, payload: null })));
  assert.ok(removed.every((row) =>
    row.attribution.licence === "CC BY 3.0" &&
    row.attribution.credits.some((credit) => credit.role === "publisher")
  ));
});

Deno.test("starter excerpts require source permission and refuse changed data under the same revision", async () => {
  const restricted = { ...frenchStory, review: { ...frenchStory.review, mayExcerpt: false } };
  assert.deepEqual(await replayStarterCatalog([{ kind: "import", source: restricted }]), { catalog: [], eligible: [] });
  const malformed = { ...frenchStory, pages: [{ ...frenchStory.pages[0], durationMs: -1 }] };
  assert.deepEqual(await replayStarterCatalog([{ kind: "import", source: malformed }]), { catalog: [], eligible: [] });
  await assert.rejects(replayStarterCatalog([imported, { kind: "import", source: restricted }]), /conflicting source revision/);
});

Deno.test("starter withdrawal is scoped to the exact target and revision", async () => {
  const otherTarget = { kind: "import", source: { ...frenchStory, target: "en" } } as const;
  const newer = { kind: "import", source: { ...frenchStory, revisionId: "revision-2" } } as const;
  const replay = await replayStarterCatalog([imported, otherTarget, newer, withdrawn]);
  assert.equal(new Set(replay.catalog.map((row) => row.id)).size, 6);
  assert.equal(replay.eligible.length, 4);
  assert.ok(replay.eligible.every((row) => row.target !== frenchStory.target || row.revisionId !== frenchStory.revisionId));
});
