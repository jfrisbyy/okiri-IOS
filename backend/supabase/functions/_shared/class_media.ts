import { classMediaMp4Duration, classMediaPng } from "./class_media_formats.ts";

export type ClassMediaKind = "photo" | "video";
export type ClassMediaVariant = "display" | "playback" | "preview" | "captions";
export type ClassMediaState = "reserved" | "ready" | "rejected";
export type ClassMediaScope = { classId: string; threadId: string };
type ContentType = "image/png" | "video/mp4" | "text/vtt";
type ScanOutcome = "clear" | "hold" | "fail";

const formats = {
  photo: { contentType: "image/png", maxBytes: 4 * 1_024 * 1_024 },
  video: { contentType: "video/mp4", maxBytes: 12 * 1_024 * 1_024 },
} as const;
export const CLASS_MEDIA_MAX_UPLOAD_BYTES = formats.video.maxBytes;
const maxVideoMs = 30_000;
const expiresInMs = 60 * 60 * 1_000;
const variants = ["display", "playback", "preview", "captions"] as const;
const textEncoder = new TextEncoder();

export type ClassMediaCaption = { startMs: number; endMs: number; text: string };
export type ClassMediaInput = {
  draftId?: string;
  operationId?: string;
  kind: ClassMediaKind;
  contentType: string;
  byteLength: number;
  description: string;
  captions?: ClassMediaCaption[];
};

export type ClassMediaAttachment = ClassMediaScope & {
  mediaId: string;
  kind: ClassMediaKind;
  description: string;
  durationMs?: number;
  variants: ClassMediaVariant[];
};

type PrivateAsset = {
  contentType: ContentType;
  byteLength: number;
  sha256: string;
};

export interface ClassMediaReservation extends ClassMediaScope {
  draftId?: string;
  operationId?: string;
  /** Latest clear processing receipt, private until final publication. */
  reviewScanId?: string;
  mediaId: string;
  accountId: string;
  grantId: string;
  orgId: string;
  language: string;
  kind: ClassMediaKind;
  byteLength: number;
  description: string;
  captions: ClassMediaCaption[];
  expiresAt: number;
  state: ClassMediaState;
  sourceSha256?: string;
  originalRemoved?: boolean;
  revokedAt?: number;
  publication?: {
    scanId: string;
    durationMs?: number;
    assets: Partial<Record<ClassMediaVariant, PrivateAsset>>;
  };
}

export interface ClassMediaTransaction {
  readonly row: ClassMediaReservation | null;
  save(row: ClassMediaReservation): Promise<void>;
  remove(): Promise<void>;
  retainObjects?(): Promise<boolean>;
}

export interface ClassMediaRepository {
  insert(row: ClassMediaReservation): Promise<void | ClassMediaReservation>;
  // Lock one row through commit, including its private writes. Lock origin/policy reads in
  // this transaction when backed by the same database so a concurrent revocation orders with publish.
  transact<T>(mediaId: string, action: (tx: ClassMediaTransaction) => Promise<T>): Promise<T>;
  cleanupCandidates(now: number, limit: number): Promise<string[]>;
}

type ScopedMedia = ClassMediaScope & { draftId?: string; mediaId: string; accountId: string; kind: ClassMediaKind };
type BoundMedia = ScopedMedia & { orgId: string; language: string; grantId: string };

export type ClassMediaOrigin = {
  mayContribute: boolean;
  mode: "off" | "approval" | "direct";
  typeEnabled: boolean;
  approved: boolean;
  orgId: string;
  language: string;
  grantId: string;
};

export interface ClassMediaAuthorization {
  origin(media: ScopedMedia, tx?: ClassMediaTransaction, purpose?: "delivery"): Promise<ClassMediaOrigin | null>;
  mayView(viewerId: string, media: BoundMedia, tx?: ClassMediaTransaction): Promise<boolean>;
}

export interface ClassMediaStorage {
  // The adapter is server-only. It must cap reads and use a private bucket without client grants.
  get(key: string, maxBytes: number): Promise<Uint8Array | null>;
  put(key: string, bytes: Uint8Array, contentType: ContentType): Promise<void>;
  remove(keys: string[]): Promise<void>;
}

export interface ClassMediaSchoolProcessor {
  // School-approved local processing decodes input, scans the media and its accessibility text,
  // strips unnecessary metadata, and returns newly encoded playable media with a private preview.
  process(
    input: BoundMedia & {
      bytes: Uint8Array;
      sourceSha256: string;
      description: string;
      captions: ClassMediaCaption[];
    },
  ): Promise<
    { outcome: "hold" | "fail" } | {
      outcome: "clear";
      scanId: string;
      derivative: Uint8Array;
      preview: Uint8Array;
    }
  >;
  // Check the live decision for the receipt bound to this reservation and immutable source.
  check(input: BoundMedia & { scanId: string; sourceSha256: string }): Promise<ScanOutcome>;
}

export type ClassMediaDeps = {
  repository: ClassMediaRepository;
  storage: ClassMediaStorage;
  authorization?: ClassMediaAuthorization;
  school?: ClassMediaSchoolProcessor;
  now?: () => number;
};

type Failure = {
  status: "denied" | "held" | "rejected" | "unsupported" | "invalid" | "conflict";
};
type Reservation = { status: "reserved"; mediaId: string; expiresAt: number };
type Uploaded = { status: "uploaded"; sha256: string };
type Ready = { status: "ready"; attachment: ClassMediaAttachment };
type Delivered = { status: "delivered"; bytes: Uint8Array; contentType: ContentType };

const denied = (): Failure => ({ status: "denied" });
const held = (): Failure => ({ status: "held" });
const rejected = (): Failure => ({ status: "rejected" });
const validId = (id: unknown): id is string => typeof id === "string" && /^[a-f0-9]{8}(?:-[a-f0-9]{4}){3}-[a-f0-9]{12}$/i.test(id);
const key = (mediaId: string, variant: ClassMediaVariant | "source"): string => `class-media/${mediaId}/${variant}`;

export async function classMediaSha256(bytes: Uint8Array): Promise<string> {
  const sum = new Uint8Array(await crypto.subtle.digest("SHA-256", Uint8Array.from(bytes)));
  return Array.from(sum, (byte) => byte.toString(16).padStart(2, "0")).join("");
}

function hasScope(row: ClassMediaReservation | null, scope: ClassMediaScope): row is ClassMediaReservation {
  return !!row && row.revokedAt === undefined && row.classId === scope.classId && row.threadId === scope.threadId;
}

function plainText(value: string, limit: number): boolean {
  return typeof value === "string" && value.trim().length > 0 && value.length <= limit && !/\p{Cc}/u.test(value);
}

function validCaptions(captions: ClassMediaCaption[], durationMs: number): boolean {
  if (!Array.isArray(captions) || !captions.length || captions.length > 60) return false;
  let previousEnd = 0;
  for (const cue of captions) {
    if (
      !cue || !Number.isInteger(cue.startMs) || !Number.isInteger(cue.endMs) || cue.startMs < previousEnd || cue.endMs <= cue.startMs ||
      cue.endMs > durationMs || !plainText(cue.text, 280)
    ) return false;
    previousEnd = cue.endMs;
  }
  return true;
}

function encodeCaptions(captions: ClassMediaCaption[]): Uint8Array {
  const timestamp = (ms: number) => new Date(ms).toISOString().slice(11, 23);
  const cues = captions.map(({ startMs, endMs, text }) => {
    const escaped = text.replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
    return `${timestamp(startMs)} --> ${timestamp(endMs)}\n${escaped}`;
  });
  return textEncoder.encode(`WEBVTT\n\n${cues.join("\n\n")}\n`);
}

function sourceDuration(row: ClassMediaReservation, bytes: Uint8Array): number | undefined | null {
  if (row.kind === "photo") return classMediaPng(bytes) ? undefined : null;
  const durationMs = classMediaMp4Duration(bytes);
  return durationMs !== null && durationMs <= maxVideoMs && validCaptions(row.captions, durationMs) ? durationMs : null;
}

function mediaScope({ classId, threadId, mediaId, accountId, kind, draftId }: ScopedMedia): ScopedMedia {
  return { classId, threadId, mediaId, accountId, kind, ...(draftId ? { draftId } : {}) };
}

function mediaOrigin(row: ClassMediaReservation): BoundMedia {
  return { ...mediaScope(row), orgId: row.orgId, language: row.language, grantId: row.grantId };
}

function reference(row: ClassMediaReservation): ClassMediaAttachment {
  return {
    classId: row.classId,
    threadId: row.threadId,
    mediaId: row.mediaId,
    kind: row.kind,
    description: row.description,
    durationMs: row.publication?.durationMs,
    variants: variants.filter((variant) => row.publication?.assets[variant]),
  };
}

export class ClassMediaService {
  private readonly deps: ClassMediaDeps;

  constructor(deps: ClassMediaDeps) {
    this.deps = deps;
  }

  private now(): number {
    return this.deps.now?.() ?? Date.now();
  }

  private async origin(media: ScopedMedia, tx?: ClassMediaTransaction, purpose?: "delivery") {
    const gate = await this.deps.authorization?.origin(mediaScope(media), tx, purpose).catch(() => null);
    if (!gate || gate.mayContribute !== true || gate.typeEnabled !== true || (gate.mode !== "direct" && gate.mode !== "approval")) {
      return null;
    }
    return plainText(gate.orgId, 128) && plainText(gate.language, 128) && plainText(gate.grantId, 128) ? gate : null;
  }

  private async boundOrigin(row: ClassMediaReservation, tx?: ClassMediaTransaction, purpose?: "delivery") {
    const gate = await this.origin(row, tx, purpose);
    return gate && gate.orgId === row.orgId && gate.language === row.language && gate.grantId === row.grantId ? gate : null;
  }

  private async mayView(viewerId: string, row: ClassMediaReservation, tx: ClassMediaTransaction): Promise<boolean> {
    if (!viewerId || !await this.boundOrigin(row, tx, "delivery")) return false;
    return await this.deps.authorization?.mayView(viewerId, mediaOrigin(row), tx).catch(() => false) === true;
  }

  private async scan(row: ClassMediaReservation, scanId: string): Promise<ScanOutcome> {
    if (!row.sourceSha256) return "hold";
    const decision = await this.deps.school?.check({ ...mediaOrigin(row), scanId, sourceSha256: row.sourceSha256 }).catch(() => "hold");
    if (decision === "clear" || decision === "fail") return decision;
    return "hold";
  }

  async reserve(accountId: string, scope: ClassMediaScope, input: ClassMediaInput): Promise<Reservation | Failure> {
    if (!accountId || !scope.classId || !scope.threadId) return denied();
    if (input.kind !== "photo" && input.kind !== "video") return { status: "unsupported" };
    const format = formats[input.kind];
    if (input.contentType !== format.contentType) return { status: "unsupported" };
    if (!Number.isInteger(input.byteLength) || input.byteLength < 1 || input.byteLength > format.maxBytes) return { status: "invalid" };
    if (!plainText(input.description, 500)) return { status: "invalid" };
    const captions = input.captions ?? [];
    if (input.kind === "video" && !validCaptions(captions, maxVideoMs)) return { status: "invalid" };
    if (input.kind === "photo" && (!Array.isArray(captions) || captions.length)) return { status: "invalid" };
    if ((input.draftId !== undefined && !validId(input.draftId)) || (input.operationId !== undefined && !validId(input.operationId))) {
      return { status: "invalid" };
    }
    const origin = {
      ...(input.draftId ? { draftId: input.draftId } : {}),
      classId: scope.classId,
      threadId: scope.threadId,
      mediaId: crypto.randomUUID(),
      accountId,
      kind: input.kind,
    };
    const gate = await this.origin(origin);
    if (!gate) return denied();
    const row: ClassMediaReservation = {
      ...origin,
      ...(input.operationId ? { operationId: input.operationId } : {}),
      orgId: gate.orgId,
      language: gate.language,
      grantId: gate.grantId,
      byteLength: input.byteLength,
      description: input.description.trim(),
      captions: captions.map(({ endMs, startMs, text }) => ({ endMs, startMs, text: text.trim() })),
      expiresAt: this.now() + expiresInMs,
      state: "reserved",
    };
    const existing = await this.deps.repository.insert(row);
    if (existing) {
      const exact = existing.classId === row.classId && existing.threadId === row.threadId && existing.grantId === row.grantId &&
        existing.accountId === row.accountId && existing.draftId === row.draftId && existing.kind === row.kind &&
        existing.byteLength === row.byteLength && existing.description === row.description && existing.language === row.language &&
        existing.captions.length === row.captions.length && existing.captions.every((cue, i) =>
          cue.startMs === row.captions[i].startMs && cue.endMs === row.captions[i].endMs && cue.text === row.captions[i].text
        );
      if (!exact || existing.revokedAt !== undefined || existing.expiresAt <= this.now()) {
        return { status: "conflict" };
      }
      return { status: "reserved", mediaId: existing.mediaId, expiresAt: existing.expiresAt };
    }
    return { status: "reserved", mediaId: row.mediaId, expiresAt: row.expiresAt };
  }

  async upload(
    accountId: string,
    scope: ClassMediaScope,
    mediaId: string,
    bytes: Uint8Array,
    contentType?: string,
  ): Promise<Uploaded | Failure> {
    if (!accountId || !validId(mediaId)) return denied();
    return await this.deps.repository.transact(mediaId, async (tx) => {
      const row = tx.row;
      if (!hasScope(row, scope) || row.accountId !== accountId || !await this.boundOrigin(row, tx)) return denied();
      if (row.state !== "reserved" || this.now() >= row.expiresAt) return { status: "conflict" };
      if (contentType !== undefined && contentType !== formats[row.kind].contentType) return { status: "unsupported" };
      if (bytes.length !== row.byteLength || sourceDuration(row, bytes) === null) return { status: "invalid" };
      const sha256 = await classMediaSha256(bytes);
      if (row.sourceSha256) return row.sourceSha256 === sha256 ? { status: "uploaded", sha256 } : { status: "conflict" };
      await this.deps.storage.put(key(mediaId, "source"), bytes, formats[row.kind].contentType);
      await tx.save({ ...row, sourceSha256: sha256 });
      return { status: "uploaded", sha256 };
    });
  }

  async finalize(accountId: string, scope: ClassMediaScope, mediaId: string): Promise<Ready | Failure> {
    if (!accountId || !validId(mediaId)) return denied();
    const result = await this.deps.repository.transact<Ready | Failure>(mediaId, async (tx) => {
      const row = tx.row;
      if (!hasScope(row, scope) || row.accountId !== accountId || !await this.boundOrigin(row, tx)) return denied();
      if (row.state === "rejected") return rejected();
      if (row.state === "ready" && row.publication) {
        const decision = await this.scan(row, row.publication.scanId);
        if (!await this.boundOrigin(row, tx)) return denied();
        if (decision === "fail") return await this.reject(row, tx);
        return decision === "clear" ? { status: "ready", attachment: reference(row) } : held();
      }
      if (this.now() >= row.expiresAt) return denied();
      if (!row.sourceSha256 || !this.deps.school) return held();
      return await this.process(row, row.sourceSha256, tx, this.deps.school);
    });
    if (result.status === "ready" || result.status === "rejected") await this.removeOriginal(mediaId).catch(() => {});
    return result;
  }

  private async process(
    row: ClassMediaReservation,
    sourceSha256: string,
    tx: ClassMediaTransaction,
    school: ClassMediaSchoolProcessor,
  ): Promise<Ready | Failure> {
    // A retry must replace a stale verdict. Only a new clear receipt can enter the staff queue.
    if (row.reviewScanId) {
      row = { ...row, reviewScanId: undefined };
      await tx.save(row);
    }
    const bytes = await this.deps.storage.get(key(row.mediaId, "source"), row.byteLength);
    if (!bytes) return held();
    if (!await this.boundOrigin(row, tx)) return denied();
    const duration = sourceDuration(row, bytes);
    if (duration === null || bytes.length !== row.byteLength || await classMediaSha256(bytes) !== sourceSha256) {
      return await this.reject(row, tx);
    }
    const result = await school.process({
      ...mediaOrigin(row),
      bytes,
      sourceSha256,
      description: row.description,
      captions: row.captions,
    }).catch(() => null);
    if (!await this.boundOrigin(row, tx) || this.now() >= row.expiresAt) return denied();
    if (result?.outcome === "fail") return await this.reject(row, tx);
    if (result?.outcome !== "clear" || !plainText(result.scanId, 256)) return held();
    const decision = await this.scan(row, result.scanId);
    const gate = await this.boundOrigin(row, tx);
    if (!gate || this.now() >= row.expiresAt) return denied();
    if (decision === "fail") return await this.reject(row, tx);
    if (decision !== "clear") return held();
    if (gate.mode === "approval" && gate.approved !== true) {
      await tx.save({ ...row, reviewScanId: result.scanId });
      return held();
    }

    const publication = await this.writeDerivatives(row, result, duration);
    if (!publication) return held();
    const finalDecision = await this.scan(row, publication.scanId);
    const finalGate = await this.boundOrigin(row, tx);
    if (!finalGate || this.now() >= row.expiresAt) return denied();
    if (finalDecision === "fail") return await this.reject(row, tx);
    if (finalDecision !== "clear" || (finalGate.mode === "approval" && finalGate.approved !== true)) return held();
    const ready = { ...row, state: "ready", publication } as const;
    await tx.save(ready);
    return { status: "ready", attachment: reference(ready) };
  }

  private async reject(row: ClassMediaReservation, tx: ClassMediaTransaction): Promise<Failure> {
    await tx.save({ ...row, state: "rejected", publication: undefined, originalRemoved: false });
    return rejected();
  }

  private async writeDerivatives(
    row: ClassMediaReservation,
    result: { scanId: string; derivative: Uint8Array; preview: Uint8Array },
    duration: number | undefined,
  ): Promise<ClassMediaReservation["publication"]> {
    const { derivative, preview, scanId } = result;
    if (preview.length > formats.photo.maxBytes || !classMediaPng(preview, true)) return;
    if (derivative.length > formats[row.kind].maxBytes) return;
    const assets: Partial<Record<ClassMediaVariant, PrivateAsset>> = {};
    const put = async (variant: ClassMediaVariant, bytes: Uint8Array, contentType: ContentType) => {
      const sha256 = await classMediaSha256(bytes);
      await this.deps.storage.put(key(row.mediaId, variant), bytes, contentType);
      assets[variant] = { contentType, byteLength: bytes.length, sha256 };
    };
    if (row.kind === "photo") {
      if (!classMediaPng(derivative, true)) return;
      await put("display", derivative, "image/png");
    } else {
      const playableMs = classMediaMp4Duration(derivative, true);
      if (
        playableMs === null || duration === undefined || playableMs > maxVideoMs || Math.abs(duration - playableMs) > 1_000 ||
        !validCaptions(row.captions, playableMs)
      ) return;
      await put("playback", derivative, "video/mp4");
      await put("captions", encodeCaptions(row.captions), "text/vtt");
    }
    await put("preview", preview, "image/png");
    return { scanId, durationMs: duration, assets };
  }

  async attachment(viewerId: string, scope: ClassMediaScope, mediaId: string): Promise<Ready | Failure> {
    if (!viewerId || !validId(mediaId)) return denied();
    return await this.deps.repository.transact(mediaId, async (tx) => {
      const { row } = tx;
      if (!hasScope(row, scope) || row.state !== "ready" || !row.publication || !await this.mayView(viewerId, row, tx)) return denied();
      if (await this.scan(row, row.publication.scanId) !== "clear" || !await this.mayView(viewerId, row, tx)) return denied();
      return { status: "ready", attachment: reference(row) };
    });
  }

  async deliver(viewerId: string, scope: ClassMediaScope, mediaId: string, variant: ClassMediaVariant): Promise<Delivered | Failure> {
    if (!viewerId || !validId(mediaId) || !variants.includes(variant)) return denied();
    return await this.deps.repository.transact(mediaId, async (tx) => {
      const { row } = tx;
      if (!hasScope(row, scope) || row.state !== "ready" || !row.publication || !await this.mayView(viewerId, row, tx)) return denied();
      const asset = row.publication.assets[variant];
      if (!asset || await this.scan(row, row.publication.scanId) !== "clear" || !await this.mayView(viewerId, row, tx)) return denied();
      const bytes = await this.deps.storage.get(key(mediaId, variant), asset.byteLength);
      if (!bytes || bytes.length !== asset.byteLength || await classMediaSha256(bytes) !== asset.sha256) return denied();
      if (await this.scan(row, row.publication.scanId) !== "clear" || !await this.mayView(viewerId, row, tx)) return denied();
      return { status: "delivered", bytes, contentType: asset.contentType };
    });
  }

  private async removeOriginal(mediaId: string): Promise<void> {
    await this.deps.repository.transact(mediaId, async (tx) => {
      const row = tx.row;
      if (!row || row.state === "reserved" || row.originalRemoved) return;
      if (await tx.retainObjects?.()) return;
      const privateKeys = [key(mediaId, "source")];
      if (row.state === "rejected") privateKeys.push(...variants.map((variant) => key(mediaId, variant)));
      await this.deps.storage.remove(privateKeys);
      await tx.save({ ...row, originalRemoved: true });
    });
  }

  async cleanupAbandoned(limit: number): Promise<number> {
    if (!Number.isSafeInteger(limit) || limit < 1) return 0;
    const bounded = Math.min(limit, 50);
    const candidates = await this.deps.repository.cleanupCandidates(this.now(), bounded);
    let removed = 0;
    for (const mediaId of candidates.slice(0, bounded)) {
      if (!validId(mediaId)) continue;
      try {
        const cleared = await this.deps.repository.transact(mediaId, async (tx) => {
          const row = tx.row;
          if (!row || (row.revokedAt === undefined && (row.state === "ready" || row.expiresAt > this.now()))) return false;
          if (await tx.retainObjects?.()) return false;
          await this.deps.storage.remove([key(mediaId, "source"), ...variants.map((variant) => key(mediaId, variant))]);
          await tx.remove();
          return true;
        });
        if (cleared) removed++;
        else await this.removeOriginal(mediaId);
      } catch {
        // The next bounded pass can retry a failed delete with the same deterministic keys.
      }
    }
    return removed;
  }
}
