// The `kids` handler against the REAL 0044 functions (PostgresKidsFamilyRepo), on the throwaway Postgres of
// run_kids_family_check.sh. supabase-js's rpc() is replaced by a shim that runs `select public.<fn>(p => $n …)`
// over a direct connection, so the adapter's argument names, JSON shapes and the SQL rules are all exercised.
//
//   deno run --allow-net --allow-env --allow-read backend/tools/pg-check/kids_store_pg_check.ts postgres://…

import postgres from "npm:postgres@3.4.5";
import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { handleKids, importPairingKey } from "../../supabase/functions/kids/handler.ts";
import { PostgresKidsFamilyRepo } from "../../supabase/functions/_shared/kids_store_pg.ts";

const sql = postgres(Deno.args[0], { max: 1, onnotice: () => {} });
const PARENT_A = "a1000000-0000-4000-8000-00000000000a";
const PARENT_B = "b1000000-0000-4000-8000-00000000000b";
await sql`insert into auth.users (id) values (${PARENT_A}), (${PARENT_B}) on conflict do nothing`;
// kids_family_check.sql left its synthetic pack versions behind; start from an empty catalogue.
await sql`delete from kids.pack_pointer`;
await sql`delete from kids.pack_manifests`;
await sql`set role service_role`;

const db = {
  async rpc(fn: string, args: Record<string, unknown>) {
    const names = Object.keys(args);
    // A JSON argument travels as text and is cast to jsonb, as PostgREST does with the request body.
    const isJson = (v: unknown) => v !== null && typeof v === "object";
    const params = names.map((n, i) => `${n} => $${i + 1}${isJson(args[n]) ? "::text::jsonb" : ""}`).join(", ");
    const values = names.map((n) => isJson(args[n]) ? JSON.stringify(args[n]) : args[n]);
    try {
      const rows = await sql.unsafe(`select public.${fn}(${params}) as r`, values as never[]);
      return { data: rows[0].r, error: null };
    } catch (e) {
      return { data: null, error: { message: e instanceof Error ? e.message : String(e) } };
    }
  },
};

const now = Date.now();
const repo = new PostgresKidsFamilyRepo(db as never);
const sessions: Record<string, string> = { "parent-a": PARENT_A, "parent-b": PARENT_B };
const deps = {
  repo,
  verifySession: (t: string) => Promise.resolve(sessions[t] ? { userId: sessions[t], expiresAt: new Date(Date.now() + 3_600_000).toISOString() } : null),
  pairingKey: await importPairingKey("pg-check"),
  isTrusted: (req: Request) => req.headers.get("x-okiri-cron-secret") === "cron",
  now: () => Date.now(),
};
async function call(body: Record<string, unknown>, headers: Record<string, string> = {}) {
  const res = await handleKids(new Request("https://x/", { method: "POST", headers, body: JSON.stringify({ v: 1, ...body }) }), deps);
  return { status: res.status, body: await res.json() };
}
const a = (body: Record<string, unknown>) => call(body, { authorization: "Bearer parent-a" });
const b = (body: Record<string, unknown>) => call(body, { authorization: "Bearer parent-b" });

function entry(id: string, kind: string) {
  return {
    item: {
      id, revision: "cut-1", language: "fr", kind, level: "A1", maturity: "all", flags: {},
      appeal: { little_kids: 0.5, kids: 0.5 }, source: { kind: "first_party", channelId: "okiri" },
      rights: { status: "granted", expiresAt: null, revision: "cut-1" },
      review: { status: "approved", version: "r1", revision: "cut-1", language: "passed", suitability: "passed", human: "passed" },
      withdrawn: false,
    },
    assetRef: `kids/fr/${id}.json`, title: id, attribution: "Okiri",
  };
}
const manifest = {
  schemaVersion: 1, version: 1, publishedAt: now - 60_000, validUntil: now + 14 * 86_400_000,
  rows: [entry("rhyme-1", "rhyme"), entry("news-1", "news"), entry("talk-1", "guided_talk")],
  withdrawnAssetRefs: [], withdrawnItemIds: [],
};

const published = await call({ action: "publish_pack", manifest }, { "x-okiri-cron-secret": "cron" });
assertEquals(published.status, 200, JSON.stringify(published.body));
const created = await a({ action: "create_profile", nickname: "Maple", avatar: "fox", band: "7-9", language: "fr", noticeVersion: 1 });
assertEquals(created.status, 200, JSON.stringify(created.body));
const profileId = created.body.profile.id;
assertEquals((await a({ action: "create_profile", nickname: "A".repeat(25), avatar: "fox", band: "7-9", language: "fr", noticeVersion: 1 })).status, 400);
assertEquals((await a({ action: "list_profiles" })).body.profiles.length, 1);
assertEquals((await b({ action: "get_controls", profileId })).status, 403);
const upd = await a({ action: "update_profile", profileId, nickname: "Ash" });
assertEquals(upd.body.profile.nickname, "Ash");

const controls = await a({ action: "get_controls", profileId });
assertEquals(controls.status, 200, JSON.stringify(controls.body));
assertEquals(controls.body.snapshot.settings.dailyMinutes, 20);
const code = (await a({ action: "create_pairing_code" })).body.code;
const claim = await call({ action: "claim_pairing_code", code });
assertEquals(claim.status, 200, JSON.stringify(claim.body));
assertEquals((await call({ action: "claim_pairing_code", code })).status, 403);
const dev = (body: Record<string, unknown>) => call(body, { "x-kids-device": claim.body.deviceToken });
const items = async () => ((await dev({ action: "device_sync", profileId })).body.pack.items as { id: string }[]).map((i) => i.id).sort();
assertEquals(await items(), ["rhyme-1"]);
const set = await a({
  action: "set_controls", profileId, expectedVersion: 0, authorityVersion: controls.body.authorityVersion,
  changes: { news: true, guidedTalk: true, quietHours: { startMinute: 1200, endMinute: 420 }, blockedItems: ["talk-1"] },
});
assertEquals(set.status, 200, JSON.stringify(set.body));
assertEquals((await a({ action: "get_controls", profileId })).body.snapshot, set.body.snapshot, "the controls round-trip");
assertEquals(await items(), ["news-1", "rhyme-1"]);
assertEquals((await a({
  action: "set_controls", profileId, expectedVersion: 0, authorityVersion: controls.body.authorityVersion, changes: { news: false },
})).status, 409);

const today = new Date().toISOString().slice(0, 10);
assertEquals((await dev({ action: "device_progress", profileId, days: [{ day: today, minutes: 7, wordsProven: 2 }] })).status, 200);
assertEquals((await dev({ action: "device_progress", profileId, days: [{ day: today, minutes: 7, transcript: "x" }] })).status, 400);
const summary = await a({ action: "get_summary", profileId });
assertEquals([summary.body.summary.minutesToday, summary.body.summary.wordsProven], [7, 2], JSON.stringify(summary.body));
assertEquals((await a({ action: "list_devices" })).body.devices.length, 1);

const del = await a({ action: "delete_profile", profileId });
assertEquals([del.status, del.body.status], [200, "deleted"], JSON.stringify(del.body));
assertEquals((await a({ action: "list_profiles" })).body.profiles, []);
const left = await sql`select (select count(*) from kids.child_profiles)::int as p, (select count(*) from kids.daily_progress)::int as d,
  (select count(*) from kids.parent_controls)::int as c, (select count(*) from kids.consent_records)::int as r`;
assertEquals(left[0], { p: 0, d: 0, c: 0, r: 0 });
assertEquals((await a({ action: "delete_family" })).status, 200);
assertEquals((await dev({ action: "device_profiles" })).status, 401);
assert((await sql`select count(*)::int as n from kids.families where user_id = ${PARENT_A}`)[0].n === 0, "A's family is gone");
assert((await sql`select count(*)::int as n from kids.families where user_id = ${PARENT_B}`)[0].n === 1, "B's family is untouched");
await sql.end();
console.log("kids_store_pg_check: the handler works against the 0044 functions");
