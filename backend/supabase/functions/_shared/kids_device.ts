import { KIDS_CONFIG } from "./config.ts";

/** The weekly offline pack lease (spec §5.9, KIDS_CONFIG.offline.leaseDays). All timestamps are UTC milliseconds. */
export const KIDS_OFFLINE_LEASE_MS = KIDS_CONFIG.offline.leaseDays * 24 * 60 * 60_000;
/** The longest single admitted playback, and so the largest single progress record. */
export const KIDS_MAX_PLAYBACK_MS = KIDS_CONFIG.offline.maxPlaybackMinutes * 60_000;

export interface KidsDeviceScope {
  actorId: string;
  profileId: string;
  workspaceId: string;
  language: string;
  channel: "kids_home" | "kids_class" | "college_class";
}

export interface KidsDeviceControls {
  workspaceId: string;
  profileId: string;
  version: number;
  effectiveAt: string;
  settings: {
    dailyMinutes: number | null;
    quietHours: { startMinute: number; endMinute: number } | null;
    extraPlay: boolean;
    bedtime: boolean;
    news: boolean;
    guidedTalk: boolean;
    microphone: boolean;
  };
}

export interface KidsDeviceItem {
  id: string;
  revision: string;
  kind: string;
  expiresAt: number | null;
  assetRef?: string;
  title?: string;
}

/** Deliver over the authenticated policy route. The pack contains only cached-replay admits for this scope. */
export interface KidsDeviceSnapshot {
  scope: KidsDeviceScope;
  issuedAt: number;
  grantVersion: string;
  policyVersion: string;
  grantExpiresAt: number;
  policyExpiresAt: number;
  timeZone: string;
  controls: KidsDeviceControls;
  pack: { version: string; expiresAt: number; items: KidsDeviceItem[] };
}

export interface KidsDeviceView {
  readonly scope: Readonly<KidsDeviceScope>;
  readonly generation: number;
}

export interface KidsDeviceRequest {
  itemId: string;
  revision: string;
  mode?: "adventure" | "extra_play" | "bedtime" | "guided_talk";
  microphone?: "on_device" | "unavailable";
}

export type KidsDeviceDenial =
  | "stale_view"
  | "clock_invalid"
  | "policy_refresh_required"
  | "lease_expired"
  | "item_unavailable"
  | "item_expired"
  | "quiet_hours"
  | "daily_limit"
  | "extra_play_disabled"
  | "bedtime_disabled"
  | "news_disabled"
  | "guided_talk_disabled"
  | "microphone_disabled"
  | "playback_active";

export type KidsDeviceOpen =
  | { allowed: true; playbackId: string; endsAt: number; microphone: "on_device" | "off"; item: KidsDeviceItem }
  | { allowed: false; reason: KidsDeviceDenial };

/** Sync this aggregate to its recorded origin, using id as the server's idempotency key. */
export interface KidsDeviceProgress {
  id: string;
  scope: KidsDeviceScope;
  localDay: string;
  activeMs: number;
}

interface Playback {
  id: string;
  scope: KidsDeviceScope;
  localDay: string;
  startedAt: number;
  endsAt: number;
}

export interface KidsDeviceState {
  version: 1;
  lastObservedAt: number;
  selectedScope: KidsDeviceScope | null;
  snapshots: KidsDeviceSnapshot[];
  dailyUsage: Record<string, number>;
  queued: KidsDeviceProgress[];
  parkedProgressCount: number;
  playback: Playback | null;
}

const MINUTE_MS = 60_000;

function isTimestamp(value: number): boolean {
  return Number.isSafeInteger(value) && value >= 0 && value <= 8.64e15;
}

function isScope(scope: KidsDeviceScope | null | undefined): scope is KidsDeviceScope {
  return Boolean(
    scope && [scope.actorId, scope.profileId, scope.workspaceId, scope.language].every(
      (value) => typeof value === "string" && value.trim() !== "",
    ) && ["kids_home", "kids_class", "college_class"].includes(scope.channel),
  );
}

function scopeKey(scope: Readonly<KidsDeviceScope>): string {
  return JSON.stringify([scope.actorId, scope.profileId, scope.workspaceId, scope.language, scope.channel]);
}

function copyScope({ actorId, profileId, workspaceId, language, channel }: Readonly<KidsDeviceScope>): KidsDeviceScope {
  return { actorId, profileId, workspaceId, language, channel };
}

function workspaceKey(scope: Readonly<Omit<KidsDeviceScope, "language">>): string {
  return JSON.stringify([scope.actorId, scope.profileId, scope.workspaceId, scope.channel]);
}

function usageKey(scope: Readonly<KidsDeviceScope>, localDay: string): string {
  // Changing languages does not reset this profile's daily cap in its workspace.
  return JSON.stringify([scope.actorId, scope.profileId, scope.workspaceId, scope.channel, localDay]);
}

export function kidsOfflineLeaseEnd(snapshot: KidsDeviceSnapshot): number {
  return Math.min(snapshot.issuedAt + KIDS_OFFLINE_LEASE_MS, snapshot.grantExpiresAt, snapshot.policyExpiresAt, snapshot.pack.expiresAt);
}

function formatter(timeZone: string): Intl.DateTimeFormat {
  return new Intl.DateTimeFormat("en-CA", {
    timeZone,
    calendar: "iso8601",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
    hourCycle: "h23",
  });
}

function isSnapshot(snapshot: KidsDeviceSnapshot | null | undefined): snapshot is KidsDeviceSnapshot {
  if (
    !snapshot || !isScope(snapshot.scope) || !snapshot.controls?.settings || !snapshot.pack ||
    snapshot.controls.workspaceId !== snapshot.scope.workspaceId || snapshot.controls.profileId !== snapshot.scope.profileId
  ) return false;
  const { issuedAt, grantExpiresAt, policyExpiresAt, controls, pack, timeZone } = snapshot;
  const { dailyMinutes, quietHours, extraPlay, bedtime, news, guidedTalk, microphone } = controls.settings;
  if (
    ![issuedAt, grantExpiresAt, policyExpiresAt, pack.expiresAt].every(isTimestamp) || kidsOfflineLeaseEnd(snapshot) <= issuedAt ||
    ![snapshot.grantVersion, snapshot.policyVersion, pack.version, timeZone].every((value) => typeof value === "string" && value !== "") ||
    !Number.isSafeInteger(controls.version) || controls.version < 0 || !(Date.parse(controls.effectiveAt) <= issuedAt) ||
    (dailyMinutes !== null && (!Number.isInteger(dailyMinutes) || dailyMinutes < 0 || dailyMinutes > 1440)) ||
    ![extraPlay, bedtime, news, guidedTalk, microphone].every((value) => typeof value === "boolean")
  ) return false;
  if (
    quietHours !== null && (!quietHours || quietHours.startMinute === quietHours.endMinute ||
      ![quietHours.startMinute, quietHours.endMinute].every((value) => Number.isInteger(value) && value >= 0 && value < 1440))
  ) return false;
  try {
    formatter(timeZone);
  } catch (error) {
    if (error instanceof RangeError) return false;
    throw error;
  }
  return Array.isArray(pack.items) && pack.items.every((item) =>
    item &&
    [item.id, item.revision, item.kind].every((value) => typeof value === "string" && value !== "") &&
    (item.expiresAt === null || isTimestamp(item.expiresAt)) && (item.assetRef === undefined || typeof item.assetRef === "string") &&
    (item.title === undefined || typeof item.title === "string")
  );
}

function localTime(clock: Intl.DateTimeFormat, now: number): { day: string; minute: number } {
  const parts = Object.fromEntries(clock.formatToParts(now).map(({ type, value }) => [type, value]));
  return { day: `${parts.year}-${parts.month}-${parts.day}`, minute: Number(parts.hour) * 60 + Number(parts.minute) };
}

function isLocalDay(value: string): boolean {
  return typeof value === "string" && /^\d{4}-\d{2}-\d{2}$/.test(value);
}

function isQuiet(quiet: KidsDeviceControls["settings"]["quietHours"], minute: number): boolean {
  if (!quiet) return false;
  const { startMinute, endMinute } = quiet;
  return startMinute < endMinute ? minute >= startMinute && minute < endMinute : minute >= startMinute || minute < endMinute;
}

function playbackEnd(snapshot: KidsDeviceSnapshot, clock: Intl.DateTimeFormat, day: string, now: number, endsAt: number): number {
  // KIDS_MAX_PLAYBACK_MS bounds the scan. Inspect local time at each minute to cover DST jumps and repeated hours.
  for (let at = Math.floor(now / MINUTE_MS) * MINUTE_MS + MINUTE_MS; at < endsAt; at += MINUTE_MS) {
    const local = localTime(clock, at);
    if (local.day !== day || isQuiet(snapshot.controls.settings.quietHours, local.minute)) return at;
  }
  return endsAt;
}

/**
 * The host saves exportState atomically after mutations and schedules tick at each admitted playback's endsAt.
 * The host supplies trusted UTC time, anchored to elapsed monotonic time where available.
 */
export class KidsDevice {
  #state: KidsDeviceState;
  #snapshots = new Map<string, KidsDeviceSnapshot>();
  #view: KidsDeviceView | null = null;
  #generation = 0;
  #online: boolean;
  #validatedView: KidsDeviceView | null = null;
  #stopPlayback?: () => void;

  constructor(options: { now: number; online?: boolean; persisted?: KidsDeviceState; stopPlayback?: () => void }) {
    const { now, persisted, stopPlayback } = options;
    this.#online = options.online ?? true;
    this.#stopPlayback = stopPlayback;
    const restored = persisted?.version === 1 ? structuredClone(persisted) : undefined;
    const queued = Array.isArray(persisted?.queued) ? persisted.queued : [];
    const validQueue = restored
      ? queued.filter((event) =>
        event && isScope(event.scope) && typeof event.id === "string" && event.id !== "" &&
        Number.isSafeInteger(event.activeMs) && event.activeMs > 0 && event.activeMs <= KIDS_MAX_PLAYBACK_MS && isLocalDay(event.localDay)
      )
        .map(({ id, scope, localDay, activeMs }) => ({ id, scope: copyScope(scope), localDay, activeMs }))
      : [];
    const previousParked = restored?.parkedProgressCount ?? 0;
    const parkedProgressCount = Number.isSafeInteger(previousParked) && previousParked >= 0 ? previousParked : 0;
    const dailyUsage = Object.fromEntries(
      Object.entries(restored?.dailyUsage ?? {}).filter(([, amount]) => Number.isSafeInteger(amount) && amount >= 0),
    );
    this.#state = {
      version: 1,
      lastObservedAt: restored && isTimestamp(restored.lastObservedAt) ? restored.lastObservedAt : 0,
      selectedScope: isScope(restored?.selectedScope) ? copyScope(restored.selectedScope) : null,
      snapshots: [],
      dailyUsage,
      queued: validQueue,
      parkedProgressCount: parkedProgressCount + queued.length - validQueue.length,
      playback: null,
    };
    if (Array.isArray(restored?.snapshots) && isTimestamp(restored.lastObservedAt)) {
      for (const snapshot of restored.snapshots) {
        if (isSnapshot(snapshot) && snapshot.issuedAt <= this.#state.lastObservedAt) {
          this.#snapshots.set(scopeKey(snapshot.scope), snapshot);
        }
      }
    }
    const playback = restored?.playback;
    if (
      playback && isScope(playback.scope) && isLocalDay(playback.localDay) && typeof playback.id === "string" &&
      isTimestamp(playback.startedAt) && playback.startedAt <= this.#state.lastObservedAt && isTimestamp(playback.endsAt) &&
      playback.endsAt > playback.startedAt && playback.endsAt - playback.startedAt <= KIDS_MAX_PLAYBACK_MS
    ) {
      this.#state.playback = playback;
      // If the process ended without a stop event, account for elapsed play through the original deadline.
      this.#finish(isTimestamp(now) ? Math.max(now, this.#state.lastObservedAt) : this.#state.lastObservedAt, false);
    }
    this.#advance(now);
    this.#newView();
  }

  get view(): KidsDeviceView | null {
    return this.#view;
  }

  selectScope(scope: KidsDeviceScope, now: number): KidsDeviceView {
    if (!isScope(scope)) throw new TypeError("A fully scoped Kids view is required");
    this.#advance(now);
    this.#state.selectedScope = copyScope(scope);
    const view = this.#newView()!;
    this.#finish(this.#state.lastObservedAt);
    return view;
  }

  goOffline(now: number): void {
    this.#advance(now);
    this.#online = false;
  }

  reconnect(now: number): KidsDeviceView | null {
    this.#online = true;
    return this.revalidate(now);
  }

  revalidate(now: number): KidsDeviceView | null {
    this.#advance(now);
    const view = this.#newView();
    this.#finish(this.#state.lastObservedAt);
    return view;
  }

  /** Use null only for an authoritative denial of the workspace grant. */
  applySnapshot(view: KidsDeviceView, snapshot: KidsDeviceSnapshot | null, now: number): boolean {
    if (!this.#advance(now) || !this.#online || view !== this.#view) return false;
    const key = scopeKey(view.scope);
    const previous = this.#snapshots.get(key);
    if (snapshot === null) {
      this.revokeGrant(view.scope, now);
      return true;
    }
    if (
      !isSnapshot(snapshot) || scopeKey(snapshot.scope) !== key || snapshot.issuedAt > now || now >= kidsOfflineLeaseEnd(snapshot) ||
      (previous && (snapshot.issuedAt < previous.issuedAt || snapshot.controls.version < previous.controls.version))
    ) return false;
    if (this.#validatedView === view) return false;
    this.#snapshots.set(key, structuredClone(snapshot));
    this.#validatedView = view;
    return true;
  }

  invalidateScope(scope: Readonly<KidsDeviceScope>, now: number): void {
    this.#advance(now);
    const key = scopeKey(scope);
    this.#snapshots.delete(key);
    if (this.#view && key === scopeKey(this.#view.scope)) this.revalidate(now);
  }

  revokeGrant(origin: Readonly<Omit<KidsDeviceScope, "language">>, now: number): void {
    this.#advance(now);
    const revoked = workspaceKey(origin);
    for (const [key, snapshot] of this.#snapshots) {
      if (workspaceKey(snapshot.scope) === revoked) this.#snapshots.delete(key);
    }
    if (this.#view && workspaceKey(this.#view.scope) === revoked) this.revalidate(now);
  }

  open(view: KidsDeviceView, request: KidsDeviceRequest, now: number): KidsDeviceOpen {
    if (!this.#advance(now)) return { allowed: false, reason: "clock_invalid" };
    if (view !== this.#view) return { allowed: false, reason: "stale_view" };
    const snapshot = this.#snapshots.get(scopeKey(view.scope));
    if (!snapshot || (this.#online && this.#validatedView !== view)) return { allowed: false, reason: "policy_refresh_required" };
    const expiresAt = kidsOfflineLeaseEnd(snapshot);
    if (now < snapshot.issuedAt || now >= expiresAt) return { allowed: false, reason: "lease_expired" };
    const item = snapshot.pack.items.find((entry) => entry.id === request.itemId && entry.revision === request.revision);
    if (!item) return { allowed: false, reason: "item_unavailable" };
    if (item.expiresAt !== null && item.expiresAt <= now) return { allowed: false, reason: "item_expired" };
    const { settings } = snapshot.controls;
    const mode = request.mode ?? "adventure";
    if (mode === "extra_play" && !settings.extraPlay) return { allowed: false, reason: "extra_play_disabled" };
    if (mode === "bedtime" && (!settings.bedtime || !["story", "storybook", "rhyme"].includes(item.kind))) {
      return { allowed: false, reason: "bedtime_disabled" };
    }
    if (item.kind === "news" && !settings.news) return { allowed: false, reason: "news_disabled" };
    if ((mode === "guided_talk" || item.kind === "guided_talk") && (!settings.guidedTalk || item.kind !== "guided_talk")) {
      return { allowed: false, reason: "guided_talk_disabled" };
    }
    if (request.microphone && (request.microphone !== "on_device" || !settings.microphone || item.kind !== "guided_talk")) {
      return { allowed: false, reason: "microphone_disabled" };
    }
    const clock = formatter(snapshot.timeZone);
    const local = localTime(clock, now);
    if (isQuiet(settings.quietHours, local.minute)) return { allowed: false, reason: "quiet_hours" };
    const used = this.#state.dailyUsage[usageKey(snapshot.scope, local.day)] ?? 0;
    const remaining = settings.dailyMinutes === null ? Infinity : settings.dailyMinutes * MINUTE_MS - used;
    if (remaining <= 0) return { allowed: false, reason: "daily_limit" };
    if (this.#state.playback) return { allowed: false, reason: "playback_active" };
    const endsAt = playbackEnd(snapshot, clock, local.day, now, Math.min(now + remaining, now + KIDS_MAX_PLAYBACK_MS, expiresAt, item.expiresAt ?? Infinity));
    const playbackId = crypto.randomUUID();
    this.#state.playback = { id: playbackId, scope: copyScope(snapshot.scope), localDay: local.day, startedAt: now, endsAt };
    return { allowed: true, playbackId, endsAt, microphone: request.microphone ? "on_device" : "off", item: structuredClone(item) };
  }

  tick(now: number): void {
    this.#advance(now);
  }

  stop(view: KidsDeviceView, playbackId: string, now: number): boolean {
    if (view !== this.#view || playbackId !== this.#state.playback?.id || !this.#advance(now)) return false;
    this.#finish(now);
    return true;
  }

  exportState(): KidsDeviceState {
    return structuredClone({ ...this.#state, snapshots: Array.from(this.#snapshots.values()) });
  }

  pendingProgress(): KidsDeviceProgress[] {
    return structuredClone(this.#state.queued);
  }

  acknowledgeProgress(id: string, origin: Readonly<KidsDeviceScope>): boolean {
    const index = this.#state.queued.findIndex((event) => event.id === id && scopeKey(event.scope) === scopeKey(origin));
    if (index === -1) return false;
    this.#state.queued.splice(index, 1);
    return true;
  }

  #newView(): KidsDeviceView | null {
    this.#validatedView = null;
    const scope = this.#state.selectedScope;
    this.#view = scope && Object.freeze({ scope: Object.freeze(copyScope(scope)), generation: ++this.#generation });
    return this.#view;
  }

  #advance(now: number): boolean {
    if (!isTimestamp(now) || now < this.#state.lastObservedAt) {
      this.#snapshots.clear();
      this.#newView();
      this.#finish(this.#state.lastObservedAt);
      return false;
    }
    this.#state.lastObservedAt = now;
    if (this.#state.playback && this.#state.playback.endsAt <= now) this.#finish(now);
    return true;
  }

  #finish(now: number, notify = true): void {
    const playback = this.#state.playback;
    if (!playback) return;
    this.#state.playback = null;
    const { id, scope, localDay, startedAt, endsAt } = playback;
    const activeMs = Math.min(now, endsAt) - startedAt;
    if (activeMs > 0) {
      const key = usageKey(scope, localDay);
      this.#state.dailyUsage[key] = (this.#state.dailyUsage[key] ?? 0) + activeMs;
      if (!this.#state.queued.some((event) => event.id === id)) {
        this.#state.queued.push({ id, scope: copyScope(scope), localDay, activeMs });
      }
    }
    if (notify) this.#stopPlayback?.();
  }
}
