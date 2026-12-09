import { deepEqual, equal, ok } from "node:assert/strict";
import {
  KIDS_MAX_PLAYBACK_MS,
  KIDS_OFFLINE_LEASE_MS,
  KidsDevice,
  type KidsDeviceItem,
  type KidsDeviceOpen,
  type KidsDeviceScope,
  type KidsDeviceSnapshot,
  kidsOfflineLeaseEnd,
} from "../_shared/kids_device.ts";

const minute = 60_000;
const midnight = Date.parse("2026-12-09T08:00:00Z");
const start = midnight - 2 * minute;
const younger: KidsDeviceScope = {
  actorId: "synthetic-device",
  profileId: "sibling-6",
  workspaceId: "family-one",
  language: "fr",
  channel: "kids_home",
};
const older = { ...younger, profileId: "sibling-11" };
const classA: KidsDeviceScope = { ...older, workspaceId: "class-a", channel: "kids_class" };
const classB: KidsDeviceScope = { ...older, workspaceId: "class-b", channel: "kids_class" };
const rhyme = { itemId: "synthetic-rhyme", revision: "reviewed-1" };
const story = { itemId: "synthetic-story", revision: "reviewed-1" };
const talk = { itemId: "synthetic-talk", revision: "reviewed-1", mode: "guided_talk", microphone: "on_device" } as const;
const news = { itemId: "synthetic-news", revision: "reviewed-1" };

function snapshot(scope: KidsDeviceScope, issuedAt = start): KidsDeviceSnapshot {
  const isOlder = scope.profileId === older.profileId;
  const allowNews = scope.workspaceId !== classA.workspaceId;
  const items: KidsDeviceItem[] = [
    { id: rhyme.itemId, revision: rhyme.revision, kind: "rhyme", expiresAt: null, assetRef: "catalogue/synthetic-rhyme" },
    { id: talk.itemId, revision: talk.revision, kind: "guided_talk", expiresAt: null },
  ];
  if (isOlder) items.push({ id: story.itemId, revision: story.revision, kind: "story", expiresAt: null });
  if (allowNews) items.push({ id: news.itemId, revision: news.revision, kind: "news", expiresAt: null });
  return {
    scope,
    issuedAt,
    grantVersion: "grant-1",
    policyVersion: "policy-1",
    grantExpiresAt: issuedAt + 60 * minute,
    policyExpiresAt: issuedAt + 30 * minute,
    timeZone: "America/Los_Angeles",
    controls: {
      workspaceId: scope.workspaceId,
      profileId: scope.profileId,
      version: 1,
      effectiveAt: new Date(issuedAt).toISOString(),
      settings: {
        dailyMinutes: isOlder ? 2 : 1,
        quietHours: isOlder ? { startMinute: 2, endMinute: 4 } : null,
        extraPlay: false,
        bedtime: isOlder,
        news: allowNews,
        guidedTalk: true,
        microphone: isOlder,
      },
    },
    pack: { version: "pack-1", expiresAt: issuedAt + 20 * minute, items },
  };
}

function admitted(open: KidsDeviceOpen) {
  ok(open.allowed, JSON.stringify(open));
  return open;
}

Deno.test("siblings keep separate clocks across offline switch-back, local midnight, and restart", () => {
  let stops = 0;
  const device = new KidsDevice({ now: start, stopPlayback: () => stops++ });
  const elderView = device.selectScope(older, start);
  ok(device.applySnapshot(elderView, snapshot(older), start));
  const youngerView = device.selectScope(younger, start);
  ok(device.applySnapshot(youngerView, snapshot(younger), start));
  device.goOffline(start);

  deepEqual(device.open(youngerView, story, start), { allowed: false, reason: "item_unavailable" });
  const first = admitted(device.open(youngerView, rhyme, start));
  equal(first.endsAt, start + minute);
  const siblingView = device.selectScope(older, start + 45_000);
  equal(stops, 1);
  equal(admitted(device.open(siblingView, talk, start + 45_000)).microphone, "on_device");
  const youngerAgain = device.selectScope(younger, start + 65_000);
  equal(stops, 2);
  equal(device.stop(youngerView, first.playbackId, start + 65_000), false);
  equal(device.applySnapshot(youngerView, snapshot(younger), start + 65_000), false);
  deepEqual(device.open(youngerAgain, talk, start + 65_000), { allowed: false, reason: "microphone_disabled" });
  equal(admitted(device.open(youngerAgain, rhyme, start + 65_000)).endsAt, start + 80_000);
  device.tick(start + 80_000);
  equal(stops, 3);
  deepEqual(device.open(youngerAgain, rhyme, start + 80_000), { allowed: false, reason: "daily_limit" });

  equal(admitted(device.open(youngerAgain, rhyme, midnight)).endsAt, midnight + minute);
  const durable = JSON.parse(JSON.stringify(device.exportState()));
  durable.queued.push({ id: "legacy-unscoped", activeMs: 99 });
  const relaunched = new KidsDevice({ now: midnight + 10_000, online: false, persisted: durable });
  deepEqual(relaunched.view?.scope, younger);
  equal(relaunched.exportState().parkedProgressCount, 1);
  deepEqual(relaunched.open(youngerAgain, rhyme, midnight + 10_000), { allowed: false, reason: "stale_view" });
  equal(admitted(relaunched.open(relaunched.view!, rhyme, midnight + 10_000)).endsAt, midnight + minute);
  const restoredSibling = relaunched.selectScope(older, midnight + 10_000);
  const elderPlay = admitted(relaunched.open(restoredSibling, talk, midnight + 10_000));
  equal(elderPlay.microphone, "on_device");
  ok(relaunched.stop(restoredSibling, elderPlay.playbackId, midnight + 50_000));
  equal(admitted(relaunched.open(restoredSibling, story, midnight + 50_000)).endsAt, midnight + 2 * minute);
  deepEqual(relaunched.pendingProgress().map((event) => [event.scope.profileId, event.localDay, event.activeMs]), [
    [younger.profileId, "2026-12-08", 45_000],
    [older.profileId, "2026-12-08", 20_000],
    [younger.profileId, "2026-12-08", 15_000],
    [younger.profileId, "2026-12-09", 10_000],
    [older.profileId, "2026-12-09", 40_000],
  ]);
  const original = relaunched.pendingProgress()[0];
  equal(relaunched.acknowledgeProgress(original.id, older), false);
  equal(relaunched.acknowledgeProgress(original.id, younger), true);
  equal(relaunched.acknowledgeProgress(original.id, younger), false);
  const anotherLanguage = { ...younger, language: "xx" };
  relaunched.reconnect(midnight + 50_000);
  const newLanguage = relaunched.selectScope(anotherLanguage, midnight + 50_000);
  ok(relaunched.applySnapshot(newLanguage, snapshot(anotherLanguage), midnight + 50_000));
  equal(admitted(relaunched.open(newLanguage, rhyme, midnight + 50_000)).endsAt, midnight + 100_000);
});

Deno.test("lease ends at the exact weekly offline bound or any earlier dependency expiry", () => {
  const base = snapshot(older);
  base.controls.settings.dailyMinutes = null;
  base.controls.settings.quietHours = null;
  const limit = start + KIDS_OFFLINE_LEASE_MS;
  equal(KIDS_OFFLINE_LEASE_MS, 7 * 24 * 60 * minute);
  // A weekly pack: every dependency outlives the offline lease.
  base.grantExpiresAt = base.policyExpiresAt = base.pack.expiresAt = limit + minute;
  const assetEnd = start + minute;
  base.pack.items = base.pack.items.map((item) => item.id === rhyme.itemId ? { ...item, expiresAt: assetEnd } : item);
  const device = new KidsDevice({ now: start });
  const view = device.selectScope(older, start);
  equal(kidsOfflineLeaseEnd(base), limit);
  ok(device.applySnapshot(view, base, start));
  device.goOffline(start);
  equal(admitted(device.open(view, rhyme, assetEnd - 1)).endsAt, assetEnd);
  deepEqual(device.open(view, rhyme, assetEnd), { allowed: false, reason: "item_expired" });
  // One playback is capped (KIDS_MAX_PLAYBACK_MS) and never outlives the lease.
  equal(admitted(device.open(view, story, assetEnd + minute)).endsAt, assetEnd + minute + KIDS_MAX_PLAYBACK_MS);
  equal(admitted(device.open(view, story, limit - 1)).endsAt, limit);
  deepEqual(device.open(view, story, limit), { allowed: false, reason: "lease_expired" });

  for (
    const policy of [
      { ...base, grantExpiresAt: assetEnd },
      { ...base, policyExpiresAt: assetEnd },
      { ...base, pack: { ...base.pack, expiresAt: assetEnd } },
    ]
  ) {
    equal(kidsOfflineLeaseEnd(policy), assetEnd);
    const testDevice = new KidsDevice({ now: start });
    const testView = testDevice.selectScope(older, start);
    ok(testDevice.applySnapshot(testView, policy, start));
    testDevice.goOffline(start);
    equal(admitted(testDevice.open(testView, story, assetEnd - 1)).endsAt, assetEnd);
    deepEqual(testDevice.open(testView, story, assetEnd), { allowed: false, reason: "lease_expired" });
  }
});

Deno.test("same-language classes keep their own packs and reconnect requires current authority", () => {
  const device = new KidsDevice({ now: start });
  const classAOtherLanguage = { ...classA, language: "xx" };
  for (const scope of [older, classA, classB, classAOtherLanguage]) {
    const view = device.selectScope(scope, start);
    ok(device.applySnapshot(view, snapshot(scope), start));
  }
  const initialA = device.selectScope(classA, start);
  deepEqual(device.open(initialA, rhyme, start), { allowed: false, reason: "policy_refresh_required" });
  device.goOffline(start);
  deepEqual(device.open(initialA, news, start), { allowed: false, reason: "item_unavailable" });
  const viewB = device.selectScope(classB, start);
  admitted(device.open(viewB, news, start));
  const restoredA = device.selectScope(classA, start);
  deepEqual(device.open(initialA, news, start), { allowed: false, reason: "stale_view" });
  deepEqual(device.open(restoredA, news, start), { allowed: false, reason: "item_unavailable" });
  equal(device.applySnapshot(restoredA, snapshot(classB), start), false);

  const sync = start + KIDS_OFFLINE_LEASE_MS;
  const offline = new KidsDevice({ now: sync, online: false, persisted: device.exportState() });
  deepEqual(offline.open(offline.view!, rhyme, sync), { allowed: false, reason: "lease_expired" });
  const connecting = offline.reconnect(sync)!;
  deepEqual(offline.open(connecting, rhyme, sync), { allowed: false, reason: "policy_refresh_required" });
  ok(offline.applySnapshot(connecting, null, sync));
  equal(offline.applySnapshot(connecting, snapshot(classA, sync), sync), false);
  offline.goOffline(sync);
  deepEqual(offline.open(offline.view!, rhyme, sync), { allowed: false, reason: "policy_refresh_required" });
  const classAInAnotherLanguage = offline.selectScope(classAOtherLanguage, sync);
  deepEqual(offline.open(classAInAnotherLanguage, rhyme, sync), { allowed: false, reason: "policy_refresh_required" });
  offline.reconnect(sync);
  const permittedB = offline.selectScope(classB, sync);
  ok(offline.applySnapshot(permittedB, snapshot(classB, sync), sync));
  admitted(offline.open(permittedB, news, sync));
});

Deno.test("quiet hours stop ongoing play at a local DST jump and offline clock rewind clears cached authority", () => {
  const time = Date.parse("2026-03-08T09:57:00Z");
  const jump = time + 3 * minute;
  const policy = snapshot(older, time);
  policy.controls.settings.dailyMinutes = null;
  policy.controls.settings.quietHours = { startMinute: 180, endMinute: 186 };
  const device = new KidsDevice({ now: time });
  const view = device.selectScope(older, time);
  ok(device.applySnapshot(view, policy, time));
  device.goOffline(time);
  equal(admitted(device.open(view, story, time)).endsAt, jump);
  deepEqual(device.open(view, story, jump), { allowed: false, reason: "quiet_hours" });
  admitted(device.open(view, story, jump + 6 * minute));
  deepEqual(device.open(view, story, jump + 5 * minute), { allowed: false, reason: "clock_invalid" });
  deepEqual(device.open(device.view!, story, jump + 6 * minute), { allowed: false, reason: "policy_refresh_required" });
});

Deno.test("approved items still obey bounded modes and on-device-only speech", () => {
  const device = new KidsDevice({ now: start });
  const firstView = device.selectScope(older, start);
  ok(device.applySnapshot(firstView, snapshot(older), start));
  deepEqual(device.open(firstView, { ...rhyme, mode: "extra_play" }, start), { allowed: false, reason: "extra_play_disabled" });
  deepEqual(device.open(firstView, { ...news, mode: "bedtime" }, start), { allowed: false, reason: "bedtime_disabled" });
  deepEqual(device.open(firstView, { ...talk, microphone: "unavailable" }, start), { allowed: false, reason: "microphone_disabled" });
  deepEqual(device.open(firstView, { ...rhyme, microphone: "on_device" }, start), { allowed: false, reason: "microphone_disabled" });
  const bedtime = admitted(device.open(firstView, { ...story, mode: "bedtime" }, start));
  ok(device.stop(firstView, bedtime.playbackId, start));
  const nextView = device.revalidate(start + 1)!;
  const next = snapshot(older, start + 1);
  next.controls.version = 2;
  next.policyVersion = "policy-2";
  next.controls.settings.guidedTalk = false;
  next.controls.settings.news = false;
  ok(device.applySnapshot(nextView, next, start + 1));
  deepEqual(device.open(nextView, news, start + 1), { allowed: false, reason: "news_disabled" });
  deepEqual(device.open(nextView, talk, start + 1), { allowed: false, reason: "guided_talk_disabled" });
  equal(device.applySnapshot(firstView, snapshot(older), start + 1), false);
});
