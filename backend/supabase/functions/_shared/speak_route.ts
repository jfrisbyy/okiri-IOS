// speak_route.ts — which recogniser writes a speaking activity's transcript (pass 3 and the owner's simplification of
// 8 December 2026: "it literally just needs to be written to a transcript, and then an llm follows that transcript and
// identifies the gap or the part that is spoken in native language"). Pure.
//
// ONE path: speech → transcript → the LLM span detector finds the native-language parts and the gaps. The only thing
// that varies by language is which recogniser writes the transcript, and whether live (CONFIG.speak.routing.recognisers):
//   • liveTagged — live with per-word language tags. Live bridges only when the learner's own language is liveTagged too
//     (the recogniser code-switches between the pair); any other pair runs as liveTarget.
//   • liveTarget — live, target language only: no live bridges; the native spans come from the transcript as it grows.
//   • chunked    — Okiri's speech worker, chunk by chunk during the session (speak-transcribe): no live bridges.
// Kiri calls and scenarios use ElevenLabs Agents where it accepts the language, else the own pipeline where Okiri's
// speech worker serves the language (chunked).
// Anything else is "unavailable": the feature is off for that language.
// The phone resolves the same way (Services/SpeakRouting.swift) from the table speak-route serves; the shared fixture
// tests/fixtures/speak/routing_v1.json pins both sides to the same answers.

import { CONFIG } from "./config.ts";
import type { SpeakActivity, SpeakRecogniser, SpeakRoute, SpeakTier } from "./speak_contract.ts";

export interface RoutingTable {
  version: number;
  agentLanguages: string[];
  recognisers: Record<string, SpeakTier>;
}

export interface RouteDecision {
  route: SpeakRoute;
  recogniser: SpeakRecogniser;
  liveBridges: boolean;
}

const UNAVAILABLE: RouteDecision = { route: "unavailable", recogniser: "none", liveBridges: false };

/** The table the server serves (a copy, so a caller cannot mutate the config). */
export function routingTable(cfg: { speak: { routing: RoutingTable } } = CONFIG): RoutingTable {
  const r = cfg.speak.routing;
  return { version: r.version, agentLanguages: [...r.agentLanguages], recognisers: { ...r.recognisers } };
}

/** "fr-FR", "fr_CA", " FR " → "fr". */
export function baseLanguage(code: string): string {
  return code.trim().toLowerCase().split(/[-_]/)[0] ?? "";
}

/** The tier that writes a language's transcript, or null when nothing does. */
export function tierFor(language: string, table: RoutingTable): SpeakTier | null {
  const lang = baseLanguage(language);
  for (const [code, tier] of Object.entries(table.recognisers)) if (baseLanguage(code) === lang) return tier;
  return null;
}

/** The languages a tier serves (speak-transcribe serves the chunked ones). */
export function languagesInTier(tier: SpeakTier, table: RoutingTable = routingTable()): string[] {
  return Object.entries(table.recognisers).filter(([, t]) => t === tier).map(([code]) => code);
}

export function resolveRoute(language: string, nativeLanguage: string, activity: SpeakActivity, table: RoutingTable): RouteDecision {
  const lang = baseLanguage(language);
  const tier = tierFor(lang, table);
  if (activity === "kiriCall" || activity === "scenario") {
    if (table.agentLanguages.some((c) => baseLanguage(c) === lang)) return { route: "elevenLabsAgent", recogniser: "agent", liveBridges: false };
    // Outside the agent platform a call runs on Okiri's own speech worker, i.e. where it serves the language (chunked).
    return tier === "chunked" ? { route: "ownPipeline", recogniser: "chunked", liveBridges: false } : UNAVAILABLE;
  }
  if (!tier) return UNAVAILABLE;
  if (tier === "liveTagged") {
    // Per-word tags are a hint for the bridges; they exist only when the recogniser code-switches between the pair.
    const pair = tierFor(nativeLanguage, table) === "liveTagged";
    if (pair) return { route: "ownPipeline", recogniser: "liveTagged", liveBridges: true };
    return { route: "ownPipeline", recogniser: "liveTarget", liveBridges: false };
  }
  return { route: "ownPipeline", recogniser: tier, liveBridges: false };
}

/** The speak-route answer: the table and the two speaking modes' rules. */
export function routeConfigBody(cfg: { speak: { contractVersion: number; routing: RoutingTable; modes: unknown } } = CONFIG): unknown {
  return { v: cfg.speak.contractVersion, table: routingTable(cfg), modes: cfg.speak.modes };
}
