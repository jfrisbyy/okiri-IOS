import type {
  ClassExportAttachment,
  ClassExportBinding,
  ClassExportDiscussionRow,
  ClassExportJob,
  ClassExportPorts,
  ClassExportSnapshot,
} from "./class_export_types.ts";
import { classExportZip, type ClassExportZipEntry } from "./class_export_zip.ts";

const encoder = new TextEncoder();
const PROGRESS_COLUMNS = [
  "schema_version",
  "class_id",
  "target_language",
  "window_start",
  "window_end",
  "row_kind",
  "student_id",
  "assignment_id",
  "due_at",
  "status",
  "late",
  "completed_at",
  "attempted",
  "attempts",
  "completions",
  "first_attempt_accuracy",
  "mastered",
  "active_seconds",
];

function csvCell(value: string | number | boolean | null): string {
  let cell = value === null ? "" : String(value);
  if (typeof value === "string" && (/^[\t\r\n]/.test(cell) || /^[\s\p{Cc}\p{Cf}]*[=+@-]/u.test(cell))) {
    cell = "'" + cell;
  }
  return /[",\r\n]/.test(cell) ? '"' + cell.replaceAll('"', '""') + '"' : cell;
}

function csvLine(cells: (string | number | boolean | null)[]): Uint8Array {
  return encoder.encode(cells.map(csvCell).join(",") + "\r\n");
}

function inClassAndWindow(
  binding: ClassExportBinding,
  row: ClassExportDiscussionRow,
  timestamp: string,
): boolean {
  const time = Date.parse(timestamp);
  return row.schoolId === binding.schoolId && row.classId === binding.classId && row.targetLanguage === binding.targetLanguage &&
    time >= Date.parse(binding.window.start) && time < Date.parse(binding.window.end);
}

export async function* classExportProgress(
  snapshot: ClassExportSnapshot,
  dataset: ClassExportPorts["dataset"],
): AsyncGenerator<Uint8Array> {
  const { binding } = snapshot;
  yield csvLine(PROGRESS_COLUMNS);
  for await (const { schoolId, window, row } of dataset.progress(snapshot)) {
    if (
      schoolId !== binding.schoolId || row.class_id !== binding.classId || row.target_language !== binding.targetLanguage ||
      Date.parse(window.start) !== Date.parse(binding.window.start) || Date.parse(window.end) !== Date.parse(binding.window.end)
    ) continue;
    if (binding.scope.kind === "student" && binding.scope.studentId !== row.student_id) continue;
    const counts = [row.attempts, row.completions ?? 0, row.active_seconds];
    if (!counts.every((count) => Number.isSafeInteger(count) && count >= 0)) throw new Error("invalid class progress counts");
    if (row.first_attempt_accuracy !== null && !Number.isFinite(row.first_attempt_accuracy)) {
      throw new Error("invalid first-attempt accuracy");
    }
    yield csvLine([
      binding.schemaVersion,
      binding.classId,
      binding.targetLanguage,
      binding.window.start,
      binding.window.end,
      row.row_kind,
      row.student_id,
      row.assignment_id,
      row.due_at,
      row.status,
      row.late,
      row.completed_at,
      row.attempted,
      row.attempts,
      row.completions,
      row.first_attempt_accuracy,
      row.mastered,
      row.active_seconds,
    ]);
  }
}

function availableAttachments(row: ClassExportDiscussionRow): ClassExportAttachment[] {
  if (row.status !== "live") return [];
  return row.attachments.filter((attachment) =>
    attachment.status === "available" && /^[a-zA-Z0-9_-]{1,128}$/.test(attachment.id) &&
    /^[a-zA-Z0-9.+-]+\/[a-zA-Z0-9.+-]+$/.test(attachment.mediaType)
  );
}

async function* eligibleDiscussion(
  snapshot: ClassExportSnapshot,
  dataset: ClassExportPorts["dataset"],
): AsyncGenerator<ClassExportDiscussionRow> {
  const { binding } = snapshot;
  for await (const row of dataset.discussion(snapshot)) {
    if (!inClassAndWindow(binding, row, row.createdAt)) continue;
    if (binding.scope.kind === "student" && binding.scope.studentId !== row.authorId) continue;
    if (binding.scope.kind === "incident" && binding.scope.incidentId !== row.incidentId) continue;
    if (!["post", "reply"].includes(row.kind) || !["live", "held", "removed"].includes(row.status)) continue;
    yield row;
  }
}

export function classExportDiscussion(
  job: ClassExportJob,
  snapshot: ClassExportSnapshot,
  dataset: ClassExportPorts["dataset"],
): AsyncGenerator<Uint8Array> {
  const { binding } = snapshot;
  const counts = { posts: 0, replies: 0, attachmentReferences: 0, mediaFiles: 0 };

  async function* discussion(): AsyncGenerator<Uint8Array> {
    for await (const row of eligibleDiscussion(snapshot, dataset)) {
      if (row.kind === "post") counts.posts++;
      else counts.replies++;
      const attachments = availableAttachments(row).map(({ id, mediaType, caption, description }) => ({
        id,
        mediaType,
        caption,
        description,
      }));
      counts.attachmentReferences += attachments.length;
      yield encoder.encode(
        JSON.stringify({
          id: row.id,
          authorId: row.authorId,
          kind: row.kind,
          // Parent IDs can identify records outside a single-student or incident view.
          parentId: binding.scope.kind === "class" && row.kind === "reply" ? row.parentId : null,
          createdAt: new Date(row.createdAt).toISOString(),
          status: row.status,
          body: row.status === "live" ? row.body : null,
          attachments,
          ...(binding.scope.kind === "incident" && row.moderation ? {
            moderation: {
              onHold: row.moderation.onHold,
              reports: row.moderation.reports.map(({ reason, total, reviewed }) => ({ reason, total, reviewed })),
              actions: row.moderation.actions.map(({ action, at }) => ({ action, at })),
            },
          } : {}),
        }) + "\n",
      );
    }
  }

  async function* manifest(): AsyncGenerator<Uint8Array> {
    yield encoder.encode(
      JSON.stringify({
        schemaVersion: binding.schemaVersion,
        exportId: job.id,
        schoolId: binding.schoolId,
        classId: binding.classId,
        targetLanguage: binding.targetLanguage,
        mode: binding.mode,
        scope: binding.scope,
        window: binding.window,
        files: { discussion: "discussion.ndjson", mediaDirectory: binding.mediaGrantId === null ? null : "media/" },
        counts,
      }) + "\n",
    );
  }

  async function* entries(): AsyncGenerator<ClassExportZipEntry> {
    yield { name: "discussion.ndjson", bytes: discussion() };
    if (binding.mediaGrantId !== null) {
      const included = new Set<string>();
      for await (const row of eligibleDiscussion(snapshot, dataset)) {
        for (const attachment of availableAttachments(row)) {
          if (included.has(attachment.id)) continue;
          const bytes = await dataset.media(snapshot, row.id, attachment.id);
          if (bytes === null) continue;
          yield { name: "media/attachment-" + attachment.id, bytes };
          included.add(attachment.id);
          counts.mediaFiles++;
        }
      }
    }
    yield { name: "manifest.json", bytes: manifest() };
  }

  return classExportZip(entries());
}
