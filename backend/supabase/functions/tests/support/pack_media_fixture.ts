import type { PackCueEvidence, PackMediaEvidence } from "../../_shared/captions.ts";

// Synthetic IDs and approvals. No provider or catalogue rows are read by these tests.
export const media: PackMediaEvidence = {
  itemId: "fixture-media",
  revision: 1,
  editionId: "fixture-media-en-edition",
  targetLanguage: "en",
  sourceLanguage: "en",
  source: {
    kind: "video",
    id: "UCfixture000000000000001",
    canonicalUrl: "https://example.invalid/source",
    seriesId: "fixture-series",
  },
  creator: { id: "fixture-creator", role: "creator", displayName: "Fixture Creator" },
  publisher: { id: "fixture-publisher", role: "publisher", displayName: "Fixture Publisher" },
  attribution: "Synthetic clip by Fixture Creator, published by Fixture Publisher",
  review: { status: "approved", evidence: "fixture:review/1" },
  rights: {
    status: "cleared",
    licence: "Synthetic fixture only",
    evidence: "fixture:permission/1",
    uses: ["embed", "caption_overlay", "excerpt"],
    storefrontBlocks: [],
    audiences: ["personal"],
  },
  asset: {
    id: "fixture-video",
    provider: "fixture",
    providerId: "fixture0001",
    canonicalUrl: "https://example.invalid/item",
  },
  playback: {
    status: "verified",
    assetId: "fixture-video",
    providerId: "fixture0001",
    durationMs: 3000,
    evidence: "fixture:playback/1",
    region_allowed: null,
    region_blocked: null,
  },
};
export const cue: PackCueEvidence = {
  id: "fixture-cue",
  itemId: media.itemId,
  itemRevision: media.revision,
  editionId: media.editionId,
  assetId: media.asset.id,
  revision: 1,
  language: "en",
  text: "Synthetic cue.",
  startMs: 500,
  endMs: 2200,
  evidence: "fixture:cue-proof/1",
};
export const request = {
  targetLanguage: "en",
  storefront: "US",
  playbackCountry: "US",
  audience: "personal",
  use: "caption_overlay",
} as const;
