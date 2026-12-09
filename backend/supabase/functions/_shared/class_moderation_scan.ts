export type ClassModerationMedia = { kind: "photo" | "video" | "voice"; id: string };
export type ClassModerationOutcome = "clear" | "uncertain" | "blocked";
export type ClassModerationCheck = "text" | "photo" | "video" | "speech";

export interface ClassModerationInput {
  classId: string;
  text?: string | null;
  media?: ClassModerationMedia | null;
}

/** Supply only school-side checks. Media IDs refer to private, scoped objects. */
export interface FirstPartyClassScanner {
  checkText?(classId: string, text: string): Promise<ClassModerationOutcome>;
  checkPhoto?(classId: string, mediaId: string): Promise<ClassModerationOutcome>;
  checkVideo?(classId: string, mediaId: string): Promise<ClassModerationOutcome>;
  /** Clear means the extracted transcript passed or the extractor confirmed there is no speech. */
  checkSpeech?(classId: string, mediaId: string): Promise<ClassModerationOutcome>;
}

export interface ClassModerationScan {
  outcome: ClassModerationOutcome;
  missingChecks: ClassModerationCheck[];
}

export async function scanClassModeration(
  scanner: FirstPartyClassScanner | undefined,
  { classId, text, media }: ClassModerationInput,
): Promise<ClassModerationScan> {
  const checks: Array<[ClassModerationCheck, () => Promise<ClassModerationOutcome> | undefined]> = [];
  if (text?.trim()) checks.push(["text", () => scanner?.checkText?.(classId, text)]);
  if (media?.kind === "photo") checks.push(["photo", () => scanner?.checkPhoto?.(classId, media.id)]);
  if (media?.kind === "video") checks.push(["video", () => scanner?.checkVideo?.(classId, media.id)]);
  if (media?.kind === "video" || media?.kind === "voice") {
    checks.push(["speech", () => scanner?.checkSpeech?.(classId, media.id)]);
  }

  const results = await Promise.all(checks.map(async ([check, run]) => {
    try {
      return { check, result: await run() };
    } catch {
      return { check, result: undefined };
    }
  }));
  const missingChecks: ClassModerationCheck[] = [];
  let outcome: ClassModerationOutcome = "clear";
  for (const { check, result } of results) {
    if (result === "blocked") outcome = "blocked";
    else if (result === "uncertain") outcome = outcome === "blocked" ? outcome : "uncertain";
    else if (result !== "clear") missingChecks.push(check);
  }
  if (outcome === "clear" && missingChecks.length) outcome = "uncertain";
  return { outcome, missingChecks };
}

export function classModerationDecision(mode: "direct" | "approval", scan: ClassModerationScan): {
  state: "live" | "held" | "removed";
  reason: "cleared" | "approval_required" | "check_uncertain" | "check_unavailable" | "check_rejected";
  missingChecks: ClassModerationCheck[];
} {
  const { outcome, missingChecks } = scan;
  if (outcome === "blocked") return { state: "removed", reason: "check_rejected", missingChecks };
  if (missingChecks.length) return { state: "held", reason: "check_unavailable", missingChecks };
  if (outcome === "uncertain") return { state: "held", reason: "check_uncertain", missingChecks };
  if (mode === "approval") return { state: "held", reason: "approval_required", missingChecks };
  return { state: "live", reason: "cleared", missingChecks };
}
