// Real classroom-join handler, GoTrue, PostgREST and PostgreSQL. Enrollment
// authority is installed only in the disposable database after the absence check.
import assert from "node:assert/strict";
import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { classroomJoinHandler } from "../../supabase/functions/classroom-join/runtime.ts";

const classA = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";
const organization = "10000000-0000-4000-8000-000000000010";

function env(name: string): string {
  const value = Deno.env.get(name);
  assert.ok(value, `Missing ${name}`);
  return value;
}

function loopback(name: string, protocol: string) {
  const url = new URL(env(name));
  assert.ok(
    url.protocol === protocol && url.hostname === "127.0.0.1" && url.port,
    "Expected disposable loopback",
  );
  return url.href;
}

const url = loopback("SUPABASE_URL", "http:");
const auth = { persistSession: false, autoRefreshToken: false };
const admin = createClient(url, env("SUPABASE_SERVICE_ROLE_KEY"), { auth });
const sql = postgres(loopback("SUPABASE_DB_URL", "postgres:"), {
  max: 1,
  onnotice() {},
});

async function totp(seed: string) {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes: number[] = [];
  let rest = 0;
  let bits = 0;
  for (const symbol of seed.toUpperCase().replace(/=+$/, "")) {
    rest = (rest << 5) | alphabet.indexOf(symbol);
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      bytes.push((rest >>> bits) & 255);
    }
  }
  const counter = new DataView(new ArrayBuffer(8));
  counter.setBigUint64(0, BigInt(Math.floor(Date.now() / 30_000)));
  const key = await crypto.subtle.importKey(
    "raw",
    Uint8Array.from(bytes),
    { name: "HMAC", hash: "SHA-1" },
    false,
    ["sign"],
  );
  const mac = await crypto.subtle.sign("HMAC", key, counter.buffer);
  const digest = new DataView(mac);
  const offset = digest.getUint8(digest.byteLength - 1) & 15;
  return String((digest.getUint32(offset) & 0x7fffffff) % 1_000_000).padStart(
    6,
    "0",
  );
}

async function account(mfa: boolean) {
  const email = `synthetic-join-${crypto.randomUUID()}@example.test`;
  const password = crypto.randomUUID();
  const created = await admin.auth.admin.createUser({
    email,
    password,
    email_confirm: true,
  });
  assert.equal(created.error?.code, undefined);
  const client = createClient(url, env("SUPABASE_ANON_KEY"), { auth });
  const signed = await client.auth.signInWithPassword({ email, password });
  assert.ok(signed.data.session, "Synthetic GoTrue sign-in failed");
  if (!mfa) {
    return {
      id: signed.data.session.user.id,
      token: signed.data.session.access_token,
    };
  }
  const enrolled = await client.auth.mfa.enroll({ factorType: "totp" });
  assert.ok(
    enrolled.data?.type === "totp",
    "Synthetic GoTrue TOTP setup failed",
  );
  const verified = await client.auth.mfa.challengeAndVerify({
    factorId: enrolled.data.id,
    code: await totp(enrolled.data.totp.secret),
  });
  assert.ok(
    verified.data?.access_token,
    "Synthetic GoTrue TOTP challenge failed",
  );
  return { id: signed.data.session.user.id, token: verified.data.access_token };
}

const server = Deno.serve(
  { hostname: "127.0.0.1", port: 0, onListen() {} },
  classroomJoinHandler,
);

async function request(
  token: string | null,
  action: string,
  input: unknown,
  status = 200,
) {
  const response = await fetch(
    `http://127.0.0.1:${server.addr.port}/functions/v1/classroom-join`,
    {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        ...(token ? { Authorization: `Bearer ${token}` } : {}),
      },
      body: JSON.stringify({ action, input }),
    },
  );
  const body = await response.json();
  assert.equal(response.headers.get("cache-control"), "private, no-store");
  assert.equal(response.status, status, `${action}: ${body.error ?? "result"}`);
  return body;
}

try {
  const teacher = await account(true);
  const learner = await account(false);
  const [teacherGrant, grantB] = [crypto.randomUUID(), crypto.randomUUID()];
  await sql`insert into school.orgs (id, kind) values (${organization}, 'school')`;
  for (const id of [classA, classB]) {
    await sql`insert into public.classrooms
      (id, organization_id, name, target_language, target_level, grade, lifecycle_state,
       lifecycle_effective_at, term_starts_at, term_ends_at)
    values (${id}, ${organization}, 'Synthetic French', 'fr', 'A2', 'higher_ed', 'active',
       now() - interval '1 hour', now() - interval '2 hours', now() + interval '1 day')`;
  }
  await sql`insert into school.class_memberships (id, class_id, actor_id, role, age_band)
    values (${teacherGrant}, ${classA}, ${teacher.id}, 'teacher', null),
           (${grantB}, ${classB}, ${learner.id}, 'student', '18_plus')`;

  const issuance = {
    classId: classA,
    staffGrantId: teacherGrant,
    intendedLearnerId: learner.id,
    expiresAt: new Date(Date.now() + 60 * 60 * 1000).toISOString(),
  };
  assert.deepEqual(await request(null, "issueJoinCode", issuance, 401), {
    error: "unauthenticated",
  });
  assert.deepEqual(
    await request(learner.token, "issueJoinCode", issuance, 403),
    { error: "forbidden" },
  );
  const { result: issued } = await request(
    teacher.token,
    "issueJoinCode",
    issuance,
  );
  assert.equal(issued.outcome, "issued");
  assert.match(issued.code, /^[0-9a-f]{64}$/);
  const claim = {
    classId: classA,
    code: issued.code,
    operationId: crypto.randomUUID(),
  };

  assert.deepEqual(await request(learner.token, "redeemJoinCode", claim), {
    result: { outcome: "authority_unavailable" },
  });
  assert.equal(
    (await sql`select count(*) from school.class_memberships where class_id=${classA} and actor_id=${learner.id}`)[
      0
    ].count,
    "0",
  );
  console.log(
    "signed-in HTTP withheld enrollment without authority; no A grant",
  );

  await sql.unsafe(
    await Deno.readTextFile(
      new URL("../pg-check/classroom_join_fixture.sql", import.meta.url),
    ),
  );
  const responses = await Promise.all([
    request(learner.token, "redeemJoinCode", claim),
    request(learner.token, "redeemJoinCode", claim),
  ]);
  const enrolled = responses.find((response) =>
    response.result.outcome === "enrolled"
  )?.result;
  assert.ok(enrolled, "One concurrent claim must enroll");
  assert.deepEqual(
    responses.find((response) => response.result.outcome === "replayed")
      ?.result,
    { ...enrolled, outcome: "replayed" },
  );
  assert.equal(enrolled.classId, classA);
  assert.equal(
    (await sql`select count(*) from school.class_memberships where class_id=${classA} and actor_id=${learner.id}`)[
      0
    ].count,
    "1",
  );

  const replacement = crypto.randomUUID();
  await sql.begin(async (tx) => {
    await tx`update school.class_memberships set revoked_at=now() where id=${enrolled.grantId}`;
    await tx`insert into school.class_memberships (id,class_id,actor_id,role,age_band)
      values (${replacement},${classA},${learner.id},'student','18_plus')`;
  });
  assert.deepEqual(await request(learner.token, "redeemJoinCode", claim), {
    result: { outcome: "invalid_code" },
  });
  const learnerDb = createClient(url, env("SUPABASE_ANON_KEY"), {
    auth,
    global: { headers: { Authorization: `Bearer ${learner.token}` } },
  });
  const { data: grants, error } = await learnerDb.rpc(
    "school_workspace_grants",
  );
  assert.equal(error?.code, undefined);
  assert.deepEqual(
    grants.map((grant: { grant_id: string }) => grant.grant_id).sort(),
    [grantB, replacement].sort(),
  );
  console.log(
    "signed-in HTTP concurrent claim and retry reused one result; old A replay denied after re-enrollment; B unchanged",
  );
} finally {
  await server.shutdown();
  await sql.end();
}
