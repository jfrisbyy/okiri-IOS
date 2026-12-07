// events_v2_contract.ts — the FROZEN measurement event contract, v2 (FE-0).
//
// The catalogue itself is DATA, in tests/fixtures/events_v2.json (byte-identical
// copy under ios/FluentFrenchIOSTests/Fixtures/): every event name, its required
// and optional properties with a type from a closed grammar, forbidden
// properties (search text) and owner-gated ones. This module types that file and
// checks an event against it (pure). Build plan §4.1 is the reference.
//
// Who builds on it:
//   • FE-2 (device telemetry): the names it emits are a subset of `catalog`, and
//     every event carries `properties.targetLanguage` (common.properties).
//   • FE-3 (events v2): CONFIG.events.catalog and events_validation.ts grow to
//     accept every fixture event. Note the two type shapes the v1 validator does
//     not accept yet: `map<number>` and `map<scalar>` (flat objects, e.g.
//     countsBySource, valueTerms, arms), and the top-level `eventId`.
//   • FE-1 (simulation): reads the same catalogue for its event log.
//
// Language: `targetLanguage` is required on every v2 event (FE-21); dashboards
// split every view by it.

import { CEFR_BANDS } from "./config.ts";

/** Version of the events fixture ("v"). */
export const EVENTS_CONTRACT_VERSION = 2;

/** The closed set of property types. `enum:a|b|c` is the one parameterised form. */
export type PropertyType =
  | "string" | "token" | "id" | "uuid" | "language" | "band"
  | "integer" | "number" | "boolean"
  | "integer[]" | "number[]" | "string[]"
  | "map<number>" | "map<scalar>"
  | `enum:${string}`;

export interface EventSpec {
  /** "v1": kept from the v1 catalogue with its loose properties; "deprecated": superseded. */
  status?: "v1" | "deprecated";
  replacedBy?: string;
  /** True when the event's properties are not specified (v1 events): any valid value is accepted. */
  open?: boolean;
  required?: Record<string, PropertyType>;
  optional?: Record<string, PropertyType>;
  /** Property names that must never appear (search text: query, q, text). */
  forbidden?: string[];
  /** Properties sent only if an owner decision allows them ("*" = the whole event). */
  gated?: Record<string, string>;
  note?: string;
}

export interface EventsContractV2 {
  v: 2;
  types: Record<string, string>;
  common: {
    fields: { required: string[]; optional: string[] };
    properties: { required: Record<string, PropertyType>; optional: Record<string, PropertyType> };
  };
  catalog: Record<string, EventSpec>;
  batch: { events: EventV2[] };
}

/** One v2 event as the app sends it. */
export interface EventV2 {
  eventId: string;
  name: string;
  installId: string;
  sessionId: string;
  clientTs: string;
  properties: Record<string, unknown>;
  appVersion?: string;
  platform?: string;
}

const TOKEN = /^[A-Za-z][A-Za-z0-9_]{0,31}$/;
const ID = /^[A-Za-z0-9:._-]{1,128}$/;
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const LANGUAGE = /^[a-z]{2,3}$/;
/** Longest string property, characters (CONFIG.events.maxPropertyStringChars). */
const MAX_STRING = 512;
const MAX_ARRAY = 50;
const MAX_MAP_KEYS = 16;

function isObject(v: unknown): v is Record<string, unknown> {
  return typeof v === "object" && v !== null && !Array.isArray(v);
}
const scalar = (v: unknown) => typeof v === "string" || typeof v === "boolean" || (typeof v === "number" && Number.isFinite(v));

/** True when `value` has the contract type `type`. */
export function matchesType(type: PropertyType, value: unknown): boolean {
  if (type.startsWith("enum:")) return typeof value === "string" && type.slice(5).split("|").includes(value);
  switch (type) {
    case "string": return typeof value === "string" && value.length <= MAX_STRING;
    case "token": return typeof value === "string" && TOKEN.test(value);
    case "id": return typeof value === "string" && ID.test(value);
    case "uuid": return typeof value === "string" && UUID.test(value);
    case "language": return typeof value === "string" && LANGUAGE.test(value);
    case "band": return typeof value === "string" && (CEFR_BANDS as readonly string[]).includes(value);
    case "integer": return Number.isInteger(value);
    case "number": return typeof value === "number" && Number.isFinite(value);
    case "boolean": return typeof value === "boolean";
    case "integer[]": return Array.isArray(value) && value.length <= MAX_ARRAY && value.every((x) => Number.isInteger(x));
    case "number[]": return Array.isArray(value) && value.length <= MAX_ARRAY && value.every((x) => typeof x === "number" && Number.isFinite(x));
    case "string[]": return Array.isArray(value) && value.length <= MAX_ARRAY && value.every((x) => typeof x === "string" && x.length <= MAX_STRING);
    case "map<number>":
      return isObject(value) && Object.keys(value).length <= MAX_MAP_KEYS &&
        Object.entries(value).every(([k, x]) => TOKEN.test(k) && typeof x === "number" && Number.isFinite(x));
    case "map<scalar>":
      return isObject(value) && Object.keys(value).length <= MAX_MAP_KEYS &&
        Object.entries(value).every(([k, x]) => TOKEN.test(k) && scalar(x));
    default: return false;
  }
}

/** A type string the grammar knows (used to check the catalogue itself). */
export function isKnownType(type: string): boolean {
  if (type.startsWith("enum:")) return type.length > 5 && type.slice(5).split("|").every((x) => TOKEN.test(x));
  return ["string", "token", "id", "uuid", "language", "band", "integer", "number", "boolean",
    "integer[]", "number[]", "string[]", "map<number>", "map<scalar>"].includes(type);
}

/** Every way one event breaks the v2 contract; [] when it conforms. */
export function eventV2Problems(e: unknown, contract: Pick<EventsContractV2, "common" | "catalog">): string[] {
  if (!isObject(e)) return ["event: not an object"];
  const out: string[] = [];
  // Own properties only: a name inherited from Object.prototype ("toString") is never a catalogue entry.
  const own = (o: object, k: string) => Object.prototype.hasOwnProperty.call(o, k);
  for (const f of contract.common.fields.required) if (!own(e, f)) out.push(`${f}: missing`);
  const known = new Set([...contract.common.fields.required, ...contract.common.fields.optional]);
  for (const f of Object.keys(e)) if (!known.has(f)) out.push(`${f}: not a v2 event field`);
  if (typeof e.eventId !== "string" || !UUID.test(e.eventId)) out.push("eventId: not a UUID");
  if (typeof e.installId !== "string" || !UUID.test(e.installId)) out.push("installId: not a UUID");
  if (typeof e.clientTs !== "string" || !Number.isFinite(Date.parse(e.clientTs))) out.push("clientTs: not an ISO date");
  const name = typeof e.name === "string" ? e.name : "";
  const spec = own(contract.catalog, name) ? contract.catalog[name] : undefined;
  if (!spec) return [...out, `name: "${name}" is not in the catalogue`];
  const props = e.properties;
  if (!isObject(props)) return [...out, "properties: not an object"];

  const common = contract.common.properties;
  const required = { ...common.required, ...(spec.required ?? {}) };
  const optional = { ...common.optional, ...(spec.optional ?? {}) };
  for (const [k, t] of Object.entries(required)) {
    if (!own(props, k)) out.push(`properties.${k}: missing`);
    else if (!matchesType(t, props[k])) out.push(`properties.${k}: not ${t}`);
  }
  for (const [k, v] of Object.entries(props)) {
    if (spec.forbidden?.includes(k)) { out.push(`properties.${k}: forbidden`); continue; }
    if (own(required, k)) continue;
    const t = own(optional, k) ? optional[k] : undefined;
    if (t === undefined) {
      if (!spec.open) out.push(`properties.${k}: not allowed on ${name}`);
      continue;
    }
    if (!matchesType(t, v)) out.push(`properties.${k}: not ${t}`);
  }
  return out;
}

/** Problems with the catalogue itself: unknown types, a forbidden name that is also allowed. */
export function catalogProblems(contract: Pick<EventsContractV2, "common" | "catalog">): string[] {
  const out: string[] = [];
  const all = { ...contract.common.properties.required, ...contract.common.properties.optional };
  for (const [k, t] of Object.entries(all)) if (!isKnownType(t)) out.push(`common.${k}: unknown type ${t}`);
  for (const [name, spec] of Object.entries(contract.catalog)) {
    if (!/^[a-z][a-z0-9_]{1,63}$/.test(name)) out.push(`${name}: bad event name`);
    for (const [k, t] of Object.entries({ ...(spec.required ?? {}), ...(spec.optional ?? {}) })) {
      if (!isKnownType(t)) out.push(`${name}.${k}: unknown type ${t}`);
      if (spec.forbidden?.includes(k)) out.push(`${name}.${k}: both allowed and forbidden`);
    }
    if (!spec.open && (spec.required === undefined || spec.optional === undefined)) out.push(`${name}: a closed event lists required and optional`);
    if (spec.replacedBy && !contract.catalog[spec.replacedBy]) out.push(`${name}: replacedBy names no event`);
  }
  return out;
}
