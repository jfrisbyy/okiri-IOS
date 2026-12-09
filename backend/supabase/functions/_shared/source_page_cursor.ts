// A cursor carries a position, while the request supplies its authenticated context.
// No provider page token is sent to the client.
import type { SourcePageRequest } from "./source_page.ts";

export type SourcePagePosition =
  | { kind: "catalogue"; id: string; publishedAt: string | null }
  | { kind: "uploads"; revision: string; offset: number };

const lifetimeMs = 60 * 60 * 1000;
const encoder = new TextEncoder();

export function sourceCursorContext(request: SourcePageRequest, scope: string, viewer: string): string {
  return JSON.stringify([2, request.kind, request.id, request.language, request.level, request.native, request.country, scope, viewer]);
}

export function sourceCursorKey(secret: string): Promise<CryptoKey> {
  return crypto.subtle.digest("SHA-256", encoder.encode(`source-cursor:v2:${secret}`)).then((key) =>
    crypto.subtle.importKey("raw", key, "AES-GCM", false, ["encrypt", "decrypt"])
  );
}

export async function writeSourceCursor(key: CryptoKey, context: string, now: Date, position: SourcePagePosition): Promise<string> {
  const iv = crypto.getRandomValues(new Uint8Array(12));
  const payload = encoder.encode(JSON.stringify({ position, expires: now.getTime() + lifetimeMs }));
  const encrypted = await crypto.subtle.encrypt({ name: "AES-GCM", iv, additionalData: encoder.encode(context) }, key, payload);
  return btoa(String.fromCharCode(...iv, ...new Uint8Array(encrypted))).replaceAll("+", "-").replaceAll("/", "_").replace(/=+$/, "");
}

export async function readSourceCursor(key: CryptoKey, context: string, now: Date, token: string): Promise<SourcePagePosition | null> {
  if (!/^[A-Za-z0-9_-]{38,1000}$/.test(token)) return null;
  try {
    const bytes = Uint8Array.from(atob(token.replaceAll("-", "+").replaceAll("_", "/")), (character) => character.charCodeAt(0));
    const plain = await crypto.subtle.decrypt({ name: "AES-GCM", iv: bytes.slice(0, 12), additionalData: encoder.encode(context) }, key, bytes.slice(12));
    const { position, expires } = JSON.parse(new TextDecoder().decode(plain)) as { position: SourcePagePosition; expires: number };
    return expires > now.getTime() ? position : null;
  } catch {
    return null;
  }
}
