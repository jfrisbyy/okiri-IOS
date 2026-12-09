import assert from "node:assert/strict";
import { projectPackMedia } from "../_shared/captions.ts";
import type { PackCueEvidence, PackMediaEvidence, PackMediaUse } from "../_shared/captions.ts";
import { cue, media, request } from "./support/pack_media_fixture.ts";

Deno.test("pack media preserves exact reviewed cue, edition and distinct source and credit identities", () => {
  assert.deepEqual(projectPackMedia(media, request, cue), { ok: true, media, cue });
  assert.deepEqual(projectPackMedia(media, { ...request, use: "excerpt" }, cue), { ok: true, media, cue });
  assert.deepEqual(projectPackMedia(media, { ...request, use: "annotation" }, cue), { ok: false, reason: "use_not_permitted" });
  assert.deepEqual(projectPackMedia(media, { ...request, use: "dub" as PackMediaUse }, cue), {
    ok: false,
    reason: "use_not_permitted",
  });
});

Deno.test("pack media embed-only permission gives no caption or excerpt and exposes no cue text", () => {
  const embedOnly: PackMediaEvidence = { ...media, rights: { ...media.rights, uses: ["embed"] } };
  assert.deepEqual(projectPackMedia(embedOnly, { ...request, use: "embed" }, cue), { ok: true, media: embedOnly, cue: null });
  for (const use of ["caption_overlay", "excerpt", "annotation"] as const) {
    assert.deepEqual(projectPackMedia(embedOnly, { ...request, use }, cue), { ok: false, reason: "use_not_permitted" });
  }
});

Deno.test("pack media refuses a failed or stale playback proof, missing rights and pending review", () => {
  assert.deepEqual(projectPackMedia({ ...media, playback: { ...media.playback, status: "failed" } }, request, cue), {
    ok: false,
    reason: "playback_unverified",
  });
  assert.deepEqual(projectPackMedia({ ...media, asset: { ...media.asset, providerId: "fixture0002" } }, request, cue), {
    ok: false,
    reason: "playback_unverified",
  });
  assert.deepEqual(projectPackMedia({ ...media, rights: { ...media.rights, evidence: "" } }, request, cue), {
    ok: false,
    reason: "rights_unverified",
  });
  assert.deepEqual(projectPackMedia({ ...media, review: { status: "pending", evidence: "" } }, request, cue), {
    ok: false,
    reason: "unreviewed",
  });
});

Deno.test("pack media applies withdrawal, storefront, playback region and audience independently", () => {
  const withdrawn: PackMediaEvidence = { ...media, rights: { ...media.rights, status: "withdrawn" } };
  const blocked = { ...media, rights: { ...media.rights, storefrontBlocks: ["US"] } };
  assert.deepEqual(projectPackMedia(withdrawn, request, cue), { ok: false, reason: "withdrawn" });
  assert.deepEqual(projectPackMedia(blocked, request, cue), { ok: false, reason: "storefront_blocked" });
  assert.deepEqual(projectPackMedia(blocked, { ...request, storefront: null }, cue), { ok: false, reason: "storefront_blocked" });
  assert.equal(projectPackMedia(blocked, { ...request, storefront: "CA" }, cue).ok, true);
  assert.deepEqual(projectPackMedia({ ...media, playback: { ...media.playback, region_blocked: ["US"] } }, request, cue), {
    ok: false,
    reason: "playback_blocked",
  });
  assert.deepEqual(projectPackMedia(media, { ...request, audience: "kids" }, cue), { ok: false, reason: "audience_not_permitted" });
});

Deno.test("pack media rejects cue mismatches and out-of-bounds or nonintegral timestamps", () => {
  const malformed: Partial<PackCueEvidence>[] = [
    { itemId: "other" },
    { itemRevision: 2 },
    { editionId: "other" },
    { assetId: "other" },
    { endMs: 500 },
    { endMs: 3001 },
    { startMs: -1 },
    { startMs: 500.1 },
    { evidence: "" },
  ];
  for (const invalid of malformed) {
    assert.deepEqual(
      projectPackMedia(media, request, { ...cue, ...invalid }),
      { ok: false, reason: "cue_unverified" },
      JSON.stringify(invalid),
    );
  }
  assert.deepEqual(projectPackMedia(media, request, { ...cue, language: "en-GB" }), { ok: false, reason: "language_mismatch" });
});
