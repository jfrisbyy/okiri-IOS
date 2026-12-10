// Local CSV consumer fixture. Only S10 product code is loaded.
import assert from "node:assert/strict";
import {
  type ClassDashboard,
  type ClassProgressFilter,
  readClassProgressDataset,
  rosterClassProgressDependencies,
} from "../../supabase/functions/_shared/classroom_progress.ts";
import {
  authorizeClassroomGradebook,
  checkClassroomGradebookDelivery,
  type ClassroomGradebookBinding,
  generateClassroomGradebook,
} from "../../supabase/functions/_shared/classroom_gradebook.ts";
import { createClassroomProgressHandler } from "../../supabase/functions/_shared/classroom_progress_http.ts";

const [container] = Deno.args;
assert.match(container, /^okiri-classroom-progress-\d+$/);
const classId = "10000000-0000-4000-8000-0000000000a1";
const teacher = "25000000-0000-4000-8000-000000000002";
const student = "25000000-0000-4000-8000-000000000004";

const procedures = [
  "resolve_classroom_progress_grant",
  "read_classroom_progress_snapshot",
  "confirm_classroom_progress_read",
  "authorize_classroom_gradebook",
  "generate_classroom_gradebook",
  "check_classroom_gradebook_delivery",
];
const instant = () => new Date();
const assurance = { staffMfa: true, exportReauthenticated: true };
function quote(value: string): string {
  return "'" + value.replaceAll("'", "''") + "'";
}
function argument(name: string, value: unknown): string {
  assert.match(name, /^p_[a-z_]+$/);
  if (value === null) return "null";
  if (typeof value === "boolean") return String(value);
  if (Array.isArray(value)) {
    return "array[" + value.map((item) => quote(String(item))).join(",") +
      "]::uuid[]";
  }
  if (typeof value === "object") {
    return quote(JSON.stringify(value)) + "::jsonb";
  }
  assert.equal(typeof value, "string");
  return quote(value as string);
}
async function query<T>(sql: string): Promise<T> {
  const child = new Deno.Command("docker", {
    args: [
      "exec",
      "-i",
      container,
      "psql",
      "-XAtq",
      "-v",
      "ON_ERROR_STOP=1",
      "-U",
      "postgres",
      "-d",
      "okiri",
    ],
    stdin: "piped",
    stdout: "piped",
    stderr: "piped",
  }).spawn();
  const writer = child.stdin.getWriter();
  await writer.write(new TextEncoder().encode(sql + "\n"));
  await writer.close();
  const result = await child.output();
  if (!result.success) {
    throw new Error(new TextDecoder().decode(result.stderr).trim());
  }
  return JSON.parse(new TextDecoder().decode(result.stdout).trim()) as T;
}
function db(
  role: "service_role" | "authenticated",
  account = teacher,
  aal = "aal2",
) {
  return {
    async rpc(procedure: string, args: Record<string, unknown>) {
      assert(procedures.includes(procedure));
      const invocation = Object.entries(args).map(([key, value]) =>
        key + " => " + argument(key, value)
      ).join(", ");
      const jwt = role === "authenticated"
        ? `set request.jwt.claim.sub = ${quote(account)};
           select set_config('request.jwt.claims', jsonb_build_object(
             'aal', ${
          quote(aal)
        }, 'is_anonymous', false, 'amr', jsonb_build_array(jsonb_build_object(
               'method', 'totp', 'timestamp', extract(epoch from clock_timestamp() - interval '1 minute')
             ))
           )::text, false) \\gset
          `
        : "";
      const data = await query(
        `set role ${role}; ${jwt} select coalesce(to_jsonb(public.${procedure}(${invocation})), 'null');`,
      );
      return { data, error: null };
    },
  };
}

const filter = await query<ClassProgressFilter>(`select jsonb_build_object(
  'classId', ${
  quote(classId)
}, 'from', to_char(current_date - 7, 'YYYY-MM-DD"T"00:00:00"Z"'),
  'until', to_char(current_date - 2, 'YYYY-MM-DD"T"00:00:00"Z"')
);`);
const serviceDb = db("service_role");
const progress = rosterClassProgressDependencies(
  serviceDb,
  db("authenticated"),
  assurance,
  instant,
);
const dashboard = createClassroomProgressHandler(
  (_request, authorization) =>
    Promise.resolve(
      authorization === teacherAuthorization
        ? { actorId: teacher, serviceDb, actorDb: db("authenticated") }
        : null,
    ),
  instant,
);
const teacherAuthorization = `Bearer fixture.${
  btoa(JSON.stringify({ sub: teacher, aal: "aal2" }))
}.local`;
const response = await dashboard(
  new Request("http://localhost/classroom-progress", {
    method: "POST",
    headers: { Authorization: teacherAuthorization },
    body: JSON.stringify({ action: "readDashboard", input: filter }),
  }),
);
assert.equal(response.status, 200);
assert.equal(response.headers.get("Cache-Control"), "private, no-store");
const { result }: { result: ClassDashboard } = await response.json();
assert.equal(result.visibility, "detail");
const expectedRows = [...result.rows, ...result.activity];
assert.equal(expectedRows.length, 3);
assert.equal(expectedRows[0].first_attempt_accuracy, 0);
assert.equal(expectedRows[1].first_attempt_accuracy, null);
assert.equal(expectedRows[2].active_seconds, 80);

const exported = await readClassProgressDataset(teacher, filter, progress);
assert(exported.ok);
assert.deepEqual(exported.value.rows, expectedRows);
assert(
  !await readClassProgressDataset(student, filter, progress).then((result) =>
    result.ok
  ),
);

const staffGrant = await query<string>(
  `select to_jsonb(id) from school.class_memberships where actor_id = ${
    quote(teacher)
  } and class_id = ${quote(classId)};`,
);
const job = { ...filter, jobId: crypto.randomUUID(), grantId: staffGrant };
const actorDb = db("authenticated");
assert.equal(
  await authorizeClassroomGradebook(db("authenticated", teacher, "aal1"), job),
  null,
);
const binding = await authorizeClassroomGradebook(actorDb, job);
assert(binding);
assert.deepEqual(binding.subjectIds, [student]);
assert.deepEqual(await authorizeClassroomGradebook(actorDb, job), binding);
assert.equal(
  await authorizeClassroomGradebook(actorDb, {
    ...job,
    until: new Date(Date.parse(job.until) - 60_000).toISOString(),
  }),
  null,
);

const auditCount = () =>
  query<number>(
    `select to_jsonb(count(*)) from school.data_access_log where action = 'export' and class_id = ${
      quote(classId)
    };`,
  );
const before = await auditCount();
const generate = (probe: ClassroomGradebookBinding) =>
  generateClassroomGradebook(serviceDb, probe);
const canDeliver = (probe: ClassroomGradebookBinding) =>
  checkClassroomGradebookDelivery(serviceDb, probe);
for (
  const substituted of [
    { ...binding, jobId: crypto.randomUUID() },
    { ...binding, classId: "10000000-0000-4000-8000-0000000000b1" },
    { ...binding, grantId: crypto.randomUUID() },
    { ...binding, subjectIds: [] },
    {
      ...binding,
      until: new Date(Date.parse(binding.until) - 60_000).toISOString(),
    },
  ]
) {
  assert.equal(await generate(substituted), null);
  assert.equal(await canDeliver(substituted), false);
}
assert.equal(await auditCount(), before);

const [generated, concurrentRetry] = await Promise.all([
  generate(binding),
  generate(binding),
]);
assert(generated);
assert.deepEqual(generated.binding, binding);
assert.deepEqual(concurrentRetry, generated);
assert.deepEqual(await generate(binding), generated);
assert.equal(await auditCount(), before + 1);
assert.equal(await canDeliver(binding), true);

// Local file-consumer model. Production artifact delivery belongs to the downstream worker.
assert.deepEqual(generated.dataset, exported.value);
const csvCell = (value: unknown) =>
  '"' + String(value ?? "").replaceAll('"', '""') + '"';
const csv = [
  generated.dataset.columns,
  ...generated.dataset.rows.map((row) =>
    generated.dataset.columns.map((column) => row[column])
  ),
].map((row) => row.map(csvCell).join(",")).join("\r\n");
assert(csv.includes('"0"') && csv.includes('""'));

await query(
  `update school.class_memberships set revoked_at = clock_timestamp() where id = ${
    quote(staffGrant)
  }; select 'true';`,
);
assert.equal(await canDeliver(binding), false);
assert.equal(await generate(binding), null);
assert.equal(await auditCount(), before + 1);
console.log(
  "Classroom parity passed: three ordered rows, zero versus missing, rejected scope substitutions, one atomic audit set, and delivery denied after revocation.",
);
