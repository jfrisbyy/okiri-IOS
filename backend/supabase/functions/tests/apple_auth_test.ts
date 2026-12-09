// Sign in with Apple token revocation (AS-1a; _shared/apple_auth.ts). No network: a fake fetch plays Apple.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { APP_STORE_CONFIG } from "../_shared/config.ts";
import { appleClientSecret, appleSecrets, pemToDer, revokeAppleTokens, validAuthorizationCode } from "../_shared/apple_auth.ts";
import type { AppleAuthDeps } from "../_shared/apple_auth.ts";

function b64(bytes: Uint8Array): string {
  let bin = "";
  for (const b of bytes) bin += String.fromCharCode(b);
  return btoa(bin);
}

function b64urlDecode(s: string): Uint8Array {
  const pad = s.replace(/-/g, "+").replace(/_/g, "/") + "===".slice((s.length + 3) % 4);
  const bin = atob(pad);
  return Uint8Array.from(bin, (c) => c.charCodeAt(0));
}

/** A throwaway P-256 key, as the owner's .p8 file would hold it (escaped newlines, as pasted into a secret). */
async function testKey(): Promise<{ pem: string; publicKey: CryptoKey }> {
  const pair = await crypto.subtle.generateKey({ name: "ECDSA", namedCurve: "P-256" }, true, ["sign", "verify"]) as CryptoKeyPair;
  const pkcs8 = new Uint8Array(await crypto.subtle.exportKey("pkcs8", pair.privateKey));
  const body = b64(pkcs8).match(/.{1,64}/g)!.join("\\n");
  return { pem: `-----BEGIN PRIVATE KEY-----\\n${body}\\n-----END PRIVATE KEY-----`, publicKey: pair.publicKey };
}

const NOW = new Date("2026-12-08T12:00:00Z");

function deps(secrets: Record<string, string>, responder: (url: string, body: URLSearchParams) => Response | null, log: string[] = []): AppleAuthDeps {
  return {
    secret: (n) => secrets[n],
    now: () => NOW,
    fetch: (input, init) => {
      const url = String(input);
      const body = new URLSearchParams(String(init?.body ?? ""));
      log.push(`${url} ${body.get("grant_type") ?? body.get("token_type_hint")}`);
      const res = responder(url, body);
      return res ? Promise.resolve(res) : Promise.reject(new Error("offline"));
    },
  };
}

async function secrets(): Promise<{ s: Record<string, string>; publicKey: CryptoKey }> {
  const { pem, publicKey } = await testKey();
  const n = APP_STORE_CONFIG.apple.secrets;
  return { s: { [n.teamId]: "TEAM123456", [n.keyId]: "KEY1234567", [n.privateKey]: pem, [n.clientId]: "app.okiri.test" }, publicKey };
}

Deno.test("apple: inert until all four secrets are set; no code means no call", async () => {
  const log: string[] = [];
  assertEquals(await revokeAppleTokens(deps({}, () => new Response("{}"), log), "code"), "not_configured");
  const { s } = await secrets();
  assertEquals(appleSecrets({ secret: (n) => s[n] })?.teamId, "TEAM123456");
  assertEquals(await revokeAppleTokens(deps(s, () => new Response("{}"), log), null), "no_code");
  assertEquals(await revokeAppleTokens(deps(s, () => new Response("{}"), log), "bad code with spaces"), "no_code");
  assertEquals(log.length, 0);
  assert(validAuthorizationCode("c1a2b3.0.abcd.XYZ-_"));
  assert(!validAuthorizationCode(""));
  assert(!validAuthorizationCode("x".repeat(APP_STORE_CONFIG.apple.maxCodeChars + 1)));
});

Deno.test("apple: the client secret is an ES256 JWT Apple can verify", async () => {
  const { s, publicKey } = await secrets();
  const n = APP_STORE_CONFIG.apple.secrets;
  const jwt = await appleClientSecret({ teamId: s[n.teamId], keyId: s[n.keyId], privateKey: s[n.privateKey], clientId: s[n.clientId] }, NOW);
  const [h, p, sig] = jwt.split(".");
  const header = JSON.parse(new TextDecoder().decode(b64urlDecode(h)));
  const payload = JSON.parse(new TextDecoder().decode(b64urlDecode(p)));
  assertEquals(header, { alg: "ES256", kid: "KEY1234567", typ: "JWT" });
  assertEquals(payload.iss, "TEAM123456");
  assertEquals(payload.sub, "app.okiri.test");
  assertEquals(payload.aud, "https://appleid.apple.com");
  assertEquals(payload.exp - payload.iat, APP_STORE_CONFIG.apple.clientSecretTtlSeconds);
  assertEquals(b64urlDecode(sig).length, 64, "raw r || s, as JWS wants");
  const ok = await crypto.subtle.verify({ name: "ECDSA", hash: "SHA-256" }, publicKey, b64urlDecode(sig) as BufferSource, new TextEncoder().encode(`${h}.${p}`));
  assert(ok, "the signature verifies with the public key");
});

Deno.test("apple: exchange then revoke the refresh token", async () => {
  const { s } = await secrets();
  const log: string[] = [];
  const seen: URLSearchParams[] = [];
  const outcome = await revokeAppleTokens(deps(s, (url, body) => {
    seen.push(body);
    if (url === APP_STORE_CONFIG.apple.tokenUrl) return new Response(JSON.stringify({ refresh_token: "r-1", access_token: "a-1" }));
    if (url === APP_STORE_CONFIG.apple.revokeUrl) return new Response("", { status: 200 });
    return new Response("", { status: 404 });
  }, log), "auth.code-1");
  assertEquals(outcome, "revoked");
  assertEquals(log, [`${APP_STORE_CONFIG.apple.tokenUrl} authorization_code`, `${APP_STORE_CONFIG.apple.revokeUrl} refresh_token`]);
  assertEquals(seen[0].get("code"), "auth.code-1");
  assertEquals(seen[0].get("client_id"), "app.okiri.test");
  assertEquals(seen[1].get("token"), "r-1");
  assert((seen[1].get("client_secret") ?? "").split(".").length === 3);
});

Deno.test("apple: failures are reported, never thrown", async () => {
  const { s } = await secrets();
  assertEquals(await revokeAppleTokens(deps(s, () => new Response("{}", { status: 400 })), "c"), "exchange_failed");
  assertEquals(await revokeAppleTokens(deps(s, () => new Response("{}")), "c"), "exchange_failed", "no token in the answer");
  assertEquals(await revokeAppleTokens(deps(s, (url) => url.endsWith("/token")
    ? new Response(JSON.stringify({ access_token: "a" })) : new Response("", { status: 400 })), "c"), "revoke_failed");
  assertEquals(await revokeAppleTokens(deps(s, () => null), "c"), "unreachable");
  const bad = { ...s, [APP_STORE_CONFIG.apple.secrets.privateKey]: "-----BEGIN PRIVATE KEY-----\nAAAA\n-----END PRIVATE KEY-----" };
  assertEquals(await revokeAppleTokens(deps(bad, () => new Response("{}")), "c"), "bad_key");
  assertEquals(pemToDer("not base64 !!"), null);
});
