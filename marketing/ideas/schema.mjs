// A small JSON Schema checker for the subset the contracts in marketing/contracts use
// (type, required, enum, const, properties, items, additionalProperties, $ref, min/max).
// No dependency; enough to verify what this package writes matches its contracts.

import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR } from "./config.mjs";

const CONTRACTS = path.join(MARKETING_DIR, "contracts");
const cache = new Map();

export function loadContract(name) {
  if (!cache.has(name)) cache.set(name, JSON.parse(fs.readFileSync(path.join(CONTRACTS, name), "utf8")));
  return cache.get(name);
}

function typeOf(v) {
  if (v === null) return "null";
  if (Array.isArray(v)) return "array";
  if (Number.isInteger(v)) return "integer";
  return typeof v;
}

function typeMatches(v, t) {
  const actual = typeOf(v);
  return t === actual || (t === "number" && actual === "integer");
}

export function check(schema, value, where = "$", errors = []) {
  if (schema.$ref) return check(loadContract(schema.$ref), value, where, errors);
  if (schema.type) {
    const types = [].concat(schema.type);
    if (!types.some((t) => typeMatches(value, t))) {
      errors.push(`${where}: expected ${types.join("|")}, got ${typeOf(value)}`);
      return errors;
    }
  }
  if ("const" in schema && value !== schema.const) errors.push(`${where}: expected ${JSON.stringify(schema.const)}`);
  if (schema.enum && !schema.enum.includes(value)) errors.push(`${where}: ${JSON.stringify(value)} not in enum`);
  if (typeof value === "number") {
    if (schema.minimum != null && value < schema.minimum) errors.push(`${where}: below minimum`);
    if (schema.maximum != null && value > schema.maximum) errors.push(`${where}: above maximum`);
  }
  if (Array.isArray(value)) {
    if (schema.minItems != null && value.length < schema.minItems) errors.push(`${where}: fewer than ${schema.minItems} items`);
    if (schema.maxItems != null && value.length > schema.maxItems) errors.push(`${where}: more than ${schema.maxItems} items`);
    if (schema.items) value.forEach((v, i) => check(schema.items, v, `${where}[${i}]`, errors));
  }
  if (value && typeof value === "object" && !Array.isArray(value)) {
    for (const k of schema.required ?? []) if (!(k in value)) errors.push(`${where}: missing ${k}`);
    for (const [k, v] of Object.entries(value)) {
      if (schema.properties?.[k]) check(schema.properties[k], v, `${where}.${k}`, errors);
      else if (schema.additionalProperties && typeof schema.additionalProperties === "object") check(schema.additionalProperties, v, `${where}.${k}`, errors);
    }
  }
  return errors;
}

export function validateAgainst(contractName, value) {
  return check(loadContract(contractName), value);
}
