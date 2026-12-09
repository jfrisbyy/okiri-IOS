import { evaluateKidsPublication, KIDS_AUDIENCES, KIDS_FLAGS } from "./kids_eligibility.ts";
import type { KidsCatalogueRow } from "./kids_eligibility.ts";

export interface KidsCatalogueEntry {
  readonly item: KidsCatalogueRow;
  /** Relative key in the Kids asset store. It identifies an immutable reviewed asset. */
  readonly assetRef: string;
  readonly attribution: string;
}

export interface KidsCatalogueSourceSnapshot {
  readonly version: number;
  readonly publishedAt: number;
  readonly validUntil: number;
  readonly rows: readonly KidsCatalogueEntry[];
  /** Cumulative tombstones, including removals between snapshots a consumer might skip. */
  readonly withdrawnAssetRefs: readonly string[];
  readonly withdrawnItemIds: readonly string[];
}

export interface KidsCatalogueOrigin {
  readSnapshot(): KidsCatalogueSourceSnapshot | Promise<KidsCatalogueSourceSnapshot>;
}

export interface KidsCatalogueManifest extends KidsCatalogueSourceSnapshot {
  readonly schemaVersion: 1;
  readonly blockedRevisions: readonly string[];
}

export interface KidsCatalogueRead {
  readonly version: number;
  readonly validUntil: number;
  readonly rows: readonly KidsCatalogueEntry[];
}

export interface KidsCatalogueStore {
  /** Atomically stage an immutable version and apply safety updates independent of the active pointer. */
  stage(manifest: KidsCatalogueManifest): void | Promise<void>;
  /** Atomically move the pointer. Check the staged version, lease and current safety state in the same transaction. */
  activate(version: number, now: number, rollback: boolean): void | Promise<void>;
  /** Read the active pack and current safety state in the same snapshot. */
  readActive(now: number): KidsCatalogueRead | null | Promise<KidsCatalogueRead | null>;
}

const CONTENT_ID = /^[a-zA-Z0-9][a-zA-Z0-9._:-]{0,127}$/;
const ASSET_REF = /^[a-zA-Z0-9][a-zA-Z0-9._-]*(?:\/[a-zA-Z0-9][a-zA-Z0-9._-]*)*$/;

function assetRefIsLocal(ref: string): boolean {
  return typeof ref === "string" && ref.length <= 256 && ASSET_REF.test(ref);
}

function assertCurrent(snapshot: Pick<KidsCatalogueSourceSnapshot, "version" | "publishedAt" | "validUntil">, now: number): void {
  if (
    !Number.isSafeInteger(snapshot.version) || snapshot.version <= 0 || !Number.isSafeInteger(snapshot.validUntil) ||
    !Number.isSafeInteger(snapshot.publishedAt) || snapshot.publishedAt < 0 || !Number.isSafeInteger(now) ||
    snapshot.publishedAt > now || snapshot.validUntil <= now
  ) throw new Error("invalid or expired Kids catalogue version");
}

function sortedUnique(values: readonly string[]): string[] {
  return [...new Set(values)].sort();
}

function revisionKey(item: Pick<KidsCatalogueRow, "id" | "revision">): string {
  return `${item.id}/${item.revision}`;
}

function reviewableReference(entry: KidsCatalogueEntry): boolean {
  return CONTENT_ID.test(entry.item.id) && CONTENT_ID.test(entry.item.revision) && assetRefIsLocal(entry.assetRef) &&
    typeof entry.attribution === "string" && entry.attribution.trim().length > 0 && entry.attribution.length <= 2_000;
}

function projectEntry({ item, assetRef, attribution }: KidsCatalogueEntry): KidsCatalogueEntry {
  const { id, revision, language, kind, level, maturity, flags, appeal, source, rights, review, withdrawn } = item;
  return {
    assetRef,
    attribution,
    item: {
      id,
      revision,
      language,
      kind,
      level,
      maturity,
      flags: Object.fromEntries(KIDS_FLAGS.flatMap((key) => flags[key] === undefined ? [] : [[key, flags[key]]])),
      appeal: Object.fromEntries(KIDS_AUDIENCES.flatMap((key) => appeal[key] === undefined ? [] : [[key, appeal[key]]])),
      source: { kind: source.kind, channelId: source.channelId },
      rights: { status: rights.status, expiresAt: rights.expiresAt, revision: rights.revision },
      review: {
        status: review.status,
        version: review.version,
        revision: review.revision,
        language: review.language,
        suitability: review.suitability,
        human: review.human,
      },
      withdrawn,
    },
  };
}

function projectManifest(
  snapshot: KidsCatalogueSourceSnapshot,
  now: number,
  blockedRevisions: readonly string[] = [],
): KidsCatalogueManifest {
  assertCurrent(snapshot, now);
  const withdrawnItems = new Set(snapshot.withdrawnItemIds.filter((id) => CONTENT_ID.test(id)));
  const withdrawnAssets = new Set(snapshot.withdrawnAssetRefs.filter(assetRefIsLocal));
  const blocked = new Set(blockedRevisions);
  const rows: KidsCatalogueEntry[] = [];
  const ids = new Set<string>();
  for (const entry of snapshot.rows) {
    const { item } = entry;
    // Private classroom submissions and provider embeds have no identity in this transfer.
    if (item.source?.kind !== "first_party" && item.source?.kind !== "licensed") continue;
    if (item.withdrawn === true && CONTENT_ID.test(item.id)) withdrawnItems.add(item.id);
    if (!CONTENT_ID.test(item.id) || !CONTENT_ID.test(item.revision)) continue;
    if (ids.has(item.id)) throw new Error("duplicate Kids catalogue item");
    ids.add(item.id);
    if (!reviewableReference(entry) || !evaluateKidsPublication(item, snapshot.publishedAt).allowed) {
      blocked.add(revisionKey(item));
      continue;
    }
    rows.push(projectEntry(entry));
  }
  return {
    schemaVersion: 1,
    version: snapshot.version,
    publishedAt: snapshot.publishedAt,
    validUntil: snapshot.validUntil,
    withdrawnAssetRefs: sortedUnique([...withdrawnAssets]),
    withdrawnItemIds: sortedUnique([...withdrawnItems]),
    blockedRevisions: sortedUnique([...blocked].filter((key) => {
      const parts = key.split("/");
      return parts.length === 2 && parts.every((part) => CONTENT_ID.test(part));
    })),
    rows: rows.filter(({ item, assetRef }) => !withdrawnItems.has(item.id) && !withdrawnAssets.has(assetRef))
      .sort((a, b) => a.item.id < b.item.id ? -1 : 1),
  };
}

export async function exportKidsCatalogue(origin: KidsCatalogueOrigin, now: number): Promise<KidsCatalogueManifest> {
  return projectManifest(await origin.readSnapshot(), now);
}

export async function importKidsCatalogue(store: KidsCatalogueStore, manifest: KidsCatalogueManifest, now: number): Promise<void> {
  if (manifest.schemaVersion !== 1) throw new Error("unsupported Kids catalogue schema");
  await store.stage(projectManifest(manifest, now, manifest.blockedRevisions));
}

export async function activateKidsCatalogue(store: KidsCatalogueStore, version: number, now: number): Promise<void> {
  await store.activate(version, now, false);
}

export async function rollbackKidsCatalogue(store: KidsCatalogueStore, version: number, now: number): Promise<void> {
  await store.activate(version, now, true);
}

export async function refreshKidsCatalogue(
  origin: KidsCatalogueOrigin,
  store: KidsCatalogueStore,
  now: number,
  beforeActivate?: () => void | Promise<void>,
): Promise<number> {
  const manifest = await exportKidsCatalogue(origin, now);
  await importKidsCatalogue(store, manifest, now);
  await beforeActivate?.();
  await activateKidsCatalogue(store, manifest.version, now);
  return manifest.version;
}

export async function readKidsCatalogue(store: KidsCatalogueStore, now: number): Promise<KidsCatalogueRead | null> {
  return await store.readActive(now);
}

/** Disposable source adapter for the reviewed-content producer contract. */
export class MemoryKidsCatalogueOrigin implements KidsCatalogueOrigin {
  #snapshot: KidsCatalogueSourceSnapshot;

  constructor(snapshot: KidsCatalogueSourceSnapshot) {
    this.#snapshot = structuredClone(snapshot);
  }

  replace(snapshot: KidsCatalogueSourceSnapshot): void {
    if (snapshot.version <= this.#snapshot.version) throw new Error("source catalogue version must increase");
    this.#snapshot = structuredClone({
      ...snapshot,
      withdrawnAssetRefs: sortedUnique([...this.#snapshot.withdrawnAssetRefs, ...snapshot.withdrawnAssetRefs]),
      withdrawnItemIds: sortedUnique([
        ...this.#snapshot.withdrawnItemIds,
        ...this.#snapshot.rows.filter(({ item }) =>
          item.withdrawn === true && (item.source?.kind === "first_party" || item.source?.kind === "licensed")
        ).map(({ item }) => item.id),
        ...snapshot.withdrawnItemIds,
      ]),
    });
  }

  readSnapshot(): KidsCatalogueSourceSnapshot {
    return structuredClone(this.#snapshot);
  }
}

/** Disposable Kids environment adapter. Each operation below commits in one synchronous turn. */
export class MemoryKidsCatalogueStore implements KidsCatalogueStore {
  #versions = new Map<number, KidsCatalogueManifest>();
  #active: KidsCatalogueManifest | null = null;
  #latest: KidsCatalogueManifest | null = null;
  #withdrawnAssets = new Set<string>();
  #withdrawnItems = new Set<string>();
  #blocked = new Set<string>();
  #assetExpiry = new Map<string, number>();

  stage(manifest: KidsCatalogueManifest): void {
    const existing = this.#versions.get(manifest.version);
    if (existing) {
      if (JSON.stringify(existing) !== JSON.stringify(manifest)) throw new Error("conflicting Kids catalogue version");
      return;
    }
    if (this.#latest && (manifest.version < this.#latest.version || manifest.publishedAt < this.#latest.publishedAt)) {
      throw new Error("stale Kids catalogue version");
    }
    const staged = structuredClone(manifest);
    this.#versions.set(staged.version, staged);
    this.#latest = staged;
    for (const { item, assetRef } of staged.rows) {
      this.#blocked.delete(revisionKey(item));
      const expiry = item.rights.expiresAt;
      if (expiry !== null) this.#assetExpiry.set(assetRef, Math.min(expiry, this.#assetExpiry.get(assetRef) ?? expiry));
    }
    for (const revision of staged.blockedRevisions) this.#blocked.add(revision);
    for (const ref of staged.withdrawnAssetRefs) this.#withdrawnAssets.add(ref);
    for (const id of staged.withdrawnItemIds) this.#withdrawnItems.add(id);
  }

  activate(version: number, now: number, rollback: boolean): void {
    const pack = this.#versions.get(version);
    if (!pack || !this.#latest) throw new Error("unknown Kids catalogue version");
    if (rollback ? !this.#active || version > this.#active.version : version !== this.#latest.version) {
      throw new Error("stale Kids catalogue activation");
    }
    assertCurrent(pack, now);
    assertCurrent(this.#latest, now);
    this.#active = pack;
  }

  readActive(now: number): KidsCatalogueRead | null {
    if (!this.#active || !this.#latest || !Number.isSafeInteger(now) || now < this.#latest.publishedAt) return null;
    const validUntil = Math.min(this.#active.validUntil, this.#latest.validUntil);
    if (now >= validUntil) return null;
    const rows = this.#active.rows.flatMap(({ item, assetRef, attribution }) => {
      if (this.#withdrawnItems.has(item.id) || this.#withdrawnAssets.has(assetRef) || this.#blocked.has(revisionKey(item))) return [];
      const expiresAt = this.#assetExpiry.get(assetRef) ?? item.rights.expiresAt;
      const current = { ...item, rights: { ...item.rights, expiresAt } };
      return evaluateKidsPublication(current, now).allowed ? [{ item: current, assetRef, attribution }] : [];
    });
    return structuredClone({ version: this.#active.version, validUntil, rows });
  }
}
