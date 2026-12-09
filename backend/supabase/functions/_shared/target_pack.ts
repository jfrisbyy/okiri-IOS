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

const packs: readonly ActiveTargetPack[] = active.targets as unknown as ActiveTargetPack[];
const byCode = new Map(packs.map((pack) => [pack.target.code, pack]));

export function packedFeedLanguages(builtin: Record<string, LanguageConfig>): Record<string, LanguageConfig> {
  const languages = { ...builtin };
  for (const { target } of packs) {
    if (target.capabilities.feed) {
      languages[target.code] = {
        ...target.registration,
        code: target.code,
        allowedVarieties: [target.variety],
      };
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
