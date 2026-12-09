// Assembled with the pinned S11 modules by run_classroom_progress_check.sh.
// PostgreSQL and school authorization are real. Actor claims are synthetic,
// and the export worker's job, audit, snapshot and artifact stores are local.
import assert from "node:assert/strict";
import {
  ClassExportError,
  type ClassExportJob,
  type ClassExportPorts,
  type ClassExportProgressRow,
  ClassExportService,
  type ClassExportSession,
  type ClassExportSnapshot,
} from "../../supabase/functions/_shared/class_export.ts";
import {
  type ClassDashboard,
  type ClassProgressFilter,
  readClassProgressDataset,
  resolveRosterProgressGrant,
  rosterClassProgressDependencies,
} from "../../supabase/functions/_shared/classroom_progress.ts";
import { createClassroomProgressHandler } from "../../supabase/functions/_shared/classroom_progress_http.ts";

const [container] = Deno.args;
assert.match(container, /^okiri-classroom-progress-\d+$/);
const classId = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";
const schoolId = "25000000-0000-4000-8000-000000000001";
const teacher = "25000000-0000-4000-8000-000000000002";
const coTeacher = "25000000-0000-4000-8000-000000000003";
const student = "25000000-0000-4000-8000-000000000004";
const bStudent = "25000000-0000-4000-8000-000000000005";
const substitute = "25000000-0000-4000-8000-000000000006";
const parent = "25000000-0000-4000-8000-000000000007";
const learnerGrant = "25000000-0000-4000-8000-000000000009";

const procedures = [
  "resolve_classroom_progress_grant",
  "read_classroom_progress_snapshot",
  "confirm_classroom_progress_read",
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
const tokens = new Map<string, { actorId: string; aal: string }>();
function fixtureSession(actorId: string, aal: string) {
  const bearer = `Bearer fixture.${
    btoa(JSON.stringify({ sub: actorId, aal }))
  }.${crypto.randomUUID()}`;
  tokens.set(bearer, { actorId, aal });
  return bearer;
}
const dashboardEntry = createClassroomProgressHandler(
  (_request, authorization) => {
    const verified = tokens.get(authorization);
    return Promise.resolve(
      verified
        ? {
          actorId: verified.actorId,
          serviceDb,
          actorDb: db("authenticated", verified.actorId, verified.aal),
        }
        : null,
    );
  },
  instant,
);
function dashboardRequest(
  authorization: string,
  input = filter,
): Promise<Response> {
  return dashboardEntry(
    new Request("http://localhost/classroom-progress", {
      method: "POST",
      headers: { authorization },
      body: JSON.stringify({ action: "readDashboard", input }),
    }),
  );
}
async function assignedDashboard(authorization: string, input = filter) {
  const response = await dashboardRequest(authorization, input);
  assert.equal(response.status, 200);
  assert.equal(response.headers.get("cache-control"), "private, no-store");
  const { result } = await response.json() as { result: ClassDashboard };
  assert.equal(result.visibility, "detail");
  return result;
}
const teacherToken = fixtureSession(teacher, "aal2");
const studentToken = fixtureSession(student, "aal1");
const dashboard = await assignedDashboard(teacherToken);
const expectedRows = [...dashboard.rows, ...dashboard.activity];
assert.deepEqual(expectedRows.map((row) => row.first_attempt_accuracy), [
  0,
  null,
  null,
]);
assert.deepEqual(expectedRows.map((row) => row.active_seconds), [60, 15, 80]);
assert(
  expectedRows.every((row) =>
    row.class_id === classId && row.student_id === student
  ),
);
assert.deepEqual(
  await assignedDashboard(fixtureSession(coTeacher, "aal2")),
  dashboard,
);
assert.deepEqual(await assignedDashboard(studentToken), dashboard);
const studentB = await assignedDashboard(studentToken, {
  ...filter,
  classId: classB,
});
assert.equal(studentB.activity[0].active_seconds, 400);
assert.equal(
  (await dashboardRequest(fixtureSession(bStudent, "aal1"))).status,
  403,
);
assert.equal(
  (await dashboardRequest(fixtureSession(substitute, "aal2"))).status,
  403,
);
assert.equal(
  (await dashboardRequest(fixtureSession(parent, "aal2"), {
    ...filter,
    studentId: student,
  })).status,
  403,
);
assert.equal(
  (await dashboardRequest(fixtureSession(teacher, "aal1"))).status,
  403,
);
assert.equal(
  (await dashboardRequest(teacherToken, { ...filter, classId: classB })).status,
  403,
);
assert.equal((await dashboardRequest("Bearer invalid")).status, 401);

const session: ClassExportSession = {
  accountId: teacher,
  classId,
  reauthentication: "synthetic-fresh-totp",
};
const jobs = new Map<string, ClassExportJob>();
const snapshots = new Map<string, {
  snapshot: ClassExportSnapshot;
  rows: ClassExportProgressRow[];
  grantRevision: string;
}>();
const artifacts = new Map<string, Uint8Array[]>();
const audits: string[] = [];
async function currentGrant(
  accountId: string,
  scopedFilter: ClassProgressFilter,
) {
  return await resolveRosterProgressGrant(
    serviceDb,
    { actorId: accountId, purpose: "progress_dataset", filter: scopedFilter },
    assurance,
    instant(),
  );
}
function exportFilter(
  binding: ClassExportSnapshot["binding"],
): ClassProgressFilter {
  return {
    classId: binding.classId,
    from: binding.window.start,
    until: binding.window.end,
    ...(binding.scope.kind === "student"
      ? { studentId: binding.scope.studentId }
      : {}),
  };
}
const ports: ClassExportPorts = {
  now: instant,
  newJobId: () => "synthetic-progress-job",
  limits: { maxAttempts: 2, artifactLifetimeMs: 120_000 },
  reauthenticate: (candidate) =>
    Promise.resolve(candidate.reauthentication === session.reauthentication),
  async authorize(input) {
    if (
      input.mode !== "teacher" || input.includeMedia ||
      input.scope.kind === "incident"
    ) return null;
    const scopedFilter = {
      classId: input.classId,
      from: input.window.start,
      until: input.window.end,
      ...(input.scope.kind === "student"
        ? { studentId: input.scope.studentId }
        : {}),
    };
    const grant = await currentGrant(input.accountId, scopedFilter);
    if (!grant || (grant.role !== "teacher" && grant.role !== "co_teacher")) {
      return null;
    }
    if (
      scopedFilter.studentId &&
      !grant.studentIds.includes(scopedFilter.studentId)
    ) return null;
    const grantId = await query<string | null>(`set role service_role;
      select coalesce(to_jsonb(school.roster_record_grant(
        ${quote(input.accountId)}, true, statement_timestamp(), ${
      quote(grant.role)
    }, ${quote(input.classId)}, ${quote(schoolId)}
      )), 'null');`);
    if (!grantId) return null;
    return {
      accountId: input.accountId,
      schoolId,
      classId: input.classId,
      targetLanguage: grant.targetLanguage,
      mode: input.mode,
      scope: input.scope,
      grantId,
      mediaGrantId: null,
    };
  },
  audit(event) {
    audits.push(event.action + ":" + event.outcome);
    return Promise.resolve();
  },
  jobs: {
    create(job) {
      if (!jobs.has(job.id)) jobs.set(job.id, structuredClone(job));
      return Promise.resolve(structuredClone(jobs.get(job.id)!));
    },
    get: (id) => Promise.resolve(structuredClone(jobs.get(id) ?? null)),
    update(job, expectedRevision) {
      if (jobs.get(job.id)?.revision !== expectedRevision) {
        return Promise.resolve(false);
      }
      jobs.set(job.id, structuredClone(job));
      return Promise.resolve(true);
    },
  },
  dataset: {
    async snapshot(job) {
      const saved = snapshots.get(job.id);
      if (saved) return saved.snapshot;
      const scopedFilter = exportFilter(job.binding);
      const grant = await currentGrant(job.binding.accountId, scopedFilter);
      const dataset = await readClassProgressDataset(
        job.binding.accountId,
        scopedFilter,
        progress,
      );
      if (!grant || !dataset.ok) throw new ClassExportError("forbidden");
      assert.deepEqual(dataset.value.rows, expectedRows);
      const snapshot = {
        id: "synthetic-progress-snapshot",
        jobId: job.id,
        binding: job.binding,
      };
      snapshots.set(job.id, {
        snapshot,
        rows: dataset.value.rows.map((row) => ({
          row,
          schoolId,
          window: job.binding.window,
        })),
        grantRevision: grant.revision,
      });
      return snapshot;
    },
    async *progress(snapshot) {
      yield* snapshots.get(snapshot.jobId)!.rows;
    },
    async *discussion() {},
    media: () => Promise.resolve(null),
    async current(snapshot) {
      const grant = await currentGrant(
        snapshot.binding.accountId,
        exportFilter(snapshot.binding),
      );
      return grant?.revision === snapshots.get(snapshot.jobId)?.grantRevision;
    },
    remove(job) {
      snapshots.delete(job.id);
      return Promise.resolve();
    },
  },
  artifacts: {
    async put(job, bytes) {
      const chunks: Uint8Array[] = [];
      for await (const chunk of bytes) chunks.push(chunk);
      artifacts.set(job.id, chunks);
    },
    open(job) {
      const chunks = artifacts.get(job.id);
      return Promise.resolve(
        chunks
          ? new ReadableStream<Uint8Array>({
            start(controller) {
              for (const chunk of chunks) controller.enqueue(chunk);
              controller.close();
            },
          })
          : null,
      );
    },
    remove(job) {
      artifacts.delete(job.id);
      return Promise.resolve();
    },
  },
};
const exporter = new ClassExportService(ports);
const explicitOffset = (value: string) =>
  new Date(Date.parse(value) - 4 * 60 * 60 * 1_000).toISOString().replace(
    /Z$/,
    "-04:00",
  );
const request = {
  requestId: "synthetic-progress-request",
  classId,
  format: "progress_csv",
  mode: "teacher",
  scope: { kind: "class" },
  window: {
    start: explicitOffset(filter.from),
    end: explicitOffset(filter.until),
  },
  includeMedia: false,
} as const;
await assert.rejects(
  exporter.request({ ...session, classId: classB }, request),
  (error) => error instanceof ClassExportError && error.code === "forbidden",
);
const job = await exporter.request(session, request);
assert.equal(job.state, "queued");
assert.equal(await exporter.run(job.id), "ready");
const response = await exporter.download(session, job.id);
assert.equal(response.headers.get("content-type"), "text/csv; charset=utf-8");
assert.equal(response.headers.get("cache-control"), "private, no-store");
const csv = (await response.text()).trimEnd().split("\r\n").map((line) =>
  line.split(",")
);
const [columns, ...rows] = csv;
assert.equal(rows.length, expectedRows.length);
for (const [index, expected] of expectedRows.entries()) {
  const rendered = Object.fromEntries(
    columns.map((column, position) => [column, rows[index][position]]),
  );
  for (const [column, value] of Object.entries(expected)) {
    assert.equal(
      rendered[column],
      value === null ? "" : String(value),
      `row ${index + 1}, ${column}`,
    );
  }
}
assert.equal(
  await query<number>(`select to_jsonb(count(*)) from school.data_access_log
  where actor_id = ${quote(teacher)} and subject_id = ${
    quote(student)
  } and class_id = ${quote(classId)}
  and action in ('read', 'export');`),
  2,
);
assert(
  audits.includes("publish:allowed") && audits.includes("download:allowed"),
);

await query(
  `update school.class_memberships set revoked_at = statement_timestamp() where id = ${
    quote(learnerGrant)
  };
  select 'true';`,
);
await assert.rejects(
  exporter.download(session, job.id),
  (error) => error instanceof ClassExportError && error.code === "forbidden",
);
assert.equal((await dashboardRequest(studentToken)).status, 403);
assert.deepEqual(
  await assignedDashboard(studentToken, { ...filter, classId: classB }),
  studentB,
);
console.log(
  "S10/S11 parity: real PostgreSQL roster, committed read/export audits, three CSV rows, and download denied after A enrollment revocation",
);
