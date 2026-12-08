// speak_route.ts — which pipeline runs a speaking activity in a language (pass 3, 8 December 2026). Pure.
//
//   • Kiri calls and scenarios: ElevenLabs Agents for every language it accepts as a conversation language;
//     otherwise Okiri's own pipeline: live where the speech worker is warm for the language, else record, then recap.
//   • The journal always uses the own pipeline (it needs code-switch detection): streaming with live bridges when the
//     recogniser code-switches between the target and the learner's language; the worker (live, else batch) for the
//     languages it serves; streaming without live bridges when only the target is covered.
//   • Anything else is "unavailable": the feature is off for that language.
// The phone resolves the same way (Services/SpeakRouting.swift) from the table speak-route serves; the shared fixture
// tests/fixtures/speak/routing_v1.json pins both sides to the same answers.

import { CONFIG } from "./config.ts";
import type { SpeakActivity, SpeakRecogniser, SpeakRoute } from "./speak_contract.ts";

export interface RoutingTable {
  version: number;
  agentLanguages: string[];
  codeSwitchStreamingLanguages: string[];
  workerLiveLanguages: string[];
  workerBatchLanguages: string[];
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
  return {
    version: r.version,
    agentLanguages: [...r.agentLanguages],
    codeSwitchStreamingLanguages: [...r.codeSwitchStreamingLanguages],
    workerLiveLanguages: [...r.workerLiveLanguages],
    workerBatchLanguages: [...r.workerBatchLanguages],
  };
}

/** "fr-FR", "fr_CA", " FR " → "fr". */
export function baseLanguage(code: string): string {
  return code.trim().toLowerCase().split(/[-_]/)[0] ?? "";
}

export function resolveRoute(language: string, nativeLanguage: string, activity: SpeakActivity, table: RoutingTable): RouteDecision {
  const lang = baseLanguage(language);
  const native = baseLanguage(nativeLanguage);
  const has = (list: string[], code: string) => list.some((c) => baseLanguage(c) === code);
  if (activity === "kiriCall" || activity === "scenario") {
    if (has(table.agentLanguages, lang)) return { route: "elevenLabsAgent", recogniser: "agent", liveBridges: false };
    if (has(table.workerLiveLanguages, lang)) return { route: "ownPipelineLive", recogniser: "workerLive", liveBridges: false };
    if (has(table.workerBatchLanguages, lang)) return { route: "recordThenRecap", recogniser: "workerBatch", liveBridges: false };
    return UNAVAILABLE;
  }
  const streams = has(table.codeSwitchStreamingLanguages, lang);
  if (streams && has(table.codeSwitchStreamingLanguages, native)) {
    return { route: "ownPipelineLive", recogniser: "providerStreaming", liveBridges: true };
  }
  if (has(table.workerLiveLanguages, lang)) return { route: "ownPipelineLive", recogniser: "workerLive", liveBridges: true };
  if (has(table.workerBatchLanguages, lang)) return { route: "recordThenRecap", recogniser: "workerBatch", liveBridges: false };
  if (streams) return { route: "ownPipelineLive", recogniser: "providerStreaming", liveBridges: false };
  return UNAVAILABLE;
}

/** The speak-route answer: the table and the two speaking modes' rules. */
export function routeConfigBody(cfg: { speak: { contractVersion: number; routing: RoutingTable; modes: unknown } } = CONFIG): unknown {
  return { v: cfg.speak.contractVersion, table: routingTable(cfg), modes: cfg.speak.modes };
}
