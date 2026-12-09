// kids_store.ts — the Okiri Kids storage port (one async, SQL-shaped interface over migration 0044's tables), an
// in-memory implementation for tests and local runs, and the adapters that turn it into the library ports:
//   • s08: MainFamilyStore, the Kids half of KidsRevocationDeps (hasConsent, ensureProfile, summary,
//     purgeRevokedChild) and the parent authority (familyParentAuthority);
//   • s09: KidsParentControlsStore and KidsCatalogueStore (the weekly offline pack manifests).
// The Postgres implementation is kids_store_pg.ts. Nothing here calls a third party.

import { KIDS_CONFIG } from "./config.ts";
import { FAMILY_CONSENT_NOTICE } from "./family_consent.ts";
import { familyParentAuthority } from "./family_parent_authority.ts";
import type { KidsCatalogueEntry, KidsCatalogueManifest, KidsCatalogueRead, KidsCatalogueStore } from "./kids_catalogue.ts";
import { evaluateKidsPublication } from "./kids_eligibility.ts";
import type {
  KidsParentAuthority,
  KidsParentControlsSettings,
  KidsParentControlsSnapshot,
  KidsParentControlsStore,
  KidsParentProgressSummary,
} from "./kids_parent_controls.ts";
import { kidsLocalDay, type KidsProgressDay, type KidsProgressRead, summarizeKidsProgress } from "./kids_progress.ts";
import type { ChildScope, Family, KidsFamilyStore, MainFamilyStore } from "../family/service.ts";
import type { KidsRevocationDeps } from "../family/revocation.ts";

export type KidsBand = "4-6" | "7-9" | "10-12";

export interface KidsProfileRow {
  id: string;
  nickname: string;
  avatar: string;
  band: KidsBand;
  language: string;
}

export interface KidsFamilyRef {
  id: string;
  timeZone: string;
}

export interface KidsConsentRef {
  id: string;
  /** ISO 8601 UTC. */
  grantedAt: string;
}

export interface KidsControlsRow {
  version: number;
  effectiveAt: string;
  settings: KidsParentControlsSettings;
}

export interface KidsDeviceRow {
  id: string;
  createdAt: string;
  lastSeenOn: string | null;
}

export type KidsPackStage = "staged" | "exists" | "conflict" | "stale";

/** One port over the `kids` schema. Every method is atomic on its own (one SQL function each). */
export interface KidsFamilyRepo {
  familyForUser(userId: string, create: boolean): Promise<KidsFamilyRef | null>;
  readFamily(familyId: string): Promise<(Family & { timeZone: string }) | null>;
  createFamily(family: Family): Promise<boolean>;
  casFamily(family: Family, expectedRevision: number): Promise<boolean>;
  setTimeZone(familyId: string, timeZone: string): Promise<boolean>;
  deleteFamily(familyId: string): Promise<void>;
  listProfiles(familyId: string): Promise<KidsProfileRow[]>;
  recordConsent(familyId: string, profileId: string, userId: string, noticeVersion: number): Promise<KidsConsentRef | null>;
  currentConsent(familyId: string, profileId: string, userId: string, noticeVersion: number): Promise<KidsConsentRef | null>;
  insertProfile(familyId: string, profile: KidsProfileRow, userId: string, noticeVersion: number): Promise<boolean>;
  updateProfile(familyId: string, profileId: string, patch: Partial<Omit<KidsProfileRow, "id">>): Promise<boolean>;
  purgeProfile(familyId: string, profileId: string): Promise<void>;
  readControls(profileId: string): Promise<KidsControlsRow | null>;
  casControls(profileId: string, expectedVersion: number, next: KidsControlsRow): Promise<boolean>;
  /** Replaces the family's open code; returns its expiry (ISO). */
  createPairing(familyId: string, codeHash: string, ttlMinutes: number): Promise<string>;
  claimPairing(codeHash: string, tokenHash: string, maxDevices: number): Promise<{ familyId: string; deviceId: string } | null>;
  resolveDevice(tokenHash: string): Promise<{ deviceId: string; familyId: string; timeZone: string } | null>;
  listDevices(familyId: string): Promise<KidsDeviceRow[]>;
  revokeDevice(familyId: string, deviceId: string): Promise<boolean>;
  upsertProgress(profileId: string, days: KidsProgressDay[]): Promise<void>;
  readProgress(profileId: string): Promise<KidsProgressRead>;
  stagePack(manifest: KidsCatalogueManifest): Promise<KidsPackStage>;
  activatePack(version: number, rollback: boolean): Promise<boolean>;
  readPacks(): Promise<{ active: KidsCatalogueManifest | null; latest: KidsCatalogueManifest | null }>;
}

/** The consent notice a parent accepts when adding a child (owner decision K3: no VPC in v1). */
export const KIDS_PARENT_NOTICE_VERSION = FAMILY_CONSENT_NOTICE.parental_consent;

// ---------------------------------------------------------------------------
// In-memory repo (tests, local runs). Mirrors the SQL functions' rules.

export class MemoryKidsFamilyRepo implements KidsFamilyRepo {
  families = new Map<string, Family & { timeZone: string }>();
  profiles = new Map<string, KidsProfileRow & { familyId: string }>();
  consents: { id: string; familyId: string; profileId: string; userId: string; noticeVersion: number; grantedAt: string; withdrawnAt: string | null }[] = [];
  controls = new Map<string, KidsControlsRow>();
  pairings: { familyId: string; codeHash: string; expiresAt: number; consumed: boolean }[] = [];
  devices: (KidsDeviceRow & { familyId: string; tokenHash: string })[] = [];
  progress = new Map<string, Map<string, KidsProgressDay>>();
  totals = new Map<string, KidsProgressRead["totals"]>();
  packs = new Map<number, KidsCatalogueManifest>();
  activeVersion: number | null = null;
  #now: () => number;

  constructor(now: () => number = Date.now) {
    this.#now = now;
  }

  #iso(): string {
    return new Date(this.#now()).toISOString();
  }

  familyForUser(userId: string, create: boolean): Promise<KidsFamilyRef | null> {
    let family = [...this.families.values()].find((f) => f.ownerUserId === userId);
    if (!family && create) {
      family = {
        id: crypto.randomUUID(),
        revision: 0,
        ownerUserId: userId,
        adultSeatLimit: KIDS_CONFIG.profiles.adultSeats,
        childSeatLimit: KIDS_CONFIG.profiles.maxPerFamily,
        adultUserIds: [userId],
        invites: [],
        children: [],
        timeZone: "UTC",
      };
      this.families.set(family.id, family);
    }
    return Promise.resolve(family ? { id: family.id, timeZone: family.timeZone } : null);
  }

  readFamily(familyId: string) {
    const family = this.families.get(familyId);
    return Promise.resolve(family ? structuredClone(family) : null);
  }

  createFamily(family: Family): Promise<boolean> {
    if (this.families.has(family.id) || [...this.families.values()].some((f) => f.ownerUserId === family.ownerUserId)) {
      return Promise.resolve(false);
    }
    this.families.set(family.id, { ...structuredClone(family), timeZone: "UTC" });
    return Promise.resolve(true);
  }

  casFamily(family: Family, expectedRevision: number): Promise<boolean> {
    const current = this.families.get(family.id);
    if (!current || current.revision !== expectedRevision || current.ownerUserId !== family.ownerUserId) return Promise.resolve(false);
    this.families.set(family.id, { ...structuredClone(family), timeZone: current.timeZone });
    return Promise.resolve(true);
  }

  setTimeZone(familyId: string, timeZone: string): Promise<boolean> {
    const family = this.families.get(familyId);
    if (family) family.timeZone = timeZone;
    return Promise.resolve(Boolean(family));
  }

  deleteFamily(familyId: string): Promise<void> {
    this.families.delete(familyId);
    for (const [id, profile] of this.profiles) if (profile.familyId === familyId) this.#dropProfile(id);
    this.consents = this.consents.filter((c) => c.familyId !== familyId);
    this.pairings = this.pairings.filter((p) => p.familyId !== familyId);
    this.devices = this.devices.filter((d) => d.familyId !== familyId);
    return Promise.resolve();
  }

  #dropProfile(id: string) {
    this.profiles.delete(id);
    this.controls.delete(id);
    this.progress.delete(id);
    this.totals.delete(id);
  }

  listProfiles(familyId: string): Promise<KidsProfileRow[]> {
    return Promise.resolve([...this.profiles.values()].filter((p) => p.familyId === familyId)
      .map(({ id, nickname, avatar, band, language }) => ({ id, nickname, avatar, band, language })));
  }

  recordConsent(familyId: string, profileId: string, userId: string, noticeVersion: number): Promise<KidsConsentRef | null> {
    if (this.families.get(familyId)?.ownerUserId !== userId) return Promise.resolve(null);
    const current = this.consents.find((c) => c.profileId === profileId && c.userId === userId && c.withdrawnAt === null);
    if (current && current.noticeVersion === noticeVersion && current.familyId === familyId) {
      return Promise.resolve({ id: current.id, grantedAt: current.grantedAt });
    }
    for (const c of this.consents) if (c.profileId === profileId && c.withdrawnAt === null) c.withdrawnAt = this.#iso();
    const record = { id: crypto.randomUUID(), familyId, profileId, userId, noticeVersion, grantedAt: this.#iso(), withdrawnAt: null };
    this.consents.push(record);
    return Promise.resolve({ id: record.id, grantedAt: record.grantedAt });
  }

  currentConsent(familyId: string, profileId: string, userId: string, noticeVersion: number): Promise<KidsConsentRef | null> {
    const c = this.consents.find((c) =>
      c.familyId === familyId && c.profileId === profileId && c.userId === userId && c.noticeVersion === noticeVersion &&
      c.withdrawnAt === null && this.families.get(familyId)?.ownerUserId === userId
    );
    return Promise.resolve(c ? { id: c.id, grantedAt: c.grantedAt } : null);
  }

  async insertProfile(familyId: string, profile: KidsProfileRow, userId: string, noticeVersion: number): Promise<boolean> {
    if (!await this.currentConsent(familyId, profile.id, userId, noticeVersion)) return false;
    const existing = this.profiles.get(profile.id);
    if (!existing) this.profiles.set(profile.id, { ...profile, familyId });
    return (existing ?? this.profiles.get(profile.id))!.familyId === familyId;
  }

  updateProfile(familyId: string, profileId: string, patch: Partial<Omit<KidsProfileRow, "id">>): Promise<boolean> {
    const profile = this.profiles.get(profileId);
    if (!profile || profile.familyId !== familyId) return Promise.resolve(false);
    Object.assign(profile, Object.fromEntries(Object.entries(patch).filter(([, v]) => v !== undefined)));
    return Promise.resolve(true);
  }

  purgeProfile(familyId: string, profileId: string): Promise<void> {
    this.consents = this.consents.filter((c) => !(c.familyId === familyId && c.profileId === profileId));
    if (this.profiles.get(profileId)?.familyId === familyId) this.#dropProfile(profileId);
    return Promise.resolve();
  }

  readControls(profileId: string): Promise<KidsControlsRow | null> {
    const row = this.controls.get(profileId);
    return Promise.resolve(row ? structuredClone(row) : null);
  }

  casControls(profileId: string, expectedVersion: number, next: KidsControlsRow): Promise<boolean> {
    if (!this.profiles.has(profileId) || (this.controls.get(profileId)?.version ?? 0) !== expectedVersion) return Promise.resolve(false);
    this.controls.set(profileId, structuredClone(next));
    return Promise.resolve(true);
  }

  createPairing(familyId: string, codeHash: string, ttlMinutes: number): Promise<string> {
    this.pairings = this.pairings.filter((p) => p.familyId !== familyId || p.consumed);
    const expiresAt = this.#now() + ttlMinutes * 60_000;
    this.pairings.push({ familyId, codeHash, expiresAt, consumed: false });
    return Promise.resolve(new Date(expiresAt).toISOString());
  }

  claimPairing(codeHash: string, tokenHash: string, maxDevices: number) {
    const pairing = this.pairings.find((p) => p.codeHash === codeHash && !p.consumed && p.expiresAt > this.#now());
    if (!pairing) return Promise.resolve(null);
    pairing.consumed = true;
    if (this.devices.filter((d) => d.familyId === pairing.familyId).length >= maxDevices) return Promise.resolve(null);
    const device = { id: crypto.randomUUID(), familyId: pairing.familyId, tokenHash, createdAt: this.#iso(), lastSeenOn: null };
    this.devices.push(device);
    return Promise.resolve({ familyId: pairing.familyId, deviceId: device.id });
  }

  resolveDevice(tokenHash: string) {
    const device = this.devices.find((d) => d.tokenHash === tokenHash);
    if (!device) return Promise.resolve(null);
    device.lastSeenOn = this.#iso().slice(0, 10);
    const timeZone = this.families.get(device.familyId)?.timeZone ?? "UTC";
    return Promise.resolve({ deviceId: device.id, familyId: device.familyId, timeZone });
  }

  listDevices(familyId: string): Promise<KidsDeviceRow[]> {
    return Promise.resolve(this.devices.filter((d) => d.familyId === familyId)
      .map(({ id, createdAt, lastSeenOn }) => ({ id, createdAt, lastSeenOn })));
  }

  revokeDevice(familyId: string, deviceId: string): Promise<boolean> {
    const before = this.devices.length;
    this.devices = this.devices.filter((d) => !(d.familyId === familyId && d.id === deviceId));
    return Promise.resolve(this.devices.length < before);
  }

  upsertProgress(profileId: string, days: KidsProgressDay[]): Promise<void> {
    if (!this.profiles.has(profileId)) return Promise.resolve();
    const rows = this.progress.get(profileId) ?? new Map<string, KidsProgressDay>();
    for (const day of days) {
      const prev = rows.get(day.day);
      rows.set(day.day, prev
        ? {
          day: day.day,
          minutes: Math.max(prev.minutes, day.minutes),
          wordsProven: Math.max(prev.wordsProven, day.wordsProven),
          songsLearned: Math.max(prev.songsLearned, day.songsLearned),
          storiesFinished: Math.max(prev.storiesFinished, day.storiesFinished),
        }
        : { ...day });
    }
    this.progress.set(profileId, rows);
    return Promise.resolve();
  }

  readProgress(profileId: string): Promise<KidsProgressRead> {
    const days = [...(this.progress.get(profileId)?.values() ?? [])].sort((a, b) => a.day < b.day ? -1 : 1);
    return Promise.resolve({ totals: this.totals.get(profileId) ?? null, days: structuredClone(days) });
  }

  stagePack(manifest: KidsCatalogueManifest): Promise<KidsPackStage> {
    const existing = this.packs.get(manifest.version);
    if (existing) return Promise.resolve(JSON.stringify(existing) === JSON.stringify(manifest) ? "exists" : "conflict");
    const latest = this.#latest();
    if (latest && (latest.version > manifest.version || latest.publishedAt > manifest.publishedAt)) return Promise.resolve("stale");
    this.packs.set(manifest.version, structuredClone(manifest));
    return Promise.resolve("staged");
  }

  #latest(): KidsCatalogueManifest | null {
    const versions = [...this.packs.keys()];
    return versions.length ? this.packs.get(Math.max(...versions))! : null;
  }

  activatePack(version: number, rollback: boolean): Promise<boolean> {
    const latest = this.#latest();
    if (!this.packs.has(version) || !latest) return Promise.resolve(false);
    if (rollback ? this.activeVersion === null || version > this.activeVersion : version !== latest.version) return Promise.resolve(false);
    this.activeVersion = version;
    return Promise.resolve(true);
  }

  readPacks() {
    const active = this.activeVersion === null ? null : this.packs.get(this.activeVersion)!;
    return Promise.resolve({ active: active && structuredClone(active), latest: structuredClone(this.#latest()) });
  }
}

// ---------------------------------------------------------------------------
// s08 adapters

export function kidsMainFamilyStore(repo: KidsFamilyRepo): MainFamilyStore {
  return {
    seatLimits: () =>
      Promise.resolve({ adultSeatLimit: KIDS_CONFIG.profiles.adultSeats, childSeatLimit: KIDS_CONFIG.profiles.maxPerFamily }),
    async read(familyId) {
      const family = await repo.readFamily(familyId);
      if (!family) return null;
      const { timeZone: _timeZone, ...main } = family;
      return main;
    },
    create: (family) => repo.createFamily(family),
    compareAndSet: (family, expectedRevision) => repo.casFamily(family, expectedRevision),
  };
}

function isKidsBand(value: unknown): value is KidsBand {
  return typeof value === "string" && KIDS_CONFIG.profiles.bands.includes(value);
}

/** The local day and summary for one profile, in the family's time zone. */
async function profileSummary(repo: KidsFamilyRepo, familyId: string, profileId: string, now: number) {
  const family = await repo.readFamily(familyId);
  if (!family) return null;
  return summarizeKidsProgress(await repo.readProgress(profileId), kidsLocalDay(now, family.timeZone));
}

/** The Kids half of s08's FamilyDeps/KidsRevocationDeps, backed by the repo. */
export function kidsFamilyStore(repo: KidsFamilyRepo, now: () => number): KidsRevocationDeps["kids"] & KidsFamilyStore {
  const hasConsent = async (scope: ChildScope) =>
    Boolean(await repo.currentConsent(scope.familyId, scope.childRef, scope.parentUserId, KIDS_PARENT_NOTICE_VERSION));
  return {
    hasConsent,
    async ensureProfile(scope, profile) {
      const [language] = profile.languages;
      // v1 profiles: one language, the three Kids bands (spec §5.3); anything else is not provisioned here.
      if (!isKidsBand(profile.band) || profile.languages.length !== 1 || typeof language !== "string") return false;
      return await repo.insertProfile(scope.familyId, {
        id: scope.childRef,
        nickname: profile.nickname,
        avatar: profile.avatar,
        band: profile.band,
        language,
      }, scope.parentUserId, KIDS_PARENT_NOTICE_VERSION);
    },
    async summary(scope): Promise<KidsParentProgressSummary | null> {
      if (!await hasConsent(scope)) return null;
      if (!(await repo.listProfiles(scope.familyId)).some((p) => p.id === scope.childRef)) return null;
      return await profileSummary(repo, scope.familyId, scope.childRef, now());
    },
    purgeRevokedChild: ({ familyId, childRef }) => repo.purgeProfile(familyId, childRef),
  };
}

/** s08's parent authority for s09's KidsParentControlsService, over the repo. */
export function kidsParentAuthority(
  repo: KidsFamilyRepo,
  verifySession: (credentials: string) => Promise<{ userId: string; expiresAt: string } | null>,
): KidsParentAuthority {
  return familyParentAuthority({
    verifySession,
    async hasActiveChildSeat(actorId, scope) {
      const family = await repo.readFamily(scope.workspaceId);
      return Boolean(
        family && family.ownerUserId === actorId && family.adultUserIds.includes(actorId) &&
          family.children.some((c) => c.childRef === scope.profileId && c.parentUserId === actorId && c.state === "active"),
      );
    },
    consent: {
      async parentGrant(profileId, workspaceId, parentUserId) {
        const profile = (await repo.listProfiles(workspaceId)).find((p) => p.id === profileId);
        const consent = profile && await repo.currentConsent(workspaceId, profileId, parentUserId, KIDS_PARENT_NOTICE_VERSION);
        if (!profile || !consent) return null;
        return {
          profileId,
          workspaceId,
          learnerUserId: "",
          parentUserId,
          ageBand: profile.band,
          version: JSON.stringify([consent.id, profile.band]),
          effectiveAt: new Date(consent.grantedAt).toISOString(),
        };
      },
    } as Parameters<typeof familyParentAuthority>[0]["consent"],
  });
}

// ---------------------------------------------------------------------------
// s09 adapters

export function kidsControlsStore(repo: KidsFamilyRepo, now: () => number): KidsParentControlsStore {
  return {
    async read(scope) {
      const row = await repo.readControls(scope.profileId);
      return row && { workspaceId: scope.workspaceId, profileId: scope.profileId, ...row };
    },
    compareAndSet: (scope, expectedVersion, next: KidsParentControlsSnapshot) =>
      repo.casControls(scope.profileId, expectedVersion, { version: next.version, effectiveAt: next.effectiveAt, settings: next.settings }),
    summary: (scope) => profileSummary(repo, scope.workspaceId, scope.profileId, now()),
  };
}

function revisionKey(entry: KidsCatalogueEntry): string {
  return `${entry.item.id}/${entry.item.revision}`;
}

function minExpiry(a: number | null, b: number | null): number | null {
  return a === null ? b : b === null ? a : Math.min(a, b);
}

/**
 * s09's KidsCatalogueStore over kids.pack_manifests: immutable staged versions, one active pointer, and the latest
 * staged version as the safety watermark (its tombstones and approvals bind every read of the active pack).
 */
export function kidsCatalogueStore(repo: KidsFamilyRepo): KidsCatalogueStore {
  return {
    async stage(manifest) {
      const { latest } = await repo.readPacks();
      if (latest) {
        const previous = new Map(latest.rows.map((e) => [revisionKey(e), e]));
        for (const entry of manifest.rows) {
          const prior = previous.get(revisionKey(entry));
          if (prior && (prior.assetRef !== entry.assetRef || prior.title !== entry.title)) {
            throw new Error("conflicting Kids catalogue revision");
          }
        }
      }
      const result = await repo.stagePack(manifest);
      if (result === "conflict") throw new Error("conflicting Kids catalogue version");
      if (result === "stale") throw new Error("stale Kids catalogue version");
    },
    async activate(version, now, rollback) {
      const { latest } = await repo.readPacks();
      if (!latest || !(latest.publishedAt <= now && now < latest.validUntil)) throw new Error("stale Kids catalogue activation");
      if (!await repo.activatePack(version, rollback)) throw new Error("stale Kids catalogue activation");
    },
    async readActive(now): Promise<KidsCatalogueRead | null> {
      const { active, latest } = await repo.readPacks();
      if (!active || !latest || !Number.isSafeInteger(now) || now < latest.publishedAt) return null;
      const validUntil = Math.min(active.validUntil, latest.validUntil);
      if (now >= validUntil) return null;
      const withdrawnItems = new Set(latest.withdrawnItemIds);
      const withdrawnAssets = new Set(latest.withdrawnAssetRefs);
      const approved = new Map(latest.rows.map((e) => [e.item.id, e]));
      const rows = active.rows.flatMap((entry) => {
        const { item, assetRef } = entry;
        if (withdrawnItems.has(item.id) || withdrawnAssets.has(assetRef)) return [];
        const current = approved.get(item.id);
        if (!current || current.item.revision !== item.revision || current.assetRef !== assetRef) return [];
        const expiresAt = minExpiry(item.rights.expiresAt, current.item.rights.expiresAt);
        const row = { ...current, item: { ...current.item, rights: { ...current.item.rights, expiresAt } } };
        return evaluateKidsPublication(row.item, now).allowed ? [row] : [];
      });
      return { version: active.version, safetyVersion: latest.version, validUntil, rows };
    },
  };
}
