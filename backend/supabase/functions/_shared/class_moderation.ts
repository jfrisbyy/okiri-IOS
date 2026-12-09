import {
  type ClassModerationCheck,
  type ClassModerationMedia,
  type FirstPartyClassScanner,
  scanClassModeration,
} from "./class_moderation_scan.ts";

export * from "./class_moderation_scan.ts";

const DAY_MS = 24 * 60 * 60 * 1000;

export interface ClassModerationReport {
  reporterId: string;
  reason: "bullying" | "unsafe" | "privacy" | "other";
  createdAt: string;
  reviewedAt: string | null;
}

export interface ClassModerationRow {
  id: string;
  classId: string;
  authorId: string;
  authorGrantId?: string;
  parentId: string | null;
  text: string | null;
  description?: string | null;
  media: ClassModerationMedia | null;
  state: "live" | "held" | "removed";
  reason:
    | "cleared"
    | "approval_required"
    | "check_uncertain"
    | "check_unavailable"
    | "check_rejected"
    | "reported"
    | "staff_approved"
    | "staff_removed"
    | "author_deleted"
    | "retention_expired";
  missingChecks: ClassModerationCheck[];
  reports: ClassModerationReport[];
  /** Scoped identifiers for every original, playable copy, preview and extracted artifact to purge. */
  derivativeIds: string[];
  hold?: { until: string | null };
  retainReportedUntil?: string;
}

export interface ClassModerationPolicy {
  termEndsAt: string;
  feedDaysAfterTerm?: number;
  moderationDays?: number;
}

interface ClassModerationGrant {
  grantId?: string;
  accountId: string;
  classId: string;
  /** Stable class identity, distinct from a bearer credential. */
  memberId: string;
  role: "student" | "teacher" | "coTeacher" | "other";
  canRead: boolean;
  canExport: boolean;
  canRetain: boolean;
}

export interface ClassModerationAudit {
  classId: string;
  itemId: string;
  actorId: string;
  action: "approve" | "remove" | "report" | "delete";
  reason: ClassModerationRow["reason"] | ClassModerationReport["reason"] | ClassReviewReason;
  at: string;
}

export type ClassReviewReason = "consistent_with_class_rules" | "violates_class_rules" | "safety" | "privacy" | "other";

export interface ClassModerationTx {
  grant: ClassModerationGrant;
  policy: ClassModerationPolicy;
  list(): Promise<ClassModerationRow[]>;
  get(id: string): Promise<ClassModerationRow | null>;
  /** Update only mutable moderation fields for this existing scoped row. */
  put(row: ClassModerationRow): Promise<void>;
  canApprove(row: ClassModerationRow): Promise<boolean>;
  mediaAvailable?(row: ClassModerationRow): Promise<boolean>;
  isStudent(memberId: string): Promise<boolean>;
  blocks(): Promise<{ blockerId: string; blockedId: string }[]>;
  setBlock(blockerId: string, blockedId: string, blocked: boolean): Promise<void>;
  audit(entry: ClassModerationAudit): Promise<void>;
  pruneAudit(before: string, preserveItemIds: readonly string[]): Promise<void>;
  /** Scoped object deletion is idempotent. Throws on partial failure so IDs remain retryable. */
  deleteDerivatives(itemId: string, media: ClassModerationMedia | null, ids: readonly string[]): Promise<void>;
}

export interface ClassModerationDeps {
  now(): Date;
  scanner?: FirstPartyClassScanner;
  /** Resolve current grants server-side. Serialize concurrent updates and commit writes and audit together. */
  withClass<T>(accountId: string, classId: string, run: (tx: ClassModerationTx) => Promise<T>): Promise<T | null>;
}

function feedExpiry(policy: ClassModerationPolicy): number {
  const days = policy.feedDaysAfterTerm ?? 30;
  return Date.parse(policy.termEndsAt) + Math.min(30, Math.max(0, days)) * DAY_MS;
}

function reviewer(grant: ClassModerationGrant): boolean {
  return grant.role === "teacher" || grant.role === "coTeacher";
}

function distinctOpenReports(reports: ClassModerationReport[]): number {
  return new Set(reports.filter((report) => report.reviewedAt === null).map((report) => report.reporterId)).size;
}

export function classContributionVisible(
  row: ClassModerationRow,
  classId: string,
  policy: ClassModerationPolicy,
  now: Date,
  blockedAuthorIds: ReadonlySet<string>,
): boolean {
  return row.classId === classId && row.state === "live" && !row.missingChecks.length && now.getTime() < feedExpiry(policy) &&
    distinctOpenReports(row.reports) < 2 && !blockedAuthorIds.has(row.authorId);
}

async function visible(
  tx: ClassModerationTx,
  row: ClassModerationRow,
  now: Date,
  blocked: ReadonlySet<string>,
): Promise<boolean> {
  if (!classContributionVisible(row, tx.grant.classId, tx.policy, now, blocked)) return false;
  if (row.parentId === null) return true;
  const parent = await scopedItem(tx, row.parentId);
  return parent !== null && parent.parentId === null && classContributionVisible(parent, tx.grant.classId, tx.policy, now, blocked);
}

async function scopedItem(tx: ClassModerationTx, id: string): Promise<ClassModerationRow | null> {
  const row = await tx.get(id);
  return row?.id === id && row.classId === tx.grant.classId ? row : null;
}

async function blockedAuthors(tx: ClassModerationTx): Promise<Set<string>> {
  return new Set((await tx.blocks()).filter(({ blockerId }) => blockerId === tx.grant.memberId).map(({ blockedId }) => blockedId));
}

async function project(tx: ClassModerationTx, row: ClassModerationRow, now: Date) {
  const { id, classId, authorId, parentId, text } = row;
  const voiceExpired = row.media?.kind === "voice" && !(now.getTime() < Date.parse(tx.policy.termEndsAt));
  const media = row.media && !voiceExpired && (await tx.mediaAvailable?.(row)) ? row.media : null;
  return { id, classId, authorId, parentId, text, media, ...(media && row.description ? { description: row.description } : {}) };
}

function writeAudit(
  tx: ClassModerationTx,
  row: ClassModerationRow,
  action: ClassModerationAudit["action"],
  reason: ClassModerationAudit["reason"],
  at: string,
): Promise<void> {
  return tx.audit({ classId: row.classId, itemId: row.id, actorId: tx.grant.memberId, action, reason, at });
}

export function createClassModeration(deps: ClassModerationDeps) {
  // The enclosing handler obtains accountId from the authenticated request, then passes the requested classId.
  function withClass<T>(accountId: string, classId: string, run: (tx: ClassModerationTx) => Promise<T>): Promise<T | null> {
    return deps.withClass(accountId, classId, (tx) => {
      if (tx.grant.accountId !== accountId || tx.grant.classId !== classId) return Promise.resolve(null);
      return run(tx);
    });
  }

  async function list(accountId: string, classId: string, purpose: "feed" | "export", threadId?: string) {
    return await withClass(accountId, classId, async (tx) => {
      if (!tx.grant.canRead || (purpose === "export" && !tx.grant.canExport)) return null;
      const now = deps.now();
      const blocked = await blockedAuthors(tx);
      const rows = [];
      for (const row of await tx.list()) {
        if (threadId !== undefined && row.id !== threadId && row.parentId !== threadId) continue;
        if (await visible(tx, row, now, blocked)) rows.push(await project(tx, row, now));
      }
      return rows;
    });
  }

  return {
    list,
    async preview(accountId: string, classId: string, itemId: string) {
      return await withClass(accountId, classId, async (tx) => {
        if (!tx.grant.canRead) return null;
        const row = await scopedItem(tx, itemId);
        const now = deps.now();
        if (!row || !(await visible(tx, row, now, await blockedAuthors(tx)))) return null;
        return await project(tx, row, now);
      });
    },
    async queue(accountId: string, classId: string) {
      return await withClass(accountId, classId, async (tx) => {
        if (!reviewer(tx.grant)) return null;
        const now = deps.now();
        const rows = (await tx.list()).filter((row) =>
          row.classId === classId && now.getTime() < feedExpiry(tx.policy) && row.state !== "removed" &&
          (row.state === "held" || row.reports.some((report) => report.reviewedAt === null))
        );
        const items = await Promise.all(rows.map(async (row) => ({
          ...(await project(tx, row, now)),
          state: row.state,
          reason: row.reason,
          missingChecks: [...row.missingChecks],
          reports: row.reports.filter((report) => report.reviewedAt === null).map((report) => ({ ...report })),
        })));
        return { items, blocks: await tx.blocks() };
      });
    },
    async report(accountId: string, classId: string, itemId: string, reason: ClassModerationReport["reason"]) {
      return await withClass(accountId, classId, async (tx) => {
        if (!tx.grant.canRead || tx.grant.role !== "student") return null;
        const row = await scopedItem(tx, itemId);
        if (!row) return null;
        if (row.reports.some((report) => report.reporterId === tx.grant.memberId)) return true;
        const now = deps.now();
        if (!(await visible(tx, row, now, await blockedAuthors(tx)))) return null;
        const createdAt = now.toISOString();
        const reports = [...row.reports, { reporterId: tx.grant.memberId, reason, createdAt, reviewedAt: null }];
        const hide = distinctOpenReports(reports) >= 2;
        await tx.put({ ...row, reports, ...(hide ? { state: "held", reason: "reported" } : {}) });
        await writeAudit(tx, row, "report", reason, createdAt);
        return true;
      });
    },
    async block(accountId: string, classId: string, memberId: string, blocked: boolean) {
      return await withClass(accountId, classId, async (tx) => {
        if (!tx.grant.canRead || tx.grant.role !== "student" || tx.grant.memberId === memberId || !(await tx.isStudent(memberId))) {
          return null;
        }
        await tx.setBlock(tx.grant.memberId, memberId, blocked);
        return true;
      });
    },
    async review(accountId: string, classId: string, itemId: string, action: "approve" | "remove", auditReason: ClassReviewReason) {
      return await withClass(accountId, classId, async (tx) => {
        if (!reviewer(tx.grant)) return null;
        const row = await scopedItem(tx, itemId);
        const now = deps.now();
        if (!row || row.state === "removed" || !(now.getTime() < feedExpiry(tx.policy))) return null;
        let missingChecks = row.missingChecks;
        if (action === "approve") {
          if (!(await tx.canApprove(row))) return null;
          const scan = await scanClassModeration(deps.scanner, row);
          missingChecks = scan.missingChecks;
          if (scan.outcome !== "clear") {
            const reason = scan.outcome === "blocked"
              ? "check_rejected"
              : row.reason === "reported"
              ? "reported"
              : missingChecks.length
              ? "check_unavailable"
              : "check_uncertain";
            await tx.put({
              ...row,
              state: scan.outcome === "blocked" ? "removed" : "held",
              reason,
              missingChecks,
            });
            if (scan.outcome === "blocked") await writeAudit(tx, row, "remove", "check_rejected", now.toISOString());
            return null;
          }
        }
        const at = now.toISOString();
        const state = action === "approve" ? "live" : "removed";
        const reason = action === "approve" ? "staff_approved" : "staff_removed";
        const reports = row.reports.map((report) => ({ ...report, reviewedAt: report.reviewedAt ?? at }));
        if (row.state === state && reports.every((report, index) => report.reviewedAt === row.reports[index].reviewedAt)) return true;
        await tx.put({ ...row, state, reason, missingChecks, reports });
        await writeAudit(tx, row, action, auditReason, at);
        return true;
      });
    },
    async deleteOwn(accountId: string, classId: string, itemId: string) {
      return await withClass(accountId, classId, async (tx) => {
        const row = await scopedItem(tx, itemId);
        if (!row || row.authorId !== tx.grant.memberId || row.authorGrantId !== tx.grant.grantId) return null;
        if (row.reason === "author_deleted") return true;
        const now = deps.now();
        const retainReportedUntil = row.reports.length ? new Date(now.getTime() + 30 * DAY_MS).toISOString() : row.retainReportedUntil;
        await tx.put({ ...row, state: "removed", reason: "author_deleted", retainReportedUntil });
        await writeAudit(tx, row, "delete", "author_deleted", now.toISOString());
        return true;
      });
    },
    async retain(accountId: string, classId: string) {
      return await withClass(accountId, classId, async (tx) => {
        if (!tx.grant.canRetain) return null;
        return await applyClassRetention(tx, deps.now());
      });
    },
  };
}

async function applyClassRetention(tx: ClassModerationTx, now: Date) {
  const time = now.getTime();
  const expired = time >= feedExpiry(tx.policy);
  const cutoff = time - Math.max(0, tx.policy.moderationDays ?? 365) * DAY_MS;
  const preserveItemIds: string[] = [];
  const pending: string[] = [];
  let purged = 0;
  for (const row of await tx.list()) {
    if (row.classId !== tx.grant.classId) continue;
    // A malformed hold end is retained until corrected, just like an indefinite hold.
    if (
      (row.hold && (row.hold.until === null || !(time >= Date.parse(row.hold.until)))) ||
      (row.retainReportedUntil && !(time >= Date.parse(row.retainReportedUntil)))
    ) {
      preserveItemIds.push(row.id);
      continue;
    }
    const deleteBody = expired || row.state === "removed";
    const deleteMedia = deleteBody || (row.media?.kind === "voice" && time >= Date.parse(tx.policy.termEndsAt));
    const reports = row.reports.filter((report) => !(Date.parse(report.createdAt) < cutoff));
    const hasMedia = row.media !== null || row.derivativeIds.length > 0;
    const clearMedia = deleteMedia && hasMedia;
    if (clearMedia) {
      try {
        await tx.deleteDerivatives(row.id, row.media, row.derivativeIds);
        purged += 1;
      } catch {
        pending.push(row.id);
        continue;
      }
    }
    if (
      clearMedia || (deleteBody && (row.text !== null || row.description != null || row.state !== "removed")) ||
      reports.length !== row.reports.length
    ) {
      await tx.put({
        ...row,
        text: deleteBody ? null : row.text,
        ...(deleteBody ? { description: null } : {}),
        state: deleteBody ? "removed" : row.state,
        reason: expired && row.state !== "removed" ? "retention_expired" : row.reason,
        media: clearMedia ? null : row.media,
        derivativeIds: clearMedia ? [] : row.derivativeIds,
        reports,
      });
    }
  }
  if (Number.isFinite(cutoff)) await tx.pruneAudit(new Date(cutoff).toISOString(), preserveItemIds);
  return { purged, pending };
}
