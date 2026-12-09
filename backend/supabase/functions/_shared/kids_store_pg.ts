// kids_store_pg.ts — the Postgres KidsFamilyRepo: each method is one `public.kids_*` security-definer function
// (migration 0044) called with the service-role client. The `kids` schema itself is not exposed to the Data API.
// Also builds s08's FamilyHandlerDeps for the `family` function (family/index.ts) from the same repo.

import type { SupabaseClient } from "npm:@supabase/supabase-js@2.49.4";
import type { KidsCatalogueManifest } from "./kids_catalogue.ts";
import type { KidsParentControlsSettings } from "./kids_parent_controls.ts";
import type { KidsProgressDay, KidsProgressRead } from "./kids_progress.ts";
import {
  type KidsBand,
  type KidsControlsRow,
  type KidsFamilyRepo,
  kidsFamilyStore,
  kidsMainFamilyStore,
  type KidsPackStage,
  type KidsProfileRow,
} from "./kids_store.ts";
import type { Family } from "../family/service.ts";
import type { FamilyHandlerDeps } from "../family/handler.ts";

type Db = Pick<SupabaseClient, "rpc">;

const iso = (value: string) => new Date(value).toISOString();

interface ControlsJson {
  version: number;
  effectiveAt: string;
  dailyMinutes: number | null;
  quietStart: number | null;
  quietEnd: number | null;
  extraPlay: boolean;
  bedtime: boolean;
  news: boolean;
  guidedTalk: boolean;
  microphone: boolean;
  blockedItems: string[] | null;
}

function controlsFromJson(row: ControlsJson): KidsControlsRow {
  const settings: KidsParentControlsSettings = {
    dailyMinutes: row.dailyMinutes,
    quietHours: row.quietStart === null || row.quietEnd === null ? null : { startMinute: row.quietStart, endMinute: row.quietEnd },
    extraPlay: row.extraPlay,
    bedtime: row.bedtime,
    news: row.news,
    guidedTalk: row.guidedTalk,
    microphone: row.microphone,
    ...(row.blockedItems === null ? {} : { blockedItems: row.blockedItems }),
  };
  return { version: Number(row.version), effectiveAt: iso(row.effectiveAt), settings };
}

function controlsToJson(row: KidsControlsRow): ControlsJson {
  const s = row.settings;
  return {
    version: row.version,
    effectiveAt: row.effectiveAt,
    dailyMinutes: s.dailyMinutes,
    quietStart: s.quietHours?.startMinute ?? null,
    quietEnd: s.quietHours?.endMinute ?? null,
    extraPlay: s.extraPlay,
    bedtime: s.bedtime,
    news: s.news,
    guidedTalk: s.guidedTalk,
    microphone: s.microphone,
    blockedItems: s.blockedItems === undefined ? null : [...s.blockedItems],
  };
}

export class PostgresKidsFamilyRepo implements KidsFamilyRepo {
  #db: Db;

  constructor(db: Db) {
    this.#db = db;
  }

  async #call<T>(fn: string, args: Record<string, unknown>): Promise<T> {
    const { data, error } = await this.#db.rpc(fn, args);
    if (error) throw new Error(`${fn} failed: ${error.message}`);
    return data as T;
  }

  async familyForUser(userId: string, create: boolean) {
    return await this.#call<{ id: string; timeZone: string } | null>("kids_family_for_user", { p_user: userId, p_create: create });
  }

  async readFamily(familyId: string) {
    const doc = await this.#call<(Family & { timeZone: string }) | null>("kids_family_read", { p_family: familyId });
    return doc && { ...doc, revision: Number(doc.revision) };
  }

  async createFamily(family: Family) {
    return await this.#call<boolean>("kids_family_create", { p_doc: family });
  }

  async casFamily(family: Family, expectedRevision: number) {
    return await this.#call<boolean>("kids_family_cas", { p_doc: family, p_expected: expectedRevision });
  }

  async setTimeZone(familyId: string, timeZone: string) {
    return await this.#call<boolean>("kids_family_set_time_zone", { p_family: familyId, p_time_zone: timeZone });
  }

  async deleteFamily(familyId: string) {
    await this.#call("kids_family_delete", { p_family: familyId });
  }

  async listProfiles(familyId: string) {
    return (await this.#call<KidsProfileRow[] | null>("kids_profiles_list", { p_family: familyId })) ?? [];
  }

  async recordConsent(familyId: string, profileId: string, userId: string, noticeVersion: number) {
    const ref = await this.#call<{ id: string; grantedAt: string } | null>("kids_consent_record", {
      p_family: familyId,
      p_profile: profileId,
      p_user: userId,
      p_notice: noticeVersion,
      p_method: "parent_account",
    });
    return ref && { id: ref.id, grantedAt: iso(ref.grantedAt) };
  }

  async currentConsent(familyId: string, profileId: string, userId: string, noticeVersion: number) {
    const ref = await this.#call<{ id: string; grantedAt: string } | null>("kids_consent_current", {
      p_family: familyId,
      p_profile: profileId,
      p_user: userId,
      p_notice: noticeVersion,
    });
    return ref && { id: ref.id, grantedAt: iso(ref.grantedAt) };
  }

  async insertProfile(familyId: string, profile: KidsProfileRow, userId: string, noticeVersion: number) {
    return await this.#call<boolean>("kids_profile_insert", {
      p_family: familyId,
      p_profile: profile.id,
      p_user: userId,
      p_notice: noticeVersion,
      p_nickname: profile.nickname,
      p_avatar: profile.avatar,
      p_band: profile.band,
      p_language: profile.language,
    });
  }

  async updateProfile(familyId: string, profileId: string, patch: Partial<Omit<KidsProfileRow, "id">>) {
    return await this.#call<boolean>("kids_profile_update", {
      p_family: familyId,
      p_profile: profileId,
      p_nickname: patch.nickname ?? null,
      p_avatar: patch.avatar ?? null,
      p_band: (patch.band as KidsBand | undefined) ?? null,
      p_language: patch.language ?? null,
    });
  }

  async purgeProfile(familyId: string, profileId: string) {
    await this.#call("kids_profile_purge", { p_family: familyId, p_profile: profileId });
  }

  async readControls(profileId: string) {
    const row = await this.#call<ControlsJson | null>("kids_controls_read", { p_profile: profileId });
    return row && controlsFromJson(row);
  }

  async casControls(profileId: string, expectedVersion: number, next: KidsControlsRow) {
    return await this.#call<boolean>("kids_controls_cas", {
      p_profile: profileId,
      p_expected: expectedVersion,
      p_next: controlsToJson(next),
    });
  }

  async createPairing(familyId: string, codeHash: string, ttlMinutes: number) {
    return iso(await this.#call<string>("kids_pairing_create", { p_family: familyId, p_code_hash: codeHash, p_ttl_minutes: ttlMinutes }));
  }

  async claimPairing(codeHash: string, tokenHash: string, maxDevices: number) {
    return await this.#call<{ familyId: string; deviceId: string } | null>("kids_pairing_claim", {
      p_code_hash: codeHash,
      p_token_hash: tokenHash,
      p_max_devices: maxDevices,
    });
  }

  async resolveDevice(tokenHash: string) {
    return await this.#call<{ deviceId: string; familyId: string; timeZone: string } | null>("kids_device_resolve", {
      p_token_hash: tokenHash,
    });
  }

  async listDevices(familyId: string) {
    const rows = (await this.#call<{ id: string; createdAt: string; lastSeenOn: string | null }[] | null>("kids_devices_list", {
      p_family: familyId,
    })) ?? [];
    return rows.map((d) => ({ id: d.id, createdAt: iso(d.createdAt), lastSeenOn: d.lastSeenOn }));
  }

  async revokeDevice(familyId: string, deviceId: string) {
    return await this.#call<boolean>("kids_device_revoke", { p_family: familyId, p_device: deviceId });
  }

  async upsertProgress(profileId: string, days: KidsProgressDay[]) {
    await this.#call("kids_progress_upsert", { p_profile: profileId, p_rows: days });
  }

  async readProgress(profileId: string): Promise<KidsProgressRead> {
    const read = await this.#call<KidsProgressRead>("kids_progress_read", { p_profile: profileId });
    const totals = read.totals && {
      minutes: Number(read.totals.minutes),
      wordsProven: Number(read.totals.wordsProven),
      songsLearned: Number(read.totals.songsLearned),
      storiesFinished: Number(read.totals.storiesFinished),
    };
    return { totals, days: read.days ?? [] };
  }

  async stagePack(manifest: KidsCatalogueManifest) {
    return await this.#call<KidsPackStage>("kids_pack_stage", {
      p_version: manifest.version,
      p_published_at: new Date(manifest.publishedAt).toISOString(),
      p_valid_until: new Date(manifest.validUntil).toISOString(),
      p_manifest: manifest,
    });
  }

  async activatePack(version: number, rollback: boolean) {
    return await this.#call<boolean>("kids_pack_activate", { p_version: version, p_rollback: rollback });
  }

  async readPacks() {
    const read = await this.#call<{ active: KidsCatalogueManifest | null; latest: KidsCatalogueManifest | null }>("kids_pack_read", {});
    return { active: read.active ?? null, latest: read.latest ?? null };
  }
}

/**
 * s08's family function deps over the Kids tables (K1: one project). `authenticateAdult` is the caller's verified
 * account id. Family provisioning needs the parent's consent receipt, which the `kids` function records.
 */
export function postgresFamilyDeps(
  db: Db,
  authenticateAdult: (req: Request) => Promise<string | null>,
  now: () => number = Date.now,
): FamilyHandlerDeps {
  const repo = new PostgresKidsFamilyRepo(db);
  return { main: kidsMainFamilyStore(repo), kids: kidsFamilyStore(repo, now), now, authenticateAdult };
}
