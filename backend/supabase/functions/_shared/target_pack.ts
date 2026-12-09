// Generated vocabulary and source refs travel with the active pack artifact.
// These projections feed the existing backend language and starter registries.

import type { CefrBand, LanguageConfig } from "./config.ts";
import active from "./active_target_packs.json" with { type: "json" };

interface ActiveTargetPack {
  target: {
    code: string;
    variety: string;
    registration: Omit<LanguageConfig, "code" | "allowedVarieties">;
    capabilities: { feed: boolean; lessonStarter: boolean };
    refs: { conceptIds: string[] };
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

const packs: readonly ActiveTargetPack[] = active.targets as unknown as ActiveTargetPack[];
const byCode = new Map(packs.map((pack) => [pack.target.code, pack]));
const profiles = (active.targetProfiles as unknown as PackAdmissionProfile[] | undefined) ?? [];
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

/** undefined delegates to legacy plans. null is a declared disabled capability. */
export function packedStarterConcepts(language: string): ActiveTargetPack["concepts"] | null | undefined {
  const pack = byCode.get(language);
  if (!pack) return undefined;
  if (!pack.target.capabilities.lessonStarter) return null;
  const ids = new Set(pack.target.refs.conceptIds);
  return pack.concepts.filter(({ id }) => ids.has(id)).map(({ id, level }) => ({ id, level }));
}
