import { deepEqual, equal, rejects } from "node:assert/strict";
import {
  type KidsCatalogueEntry,
  MemoryKidsCatalogueOrigin,
  MemoryKidsCatalogueStore,
  refreshKidsCatalogue,
  rollbackKidsCatalogue,
} from "../_shared/kids_catalogue.ts";
import { KIDS_OFFLINE_LEASE_MS, KidsDevice, type KidsDeviceProgress } from "../_shared/kids_device.ts";
import type { KidsChildAuthority, KidsServiceDeps } from "../_shared/kids_service.ts";
import { handleKidsRequest } from "../_shared/kids_service.ts";
import {
  KidsParentControlsService,
  type KidsParentControlsSnapshot,
  type KidsParentControlsStore,
  type KidsParentScope,
} from "../_shared/kids_parent_controls.ts";

const started = Date.parse("2026-12-08T12:00:00Z");
// Weekly packs: the grant outlives the device's offline lease (KIDS_OFFLINE_LEASE_MS) by an hour.
const grantExpiry = started + KIDS_OFFLINE_LEASE_MS + 60 * 60 * 1000;
const household = { workspaceId: "synthetic-home", channel: "kids_home", language: "fr" } as const;
const younger = { ...household, profileId: "synthetic-six" };
const older = { ...household, profileId: "synthetic-eleven" };
const classroomA = { ...older, workspaceId: "synthetic-class-a", channel: "kids_class" } as const;
const classroomB = { ...classroomA, workspaceId: "synthetic-class-b" };
const knownProfiles = [younger.profileId, older.profileId];
type FixtureScope = typeof younger | typeof older | typeof classroomA | typeof classroomB;

function entry(
  id: string,
  kind: KidsCatalogueEntry["item"]["kind"],
  maturity: KidsCatalogueEntry["item"]["maturity"],
): KidsCatalogueEntry {
  return {
    item: {
      id,
      revision: "cut-1",
      language: "fr",
      kind,
      level: "A1",
      maturity,
      flags: {},
      appeal: { little_kids: 0.25, kids: 0.25, tweens: 0.25, teens: 0.25 },
      source: { kind: "first_party", channelId: "synthetic-studio" },
      rights: { status: "granted", expiresAt: grantExpiry, revision: "cut-1" },
      review: {
        status: "approved",
        version: "review-1",
        revision: "cut-1",
        language: "passed",
        suitability: "passed",
        human: "passed",
      },
      withdrawn: false,
    },
    assetRef: `audio/${id}.opus`,
    title: id,
    attribution: "Synthetic studio",
  };
}

async function fixture(readAsset?: KidsServiceDeps["readAsset"]) {
  let onCatalogueRead: (() => Promise<void>) | undefined;
  let catalogueUnavailable = false;
  let now = started;
  let revoked = false;
  const state = new Map<string, KidsParentControlsSnapshot>();
  const progress = new Map<string, KidsDeviceProgress>();
  const recordProgress: NonNullable<Parameters<typeof handleKidsRequest>[1]["recordProgress"]> = (event) => {
    const key = JSON.stringify([event.scope.actorId, event.id]);
    const previous = progress.get(key);
    if (previous) return Promise.resolve(JSON.stringify(previous) === JSON.stringify(event) ? "duplicate" : "conflict");
    progress.set(key, structuredClone(event));
    return Promise.resolve("recorded");
  };
  const scopeKey = (scope: KidsParentScope) => JSON.stringify([scope.workspaceId, scope.profileId]);
  const controlsStore: KidsParentControlsStore = {
    read: (scope) => Promise.resolve(state.get(scopeKey(scope)) ?? null),
    compareAndSet: (scope, version, snapshot) => {
      if ((state.get(scopeKey(scope))?.version ?? 0) !== version) return Promise.resolve(false);
      state.set(scopeKey(scope), snapshot);
      return Promise.resolve(true);
    },
    summary: (scope) =>
      Promise.resolve({
        minutesToday: scope.profileId === younger.profileId ? 1 : 2,
        daysActiveThisWeek: 1,
        wordsProven: 2,
        songsLearned: 0,
        storiesFinished: 0,
        minutesByDay: [],
      }),
  };
  const parents = new KidsParentControlsService(
    {
      resolve: (token, scope) =>
        Promise.resolve(
          token === "synthetic-parent" && scope.workspaceId === household.workspaceId && knownProfiles.includes(scope.profileId)
            ? {
              ...scope,
              actorId: "synthetic-adult",
              role: "parent",
              channel: "kids_home",
              status: "active",
              consent: revoked && scope.profileId === younger.profileId ? "withdrawn" : "granted",
              ageBand: scope.profileId === younger.profileId ? "4-6" : "10-12",
              version: "grant-1",
              effectiveAt: new Date(started).toISOString(),
              expiresAt: new Date(grantExpiry).toISOString(),
            }
            : null,
        ),
    },
    controlsStore,
    () => now,
  );
  const rhyme = entry("all-rhyme", "rhyme", "all");
  const story = entry("older-story", "story", "10+");
  const news = entry("same-news", "news", "all");
  const college = entry("college-only", "story", "16+");
  const untitled = { ...entry("untitled", "story", "all"), title: "" };
  const pending = entry("unreviewed", "story", "all");
  const unclear = entry("unclear-rights", "story", "all");
  const expired = entry("expired-rights", "story", "all");
  const rows: KidsCatalogueEntry[] = [
    rhyme,
    story,
    news,
    college,
    untitled,
    { ...pending, item: { ...pending.item, review: { ...pending.item.review, status: "pending" } } },
    { ...unclear, item: { ...unclear.item, rights: { ...unclear.item.rights, status: "unclear" } } },
    { ...expired, item: { ...expired.item, rights: { ...expired.item.rights, expiresAt: started } } },
  ];
  const source = { version: 1, publishedAt: started, validUntil: grantExpiry, rows, withdrawnAssetRefs: [], withdrawnItemIds: [] };
  const origin = new MemoryKidsCatalogueOrigin(source);
  const catalogue = new MemoryKidsCatalogueStore();
  await refreshKidsCatalogue(origin, catalogue, now);
  const authorizeChild: Parameters<typeof handleKidsRequest>[1]["authorizeChild"] = async (token, scope) => {
    if (token !== `child-${scope.profileId}` || scope.language !== "fr" || !knownProfiles.includes(scope.profileId)) {
      return null;
    }
    if (scope.channel === "kids_home") {
      const controls = await parents.read("synthetic-parent", scope);
      if (!controls.ok) return null;
      return {
        scope: { ...scope, actorId: scope.profileId },
        ageBand: scope.profileId === younger.profileId ? "4-6" : "10-12",
        policy: {
          channel: "kids_home",
          newsEnabled: controls.snapshot.settings.news,
          guidedTalkEnabled: controls.snapshot.settings.guidedTalk,
        },
        grantVersion: controls.authorityVersion,
        policyVersion: String(controls.snapshot.version),
        grantExpiresAt: grantExpiry,
        policyExpiresAt: grantExpiry,
        timeZone: "UTC",
        deviceControls: controls.snapshot,
      };
    }
    if (scope.profileId !== older.profileId || ![classroomA.workspaceId, classroomB.workspaceId].includes(scope.workspaceId)) {
      return null;
    }
    const authority: KidsChildAuthority = {
      scope: { ...scope, actorId: scope.profileId },
      ageBand: "10-12",
      policy: {
        channel: "kids_class",
        gradeCeiling: "10+",
        mediaEnabled: true,
        newsEnabled: scope.workspaceId === classroomB.workspaceId,
        discoveryEnabled: true,
        classRestrictions: {},
        districtRestrictions: {},
      },
      assignedItemIds: ["same-news"],
      grantVersion: "class-grant-1",
      policyVersion: "class-policy-1",
      grantExpiresAt: grantExpiry,
      policyExpiresAt: grantExpiry,
      timeZone: "UTC",
      deviceControls: {
        workspaceId: scope.workspaceId,
        profileId: scope.profileId,
        version: 1,
        effectiveAt: new Date(started).toISOString(),
        settings: {
          dailyMinutes: 25,
          quietHours: null,
          extraPlay: false,
          bedtime: false,
          news: scope.workspaceId === classroomB.workspaceId,
          guidedTalk: false,
          microphone: false,
        },
      },
    };
    return authority;
  };

  async function rawRequest(scope: FixtureScope, action: string, token: string | null, params: Record<string, unknown> = {}) {
    const response = await handleKidsRequest(
      new Request("http://kids.test/", {
        method: "POST",
        ...(token ? { headers: { Authorization: `Bearer ${token}` } } : {}),
        body: JSON.stringify({ action, scope, ...params }),
      }),
      {
        parents,
        authorizeChild,
        catalogue: {
          stage: (manifest) => catalogue.stage(manifest),
          activate: (version, at, rollback) => catalogue.activate(version, at, rollback),
          readActive: async (at) => {
            const active = catalogueUnavailable ? null : catalogue.readActive(at);
            await onCatalogueRead?.();
            return active;
          },
        },
        recordProgress,
        readAsset,
        now: () => now,
      },
    );
    equal(response.headers.get("cache-control"), "no-store");
    return response;
  }

  return {
    rawRequest,
    onCatalogueRead: (hook?: () => Promise<void>) => {
      onCatalogueRead = hook;
    },
    takeCatalogueOffline: () => {
      catalogueUnavailable = true;
    },
    async request(scope: FixtureScope, action: string, token: string | null, params: Record<string, unknown> = {}) {
      const response = await rawRequest(scope, action, token, params);
      return { status: response.status, body: await response.json() };
    },
    recordedProgress: () => [...progress.values()],
    recordWithdrawal: () => origin.replace({ ...source, version: 2, withdrawnItemIds: [story.item.id] }),
    refresh: (beforeActivate?: () => void) => refreshKidsCatalogue(origin, catalogue, now, beforeActivate),
    rollback: () => rollbackKidsCatalogue(catalogue, 1, now),
    revoke: () => {
      revoked = true;
    },
    setTime: (time: number) => {
      now = time;
    },
    expire: () => {
      now = grantExpiry;
    },
  };
}

Deno.test("authenticated siblings receive only reviewed, licensed, age-eligible catalogue items", async () => {
  const { request } = await fixture();
  equal((await request(younger, "feed", null)).status, 401);
  equal((await request(older, "feed", `child-${younger.profileId}`)).status, 403);
  const young = await request(younger, "feed", `child-${younger.profileId}`);
  equal(young.status, 200);
  deepEqual(young.body.rows.map((row: KidsCatalogueEntry) => row.item.id), ["all-rhyme"]);
  const old = await request(older, "feed", `child-${older.profileId}`);
  equal(old.status, 200);
  deepEqual(old.body.rows.map((row: KidsCatalogueEntry) => row.item.id), ["all-rhyme", "older-story"]);
  equal((await request(younger, "open", `child-${younger.profileId}`, { itemId: "older-story", revision: "cut-1" })).status, 404);
  equal(
    (await request(older, "open", `child-${older.profileId}`, { itemId: "older-story", revision: "cut-1" })).body.row.assetRef,
    "audio/older-story.opus",
  );
});

Deno.test("authenticated parent edits and summaries retain their original scope after conflict and revocation", async () => {
  const { request, revoke } = await fixture();
  const parent = "synthetic-parent";
  const { body: before } = await request(younger, "parent_read", parent);
  const edit = {
    scope: { workspaceId: younger.workspaceId, profileId: younger.profileId },
    expectedVersion: before.snapshot.version,
    authorityVersion: before.authorityVersion,
    changes: { quietHours: { startMinute: 1200, endMinute: 420 }, microphone: true },
  };
  const { body: olderBefore } = await request(older, "parent_read", parent);
  const edited = await request(younger, "parent_update", parent, { edit });
  equal(edited.status, 200);
  deepEqual(edited.body.snapshot.settings.quietHours, edit.changes.quietHours);
  equal(edited.body.snapshot.settings.microphone, true);
  equal((await request(younger, "parent_update", parent, { edit })).status, 409);
  deepEqual((await request(older, "parent_read", parent)).body, olderBefore);
  equal((await request(older, "parent_summary", parent)).body.summary.minutesToday, 2);
  equal((await request(younger, "parent_summary", parent)).body.summary.minutesToday, 1);
  equal((await request(classroomA, "parent_read", parent)).status, 403);
  revoke();
  equal((await request(younger, "parent_read", parent)).status, 403);
  equal((await request(younger, "device_snapshot", `child-${younger.profileId}`)).status, 403);
  deepEqual((await request(older, "parent_read", parent)).body, olderBefore);
});

Deno.test("the news decision is scoped consistently across Home and two same-language classes", async () => {
  const { request } = await fixture();
  const token = `child-${older.profileId}`;
  for (const action of ["open", "assignment"]) {
    equal((await request(classroomA, action, token, { itemId: "same-news", revision: "cut-1" })).status, 404);
    equal((await request(classroomB, action, token, { itemId: "same-news", revision: "cut-1" })).status, 200);
  }
  equal((await request(older, "open", token, { itemId: "same-news", revision: "cut-1" })).status, 404);
  const { body: home } = await request(older, "parent_read", "synthetic-parent");
  equal(
    (await request(older, "parent_update", "synthetic-parent", {
      edit: {
        scope: { workspaceId: older.workspaceId, profileId: older.profileId },
        expectedVersion: home.snapshot.version,
        authorityVersion: home.authorityVersion,
        changes: { news: true },
      },
    })).status,
    200,
  );
  equal((await request(older, "open", token, { itemId: "same-news", revision: "cut-1" })).status, 200);
  for (const [scope, expected] of [[older, true], [classroomA, false], [classroomB, true], [classroomA, false]] as const) {
    const discovered = await request(scope, "discovery", token);
    equal(discovered.status, 200);
    equal(discovered.body.rows.some((row: KidsCatalogueEntry) => row.item.id === "same-news"), expected);
    const cached = await request(scope, "device_snapshot", token);
    equal(cached.status, 200);
    equal(cached.body.scope.workspaceId, scope.workspaceId);
    equal(cached.body.pack.items.some((item: { id: string }) => item.id === "same-news"), expected);
  }
});

Deno.test("source withdrawal survives interrupted activation and rollback of the Kids catalogue", async () => {
  const { request, recordWithdrawal, refresh, rollback, expire } = await fixture();
  const token = `child-${older.profileId}`;
  recordWithdrawal();
  await rejects(
    refresh(() => {
      throw new Error("synthetic interruption");
    }),
    /synthetic interruption/,
  );
  const remaining = await request(older, "feed", token);
  equal(remaining.status, 200);
  equal(remaining.body.version, 1);
  equal(remaining.body.safetyVersion, 2);
  deepEqual(remaining.body.rows.map((row: KidsCatalogueEntry) => row.item.id), ["all-rhyme"]);
  await refresh();
  await rollback();
  equal((await request(older, "open", token, { itemId: "older-story", revision: "cut-1" })).status, 404);
  expire();
  equal((await request(older, "device_snapshot", token)).status, 403);
});

Deno.test("protected asset delivery uses the approved item revision and the open policy", async () => {
  const reads: string[] = [];
  const bytes = new Uint8Array([1, 2, 3]);
  const { rawRequest } = await fixture((assetRef) => {
    reads.push(assetRef);
    return Promise.resolve({ bytes: bytes.buffer, mediaType: "audio/ogg" });
  });
  const token = `child-${older.profileId}`;
  const story = { itemId: "older-story", revision: "cut-1" };
  equal((await rawRequest(older, "asset", null, story)).status, 401);
  equal((await rawRequest(younger, "asset", `child-${younger.profileId}`, story)).status, 404);
  equal((await rawRequest(older, "asset", token, { ...story, revision: "old-cut" })).status, 404);
  equal((await rawRequest(classroomA, "asset", token, { ...story, itemId: "same-news" })).status, 404);
  deepEqual(reads, []);

  const opened = await rawRequest(older, "asset", token, { ...story, assetRef: "private/unrelated.opus" });
  equal(opened.status, 200);
  equal(opened.headers.get("content-type"), "audio/ogg");
  equal(opened.headers.get("x-content-type-options"), "nosniff");
  deepEqual(new Uint8Array(await opened.arrayBuffer()), bytes);
  equal((await rawRequest(classroomB, "asset", token, { ...story, itemId: "same-news" })).status, 200);
  deepEqual(reads, ["audio/older-story.opus", "audio/same-news.opus"]);

  const html = await fixture(() => Promise.resolve({ bytes: bytes.buffer, mediaType: "text/html" }));
  equal((await html.rawRequest(older, "asset", token, story)).status, 503);
  const absent = await fixture();
  equal((await absent.rawRequest(older, "asset", token, story)).status, 503);
});

Deno.test("protected asset delivery revalidates bytes after source withdrawal and consent revocation", async () => {
  let duringRead = () => Promise.resolve();
  let reads = 0;
  const { rawRequest, recordWithdrawal, refresh, rollback, revoke } = await fixture(async () => {
    reads += 1;
    await duringRead();
    return { bytes: new Uint8Array([1, 2, 3]).buffer, mediaType: "audio/ogg" };
  });
  duringRead = async () => {
    recordWithdrawal();
    await rejects(
      refresh(() => {
        throw new Error("activation interrupted");
      }),
      /activation interrupted/,
    );
  };
  const story = { itemId: "older-story", revision: "cut-1" };
  const token = `child-${older.profileId}`;
  equal((await rawRequest(older, "asset", token, story)).status, 404);
  equal(reads, 1);
  await refresh();
  await rollback();
  equal((await rawRequest(older, "asset", token, story)).status, 404);
  equal(reads, 1);

  duringRead = () => {
    revoke();
    return Promise.resolve();
  };
  const rhyme = { itemId: "all-rhyme", revision: "cut-1" };
  equal((await rawRequest(younger, "asset", `child-${younger.profileId}`, rhyme)).status, 403);
  equal(reads, 2);
});

Deno.test("device consumption uses authenticated scoped snapshots and expires an offline withdrawal window", async () => {
  const { request, recordWithdrawal, refresh, recordedProgress, setTime } = await fixture();
  const youngToken = `child-${younger.profileId}`;
  const oldToken = `child-${older.profileId}`;
  const { body: youngSnapshot } = await request(younger, "device_snapshot", youngToken);
  const { body: oldSnapshot } = await request(older, "device_snapshot", oldToken);
  const device = new KidsDevice({ now: started });
  const oldView = device.selectScope(oldSnapshot.scope, started);
  equal(device.applySnapshot(oldView, oldSnapshot, started), true);
  const youngView = device.selectScope(youngSnapshot.scope, started);
  equal(device.applySnapshot(youngView, youngSnapshot, started), true);
  const story = { itemId: "older-story", revision: "cut-1" };
  deepEqual(device.open(youngView, story, started), { allowed: false, reason: "item_unavailable" });
  const offlineView = device.selectScope(oldSnapshot.scope, started);
  equal(device.applySnapshot(oldView, oldSnapshot, started), false);
  equal(device.applySnapshot(offlineView, oldSnapshot, started), true);
  device.goOffline(started);
  recordWithdrawal();
  await refresh();
  equal((await request(older, "open", oldToken, { itemId: story.itemId, revision: "cut-1" })).status, 404);
  const cachedPlayback = device.open(offlineView, story, started);
  if (!cachedPlayback.allowed) throw new Error(`expected an unexpired offline admit, got ${cachedPlayback.reason}`);
  // The weekly lease no longer cuts play at 15 minutes: the 10-12 band's 25-minute daily default does.
  equal(cachedPlayback.endsAt - started, 1_500_000);
  equal(cachedPlayback.item.assetRef, "audio/older-story.opus");

  const expiry = started + KIDS_OFFLINE_LEASE_MS;
  const restarted = new KidsDevice({ now: expiry, persisted: device.exportState(), online: false });
  const restartedView = restarted.view!;
  deepEqual(restartedView.scope, oldSnapshot.scope);
  deepEqual(restarted.open(restartedView, story, expiry), { allowed: false, reason: "lease_expired" });
  const events = restarted.pendingProgress();
  equal(events.length, 1);
  deepEqual(events[0].scope, oldSnapshot.scope);
  equal(events[0].activeMs, 1_500_000);
  const event = events[0];
  equal(restarted.acknowledgeProgress(event.id, youngSnapshot.scope), false);

  setTime(expiry);
  const origin = older;
  const progress = { event };
  equal((await request(classroomB, "progress", oldToken, progress)).status, 403);
  equal((await request(origin, "progress", youngToken, progress)).status, 403);
  deepEqual((await request(origin, "progress", oldToken, progress)).body, { result: "recorded" });
  deepEqual((await request(origin, "progress", oldToken, progress)).body, { result: "duplicate" });
  equal((await request(origin, "progress", oldToken, { event: { ...progress.event, activeMs: 1 } })).status, 409);
  deepEqual(recordedProgress(), [event]);
  equal(restarted.acknowledgeProgress(event.id, event.scope), true);
  const refreshedView = restarted.reconnect(expiry)!;
  const updated = await request(older, "device_snapshot", oldToken);
  equal(updated.status, 200);
  equal(updated.body.pack.version, "2:2");
  equal(restarted.applySnapshot(refreshedView, updated.body, expiry), true);
  deepEqual(restarted.open(refreshedView, story, expiry), { allowed: false, reason: "item_unavailable" });
  equal(restarted.open(refreshedView, { ...story, itemId: "all-rhyme" }, expiry).allowed, true);
});

Deno.test("Kids delivery binds reviewed titles, exact revisions and a verified Kids channel", async () => {
  const { request, takeCatalogueOffline } = await fixture();
  const token = `child-${older.profileId}`;
  for (const itemId of ["untitled", "college-only"]) {
    deepEqual(await request(older, "open", token, { itemId, revision: "cut-1" }), {
      status: 404,
      body: { code: "item_unavailable" },
    });
  }
  const itemId = "older-story";
  const opened = await request(older, "open", token, { itemId, revision: "cut-1" });
  equal(opened.status, 200);
  equal(opened.body.row.title, itemId);
  equal(opened.body.row.item.revision, "cut-1");
  equal((await request(older, "open", token, { itemId })).status, 400);
  equal((await request(older, "open", token, { itemId, revision: "cut-0" })).status, 404);
  equal((await request(older, "feed", token, { scope: { ...older, channel: "college_class" } })).status, 400);
  equal((await request(older, "feed", token, { scope: { ...older, workspaceId: classroomA.workspaceId } })).status, 403);
  const snapshot = await request(older, "device_snapshot", token);
  equal(snapshot.body.pack.items.find((item: { id: string }) => item.id === itemId).title, itemId);
  takeCatalogueOffline();
  deepEqual(await request(older, "feed", token), {
    status: 503,
    body: { code: "catalogue_unavailable" },
  });
});

Deno.test("an in-flight open rechecks a parent block and the sibling keeps access", async () => {
  const { request, onCatalogueRead } = await fixture();
  const parent = "synthetic-parent";
  const token = `child-${younger.profileId}`;
  const siblingToken = `child-${older.profileId}`;
  const itemId = "all-rhyme";
  const revision = "cut-1";
  const siblingBefore = await request(older, "feed", siblingToken);
  const { body } = await request(younger, "parent_read", parent);
  const reached = Promise.withResolvers<void>();
  const release = Promise.withResolvers<void>();
  onCatalogueRead(async () => {
    reached.resolve();
    await release.promise;
  });
  const opening = request(younger, "open", token, { itemId, revision });
  await reached.promise;
  try {
    const edit = await request(younger, "parent_update", parent, {
      edit: {
        scope: { profileId: younger.profileId, workspaceId: younger.workspaceId },
        expectedVersion: body.snapshot.version,
        authorityVersion: body.authorityVersion,
        changes: { blockedItems: [itemId] },
      },
    });
    equal(edit.status, 200);
  } finally {
    onCatalogueRead();
    release.resolve();
  }
  equal((await opening).status, 403);
  const empty = await request(younger, "feed", token);
  equal(empty.status, 200);
  deepEqual(empty.body.rows, []);
  equal((await request(younger, "open", token, { itemId, revision })).status, 404);

  const persisted = JSON.parse(JSON.stringify((await request(younger, "device_snapshot", token)).body));
  const device = new KidsDevice({ now: started });
  const view = device.selectScope(persisted.scope, started);
  equal(device.applySnapshot(view, persisted, started), true);
  device.goOffline(started);
  const restarted = new KidsDevice({ now: started, persisted: device.exportState(), online: false });
  deepEqual(restarted.open(restarted.view!, { itemId, revision }, started), { allowed: false, reason: "item_unavailable" });
  deepEqual(await request(older, "feed", siblingToken), siblingBefore);
  equal((await request(older, "open", siblingToken, { itemId, revision })).status, 200);
});
