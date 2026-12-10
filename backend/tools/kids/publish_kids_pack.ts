// publish_kids_pack.ts — publish the Okiri Kids weekly content packs (docs/okiri-kids-v1-build.md §4; KIDS_CONFIG.packs).
//
//   deno run --allow-read --allow-env --allow-net backend/tools/kids/publish_kids_pack.ts --version 3            # dry run
//   deno run --allow-read --allow-env --allow-net backend/tools/kids/publish_kids_pack.ts --version 3 --apply    # upload + publish
//
// Reads every ios/OkiriKids/Resources/KidsContent-<lang>.json (or only --lang fr), checks the pack is the schema the app
// reads (and that `python3 -I ios/tools/kids/build_kids_content.py --check` has already blessed it: this tool never edits
// content), uploads each file to the private `kids-packs` bucket (migration 0045) under an immutable key per pack version,
// and asks the `kids` function to stage and activate a catalogue manifest with one `pack.<lang>` row per language.
//
// A pack is published only with an approved review record for that exact version in ios/tools/kids/review/ (the
// suitability judge's report with the human block filled in: backend/tools/kids/judge_kids_pack.ts). `--unreviewed`
// skips that check for a dry run only, never for --apply.
//
// --apply needs: SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY (the upload; the bucket has no client policy) and
// CLIP_POOL_CRON_SECRET (publish_pack is a trusted route). The deploy steward runs it; nothing here touches a child
// or a device. The manifest version must be above the active one (the function refuses a stale or conflicting version);
// a pack version that was published before keeps its file (the key is immutable) and its row is repeated unchanged.

import { KIDS_CONFIG } from "../../supabase/functions/_shared/config.ts";
import type { KidsCatalogueEntry, KidsCatalogueManifest } from "../../supabase/functions/_shared/kids_catalogue.ts";
import { type KidsReviewReport, kidsReviewBlockers } from "../../supabase/functions/_shared/kids_suitability.ts";

const DAY = 24 * 60 * 60_000;

function arg(name: string): string | null {
  const i = Deno.args.indexOf(name);
  return i >= 0 && i + 1 < Deno.args.length ? Deno.args[i + 1] : null;
}

const apply = Deno.args.includes("--apply");
const version = Number(arg("--version"));
if (!Number.isSafeInteger(version) || version <= 0) {
  console.error("usage: publish_kids_pack.ts --version <n> [--lang fr] [--apply]");
  Deno.exit(2);
}
const onlyLang = arg("--lang");
const root = new URL("../../../", import.meta.url);
const resources = new URL("ios/OkiriKids/Resources/", root);

interface Pack {
  schemaVersion: number;
  language: string;
  languageName: string;
  packVersion: string;
  words: unknown[];
  rhymes: unknown[];
  sentences: unknown[];
  foxLines: unknown[];
}

function readPack(lang: string): { pack: Pack; bytes: Uint8Array } {
  const bytes = Deno.readFileSync(new URL(`KidsContent-${lang}.json`, resources));
  const pack = JSON.parse(new TextDecoder().decode(bytes)) as Pack;
  if (pack.schemaVersion !== 1 || pack.language !== lang || typeof pack.packVersion !== "string" || !/^[A-Za-z0-9._-]{1,40}$/.test(pack.packVersion)) {
    throw new Error(`KidsContent-${lang}.json: not a schema-1 pack for ${lang} with a plain packVersion`);
  }
  for (const key of ["words", "rhymes", "sentences", "foxLines"] as const) {
    if (!Array.isArray(pack[key])) throw new Error(`KidsContent-${lang}.json: ${key} is not an array`);
  }
  if (bytes.byteLength > KIDS_CONFIG.packs.maxBytes) throw new Error(`KidsContent-${lang}.json is larger than ${KIDS_CONFIG.packs.maxBytes} bytes`);
  return { pack, bytes };
}

const langs = onlyLang ? [onlyLang] : [...Deno.readDirSync(resources)]
  .map((e) => /^KidsContent-([a-z]{2,3})\.json$/.exec(e.name)?.[1])
  .filter((l): l is string => !!l)
  .sort();
if (langs.length === 0) {
  console.error("no KidsContent-<lang>.json found");
  Deno.exit(2);
}

const reviews = new URL("ios/tools/kids/review/", root);
function readReview(lang: string, version: string): KidsReviewReport | null {
  try {
    return JSON.parse(Deno.readTextFileSync(new URL(`KidsContent-${lang}.${version}.review.json`, reviews))) as KidsReviewReport;
  } catch {
    return null;
  }
}

const now = Date.now();
const uploads: { key: string; bytes: Uint8Array }[] = [];
let unreviewed = 0;
const rows: KidsCatalogueEntry[] = langs.map((lang) => {
  const { pack, bytes } = readPack(lang);
  const blockers = kidsReviewBlockers(readReview(lang, pack.packVersion), pack);
  if (blockers.length) {
    unreviewed++;
    console.error(`${lang} ${pack.packVersion} is not cleared for children: ${blockers.join("; ")}`);
  }
  const key = `${KIDS_CONFIG.packs.assetPrefix}${lang}/KidsContent-${lang}.${pack.packVersion}.json`;
  uploads.push({ key, bytes });
  return {
    item: {
      id: `${KIDS_CONFIG.packs.itemIdPrefix}${lang}`,
      revision: pack.packVersion,
      language: lang,
      kind: "pack",
      level: "A1",
      maturity: "all",
      flags: {},
      appeal: { little_kids: 0.25, kids: 0.25, tweens: 0.25, teens: 0.25 },
      source: { kind: "first_party", channelId: "okiri-kids" },
      rights: { status: "granted", expiresAt: null, revision: pack.packVersion },
      // The pack's text is checked content (build_kids_content.py --check, two independent language reviews) and the
      // review record for this version (rules + model judge + an adult's approval) was read above.
      review: { status: "approved", version: `pack-${pack.packVersion}`, revision: pack.packVersion, language: "passed", suitability: "passed", human: "passed" },
      withdrawn: false,
    },
    assetRef: key,
    title: `${pack.languageName} pack ${pack.packVersion}`,
    attribution: "Okiri",
  } as KidsCatalogueEntry;
});

if (unreviewed && (apply || !Deno.args.includes("--unreviewed"))) {
  console.error(apply ? "refusing to publish an unreviewed pack" : "dry run of an unreviewed pack needs --unreviewed");
  Deno.exit(1);
}

const manifest: KidsCatalogueManifest = {
  schemaVersion: 1,
  version,
  publishedAt: now,
  validUntil: now + KIDS_CONFIG.packs.validDays * DAY,
  rows,
  withdrawnAssetRefs: [],
  withdrawnItemIds: [],
};

console.log(`${apply ? "publishing" : "dry run:"} manifest v${version} with ${rows.length} pack(s): ${rows.map((r) => `${r.item.id}@${r.item.revision}`).join(", ")}`);
for (const u of uploads) console.log(`  ${u.key}  (${u.bytes.byteLength} bytes)`);
if (!apply) {
  console.log(JSON.stringify(manifest, null, 2));
  Deno.exit(0);
}

const url = Deno.env.get("SUPABASE_URL")?.replace(/\/$/, "");
const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const cron = Deno.env.get("CLIP_POOL_CRON_SECRET");
if (!url || !serviceKey || !cron) {
  console.error("--apply needs SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY and CLIP_POOL_CRON_SECRET");
  Deno.exit(2);
}

for (const u of uploads) {
  const res = await fetch(`${url}/storage/v1/object/${KIDS_CONFIG.packs.bucket}/${u.key}`, {
    method: "POST",
    headers: { authorization: `Bearer ${serviceKey}`, apikey: serviceKey, "content-type": "application/json", "x-upsert": "false" },
    body: new Blob([u.bytes as BlobPart], { type: "application/json" }),
  });
  if (res.ok) console.log(`uploaded ${u.key}`);
  else if (res.status === 400 || res.status === 409) {
    const text = await res.text();
    if (/exists|Duplicate/i.test(text)) console.log(`kept ${u.key} (already published; the key is immutable)`);
    else throw new Error(`upload ${u.key}: ${res.status} ${text}`);
  } else throw new Error(`upload ${u.key}: ${res.status} ${await res.text()}`);
}

const publish = await fetch(`${url}/functions/v1/kids`, {
  method: "POST",
  headers: { "content-type": "application/json", apikey: serviceKey, "x-okiri-cron-secret": cron },
  body: JSON.stringify({ v: 1, action: "publish_pack", manifest }),
});
const body = await publish.text();
if (!publish.ok) throw new Error(`publish_pack: ${publish.status} ${body}`);
console.log(`published: ${body}`);
