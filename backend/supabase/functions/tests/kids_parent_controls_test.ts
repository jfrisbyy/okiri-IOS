import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";
import { KidsParentControlsService } from "../_shared/kids_parent_controls.ts";
import type {
  KidsParentControlsEdit,
  KidsParentControlsSnapshot,
  KidsParentControlsStore,
  KidsParentGrant,
  KidsParentProgressSummary,
  KidsParentScope,
} from "../_shared/kids_parent_controls.ts";

const younger = { workspaceId: "synthetic-home", profileId: "synthetic-six" };
const older = { workspaceId: "synthetic-home", profileId: "synthetic-eleven" };
const classScope = { ...younger, workspaceId: "synthetic-class" };
const parentSession = "synthetic-parent-session";
const effectiveAt = "2026-12-09T01:00:00.000Z";
const editedAt = "2026-12-09T02:00:00.000Z";
const expiresAt = "2026-12-09T03:00:00.000Z";

function key(scope: KidsParentScope): string {
  return JSON.stringify([scope.workspaceId, scope.profileId]);
}

function fixture() {
  const grants = new Map<string, KidsParentGrant>();
  function addGrant(scope: KidsParentScope, ageBand: KidsParentGrant["ageBand"]): KidsParentGrant {
    const grant: KidsParentGrant = {
      ...scope,
      actorId: "synthetic-parent",
      role: "parent",
      channel: "kids_home",
      status: "active",
      consent: "granted",
      ageBand,
      version: `${scope.profileId}-grant-1`,
      effectiveAt,
      expiresAt,
    };
    grants.set(key(scope), grant);
    return grant;
  }

  const youngGrant = addGrant(younger, "4-6");
  addGrant(older, "10-12");
  addGrant(classScope, "4-6").channel = "kids_class";
  const snapshots = new Map<string, KidsParentControlsSnapshot>();
  const youngerSummary: KidsParentProgressSummary = {
    minutesToday: 9,
    daysActiveThisWeek: 3,
    wordsProven: 12,
    songsLearned: 1,
    storiesFinished: 2,
    minutesByDay: [{ day: "2026-12-08", minutes: 6 }, { day: "2026-12-09", minutes: 9 }],
  };
  const olderSummary = { ...youngerSummary, minutesToday: 17, songsLearned: 3 };
  const summaries = new Map([
    [key(younger), { ...youngerSummary, childFreeText: "synthetic private field" }],
    [key(older), { ...olderSummary, childFreeText: "synthetic private field" }],
  ]);
  const store: KidsParentControlsStore = {
    async read(scope) {
      return await snapshots.get(key(scope)) ?? null;
    },
    async compareAndSet(scope, expectedVersion, next) {
      await Promise.resolve(); // a real store yields
      if ((snapshots.get(key(scope))?.version ?? 0) !== expectedVersion) return false;
      snapshots.set(key(scope), next);
      return true;
    },
    async summary(scope) {
      return await summaries.get(key(scope)) ?? null;
    },
  };
  let now = Date.parse(editedAt);
  let pausedGrantLookup: { captured: () => void; released: Promise<void> } | undefined;
  const openService = () =>
    new KidsParentControlsService(
      {
        async resolve(credentials, scope) {
          const grant = grants.get(key(scope));
          if (!grant) return null;
          if (credentials === "synthetic-teacher-session") return { ...grant, role: "teacher" };
          if (credentials !== parentSession) return null;
          if (pausedGrantLookup) {
            const { captured, released } = pausedGrantLookup;
            pausedGrantLookup = undefined;
            const stale = { ...grant };
            captured();
            await released;
            return stale;
          }
          return grant;
        },
      },
      store,
      () => now,
    );
  const youngEdit: KidsParentControlsEdit = {
    scope: younger,
    expectedVersion: 0,
    authorityVersion: youngGrant.version,
    changes: { quietHours: { startMinute: 1200, endMinute: 420 }, microphone: true },
  };
  return {
    addGrant,
    youngGrant,
    youngerSummary,
    olderSummary,
    openService,
    youngEdit,
    pauseNextGrantLookup() {
      const captured = Promise.withResolvers<void>();
      const released = Promise.withResolvers<void>();
      pausedGrantLookup = { captured: captured.resolve, released: released.promise };
      return { captured: captured.promise, release: released.resolve };
    },
    setNow: (timestamp: string) => now = Date.parse(timestamp),
  };
}

Deno.test("quiet hours and microphone changes stay with the authorized child and expose only household aggregates", async () => {
  const { openService, youngEdit, youngerSummary, olderSummary } = fixture();
  const service = openService();
  const initial = await service.read(parentSession, younger);
  const untouched = await service.read(parentSession, older);
  assert(initial.ok && untouched.ok);
  assertEquals(initial.snapshot.settings.dailyMinutes, 15);
  assertEquals(initial.snapshot.effectiveAt, effectiveAt);
  assertEquals(untouched.snapshot.settings.dailyMinutes, 25);
  assertEquals(untouched.snapshot.settings.microphone, false);

  const updated = await service.update(parentSession, younger, youngEdit);
  assert(updated.ok);
  assertEquals(updated.snapshot, {
    ...initial.snapshot,
    version: 1,
    effectiveAt: editedAt,
    settings: { ...initial.snapshot.settings, ...youngEdit.changes },
  });

  const relaunched = openService();
  assertEquals(await relaunched.read(parentSession, younger), updated);
  assertEquals(await relaunched.read(parentSession, older), untouched);
  assertEquals(await relaunched.summary(parentSession, younger), { ok: true, summary: youngerSummary });
  assertEquals(await relaunched.summary(parentSession, older), { ok: true, summary: olderSummary });
});

Deno.test("simultaneous edits preserve the committed version and a replay cannot follow a different profile, role, or consent grant", async () => {
  const { openService, youngEdit, youngGrant } = fixture();
  const service = openService();
  const [winner, conflict] = await Promise.all([
    service.update(parentSession, younger, youngEdit),
    service.update(parentSession, younger, { ...youngEdit, changes: { news: true } }),
  ]);
  assert(winner.ok);
  assertEquals(conflict, { ok: false, code: "version_conflict", currentVersion: 1 });
  assertEquals(winner.snapshot.settings.news, false);

  const forbidden = { ok: false, code: "forbidden" };
  assertEquals(await service.update(parentSession, older, youngEdit), forbidden);
  assertEquals(await service.update("synthetic-teacher-session", younger, youngEdit), forbidden);
  assertEquals(await service.update(parentSession, classScope, youngEdit), forbidden);
  assertEquals(await service.update(parentSession, younger, youngEdit), conflict);

  youngGrant.consent = "withdrawn";
  assertEquals(await service.read(parentSession, younger), forbidden);
  assertEquals(await service.summary(parentSession, younger), forbidden);
  assertEquals(await service.update(parentSession, younger, { ...youngEdit, expectedVersion: 1 }), forbidden);
  const other = await service.read(parentSession, older);
  assert(other.ok);
  assertEquals(other.snapshot.version, 0);

  youngGrant.consent = "granted";
  youngGrant.version = "synthetic-regranted-2";
  assertEquals(await service.update(parentSession, younger, { ...youngEdit, expectedVersion: 1 }), forbidden);
});

Deno.test("settings validate limits, overnight quiet hours, and typed patch fields", async () => {
  const { openService, youngEdit, addGrant } = fixture();
  const service = openService();
  const middle = { ...older, profileId: "synthetic-eight" };
  const teen = { ...older, profileId: "synthetic-sixteen" };
  addGrant(middle, "7-9");
  const teenGrant = addGrant(teen, "13-17");
  const middleDefaults = await service.read(parentSession, middle);
  const teenDefaults = await service.read(parentSession, teen);
  assert(middleDefaults.ok && teenDefaults.ok);
  assertEquals(middleDefaults.snapshot.settings.dailyMinutes, 20);
  assertEquals(teenDefaults.snapshot.settings.dailyMinutes, null);

  for (
    const changes of [
      {},
      { dailyMinutes: null },
      { dailyMinutes: -1 },
      { dailyMinutes: 1441 },
      { dailyMinutes: 10.2 },
      { microphone: "on" },
      { quietHours: { startMinute: 0, endMinute: 1440 } },
      { quietHours: { startMinute: 420, endMinute: 420 } },
      { quietHours: { startMinute: 0, endMinute: 420, pupilName: "synthetic" } },
      { blockedItems: "older-story" },
      { blockedItems: [null] },
      { blockedItems: ["older-story", "older-story"] },
      { blockedItems: [" ../older-story"] },
      { includeClass: true },
    ]
  ) {
    assertEquals(await service.update(parentSession, younger, { ...youngEdit, changes }), {
      ok: false,
      code: "invalid_edit",
    });
  }
  const update = await service.update(parentSession, teen, {
    scope: teen,
    expectedVersion: 0,
    authorityVersion: teenGrant.version,
    changes: { dailyMinutes: null, bedtime: true, extraPlay: true, guidedTalk: true, quietHours: null, news: true },
  });
  assert(update.ok);
  assertEquals(update.snapshot.settings, {
    dailyMinutes: null,
    quietHours: null,
    extraPlay: true,
    bedtime: true,
    news: true,
    guidedTalk: true,
    microphone: false,
  });
});

Deno.test("a versioned item block stays with one child, survives restart, and can be cleared", async () => {
  const { openService, youngEdit } = fixture();
  const service = openService();
  const block = ["older-story"];
  const updated = await service.update(parentSession, younger, { ...youngEdit, changes: { blockedItems: block } });
  assert(updated.ok);
  assertEquals(updated.snapshot.settings.blockedItems, ["older-story"]);
  block.push("all-rhyme");

  const restarted = openService();
  assertEquals(await restarted.read(parentSession, younger), updated);
  const sibling = await restarted.read(parentSession, older);
  assert(sibling.ok);
  assertEquals(sibling.snapshot.settings.blockedItems, undefined);

  const cleared = await restarted.update(parentSession, younger, {
    ...youngEdit,
    expectedVersion: updated.snapshot.version,
    changes: { blockedItems: [] },
  });
  assert(cleared.ok);
  assertEquals(cleared.snapshot.settings.blockedItems, []);
  assertEquals(cleared.snapshot.version, 2);
});

Deno.test("consent changes during a lookup prevent a stale settings write or summary", async () => {
  const { openService, youngEdit, youngGrant, youngerSummary, pauseNextGrantLookup } = fixture();
  const service = openService();
  const before = await service.read(parentSession, younger);
  assert(before.ok);

  const writeLookup = pauseNextGrantLookup();
  const write = service.update(parentSession, younger, youngEdit);
  await writeLookup.captured;
  youngGrant.consent = "withdrawn";
  writeLookup.release();
  assertEquals(await write, { ok: false, code: "forbidden" });

  youngGrant.consent = "granted";
  youngGrant.version = "synthetic-regranted-2";
  const summaryLookup = pauseNextGrantLookup();
  const summary = service.summary(parentSession, younger);
  await summaryLookup.captured;
  youngGrant.version = "synthetic-regranted-3";
  summaryLookup.release();
  assertEquals(await summary, { ok: false, code: "forbidden" });

  const after = await service.read(parentSession, younger);
  assert(after.ok);
  assertEquals(after.snapshot, before.snapshot);
  assertEquals(after.authorityVersion, "synthetic-regranted-3");
  assertEquals(await service.summary(parentSession, younger), { ok: true, summary: youngerSummary });
});

Deno.test("grant checks deny absent, wrong workspace, expired, revoked, and not-yet-effective authority", async () => {
  const { openService, youngGrant, youngEdit, setNow } = fixture();
  const service = openService();
  const forbidden = { ok: false, code: "forbidden" };
  assertEquals(await service.read("missing", younger), forbidden);
  assertEquals(await service.read(parentSession, { ...older, workspaceId: "another-home" }), forbidden);
  youngGrant.status = "revoked";
  assertEquals(await service.update(parentSession, younger, youngEdit), forbidden);
  youngGrant.status = "active";
  setNow("2026-12-09T00:59:59.999Z");
  assertEquals(await service.read(parentSession, younger), forbidden);
  setNow(effectiveAt);
  assert((await service.read(parentSession, younger)).ok);
  setNow(expiresAt);
  assertEquals(await service.read(parentSession, younger), forbidden);
  assertEquals(await service.summary(parentSession, younger), forbidden);
});
