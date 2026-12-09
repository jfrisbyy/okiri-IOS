import assert from "node:assert/strict";
import { projectPackMedia } from "../_shared/captions.ts";
import type { PackCueEvidence, PackMediaEvidence } from "../_shared/captions.ts";
import { replayStarterCatalog } from "../_shared/starter_transforms.ts";
import { cue, media, request } from "./support/pack_media_fixture.ts";
import { frenchStory, sameTag, withdrawn } from "./support/starter_catalog_replay.ts";

Deno.test("reviewed media feeds a starter excerpt and a withdrawn revision stays ineligible on replay", async () => {
  const page = frenchStory.pages[0];
  const reviewedMedia: PackMediaEvidence = {
    ...media,
    editionId: frenchStory.revisionId,
    targetLanguage: frenchStory.target,
    sourceLanguage: frenchStory.target,
    source: {
      kind: "story",
      id: frenchStory.sourceId,
      canonicalUrl: frenchStory.attribution.sourceUrl,
      seriesId: frenchStory.series?.id ?? null,
    },
    asset: { ...media.asset, canonicalUrl: page.audioUrl },
    playback: { ...media.playback, durationMs: page.durationMs },
  };
  const reviewedCue: PackCueEvidence = {
    ...cue,
    editionId: reviewedMedia.editionId,
    language: reviewedMedia.targetLanguage,
    text: page.caption,
    startMs: 0,
    endMs: page.durationMs,
  };
  const intake = { ...request, targetLanguage: frenchStory.target, use: "excerpt" } as const;
  const projected = projectPackMedia(reviewedMedia, intake, reviewedCue);
  assert.ok(projected.ok && projected.cue);
  const { media: accepted, cue: acceptedCue } = projected;
  const acceptedEvent = {
    kind: "import",
    source: {
      ...frenchStory,
      sourceId: accepted.source.id,
      revisionId: accepted.editionId,
      target: accepted.targetLanguage,
      attribution: {
        ...frenchStory.attribution,
        sourceUrl: accepted.source.canonicalUrl,
        licence: accepted.rights.licence,
        credits: [accepted.creator, accepted.publisher].map(({ displayName, role }) => ({ name: displayName, role })),
      },
      review: { approved: true, playable: true, mayExcerpt: true, evidence: accepted.review.evidence },
      pages: [{
        ...page,
        caption: acceptedCue.text,
        audioUrl: accepted.asset.canonicalUrl,
        durationMs: acceptedCue.endMs,
      }],
    },
  } as const;
  const before = await replayStarterCatalog([acceptedEvent, sameTag]);
  assert.deepEqual(await replayStarterCatalog([acceptedEvent, sameTag, acceptedEvent]), before);
  assert.equal(before.eligible.length, 2);
  const excerpt = before.eligible.find((row) => row.sourceId === accepted.source.id);
  assert.ok(excerpt);
  assert.deepEqual(excerpt.range, { page: page.page, startMs: acceptedCue.startMs, endMs: acceptedCue.endMs });
  assert.equal(excerpt.topics[0].taxonomyId, 4502);
  assert.deepEqual(excerpt.attribution.credits.map(({ role }) => role), ["creator", "publisher"]);

  const revoked: PackMediaEvidence = { ...reviewedMedia, rights: { ...reviewedMedia.rights, status: "withdrawn" } };
  assert.deepEqual(projectPackMedia(revoked, intake, reviewedCue), { ok: false, reason: "withdrawn" });
  const after = await replayStarterCatalog([acceptedEvent, sameTag, withdrawn, acceptedEvent]);
  assert.deepEqual(after.eligible.map(({ sourceId }) => sourceId), [sameTag.source.sourceId]);
  assert.deepEqual(after.catalog.find(({ id }) => id === excerpt.id), { ...excerpt, eligible: false, payload: null });
});
