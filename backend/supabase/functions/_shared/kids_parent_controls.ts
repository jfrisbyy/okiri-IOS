import { KIDS_CONFIG } from "./config.ts";

export interface KidsParentScope {
  workspaceId: string;
  profileId: string;
}

type KidsAgeBand = "4-6" | "7-9" | "10-12" | "13-17";

export interface KidsParentGrant extends KidsParentScope {
  actorId: string;
  role: "parent" | "teacher" | "learner";
  channel: "kids_home" | "kids_class" | "personal";
  status: "active" | "revoked";
  consent: "granted" | "withdrawn";
  ageBand: KidsAgeBand;
  version: string;
  effectiveAt: string;
  expiresAt: string;
}

export interface KidsParentAuthority {
  // Resolve verified credentials and current Session 08 authority on every
  // operation. The version uniquely identifies the actor's grant for this
  // scope and changes with its authority or consent, including on regrant.
  resolve(
    credentials: string,
    scope: KidsParentScope,
  ): Promise<KidsParentGrant | null>;
}

export interface KidsParentQuietHours {
  // Household local minutes in [0, 1439]. Start is inclusive, end exclusive.
  // A start after the end crosses midnight. Null disables the window.
  startMinute: number;
  endMinute: number;
}

export interface KidsParentControlsSettings {
  dailyMinutes: number | null;
  quietHours: KidsParentQuietHours | null;
  extraPlay: boolean;
  bedtime: boolean;
  news: boolean;
  guidedTalk: boolean;
  microphone: boolean;
  blockedItems?: readonly string[];
}

export interface KidsParentControlsSnapshot extends KidsParentScope {
  version: number;
  effectiveAt: string;
  settings: KidsParentControlsSettings;
}

export interface KidsParentControlsEdit {
  scope: KidsParentScope;
  expectedVersion: number;
  authorityVersion: string;
  changes: Partial<KidsParentControlsSettings>;
}

// The one parent-summary contract (the `kids` function, s08's child_summary and the
// iOS parent area). Counts only, for one child profile: minutes and active days use
// the family's local calendar; the other fields count demonstrated progress over the
// profile's lifetime (daily rows past retention are folded into totals).
export interface KidsParentProgressSummary {
  minutesToday: number;
  daysActiveThisWeek: number;
  wordsProven: number;
  songsLearned: number;
  storiesFinished: number;
  /** The last KIDS_CONFIG.progress.summaryDays local days, oldest first. */
  minutesByDay: { day: string; minutes: number }[];
}

export interface KidsParentControlsStore {
  read(scope: KidsParentScope): Promise<KidsParentControlsSnapshot | null>;
  // Atomic per scope. A missing row has version 0. The trusted Kids origin
  // must preserve the scope and versions across service instances and restarts.
  compareAndSet(
    scope: KidsParentScope,
    expectedVersion: number,
    next: KidsParentControlsSnapshot,
  ): Promise<boolean>;
  summary(scope: KidsParentScope): Promise<KidsParentProgressSummary | null>;
}

type Failure =
  | { ok: false; code: "forbidden" | "invalid_edit" | "unavailable" }
  | { ok: false; code: "version_conflict"; currentVersion: number };

type ControlsResult = {
  ok: true;
  snapshot: KidsParentControlsSnapshot;
  authorityVersion: string;
} | Failure;

type SummaryResult = { ok: true; summary: KidsParentProgressSummary } | Failure;

const defaultDailyMinutes: Record<KidsAgeBand, number | null> = {
  "4-6": KIDS_CONFIG.controls.defaultDailyMinutes["4-6"],
  "7-9": KIDS_CONFIG.controls.defaultDailyMinutes["7-9"],
  "10-12": KIDS_CONFIG.controls.defaultDailyMinutes["10-12"],
  "13-17": KIDS_CONFIG.controls.defaultDailyMinutes["13-17"],
};

const emptySummary: KidsParentProgressSummary = {
  minutesToday: 0,
  daysActiveThisWeek: 0,
  wordsProven: 0,
  songsLearned: 0,
  storiesFinished: 0,
  minutesByDay: [],
};

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function isIdentifier(value: unknown): value is string {
  return typeof value === "string" && value.trim().length > 0;
}

function isScope(value: unknown): value is KidsParentScope {
  return isRecord(value) && isIdentifier(value.workspaceId) &&
    isIdentifier(value.profileId);
}

function sameScope(a: KidsParentScope, b: KidsParentScope): boolean {
  return a.workspaceId === b.workspaceId && a.profileId === b.profileId;
}

function isIntInRange(value: unknown, min: number, max: number): value is number {
  return typeof value === "number" && Number.isSafeInteger(value) &&
    value >= min && value <= max;
}

function utcTimestamp(value: unknown): number {
  if (typeof value !== "string") return NaN;
  if (!/^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d{1,3})?Z$/.test(value)) {
    return NaN;
  }
  const date = new Date(value);
  if (!Number.isFinite(date.getTime())) return NaN;
  // Date can normalize invalid calendar dates. Reject them explicitly.
  return date.toISOString().slice(0, 19) === value.slice(0, 19) ? date.getTime() : NaN;
}

function isQuietHours(value: unknown): value is KidsParentQuietHours | null {
  return value === null ||
    (isRecord(value) && Object.keys(value).length === 2 &&
      Object.hasOwn(value, "startMinute") && Object.hasOwn(value, "endMinute") &&
      isIntInRange(value.startMinute, 0, 1439) &&
      isIntInRange(value.endMinute, 0, 1439) &&
      value.startMinute !== value.endMinute);
}

const catalogueItemId = /^[a-zA-Z0-9][a-zA-Z0-9._:-]{0,127}$/;

function isBlockedItems(value: unknown): value is readonly string[] {
  if (!Array.isArray(value) || new Set(value).size !== value.length) return false;
  if (value.length > KIDS_CONFIG.controls.maxBlockedItems) return false;
  for (const item of value) {
    if (typeof item !== "string" || !catalogueItemId.test(item)) return false;
  }
  return true;
}

function isSettingsChange(
  value: unknown,
  allowNoLimit: boolean,
): value is Partial<KidsParentControlsSettings> {
  if (!isRecord(value)) return false;
  const entries = Object.entries(value);
  return entries.length > 0 && entries.every(([key, setting]) => {
    switch (key) {
      case "dailyMinutes":
        return (allowNoLimit && setting === null) || isIntInRange(setting, 0, KIDS_CONFIG.controls.maxDailyMinutes);
      case "quietHours":
        return isQuietHours(setting);
      case "blockedItems":
        return isBlockedItems(setting);
      case "extraPlay":
      case "bedtime":
      case "news":
      case "guidedTalk":
      case "microphone":
        return typeof setting === "boolean";
      default:
        return false;
    }
  });
}

function parseEdit(value: unknown, ageBand: KidsAgeBand): KidsParentControlsEdit | null {
  if (
    !isRecord(value) || Object.keys(value).length !== 4 ||
    !isScope(value.scope) || Object.keys(value.scope).length !== 2 ||
    !isIntInRange(value.expectedVersion, 0, Number.MAX_SAFE_INTEGER - 1) ||
    !isIdentifier(value.authorityVersion) ||
    !isSettingsChange(value.changes, ageBand === "13-17")
  ) return null;
  return {
    scope: value.scope,
    expectedVersion: value.expectedVersion,
    authorityVersion: value.authorityVersion,
    changes: value.changes,
  };
}

/** Version 0: the controls a profile has before its parent edits them (every content toggle off). */
export function defaultKidsControls(scope: KidsParentScope, ageBand: KidsAgeBand, effectiveAt: string): KidsParentControlsSnapshot {
  return {
    workspaceId: scope.workspaceId,
    profileId: scope.profileId,
    version: 0,
    effectiveAt,
    settings: {
      dailyMinutes: defaultDailyMinutes[ageBand],
      quietHours: null,
      extraPlay: false,
      bedtime: false,
      news: false,
      guidedTalk: false,
      microphone: false,
    },
  };
}

function defaultSnapshot(grant: KidsParentGrant): KidsParentControlsSnapshot {
  return defaultKidsControls(grant, grant.ageBand, grant.effectiveAt);
}

function copySettings(settings: KidsParentControlsSettings): KidsParentControlsSettings {
  return {
    dailyMinutes: settings.dailyMinutes,
    quietHours: settings.quietHours && {
      startMinute: settings.quietHours.startMinute,
      endMinute: settings.quietHours.endMinute,
    },
    extraPlay: settings.extraPlay,
    bedtime: settings.bedtime,
    news: settings.news,
    guidedTalk: settings.guidedTalk,
    microphone: settings.microphone,
    ...(settings.blockedItems === undefined ? {} : { blockedItems: [...settings.blockedItems] }),
  };
}

function isCurrentGrant(grant: KidsParentGrant | null, scope: KidsParentScope, now: number): grant is KidsParentGrant {
  return grant !== null && grant.role === "parent" && grant.channel === "kids_home" &&
    grant.status === "active" && grant.consent === "granted" && isIdentifier(grant.actorId) &&
    isIdentifier(grant.version) && sameScope(grant, scope) && Object.hasOwn(defaultDailyMinutes, grant.ageBand) &&
    Number.isFinite(now) && utcTimestamp(grant.effectiveAt) <= now && now < utcTimestamp(grant.expiresAt);
}

export function normalizeKidsSummary(value: KidsParentProgressSummary): KidsParentProgressSummary | null {
  const counts = {
    minutesToday: value.minutesToday,
    daysActiveThisWeek: value.daysActiveThisWeek,
    wordsProven: value.wordsProven,
    songsLearned: value.songsLearned,
    storiesFinished: value.storiesFinished,
  };
  const days = Array.isArray(value.minutesByDay) ? value.minutesByDay : null;
  if (
    !days || days.length > KIDS_CONFIG.progress.summaryDays ||
    !days.every((entry) => isRecord(entry) && typeof entry.day === "string" && /^\d{4}-\d\d-\d\d$/.test(entry.day) &&
      isIntInRange(entry.minutes, 0, KIDS_CONFIG.progress.maxPerDay.minutes))
  ) return null;
  return Object.values(counts).every((count) => isIntInRange(count, 0, Number.MAX_SAFE_INTEGER)) &&
      counts.daysActiveThisWeek <= 7
    ? { ...counts, minutesByDay: days.map(({ day, minutes }) => ({ day, minutes })) }
    : null;
}

export class KidsParentControlsService {
  #authority: KidsParentAuthority;
  #store: KidsParentControlsStore;
  #now: () => number;

  constructor(
    authority: KidsParentAuthority,
    store: KidsParentControlsStore,
    now: () => number = Date.now,
  ) {
    this.#authority = authority;
    this.#store = store;
    this.#now = now;
  }

  read(credentials: string, scope: KidsParentScope): Promise<ControlsResult> {
    return this.withGrant<ControlsResult>(credentials, scope, async (grant) => ({
      ok: true,
      snapshot: await this.snapshot(grant),
      authorityVersion: grant.version,
    }));
  }

  update(
    credentials: string,
    scope: KidsParentScope,
    edit: unknown,
  ): Promise<ControlsResult> {
    return this.withGrant<ControlsResult>(credentials, scope, async (grant, now, authorizedScope) => {
      const parsed = parseEdit(edit, grant.ageBand);
      if (!parsed) return { ok: false, code: "invalid_edit" };
      if (!sameScope(parsed.scope, grant) || parsed.authorityVersion !== grant.version) {
        return { ok: false, code: "forbidden" };
      }

      const current = await this.snapshot(grant);
      if (parsed.expectedVersion !== current.version) {
        return { ok: false, code: "version_conflict", currentVersion: current.version };
      }
      const next: KidsParentControlsSnapshot = {
        ...current,
        version: current.version + 1,
        effectiveAt: new Date(Math.max(now, utcTimestamp(current.effectiveAt))).toISOString(),
        settings: copySettings({ ...current.settings, ...parsed.changes }),
      };
      if (!await this.#store.compareAndSet(authorizedScope, parsed.expectedVersion, next)) {
        return { ok: false, code: "version_conflict", currentVersion: (await this.snapshot(grant)).version };
      }
      return { ok: true, snapshot: await this.snapshot(grant, next), authorityVersion: grant.version };
    });
  }

  summary(credentials: string, scope: KidsParentScope): Promise<SummaryResult> {
    return this.withGrant<SummaryResult>(credentials, scope, async (_grant, _now, authorizedScope) => {
      const summary = normalizeKidsSummary(await this.#store.summary(authorizedScope) ?? emptySummary);
      return summary ? { ok: true, summary } : { ok: false, code: "unavailable" };
    });
  }

  private async snapshot(grant: KidsParentGrant, stored?: KidsParentControlsSnapshot): Promise<KidsParentControlsSnapshot> {
    const value = stored ?? await this.#store.read({
      workspaceId: grant.workspaceId,
      profileId: grant.profileId,
    });
    if (value === null) return defaultSnapshot(grant);
    if (
      !sameScope(value, grant) || !isIntInRange(value.version, 1, Number.MAX_SAFE_INTEGER) ||
      !Number.isFinite(utcTimestamp(value.effectiveAt)) ||
      !isSettingsChange(value.settings, grant.ageBand === "13-17") ||
      Object.keys(value.settings).length !== (Object.hasOwn(value.settings, "blockedItems") ? 8 : 7)
    ) throw new Error("Invalid stored Kids parent controls");

    return {
      workspaceId: value.workspaceId,
      profileId: value.profileId,
      version: value.version,
      effectiveAt: value.effectiveAt,
      settings: copySettings(value.settings),
    };
  }

  private async withGrant<T>(
    credentials: string,
    scope: KidsParentScope,
    action: (grant: KidsParentGrant, now: number, authorizedScope: KidsParentScope) => Promise<T>,
  ): Promise<T | Failure> {
    if (!isIdentifier(credentials) || !isScope(scope)) return { ok: false, code: "forbidden" };
    const requestedScope = { workspaceId: scope.workspaceId, profileId: scope.profileId };
    try {
      const initial = await this.#authority.resolve(credentials, requestedScope);
      if (!isCurrentGrant(initial, requestedScope, this.#now())) return { ok: false, code: "forbidden" };
      const { actorId, version } = initial;
      // Reconfirm after the first lookup yields. A later grant cannot authorize
      // an operation that began under a revoked or replaced one.
      const grant = await this.#authority.resolve(credentials, requestedScope);
      const now = this.#now();
      if (
        !isCurrentGrant(grant, requestedScope, now) || grant.actorId !== actorId || grant.version !== version
      ) return { ok: false, code: "forbidden" };

      return await action(grant, now, requestedScope);
    } catch {
      return { ok: false, code: "unavailable" };
    }
  }
}
