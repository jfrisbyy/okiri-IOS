import { CEFR_BANDS, type CefrBand, KIDS_CONFIG } from "./config.ts";
import { isLanguageCode } from "./feed_v2_contract.ts";

export const KIDS_MATURITIES = ["all", "7+", "10+", "13+", "16+", "18+"] as const;
export type KidsMaturity = typeof KIDS_MATURITIES[number];

export const KIDS_AUDIENCES = ["little_kids", "kids", "tweens", "teens", "adults"] as const;
export type KidsAudience = typeof KIDS_AUDIENCES[number];

const AGE_BANDS = {
  "4-6": { ceiling: "all", audience: "little_kids" },
  "7-9": { ceiling: "7+", audience: "kids" },
  "10-12": { ceiling: "10+", audience: "tweens" },
  "13-17": { ceiling: "13+", audience: "teens" },
  "18+": { ceiling: "16+", audience: "adults" },
} as const;
export type KidsAgeBand = keyof typeof AGE_BANDS;

// A reviewed rating must account for every recorded flag. Class and district
// flag blocks still apply independently, including to flags with no floor.
const FLAG_MATURITY = {
  violence: { mild: "7+", strong: "16+" },
  romance: { mild: "10+", strong: "13+" },
  sexual: { mild: "18+", strong: "18+" },
  alcohol_drugs: { mild: "16+", strong: "18+" },
  horror: { mild: "13+", strong: "16+" },
  politics: { mild: "all", strong: "all" },
  religion: { mild: "all", strong: "all" },
  profanity: { mild: "13+", strong: "16+" },
  self_harm: { mild: "16+", strong: "18+" },
  gambling: { mild: "16+", strong: "18+" },
  brands_ads: { mild: "16+", strong: "18+" },
  dangerous_stunts: { mild: "13+", strong: "16+" },
} as const satisfies Record<string, Record<"mild" | "strong", KidsMaturity>>;
export type KidsFlag = keyof typeof FLAG_MATURITY;
export const KIDS_FLAGS: readonly KidsFlag[] = Object.keys(FLAG_MATURITY) as KidsFlag[];
export type KidsFlagSeverity = "none" | "mild" | "strong";

export const KIDS_CONTENT_KINDS = ["rhyme", "story", "storybook", "pack", "game", "news", "guided_talk", "video"] as const;
export type KidsContentKind = typeof KIDS_CONTENT_KINDS[number];

type KidsReviewVerdict = "passed" | "pending" | "failed";

/** A reviewed catalogue candidate for one exact language and derived revision. */
export interface KidsCatalogueRow {
  readonly id: string;
  readonly revision: string;
  readonly language: string;
  readonly kind: KidsContentKind;
  readonly level: CefrBand;
  readonly maturity: KidsMaturity;
  readonly flags: Readonly<Partial<Record<KidsFlag, KidsFlagSeverity>>>;
  readonly appeal: Readonly<Partial<Record<KidsAudience, number>>>;
  readonly source: {
    readonly kind: "first_party" | "licensed" | "embed" | "classroom_upload";
    readonly channelId: string;
  };
  readonly rights: {
    readonly status: "granted" | "unclear" | "denied";
    readonly expiresAt: number | null;
    readonly revision: string;
  };
  readonly review: {
    readonly status: "approved" | "pending" | "rejected";
    readonly version: string;
    readonly revision: string;
    readonly language: KidsReviewVerdict;
    readonly suitability: KidsReviewVerdict;
    readonly human: KidsReviewVerdict;
  };
  readonly withdrawn: boolean;
}

const CHANNELS = ["kids_home", "kids_class", "college_class"] as const;
const OPERATIONS = ["feed", "assignment", "discovery", "open", "cached_replay"] as const;

export interface KidsEligibilityScope {
  readonly actorId: string;
  readonly profileId: string;
  readonly workspaceId: string;
  readonly language: string;
  readonly channel: typeof CHANNELS[number];
}

export interface KidsRestrictions {
  readonly maturityCeiling?: KidsMaturity;
  readonly blockedFlags?: readonly KidsFlag[];
  readonly blockedItems?: readonly string[];
  readonly blockedChannels?: readonly string[];
  readonly blockedKinds?: readonly KidsContentKind[];
  readonly allowedItems?: readonly string[];
  readonly allowedChannels?: readonly string[];
  readonly allowlistOnly?: boolean;
}

export type KidsEligibilityPolicy = {
  readonly channel: "kids_home";
  readonly newsEnabled: boolean;
  readonly guidedTalkEnabled: boolean;
  readonly restrictions?: KidsRestrictions;
} | {
  readonly channel: "kids_class" | "college_class";
  readonly gradeCeiling: KidsMaturity;
  readonly mediaEnabled: boolean;
  readonly newsEnabled: boolean;
  readonly discoveryEnabled: boolean;
  readonly classRestrictions: KidsRestrictions;
  readonly districtRestrictions: KidsRestrictions;
};

/** The caller resolves authority, validates versions and leases, and loads policy for this scope. */
export interface KidsEligibilityRequest {
  readonly now: number;
  readonly operation: typeof OPERATIONS[number];
  readonly scope: KidsEligibilityScope;
  readonly ageBand: KidsAgeBand;
  readonly policy: KidsEligibilityPolicy;
}

export type KidsEligibilityReason =
  | "invalid_time"
  | "invalid_content"
  | "withdrawn"
  | "source_not_approved"
  | "rights_unclear"
  | "rights_denied"
  | "rights_revision_mismatch"
  | "rights_expired"
  | "review_pending"
  | "review_rejected"
  | "review_revision_mismatch"
  | "language_review_required"
  | "suitability_review_required"
  | "human_review_required"
  | "invalid_maturity"
  | "invalid_flags"
  | "maturity_flag_conflict"
  | "invalid_appeal"
  | "scope_required"
  | "language_mismatch"
  | "age_band_required"
  | "policy_required"
  | "discovery_disabled"
  | "news_disabled"
  | "guided_talk_disabled"
  | "media_disabled"
  | "maturity_ceiling"
  | "kind_blocked"
  | "flag_blocked"
  | "item_blocked"
  | "channel_blocked"
  | "not_allowlisted"
  | "appeal_below_floor";

export type KidsEligibilityDecision = { allowed: true } | { allowed: false; reason: KidsEligibilityReason };

const ALLOW = { allowed: true } as const;
const APPEAL_FLOOR = KIDS_CONFIG.catalogue.appealFloor;
const deny = (reason: KidsEligibilityReason): KidsEligibilityDecision => ({ allowed: false, reason });
const isText = (value: unknown): value is string => typeof value === "string" && value.trim().length > 0;
const isTime = (value: unknown): value is number => typeof value === "number" && Number.isSafeInteger(value) && value >= 0;
const isRecord = (value: unknown): value is Record<string, unknown> => {
  if (typeof value !== "object" || value === null) return false;
  const prototype = Object.getPrototypeOf(value);
  return prototype === Object.prototype || prototype === null;
};
const isOneOf = <T extends string>(value: unknown, values: readonly T[]): value is T => values.includes(value as T);
const rank = (maturity: KidsMaturity): number => KIDS_MATURITIES.indexOf(maturity);

function ratingDecision(item: KidsCatalogueRow): KidsEligibilityDecision {
  if (!isOneOf(item.maturity, KIDS_MATURITIES)) return deny("invalid_maturity");
  if (!isRecord(item.flags)) return deny("invalid_flags");
  for (const [flag, severity] of Object.entries(item.flags)) {
    if (!isOneOf(flag, KIDS_FLAGS) || !isOneOf(severity, ["none", "mild", "strong"])) return deny("invalid_flags");
    if (severity !== "none" && rank(FLAG_MATURITY[flag][severity]) > rank(item.maturity)) return deny("maturity_flag_conflict");
  }
  if (!isRecord(item.appeal)) return deny("invalid_appeal");
  let sum = 0;
  for (const [audience, weight] of Object.entries(item.appeal)) {
    if (!isOneOf(audience, KIDS_AUDIENCES) || typeof weight !== "number" || !Number.isFinite(weight) || weight < 0 || weight > 1) {
      return deny("invalid_appeal");
    }
    sum += weight;
  }
  return Math.abs(sum - 1) <= 0.01 ? ALLOW : deny("invalid_appeal");
}

function contentApproval(item: KidsCatalogueRow, now: number): KidsEligibilityDecision {
  if (!isTime(now)) return deny("invalid_time");
  if (
    !isRecord(item) || !isText(item.id) || !isText(item.revision) || !isLanguageCode(item.language) ||
    !isOneOf(item.kind, KIDS_CONTENT_KINDS) || !isOneOf(item.level, CEFR_BANDS) || typeof item.withdrawn !== "boolean"
  ) return deny("invalid_content");
  if (item.withdrawn) return deny("withdrawn");
  if (!isRecord(item.source) || !isOneOf(item.source.kind, ["first_party", "licensed"]) || !isText(item.source.channelId)) {
    return deny("source_not_approved");
  }
  if (!isRecord(item.rights)) return deny("rights_unclear");
  if (item.rights.status === "denied") return deny("rights_denied");
  if (item.rights.status !== "granted" || (item.rights.expiresAt !== null && !isTime(item.rights.expiresAt))) {
    return deny("rights_unclear");
  }
  if (item.rights.revision !== item.revision) return deny("rights_revision_mismatch");
  if (item.rights.expiresAt !== null && item.rights.expiresAt <= now) return deny("rights_expired");
  if (!isRecord(item.review)) return deny("review_pending");
  if (item.review.status === "rejected") return deny("review_rejected");
  if (item.review.status !== "approved" || !isText(item.review.version)) return deny("review_pending");
  if (item.review.revision !== item.revision) return deny("review_revision_mismatch");
  if (item.review.language !== "passed") return deny("language_review_required");
  if (item.review.suitability !== "passed") return deny("suitability_review_required");
  if (item.review.human !== "passed") return deny("human_review_required");
  return ratingDecision(item);
}

/** The transferable Kids catalogue is limited to approved, age-rated content through 13+. */
export function evaluateKidsPublication(item: KidsCatalogueRow, now: number): KidsEligibilityDecision {
  const approval = contentApproval(item, now);
  if (!approval.allowed) return approval;
  return rank(item.maturity) <= rank("13+") ? ALLOW : deny("maturity_ceiling");
}

function validList(value: unknown, valid: (entry: unknown) => boolean): boolean {
  return value === undefined || (Array.isArray(value) && value.every(valid));
}

function validRestrictions(value: unknown): value is KidsRestrictions {
  return isRecord(value) && (value.maturityCeiling === undefined || isOneOf(value.maturityCeiling, KIDS_MATURITIES)) &&
    validList(value.blockedFlags, (flag) => isOneOf(flag, KIDS_FLAGS)) && validList(value.blockedItems, isText) &&
    validList(value.blockedChannels, isText) && validList(value.blockedKinds, (kind) => isOneOf(kind, KIDS_CONTENT_KINDS)) &&
    validList(value.allowedItems, isText) && validList(value.allowedChannels, isText) &&
    (value.allowlistOnly === undefined || typeof value.allowlistOnly === "boolean");
}

function explicitlyAllowed(item: KidsCatalogueRow, restrictions: KidsRestrictions): boolean {
  return restrictions.allowedItems?.includes(item.id) === true || restrictions.allowedChannels?.includes(item.source.channelId) === true;
}

function restrictionDecision(item: KidsCatalogueRow, restrictions: KidsRestrictions): KidsEligibilityDecision {
  if (restrictions.maturityCeiling !== undefined && rank(item.maturity) > rank(restrictions.maturityCeiling)) {
    return deny("maturity_ceiling");
  }
  if (restrictions.blockedKinds?.includes(item.kind)) return deny("kind_blocked");
  if (restrictions.blockedFlags?.some((flag) => item.flags[flag] === "mild" || item.flags[flag] === "strong")) return deny("flag_blocked");
  if (restrictions.blockedItems?.includes(item.id)) return deny("item_blocked");
  if (restrictions.blockedChannels?.includes(item.source.channelId)) return deny("channel_blocked");
  if (restrictions.allowlistOnly && !explicitlyAllowed(item, restrictions)) return deny("not_allowlisted");
  return ALLOW;
}

/** Shared gate for a catalogue result, assignment, discovery, direct open and cached replay. */
export function evaluateKidsEligibility(item: KidsCatalogueRow, request: KidsEligibilityRequest): KidsEligibilityDecision {
  const { scope, policy, operation, ageBand, now } = request;
  if (
    !isRecord(scope) || !isOneOf(scope.channel, CHANNELS) || !isText(scope.actorId) || !isText(scope.profileId) ||
    !isText(scope.workspaceId) || !isLanguageCode(scope.language) || !isOneOf(operation, OPERATIONS)
  ) return deny("scope_required");
  if (!Object.hasOwn(AGE_BANDS, ageBand) || (scope.channel === "kids_home" && ageBand === "18+")) return deny("age_band_required");
  if (!isRecord(policy) || policy.channel !== scope.channel || typeof policy.newsEnabled !== "boolean") return deny("policy_required");
  const approval = scope.channel === "college_class" ? contentApproval(item, now) : evaluateKidsPublication(item, now);
  if (!approval.allowed) return approval;
  if (item.language !== scope.language) return deny("language_mismatch");

  const { ceiling, audience } = AGE_BANDS[ageBand];
  if (rank(item.maturity) > rank(ceiling)) return deny("maturity_ceiling");
  if (item.kind === "news" && (!policy.newsEnabled || ageBand === "4-6")) return deny("news_disabled");

  let restrictions: KidsRestrictions[];
  if (policy.channel === "kids_home") {
    if (
      typeof policy.guidedTalkEnabled !== "boolean" ||
      (policy.restrictions !== undefined && !validRestrictions(policy.restrictions))
    ) return deny("policy_required");
    if (item.kind === "guided_talk" && !policy.guidedTalkEnabled) return deny("guided_talk_disabled");
    restrictions = policy.restrictions === undefined ? [] : [policy.restrictions];
  } else {
    if (
      !isOneOf(policy.gradeCeiling, KIDS_MATURITIES) || typeof policy.mediaEnabled !== "boolean" ||
      typeof policy.discoveryEnabled !== "boolean" || !validRestrictions(policy.classRestrictions) ||
      !validRestrictions(policy.districtRestrictions)
    ) return deny("policy_required");
    if (rank(item.maturity) > rank(policy.gradeCeiling)) return deny("maturity_ceiling");
    if (!policy.discoveryEnabled && operation === "discovery") return deny("discovery_disabled");
    if (!policy.mediaEnabled && (item.kind === "video" || item.kind === "news")) return deny("media_disabled");
    restrictions = [policy.districtRestrictions, policy.classRestrictions];
  }
  for (const restriction of restrictions) {
    const decision = restrictionDecision(item, restriction);
    if (!decision.allowed) return decision;
  }

  if (
    (operation === "feed" || operation === "discovery") && (item.appeal[audience] ?? 0) < APPEAL_FLOOR &&
    !restrictions.some((restriction) => explicitlyAllowed(item, restriction))
  ) return deny("appeal_below_floor");
  return ALLOW;
}
