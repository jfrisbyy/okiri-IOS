import assert from "node:assert/strict";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";

function required(name: string): string {
  const value = Deno.env.get(name);
  assert.ok(value, `Missing ${name}`);
  return value;
}

function loopback(name: string, protocols: string[]): string {
  const url = new URL(required(name));
  assert.ok(
    protocols.includes(url.protocol) && url.hostname === "127.0.0.1" &&
      url.port,
    `${name} must address disposable loopback`,
  );
  return url.origin === "null" ? url.href : url.origin;
}

export const baseUrl = loopback("SUPABASE_URL", ["http:"]);
export const dbUrl = loopback("SUPABASE_DB_URL", ["postgres:", "postgresql:"]);
export const anonKey = required("SUPABASE_ANON_KEY");
export const serviceKey = required("SUPABASE_SERVICE_ROLE_KEY");

export function client(key: string, token?: string) {
  return createClient(baseUrl, key, {
    auth: { persistSession: false, autoRefreshToken: false },
    global: token ? { headers: { Authorization: `Bearer ${token}` } } : undefined,
  });
}

async function totp(seed: string): Promise<string> {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  let bits = 0;
  let remainder = 0;
  const bytes: number[] = [];
  for (const character of seed.toUpperCase().replace(/=+$/, "")) {
    const digit = alphabet.indexOf(character);
    assert.ok(digit >= 0);
    remainder = (remainder << 5) | digit;
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      bytes.push((remainder >>> bits) & 255);
    }
  }
  const key = await crypto.subtle.importKey(
    "raw",
    Uint8Array.from(bytes),
    { name: "HMAC", hash: "SHA-1" },
    false,
    ["sign"],
  );
  const counter = new DataView(new ArrayBuffer(8));
  counter.setBigUint64(0, BigInt(Math.floor(Date.now() / 30_000)));
  const mac = new DataView(
    await crypto.subtle.sign("HMAC", key, counter.buffer),
  );
  const offset = mac.getUint8(mac.byteLength - 1) & 15;
  return String((mac.getUint32(offset) & 0x7fffffff) % 1_000_000).padStart(
    6,
    "0",
  );
}

export async function account(staff: boolean) {
  const email = `journey-${crypto.randomUUID()}@example.test`;
  const password = crypto.randomUUID();
  const created = await client(serviceKey).auth.admin.createUser({
    email,
    password,
    email_confirm: true,
  });
  assert.ok(
    created.data.user,
    `GoTrue create-user failed (${created.error?.status})`,
  );
  const actor = client(anonKey);
  const login = await actor.auth.signInWithPassword({ email, password });
  assert.ok(
    login.data.session,
    `GoTrue sign-in failed (${login.error?.status})`,
  );
  const id = login.data.session.user.id;
  const baseToken = login.data.session.access_token;
  if (!staff) return { id, baseToken, token: baseToken };
  const factor = await actor.auth.mfa.enroll({ factorType: "totp" });
  assert.ok(
    factor.data?.type === "totp",
    `GoTrue TOTP enrollment failed (${factor.error?.status})`,
  );
  const verified = await actor.auth.mfa.challengeAndVerify({
    factorId: factor.data.id,
    code: await totp(factor.data.totp.secret),
  });
  assert.ok(
    verified.data?.access_token,
    `GoTrue TOTP verification failed (${verified.error?.status})`,
  );
  return {
    id, baseToken, token: verified.data.access_token,
    browser: { email, password, totp: factor.data.totp.secret },
  };
}
