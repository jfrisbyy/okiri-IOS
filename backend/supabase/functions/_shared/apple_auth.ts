// apple_auth.ts — Sign in with Apple token revocation at account deletion (App Store 5.1.1(v); kit §5.4 step 2).
//
// Pure: WebCrypto and an injected fetch only (no Deno or npm imports), so the unit tests import it.
//
// Flow: the app sends a fresh authorization code from the Apple sheet; the server exchanges it at
// /auth/token for a refresh token, then revokes that token at /auth/revoke. Both calls authenticate with a
// client secret: an ES256 JWT signed with the Sign in with Apple key (.p8), whose claims are
//   header  { alg: "ES256", kid: APPLE_KEY_ID }
//   payload { iss: APPLE_TEAM_ID, iat, exp, aud: "https://appleid.apple.com", sub: APPLE_CLIENT_ID }.
// The four secrets are read by NAME from the Edge Function environment and are never committed. Until the
// owner adds them, every call answers "not_configured" and deletion goes ahead without revocation.
// A revocation failure never blocks a deletion (kit §5.4): the outcome is only recorded in the audit row.

import { APP_STORE_CONFIG } from "./config.ts";

export interface AppleAuthDeps {
  /** A secret by name (undefined when unset). */
  secret(name: string): string | undefined;
  fetch: typeof fetch;
  now(): Date;
}

export type AppleRevokeOutcome =
  | "revoked"          // the token was revoked
  | "not_configured"   // the APPLE_* secrets are not set (inert until the owner adds them)
  | "no_code"          // the app sent no authorization code (the learner cancelled the Apple sheet)
  | "bad_key"          // APPLE_PRIVATE_KEY is not a P-256 PKCS#8 key
  | "exchange_failed"  // /auth/token refused the code (expired, used, wrong client)
  | "revoke_failed"    // /auth/revoke refused the token
  | "unreachable";     // a network error or timeout

interface AppleSecrets {
  teamId: string;
  keyId: string;
  privateKey: string;
  clientId: string;
}

/** The four secrets, or null when any is missing. */
export function appleSecrets(deps: Pick<AppleAuthDeps, "secret">): AppleSecrets | null {
  const s = APP_STORE_CONFIG.apple.secrets;
  const teamId = deps.secret(s.teamId)?.trim();
  const keyId = deps.secret(s.keyId)?.trim();
  const privateKey = deps.secret(s.privateKey)?.trim();
  const clientId = deps.secret(s.clientId)?.trim();
  if (!teamId || !keyId || !privateKey || !clientId) return null;
  return { teamId, keyId, privateKey, clientId };
}

function base64url(bytes: Uint8Array): string {
  let bin = "";
  for (const b of bytes) bin += String.fromCharCode(b);
  return btoa(bin).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

function base64urlJson(value: unknown): string {
  return base64url(new TextEncoder().encode(JSON.stringify(value)));
}

/** The DER bytes of a PEM private key. Accepts the .p8 file as pasted, with real or escaped ("\n") newlines. */
export function pemToDer(pem: string): Uint8Array | null {
  const body = pem.replace(/\\n/g, "\n")
    .replace(/-----BEGIN [A-Z ]+-----/g, "")
    .replace(/-----END [A-Z ]+-----/g, "")
    .replace(/\s+/g, "");
  if (!body || !/^[A-Za-z0-9+/]+=*$/.test(body)) return null;
  try {
    const bin = atob(body);
    const out = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
    return out;
  } catch {
    return null;
  }
}

/** The ES256 client secret. Throws when the key cannot be imported. */
export async function appleClientSecret(secrets: AppleSecrets, now: Date): Promise<string> {
  const der = pemToDer(secrets.privateKey);
  if (!der) throw new Error("APPLE_PRIVATE_KEY is not PEM");
  const key = await crypto.subtle.importKey("pkcs8", der as BufferSource, { name: "ECDSA", namedCurve: "P-256" }, false, ["sign"]);
  const iat = Math.floor(now.getTime() / 1000);
  const header = { alg: "ES256", kid: secrets.keyId, typ: "JWT" };
  const payload = {
    iss: secrets.teamId, iat, exp: iat + APP_STORE_CONFIG.apple.clientSecretTtlSeconds,
    aud: APP_STORE_CONFIG.apple.audience, sub: secrets.clientId,
  };
  const signingInput = `${base64urlJson(header)}.${base64urlJson(payload)}`;
  // WebCrypto's ECDSA signature is already the raw r || s (64 bytes) that JWS ES256 wants.
  const sig = new Uint8Array(await crypto.subtle.sign({ name: "ECDSA", hash: "SHA-256" }, key, new TextEncoder().encode(signingInput)));
  return `${signingInput}.${base64url(sig)}`;
}

async function postForm(deps: AppleAuthDeps, url: string, form: Record<string, string>): Promise<Response | null> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), APP_STORE_CONFIG.apple.timeoutMs);
  try {
    return await deps.fetch(url, {
      method: "POST",
      headers: { "content-type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams(form).toString(),
      signal: controller.signal,
    });
  } catch {
    return null;
  } finally {
    clearTimeout(timer);
  }
}

/** Whether an authorization code from the app is plausible (Apple's codes are short printable tokens). */
export function validAuthorizationCode(code: unknown): code is string {
  return typeof code === "string" && code.length > 0 && code.length <= APP_STORE_CONFIG.apple.maxCodeChars &&
    /^[A-Za-z0-9._\-]+$/.test(code);
}

/**
 * Exchanges the authorization code and revokes the resulting token. Never throws: the outcome is recorded in
 * the deletion's audit row and deletion continues whatever it is.
 */
export async function revokeAppleTokens(deps: AppleAuthDeps, code: string | null | undefined): Promise<AppleRevokeOutcome> {
  const secrets = appleSecrets(deps);
  if (!secrets) return "not_configured";
  if (!validAuthorizationCode(code)) return "no_code";
  let clientSecret: string;
  try {
    clientSecret = await appleClientSecret(secrets, deps.now());
  } catch {
    return "bad_key";
  }
  const exchange = await postForm(deps, APP_STORE_CONFIG.apple.tokenUrl, {
    client_id: secrets.clientId, client_secret: clientSecret, code, grant_type: "authorization_code",
  });
  if (!exchange) return "unreachable";
  if (!exchange.ok) return "exchange_failed";
  let tokens: { refresh_token?: unknown; access_token?: unknown };
  try {
    tokens = await exchange.json();
  } catch {
    return "exchange_failed";
  }
  const refresh = typeof tokens.refresh_token === "string" ? tokens.refresh_token : null;
  const access = typeof tokens.access_token === "string" ? tokens.access_token : null;
  const token = refresh ?? access;
  if (!token) return "exchange_failed";
  const revoke = await postForm(deps, APP_STORE_CONFIG.apple.revokeUrl, {
    client_id: secrets.clientId, client_secret: clientSecret, token,
    token_type_hint: refresh ? "refresh_token" : "access_token",
  });
  if (!revoke) return "unreachable";
  return revoke.ok ? "revoked" : "revoke_failed";
}
