// The `kids` function's handler (kids/handler.ts) end to end against the in-memory repo: parent auth and family
// isolation, the child-profile rules, counts-only progress (an allowlist), the parent toggles enforced by the server
// gate, pairing codes that expire and claim once, device revocation, deletion, and the migration's CHECKs matching
// KIDS_CONFIG.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { handleKids, importPairingKey, normalizePairingCode } from "../kids/handler.ts";
import { KIDS_CONFIG } from "../_shared/config.ts";
import type { KidsCatalogueEntry, KidsCatalogueManifest } from "../_shared/kids_catalogue.ts";
import { MemoryKidsFamilyRepo } from "../_shared/kids_store.ts";

const T0 = Date.parse("2026-12-09T12:00:00Z");
const DAY = 24 * 60 * 60_000;
const PARENT_A = "a0000000-0000-4000-8000-00000000000a";
const PARENT_B = "b0000000-0000-4000-8000-00000000000b";

function entry(id: string, kind: KidsCatalogueEntry["item"]["kind"]): KidsCatalogueEntry {
  return {
    item: {
      id,
      revision: "cut-1",
      language: "fr",
      kind,
      level: "A1",
      maturity: "all",
      flags: {},
      appeal: { little_kids: 0.25, kids: 0.25, tweens: 0.25, teens: 0.25 },
      source: { kind: "first_party", channelId: "okiri-studio" },
      rights: { status: "granted", expiresAt: null, revision: "cut-1" },
      review: { status: "approved", version: "r1", revision: "cut-1", language: "passed", suitability: "passed", human: "passed" },
      withdrawn: false,
    },
    assetRef: `kids/fr/${id}.json`,
    title: id,
    attribution: "Okiri",
  };
}

function manifest(version: number, publishedAt: number): KidsCatalogueManifest {
  return {
    schemaVersion: 1,
    version,
    publishedAt,
    validUntil: publishedAt + 14 * DAY,
    rows: [entry("rhyme-1", "rhyme"), entry("news-1", "news"), entry("talk-1", "guided_talk"), entry("story-1", "story"), entry("pack.fr", "pack")],
    withdrawnAssetRefs: [],
    withdrawnItemIds: [],
  };
}

async function fixture() {
  let now = T0;
  const repo = new MemoryKidsFamilyRepo(() => now);
  const sessions: Record<string, string> = { "parent-a": PARENT_A, "parent-b": PARENT_B };
  const assets = new Map<string, { bytes: ArrayBuffer; mediaType: string }>([
    ["kids/fr/pack.fr.json", { bytes: new TextEncoder().encode('{"schemaVersion":1,"language":"fr"}').buffer as ArrayBuffer, mediaType: "application/json" }],
  ]);
  const deps = {
    repo,
    readAsset: (ref: string) => Promise.resolve(assets.get(ref) ?? null),
    verifySession: (token: string) =>
      Promise.resolve(sessions[token] ? { userId: sessions[token], expiresAt: new Date(now + 3_600_000).toISOString() } : null),
    pairingKey: await importPairingKey("test-pairing-key"),
    isTrusted: (req: Request) => req.headers.get("x-okiri-cron-secret") === "cron",
    now: () => now,
  };
  const call = async (body: Record<string, unknown>, headers: Record<string, string> = {}) => {
    const res = await handleKids(new Request("https://x/functions/v1/kids", {
      method: "POST",
      headers: { "content-type": "application/json", ...headers },
      body: JSON.stringify({ v: 1, ...body }),
    }), deps);
    return { status: res.status, body: await res.json() };
  };
  const parent = (token: string) => (body: Record<string, unknown>) => call(body, { authorization: `Bearer ${token}` });
  const device = (token: string) => (body: Record<string, unknown>) => call(body, { "x-kids-device": token });
  const a = parent("parent-a");
  const createProfile = async (as: typeof a, fields: Record<string, unknown> = {}) => {
    const res = await as({ action: "create_profile", nickname: "Maple", avatar: "fox", band: "10-12", language: "fr", noticeVersion: 1, ...fields });
    return res;
  };
  const pair = async (as: typeof a) => {
    const code = (await as({ action: "create_pairing_code" })).body.code as string;
    const claim = await call({ action: "claim_pairing_code", code });
    assertEquals(claim.status, 200, JSON.stringify(claim.body));
    return claim.body.deviceToken as string;
  };
  const publish = (m: KidsCatalogueManifest) => call({ action: "publish_pack", manifest: m }, { "x-okiri-cron-secret": "cron" });
  /** A device call whose response is returned raw (device_asset answers with the asset's bytes, not JSON). */
  const raw = (token: string, body: Record<string, unknown>) =>
    handleKids(new Request("https://x/functions/v1/kids", {
      method: "POST",
      headers: { "content-type": "application/json", "x-kids-device": token },
      body: JSON.stringify({ v: 1, ...body }),
    }), deps);
  return { repo, deps, call, parent, device, raw, a, b: parent("parent-b"), createProfile, pair, publish, setNow: (t: number) => now = t };
}

Deno.test("kids: parent routes need a signed-in adult, and one family never reaches another's child", async () => {
  const f = await fixture();
  assertEquals((await f.call({ action: "list_profiles" })).status, 401);
  assertEquals((await f.parent("anon-key")({ action: "list_profiles" })).status, 401);
  const created = await f.createProfile(f.a);
  assertEquals(created.status, 200, JSON.stringify(created.body));
  const profileId = created.body.profile.id;
  assertEquals(created.body.profile, { id: profileId, nickname: "Maple", avatar: "fox", band: "10-12", language: "fr" });
  assertEquals((await f.a({ action: "list_profiles" })).body.profiles.length, 1);
  // Parent B has their own (empty) family and cannot read, edit or delete A's child.
  assertEquals((await f.b({ action: "list_profiles" })).body.profiles, []);
  for (const action of ["get_controls", "get_summary", "update_profile", "delete_profile"]) {
    const res = await f.b({ action, profileId, nickname: "Hacker" });
    assertEquals(res.status, 403, `${action}: ${JSON.stringify(res.body)}`);
  }
  assertEquals((await f.b({ action: "set_controls", profileId, expectedVersion: 0, authorityVersion: "x", changes: { news: true } })).status, 403);
  assertEquals((await f.a({ action: "get_controls", profileId })).status, 200);
  assertEquals((await f.call({ action: "nonsense" }, { authorization: "Bearer parent-a" })).status, 400);
  assertEquals((await f.call({ action: "device_sync", profileId })).status, 401);
  assertEquals((await f.device("x".repeat(43))({ action: "device_sync", profileId })).status, 401);
});

Deno.test("kids: a child profile is a nickname, an avatar from our set, a band and a language, under the parent's notice", async () => {
  const f = await fixture();
  for (
    const bad of [
      { nickname: "A".repeat(25) },
      { nickname: "" },
      { nickname: "Maple <script>" },
      { nickname: "maple@example.com" },
      { avatar: "photo.jpg" },
      { band: "13-17" },
      { band: "18+" },
      { language: "French" },
      { email: "kid@example.com", nickname: 42 },
    ]
  ) {
    assertEquals((await f.createProfile(f.a, bad)).status, 400, JSON.stringify(bad));
  }
  assertEquals((await f.createProfile(f.a, { noticeVersion: undefined })).body.error, "notice_required");
  assertEquals((await f.createProfile(f.a, { nickname: "Zoé-Anne" })).status, 200);
  // Retrying with the same client id is idempotent; up to five children, then the seat limit.
  const id = "c0000000-0000-4000-8000-00000000000c";
  assertEquals((await f.createProfile(f.a, { profileId: id })).status, 200);
  assertEquals((await f.createProfile(f.a, { profileId: id })).status, 200);
  for (let i = 0; i < 3; i++) assertEquals((await f.createProfile(f.a)).status, 200);
  const sixth = await f.createProfile(f.a);
  assertEquals([sixth.status, sixth.body.error], [409, "seat_limit"]);
  assertEquals((await f.a({ action: "list_profiles" })).body.profiles.length, KIDS_CONFIG.profiles.maxPerFamily);
  const updated = await f.a({ action: "update_profile", profileId: id, nickname: "Ash", band: "7-9" });
  assertEquals(updated.body.profile.nickname, "Ash");
  assertEquals((await f.a({ action: "update_profile", profileId: id, avatar: "selfie" })).status, 400);
  // No stored consent receipt or profile carries anything but the four fields.
  const stored = f.repo.profiles.get(id)!;
  assertEquals(Object.keys(stored).sort(), ["avatar", "band", "familyId", "id", "language", "nickname"]);
});

Deno.test("kids: progress is counts only; any other field refuses the post, and the summary is the one contract", async () => {
  const f = await fixture();
  const profileId = (await f.createProfile(f.a)).body.profile.id;
  const token = await f.pair(f.a);
  const post = (body: Record<string, unknown>) => f.device(token)({ action: "device_progress", profileId, ...body });
  const today = "2026-12-09";
  for (
    const days of [
      [{ day: today, minutes: 5, transcript: "bonjour" }],
      [{ day: today, minutes: 5, audio: "UklGR..." }],
      [{ day: today, minutes: 5, itemId: "rhyme-1" }],
      [{ day: today, minutes: "five" }],
      [{ day: today, minutes: 5000 }],
      [{ day: today, wordsProven: -1 }],
      [{ day: "2026-13-01", minutes: 1 }],
      [{ day: "2026-11-01", minutes: 1 }],
      [{ day: "2026-12-12", minutes: 1 }],
      [{ day: today, minutes: 1 }, { day: today, minutes: 2 }],
      [],
    ]
  ) {
    assertEquals((await post({ days })).status, 400, JSON.stringify(days));
  }
  assertEquals((await post({ days: [{ day: today, minutes: 3 }], note: "hi" })).body.error, "field_not_allowed");
  assertEquals(f.repo.progress.size, 0, "nothing stored from a refused post");

  assertEquals((await post({ days: [{ day: "2026-12-08", minutes: 12, wordsProven: 3, songsLearned: 1 }] })).status, 200);
  assertEquals((await post({ days: [{ day: today, minutes: 9, wordsProven: 2, storiesFinished: 1 }] })).status, 200);
  // A resend with smaller numbers does not lower the day.
  assertEquals((await post({ days: [{ day: today, minutes: 4 }] })).status, 200);
  const summary = await f.a({ action: "get_summary", profileId });
  assertEquals(summary.status, 200);
  assertEquals(summary.body.summary, {
    minutesToday: 9,
    daysActiveThisWeek: 2,
    wordsProven: 5,
    songsLearned: 1,
    storiesFinished: 1,
    minutesByDay: [
      { day: "2026-12-03", minutes: 0 },
      { day: "2026-12-04", minutes: 0 },
      { day: "2026-12-05", minutes: 0 },
      { day: "2026-12-06", minutes: 0 },
      { day: "2026-12-07", minutes: 0 },
      { day: "2026-12-08", minutes: 12 },
      { day: "2026-12-09", minutes: 9 },
    ],
  });
});

Deno.test("kids: the parent's news, guided-talk and microphone toggles are enforced by the server gate", async () => {
  const f = await fixture();
  assertEquals((await f.call({ action: "publish_pack", manifest: manifest(1, T0 - 1000) })).status, 403, "trusted only");
  assertEquals((await f.publish(manifest(1, T0 - 1000))).status, 200);
  const profileId = (await f.createProfile(f.a)).body.profile.id;
  const youngId = (await f.createProfile(f.a, { band: "4-6", nickname: "Pip" })).body.profile.id;
  const token = await f.pair(f.a);
  const dev = f.device(token);
  const ids = async (id: string) => {
    const res = await dev({ action: "device_sync", profileId: id });
    assertEquals(res.status, 200, JSON.stringify(res.body));
    return (res.body.pack.items as { id: string }[]).map((i) => i.id).sort();
  };

  // Defaults: every toggle off. News and guided talk never reach the device, whatever it asks.
  assertEquals(await ids(profileId), ["pack.fr", "rhyme-1", "story-1"]);
  assertEquals((await dev({ action: "device_open", profileId, itemId: "news-1", revision: "cut-1" })).status, 404);
  assertEquals((await dev({ action: "device_open", profileId, itemId: "talk-1", revision: "cut-1" })).status, 404);
  assertEquals((await dev({ action: "device_open", profileId, itemId: "rhyme-1", revision: "cut-1" })).status, 200);

  const controls = await f.a({ action: "get_controls", profileId });
  assertEquals(controls.body.snapshot.settings.dailyMinutes, 25);
  const set = await f.a({
    action: "set_controls",
    profileId,
    expectedVersion: 0,
    authorityVersion: controls.body.authorityVersion,
    changes: { news: true, guidedTalk: true },
  });
  assertEquals(set.status, 200, JSON.stringify(set.body));
  assertEquals(await ids(profileId), ["news-1", "pack.fr", "rhyme-1", "story-1", "talk-1"]);
  // The microphone is still off: guided talk opens with taps, not with on-device speech.
  const micOff = await dev({ action: "device_open", profileId, itemId: "talk-1", revision: "cut-1", microphone: "on_device" });
  assertEquals([micOff.status, micOff.body.code], [403, "microphone_disabled"]);
  assertEquals((await dev({ action: "device_open", profileId, itemId: "talk-1", revision: "cut-1" })).status, 200);
  assertEquals((await f.a({
    action: "set_controls",
    profileId,
    expectedVersion: 1,
    authorityVersion: controls.body.authorityVersion,
    changes: { microphone: true, blockedItems: ["story-1"] },
  })).status, 200);
  assertEquals((await dev({ action: "device_open", profileId, itemId: "talk-1", revision: "cut-1", microphone: "on_device" })).status, 200);
  assertEquals(await ids(profileId), ["news-1", "pack.fr", "rhyme-1", "talk-1"], "a parent block is enforced too");
  // A stale edit is refused; the sibling keeps its own defaults (and news never reaches 4-6).
  assertEquals((await f.a({ action: "set_controls", profileId, expectedVersion: 0, authorityVersion: controls.body.authorityVersion, changes: { news: false } })).status, 409);
  assertEquals(await ids(youngId), ["pack.fr", "rhyme-1", "story-1"]);

  // The weekly lease: the snapshot is valid offline for KIDS_CONFIG.offline.leaseDays.
  const snapshot = (await dev({ action: "device_sync", profileId })).body;
  assertEquals(snapshot.grantExpiresAt - snapshot.issuedAt, KIDS_CONFIG.offline.leaseDays * DAY);
  assertEquals(snapshot.controls.settings.news, true);
});

Deno.test("kids: a pairing code expires, claims once, and a revoked device is shut out", async () => {
  const f = await fixture();
  const profileId = (await f.createProfile(f.a)).body.profile.id;
  const first = await f.a({ action: "create_pairing_code" });
  assertEquals(first.status, 200);
  assert(normalizePairingCode(first.body.code), "a well-formed code");
  assertEquals(Date.parse(first.body.expiresAt) - T0, KIDS_CONFIG.pairing.codeTtlMinutes * 60_000);
  assert(!JSON.stringify([...f.repo.pairings]).includes(first.body.code), "only the hash is stored");
  f.setNow(T0 + (KIDS_CONFIG.pairing.codeTtlMinutes * 60_000) + 1);
  assertEquals((await f.call({ action: "claim_pairing_code", code: first.body.code })).status, 403, "expired");

  const second = (await f.a({ action: "create_pairing_code" })).body.code as string;
  const third = (await f.a({ action: "create_pairing_code" })).body.code as string;
  assertEquals((await f.call({ action: "claim_pairing_code", code: second })).status, 403, "a new code replaces the open one");
  assertEquals((await f.call({ action: "claim_pairing_code", code: "not-a-code" })).status, 400);
  const claim = await f.call({ action: "claim_pairing_code", code: third.toLowerCase().replace(/(.{4})/, "$1-") });
  assertEquals(claim.status, 200);
  assertEquals(claim.body.profiles.map((p: { id: string }) => p.id), [profileId]);
  assertEquals(claim.body.leaseDays, 7);
  assertEquals((await f.call({ action: "claim_pairing_code", code: third })).status, 403, "claims once");
  const token = claim.body.deviceToken as string;
  assert(!f.repo.devices.some((d) => d.tokenHash.includes(token)), "only the token's hash is stored");
  assertEquals((await f.device(token)({ action: "device_profiles" })).status, 200);
  // Another family's device cannot use this family's profile.
  await f.createProfile(f.b);
  const otherToken = await f.pair(f.b);
  assertEquals((await f.device(otherToken)({ action: "device_sync", profileId })).status, 403);

  const devices = (await f.a({ action: "list_devices" })).body.devices;
  assertEquals(devices.length, 1);
  assertEquals((await f.b({ action: "revoke_device", deviceId: devices[0].id })).status, 404, "only the family's own devices");
  assertEquals((await f.a({ action: "revoke_device", deviceId: devices[0].id })).status, 200);
  assertEquals((await f.device(token)({ action: "device_profiles" })).status, 401);
});

Deno.test("kids: a paired device fetches the weekly pack's bytes through the gate, and nothing else", async () => {
  const f = await fixture();
  await f.publish(manifest(1, T0 - 1000));
  const profileId = (await f.createProfile(f.a, { band: "4-6" })).body.profile.id;
  const token = await f.pair(f.a);
  const items = (await f.device(token)({ action: "device_sync", profileId })).body.pack.items as { id: string; revision: string; kind: string; assetRef?: string }[];
  const pack = items.find((i) => i.id === "pack.fr")!;
  assertEquals([pack.kind, pack.revision, pack.assetRef], ["pack", "cut-1", "kids/fr/pack.fr.json"]);

  const ok = await f.raw(token, { action: "device_asset", profileId, itemId: "pack.fr", revision: "cut-1" });
  assertEquals(ok.status, 200);
  assertEquals(ok.headers.get("content-type"), "application/json");
  assertEquals(ok.headers.get("cache-control"), "no-store");
  assertEquals(await ok.json(), { schemaVersion: 1, language: "fr" });

  const wrongRevision = await f.device(token)({ action: "device_asset", profileId, itemId: "pack.fr", revision: "cut-2" });
  assertEquals(wrongRevision.status, 404);
  const blocked = await f.device(token)({ action: "device_asset", profileId, itemId: "news-1", revision: "cut-1" });
  assertEquals(blocked.status, 404, "news never reaches a 4-6 device, bytes included");
  assertEquals((await f.call({ action: "device_asset", profileId, itemId: "pack.fr", revision: "cut-1" })).status, 401);
  // A row whose file is missing from our store is unavailable, never fetched elsewhere.
  f.deps.readAsset = () => Promise.resolve(null);
  const missing = await f.device(token)({ action: "device_asset", profileId, itemId: "pack.fr", revision: "cut-1" });
  assertEquals([missing.status, missing.body.code], [503, "asset_unavailable"]);
});

Deno.test("kids: deleting a child or the family removes its data and its devices' access", async () => {
  const f = await fixture();
  await f.publish(manifest(1, T0 - 1000));
  const keep = (await f.createProfile(f.a, { nickname: "Keep" })).body.profile.id;
  const gone = (await f.createProfile(f.a, { nickname: "Gone" })).body.profile.id;
  const token = await f.pair(f.a);
  await f.device(token)({ action: "device_progress", profileId: gone, days: [{ day: "2026-12-09", minutes: 3 }] });
  const edit = await f.a({ action: "get_controls", profileId: gone });
  await f.a({ action: "set_controls", profileId: gone, expectedVersion: 0, authorityVersion: edit.body.authorityVersion, changes: { news: true } });

  const deleted = await f.a({ action: "delete_profile", profileId: gone });
  assertEquals([deleted.status, deleted.body.status], [200, "deleted"]);
  assert(!f.repo.profiles.has(gone) && !f.repo.progress.has(gone) && !f.repo.controls.has(gone));
  assert(!f.repo.consents.some((c) => c.profileId === gone));
  assertEquals((await f.a({ action: "list_profiles" })).body.profiles.map((p: { id: string }) => p.id), [keep]);
  assertEquals((await f.device(token)({ action: "device_sync", profileId: gone })).status, 403);
  assertEquals((await f.a({ action: "get_summary", profileId: gone })).status, 403);
  // The removed id is retired: it cannot be provisioned again.
  assertEquals((await f.createProfile(f.a, { profileId: gone })).body.error, "child_ref_retired");
  assert(!f.repo.consents.some((c) => c.profileId === gone), "no consent is recorded for a retired id");
  assertEquals((await f.device(token)({ action: "device_sync", profileId: keep })).status, 200);

  await f.createProfile(f.b);
  assertEquals((await f.a({ action: "delete_family" })).status, 200);
  assertEquals((await f.device(token)({ action: "device_profiles" })).status, 401);
  assertEquals([...f.repo.families.values()].map((fam) => fam.ownerUserId), [PARENT_B], "the other family is untouched");
  assertEquals(f.repo.profiles.size, 1);
  assertEquals(f.repo.devices.length, 0);
  assertEquals((await f.a({ action: "list_profiles" })).body.profiles, [], "a fresh, empty family afterwards");
});

Deno.test("kids: migration 0044's CHECKs match KIDS_CONFIG and the function never calls out", () => {
  const sql = Deno.readTextFileSync(new URL("../../../migrations/0044_kids_family.sql", import.meta.url));
  const avatars = /avatar\s+text not null check \(avatar in \(([^)]*)\)\)/.exec(sql)?.[1].match(/'([a-z]+)'/g)?.map((s) => s.slice(1, -1));
  assertEquals(avatars, [...KIDS_CONFIG.profiles.avatars]);
  const bands = /band\s+text not null check \(band in \(([^)]*)\)\)/.exec(sql)?.[1].match(/'([0-9-]+)'/g)?.map((s) => s.slice(1, -1));
  assertEquals(bands, [...KIDS_CONFIG.profiles.bands]);
  assert(sql.includes(`char_length(btrim(nickname)) between 1 and ${KIDS_CONFIG.profiles.nicknameMaxChars}`));
  const max = KIDS_CONFIG.progress.maxPerDay;
  assert(sql.includes(`minutes          integer not null default 0 check (minutes between 0 and ${max.minutes})`));
  assert(sql.includes(`words_proven     integer not null default 0 check (words_proven between 0 and ${max.wordsProven})`));
  assert(sql.includes(`songs_learned    integer not null default 0 check (songs_learned between 0 and ${max.songsLearned})`));
  assert(sql.includes(`stories_finished integer not null default 0 check (stories_finished between 0 and ${max.storiesFinished})`));
  assert(sql.includes(`kids_prune_progress(p_days integer default ${KIDS_CONFIG.progress.retentionDays})`));
  assert(sql.includes(`child_seat_limit integer not null default ${KIDS_CONFIG.profiles.maxPerFamily}`));
  // Every kids table has RLS; no grant to anon/authenticated anywhere in the file.
  const tables = [...sql.matchAll(/create table if not exists kids\.([a-z_]+)/g)].map((m) => m[1]);
  for (const t of tables) assert(sql.includes(`'${t}'`), `${t} is in the RLS loop`);
  assert(!/grant [^;]* to (anon|authenticated|public)/i.test(sql));
  // The handler, the store and the s08/s09 library make no network calls (rule 1: no child data to a third party).
  for (const file of ["../kids/handler.ts", "../kids/index.ts", "../_shared/kids_store.ts", "../_shared/kids_progress.ts", "../_shared/kids_service.ts"]) {
    const text = Deno.readTextFileSync(new URL(file, import.meta.url));
    assert(!/\bfetch\(|https:\/\/(?!x\/|kids\.internal)/.test(text), `${file} calls out`);
  }
});
