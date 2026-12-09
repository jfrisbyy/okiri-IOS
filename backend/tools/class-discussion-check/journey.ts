import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { createDiscussionEndpoint } from "../../supabase/functions/class-discussion/runtime.ts";
import { deepStrictEqual, equal } from "node:assert/strict";

function localEnv(name: string): string {
  const value = Deno.env.get(name);
  if (!value || new URL(value).hostname !== "127.0.0.1") {
    throw new Error(`${name} must point to disposable loopback`);
  }
  return value;
}

const url = localEnv("SUPABASE_URL");
const dbUrl = localEnv("SUPABASE_DB_URL");
const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const anonKey = Deno.env.get("OKIRI_LOCAL_ANON_KEY")!;
const newClient = (key: string) =>
  createClient(url, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
const admin = newClient(serviceKey);
const sql = postgres(dbUrl, { max: 1 });

async function totp(seed: string): Promise<string> {
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
  const bytes: number[] = [];
  let remainder = 0;
  let bitCount = 0;
  for (const character of seed.toUpperCase().replace(/=+$/, "")) {
    remainder = (remainder << 5) | alphabet.indexOf(character);
    bitCount += 5;
    if (bitCount >= 8) {
      bitCount -= 8;
      bytes.push((remainder >>> bitCount) & 0xff);
    }
  }
  const counter = new ArrayBuffer(8);
  new DataView(counter).setBigUint64(
    0,
    BigInt(Math.floor(Date.now() / 30_000)),
  );
  const key = await crypto.subtle.importKey(
    "raw",
    Uint8Array.from(bytes),
    { name: "HMAC", hash: "SHA-1" },
    false,
    ["sign"],
  );
  const mac = await crypto.subtle.sign("HMAC", key, counter);
  const offset = new DataView(mac).getUint8(mac.byteLength - 1) & 15;
  const otp = (new DataView(mac).getUint32(offset) & 0x7ffffffF) % 1_000_000;
  return String(otp).padStart(6, "0");
}

const ids: string[] = [];

async function createActor(name: string, staff = false) {
  const email = `${name}-${crypto.randomUUID()}@example.test`;
  const password = crypto.randomUUID();
  const created = await admin.auth.admin.createUser({
    email,
    password,
    email_confirm: true,
  });
  if (created.error) {
    throw new Error(
      `Synthetic account creation failed: ${created.error.status}`,
    );
  }
  ids.push(created.data.user.id);
  const client = newClient(anonKey);
  const signedIn = await client.auth.signInWithPassword({ email, password });
  if (signedIn.error) {
    throw new Error(`Synthetic sign-in failed: ${signedIn.error.status}`);
  }
  const baseToken = signedIn.data.session.access_token;
  let token = baseToken;
  if (staff) {
    const factor = await client.auth.mfa.enroll({ factorType: "totp" });
    if (factor.error || factor.data.type !== "totp") {
      throw new Error(
        `Synthetic MFA enrollment failed: ${
          factor.error?.code ?? "wrong_factor"
        }`,
      );
    }
    const verified = await client.auth.mfa.challengeAndVerify({
      factorId: factor.data.id,
      code: await totp(factor.data.totp.secret),
    });
    if (verified.error) {
      throw new Error(
        `Synthetic MFA verification failed: ${verified.error.status}`,
      );
    }
    token = verified.data.access_token;
  }
  return { id: signedIn.data.user.id, baseToken, token };
}

const org = crypto.randomUUID();
const classA = crypto.randomUUID();
const classB = crypto.randomUUID();
const prompt = "Synthetic classroom prompt";
const reply = "Synthetic classroom reply";

try {
  const teacher = await createActor("teacher", true);
  const aStudent = await createActor("a-student");
  const bStudent = await createActor("b-student");

  await sql`insert into school.orgs (id, kind) values (${org}, 'school')`;
  await sql`insert into public.languages (code, display_name_en, tokenizer_id)
    values ('xx', 'Synthetic test language', 'fixture') on conflict (code) do nothing`;
  for (const [id, targetLanguage] of [[classA, "fr"], [classB, "xx"]]) {
    await sql`insert into public.classrooms
      (id, organization_id, name, target_language, target_level, grade, lifecycle_state, term_starts_at, term_ends_at)
      values (${id}, ${org}, 'Synthetic classroom', ${targetLanguage}, 'A2', 'higher_ed', 'active',
      now() - interval '1 day', now() + interval '1 day')`;
  }
  for (
    const [classId, actorId, role, age] of [
      [classA, teacher.id, "teacher", null],
      [classA, aStudent.id, "student", "18_plus"],
      [classB, aStudent.id, "student", "18_plus"],
      [classB, bStudent.id, "student", "18_plus"],
    ]
  ) {
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band)
      values (${classId}, ${actorId}, ${role}, ${age})`;
  }

  // Only the two exact synthetic strings are cleared by this fixture. The deployed entry has no scanner bound.
  const endpoint = createDiscussionEndpoint({
    allowDirect: true,
    scanner: {
      checkText: (_classId, text) =>
        Promise.resolve(
          text === prompt || text === reply ? "clear" : "uncertain",
        ),
    },
  });
  const server = Deno.serve(
    { hostname: "127.0.0.1", port: 0, onListen() {} },
    endpoint,
  );
  try {
    const target =
      `http://127.0.0.1:${server.addr.port}/functions/v1/class-discussion`;
    const request = async (
      token: string | null,
      classId: string,
      action: string,
      fields: Record<string, unknown> = {},
    ) => {
      const response = await fetch(target, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          ...(token ? { Authorization: `Bearer ${token}` } : {}),
        },
        body: JSON.stringify({ v: 1, classId, action, ...fields }),
      });
      equal(response.headers.get("cache-control"), "no-store");
      return { status: response.status, body: await response.json() };
    };
    equal((await request(null, classA, "list")).status, 401);
    equal((await request(teacher.baseToken, classA, "list")).status, 404);
    equal(
      (await request(teacher.token, classA, "controls", {
        policy: { studentPosting: "direct" },
      })).status,
      200,
    );
    const draft = await request(teacher.token, classA, "compose", {
      kind: "prompt",
      text: prompt,
    });
    equal(draft.status, 201);
    const promptId = draft.body.post.id;
    equal(
      (await request(teacher.token, classA, "submit", { draftId: promptId }))
        .status,
      200,
    );
    const studentDraft = await request(aStudent.token, classA, "compose", {
      kind: "reply",
      text: reply,
      parentId: promptId,
    });
    equal(studentDraft.status, 201);
    const replyId = studentDraft.body.post.id;
    equal(
      (await request(aStudent.token, classB, "submit", { draftId: replyId }))
        .status,
      404,
    );
    equal(
      (await request(aStudent.token, classA, "submit", { draftId: replyId }))
        .status,
      200,
    );
    const retry = await request(aStudent.token, classA, "submit", {
      draftId: replyId,
    });
    equal(retry.status, 200);
    equal(retry.body.post.id, replyId);
    const scoped = await request(aStudent.token, classA, "list");
    equal(scoped.status, 200);
    equal(scoped.body.language, "fr");
    deepStrictEqual(
      scoped.body.posts.map((post: { id: string }) => post.id).sort(),
      [promptId, replyId].sort(),
    );
    const bView = await request(bStudent.token, classB, "list");
    equal(bView.status, 200);
    equal(bView.body.language, "xx");
    deepStrictEqual(bView.body.posts, []);
    equal((await request(bStudent.token, classA, "list")).status, 404);
    const [row] =
      await sql`select author_id, org_id, class_id, thread_id, count(*) over ()::int as rows
      from school.discussion_posts where id = ${replyId}`;
    deepStrictEqual({ ...row }, {
      author_id: aStudent.id,
      org_id: org,
      class_id: classA,
      thread_id: promptId,
      rows: 1,
    });

    await sql`update school.class_memberships set revoked_at = now() where class_id = ${classA} and actor_id = ${aStudent.id}`;
    equal((await request(aStudent.token, classA, "list")).status, 404);
    equal(
      (await request(aStudent.token, classA, "submit", { draftId: replyId }))
        .status,
      404,
    );
    await sql`insert into school.class_memberships (class_id, actor_id, role, age_band)
      values (${classA}, ${aStudent.id}, 'student', '18_plus')`;
    equal((await request(aStudent.token, classA, "list")).status, 200);
    equal(
      (await request(aStudent.token, classA, "submit", { draftId: replyId }))
        .status,
      404,
    );

    const publicTables =
      await sql`select has_table_privilege('authenticated', 'school.discussion_posts', 'SELECT') as readable`;
    equal(publicTables[0].readable, false);
    const deleted = await admin.auth.admin.deleteUser(aStudent.id);
    equal(deleted.error, null);
    ids.splice(ids.indexOf(aStudent.id), 1);
    const [remaining] =
      await sql`select count(*)::int as count from school.discussion_posts where id = ${replyId}`;
    equal(remaining.count, 0);

    console.log(
      "Class discussion journey passed: MFA, Class A prompt/reply/list, cross-class refusal, one persisted reply on retry, revocation and reissue, private table, account cleanup.",
    );
  } finally {
    await server.shutdown();
  }
} finally {
  await sql`delete from school.class_memberships where class_id in (${classA}, ${classB})`;
  await sql`delete from public.classrooms where id in (${classA}, ${classB})`;
  await sql`delete from school.orgs where id = ${org}`;
  for (const actor of ids) await admin.auth.admin.deleteUser(actor);
  await sql.end();
}
