export type ClassModerationMedia = { kind: "photo" | "video" | "voice"; id: string };
export type ClassModerationOutcome = "clear" | "uncertain" | "blocked";
export type ClassModerationCheck = "text" | "photo" | "video" | "speech";

export interface ClassModerationInput {
  classId: string;
  text?: string | null;
  description?: string | null;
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

function requiredChecks({ text, description, media }: ClassModerationInput): [ClassModerationCheck, string][] {
  const checks: [ClassModerationCheck, string][] = [];
  if (text?.trim()) checks.push(["text", text]);
  if (description?.trim() && description !== text) checks.push(["text", description]);
  if (media?.kind === "photo" || media?.kind === "video") checks.push([media.kind, media.id]);
  if (media?.kind === "video" || media?.kind === "voice") checks.push(["speech", media.id]);
  return checks;
}

export function requiredClassModerationChecks(input: ClassModerationInput): ClassModerationCheck[] {
  return [...new Set(requiredChecks(input).map(([check]) => check))];
}

export async function scanClassModeration(
  scanner: FirstPartyClassScanner | undefined,
  input: ClassModerationInput,
): Promise<ClassModerationScan> {
  const { classId } = input;
  const checks = {
    text: (value: string) => scanner?.checkText?.(classId, value),
    photo: (value: string) => scanner?.checkPhoto?.(classId, value),
    video: (value: string) => scanner?.checkVideo?.(classId, value),
    speech: (value: string) => scanner?.checkSpeech?.(classId, value),
  };

  const results = await Promise.all(
    requiredChecks(input).map(async ([check, value]) => {
      try {
        return { check, result: await checks[check](value) };
      } catch {
        return { check, result: undefined };
      }
    }),
  );
  const missingChecks: ClassModerationCheck[] = [];
  let outcome: ClassModerationOutcome = "clear";
  for (const { check, result } of results) {
    if (result === "blocked") outcome = "blocked";
    else if (result === "uncertain") outcome = outcome === "blocked" ? outcome : "uncertain";
    else if (result !== "clear" && !missingChecks.includes(check)) missingChecks.push(check);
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
