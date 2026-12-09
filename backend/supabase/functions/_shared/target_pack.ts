// Generated vocabulary and source refs travel with the active pack artifact.
// These projections feed the existing backend language and starter registries.

import type { CefrBand, LanguageConfig } from "./config.ts";
import type { ActiveStarterMediaPack } from "./starter_transforms.ts";
import active from "./active_target_packs.json" with { type: "json" };

export interface ActiveTargetPack extends ActiveStarterMediaPack {
  schemaVersion: number;
  contentVersion: number;
  target: {
    code: string;
    variety: string;
    registration: Omit<LanguageConfig, "code" | "allowedVarieties">;
    capabilities: { feed: boolean; lessonStarter: boolean; placement?: boolean };
    refs: ActiveStarterMediaPack["target"]["refs"] & { conceptIds: string[] };
    admission?: { analyzerID?: string; surfaces?: { placement?: { status: string; evidence: string } } };
  };
  concepts: { id: string; level: CefrBand }[];
}

interface PackAdmissionProfile {
  code: string;
  displayName: string;
  configVersion: string;
  packVersion: string;
  provenance: "reviewed" | "synthetic";
  textLanguageTag: string;
  rightToLeft: boolean;
  analyzerID?: string;
  capabilities: string[];
  surfaces: Record<string, { status: "ready" | "limited" | "blocked" | "unverified"; reason: string }>;
}

const { targets: packs, targetProfiles: profiles = [] } = active as unknown as {
  targets: ActiveTargetPack[];
  targetProfiles?: PackAdmissionProfile[];
};
const byCode = new Map(packs.map((pack) => [pack.target.code, pack]));
const profileByCode = new Map(profiles.map((profile) => [profile.code, profile]));

export function packedFeedLanguages(builtin: Record<string, LanguageConfig>): Record<string, LanguageConfig> {
  const languages = { ...builtin };
  for (const { target } of packs) {
    if (target.capabilities.feed) {
      const registration = {
        ...target.registration,
        targetProfile: profileByCode.get(target.code),
        code: target.code,
        allowedVarieties: [target.variety],
      };
      languages[target.code] = registration;
    } else {
      delete languages[target.code];
    }
  }
  return languages;
}

export function packedStarterName(language: string): string | undefined {
  const target = byCode.get(language)?.target;
  return target?.capabilities.lessonStarter ? target.registration.displayName : undefined;
}

/** Only the current reviewed export can supply starter media at read time. */
export function packedStarterMediaTarget(language: string): ActiveTargetPack | undefined {
  const pack = byCode.get(language);
  return active.schemaVersion === 1 && pack?.schemaVersion === 1 && pack.synthetic === false ? pack : undefined;
}

/** undefined delegates to legacy plans. null is a declared disabled capability. */
export function packedStarterConcepts(language: string): ActiveTargetPack["concepts"] | null | undefined {
  const pack = byCode.get(language);
  if (!pack) return undefined;
  if (!pack.target.capabilities.lessonStarter) return null;
  const ids = new Set(pack.target.refs.conceptIds);
  return pack.concepts.filter(({ id }) => ids.has(id)).map(({ id, level }) => ({ id, level }));
}

/** Capture this pack identity from the installed Foundation file when a quiz opens. */
export interface PlacementPackRef {
  target: string;
  variety: string;
  contentVersion: number;
}

type PlacementPackDenial = "inactive_target" | "variety_mismatch" | "revision_mismatch" | "synthetic_pack" | "placement_unavailable";

export type PlacementPackDecision =
  & { v: 1 }
  & (
    | { eligible: true; pack: PlacementPackRef }
    | { eligible: false; pack: PlacementPackRef; reason: PlacementPackDenial }
    | { eligible: false; pack: null; reason: "invalid_pack_ref" }
  );

/** Sample the authority's active export at grading time, before committing learner credit. */
export function packedPlacementDecision(pack: PlacementPackRef | null | undefined): PlacementPackDecision {
  if (
    !pack || typeof pack.target !== "string" || typeof pack.variety !== "string" ||
    !/^[a-z]{2,3}$/.test(pack.target) || !/^[a-z0-9][a-z0-9_-]{0,63}$/.test(pack.variety) ||
    !Number.isSafeInteger(pack.contentVersion) || pack.contentVersion < 1
  ) {
    return { v: 1, eligible: false, pack: null, reason: "invalid_pack_ref" };
  }

  const identity = { v: 1 as const, pack: { ...pack } };
  const deny = (reason: PlacementPackDenial): PlacementPackDecision => ({
    ...identity,
    eligible: false,
    reason,
  });

  const activePack = byCode.get(pack.target);
  if (active.schemaVersion !== 1 || activePack?.schemaVersion !== 1) return deny("inactive_target");
  if (activePack.target.variety !== pack.variety) return deny("variety_mismatch");
  if (activePack.contentVersion !== pack.contentVersion) return deny("revision_mismatch");
  if (activePack.synthetic !== false) return deny("synthetic_pack");

  const { capabilities, refs, admission } = activePack.target;
  const placement = admission?.surfaces?.placement;
  if (
    capabilities?.placement !== true || !refs?.probeIds?.length || !refs?.conceptIds?.length ||
    placement?.status !== "ready" || typeof placement.evidence !== "string" || !placement.evidence.trim()
  ) {
    return deny("placement_unavailable");
  }
  return { ...identity, eligible: true };
}
