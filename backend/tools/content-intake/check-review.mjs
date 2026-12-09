import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { projectPackMedia } from "../../supabase/functions/_shared/captions.ts";
import { projectStarterMediaExcerpt } from "../../supabase/functions/_shared/starter_transforms.ts";

const rows = [
  "editions/fr-0008.json",
  "editions/am-0008.json",
  "video/fr-gdajFlDZ3B4.json",
];
const uses = ["embed", "excerpt", "caption_overlay", "annotation", "return"];

for (const path of rows) {
  const { media } = JSON.parse(readFileSync(new URL(path, import.meta.url), "utf8"));
  const { evidence, cues } = media;
  const scope = {
    targetLanguage: evidence.targetLanguage,
    audience: "personal",
    storefront: "FR",
    playbackCountry: "FR",
    nowMs: Date.UTC(2026, 11, 9),
  };
  assert.equal(evidence.review.status, "pending", path);
  assert.equal(evidence.rights.status, "uncleared", path);
  assert.deepEqual(evidence.rights.uses, [], path);
  assert.deepEqual(evidence.rights.audienceGrants, {}, path);
  const cue = cues[0] ?? null;
  for (const use of uses) {
    const decision = projectPackMedia(evidence, { ...scope, use }, cue);
    assert.deepEqual(decision, { ok: false, reason: "unreviewed" }, path + " " + use);
  }
  assert.equal(projectStarterMediaExcerpt(media, cue?.id ?? "", scope), null, path);
  console.log(path + " — pending review, 5 uses withheld, no starter excerpt");
}
