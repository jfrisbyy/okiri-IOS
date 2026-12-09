// Run through createClassroomService with a fixture login and the real
// PostgreSQL grant resolver and credit RPC. Started by the disposable PG check.
import assert from "node:assert/strict";
import { type ClassroomActivityInput, persistClassroomActivity } from "../../supabase/functions/_shared/classroom_activity.ts";
import { bindRosterClassroomSteering } from "../../supabase/functions/_shared/classroom_steering_store.ts";
import type { Db } from "../../supabase/functions/_shared/runtime.ts";
import { type ClassroomSession, createClassroomService } from "../../supabase/functions/_shared/classroom_service.ts";

const [container] = Deno.args;
if (!container || !/^okiri-classroom-activity-\d+$/.test(container)) {
  throw new Error("Run this check via run_classroom_activity_check.sh");
}

const id = (suffix: string) => `10000000-0000-4000-8000-${suffix.padStart(12, "0")}`;
const studentId = id("1");
const classA = id("a1");
const classB = id("b1");
const grantA = id("a7");
const grantB = id("b7");
const steeringA = id("318");
const steeringB = id("319");
const story = "story:synthetic-steering";
let removeDuringConfirmation = false;
const input: ClassroomActivityInput = {
  classId: classA,
  assignmentId: id("aa"),
  grantId: grantA,
  targetLanguage: "fr",
  operationId: id("222"),
  evidenceId: id("333"),
  itemId: "micro:synthetic-agreement",
};
const token = crypto.randomUUID();
const occurredAt = new Date(Date.now() - 60_000).toISOString();

async function sql(query: string, variables: Record<string, string | number | boolean | null> = {}): Promise<string> {
  const command = new Deno.Command("docker", {
    args: [
      "exec",
      "-i",
      container,
      "psql",
      "-XqAt",
      "-U",
      "postgres",
      "-d",
      "okiri",
      "-v",
      "ON_ERROR_STOP=1",
      ...Object.entries(variables).flatMap(([name, value]) => ["-v", `${name}=${value ?? ""}`]),
    ],
    stdin: "piped",
    stdout: "piped",
    stderr: "piped",
  }).spawn();
  const writer = command.stdin.getWriter();
  await writer.write(new TextEncoder().encode(query));
  await writer.close();
  const { success, stdout, stderr } = await command.output();
  if (!success) throw new Error(new TextDecoder().decode(stderr));
  return new TextDecoder().decode(stdout).trim();
}

async function grant(activity: ClassroomActivityInput): Promise<{ policy_revision: string; age_band: "18_plus" } | null> {
  return JSON.parse(
    await sql(
      `
    begin;
    set local role authenticated;
    set local request.jwt.claim.sub = :'student';
    set local request.jwt.claims = '{"aal":"aal1","is_anonymous":false}';
    select coalesce((
      select row_to_json(g) from public.school_workspace_grants() g
      where grant_id = :'grant'::uuid and class_id = :'class'::uuid
        and role = 'student' and target_language = :'language'
    ), 'null'::json);
    rollback;
  `,
      { student: studentId, grant: activity.grantId, class: activity.classId, language: activity.targetLanguage },
    ),
  );
}

const pts = {
  rpc: async (_: "persist_classroom_activity", params: Record<string, string | number | boolean | null>) => ({
    data: JSON.parse(
      await sql(
        `
      set role service_role;
      select public.persist_classroom_activity(
        :'p_class_id'::uuid, :'p_student_id'::uuid, :'p_grant_id'::uuid, :'p_age_band',
        :'p_operation_id'::uuid, :'p_evidence_id'::uuid, nullif(:'p_assignment_id','')::uuid,
        :'p_target_language', :'p_item_id', :'p_activity_mode',
        :'p_attempted'::boolean, :'p_completed'::boolean, nullif(:'p_accuracy','')::numeric,
        :'p_mastered'::boolean, :'p_active_seconds'::integer, :'p_occurred_at'::timestamptz, :'p_policy_revision'::bigint
      );
    `,
        params,
      ),
    ),
    error: null,
  }),
};

function steeringPorts() {
  const caller = {
    async rpc(name: string) {
      assert.equal(name, "school_workspace_grants");
      return {
        data: JSON.parse(await sql(
          `
          begin;
          set local role authenticated;
          set local request.jwt.claim.sub = :'student';
          set local request.jwt.claims = '{"aal":"aal1","is_anonymous":false}';
          select coalesce(json_agg(g), '[]'::json) from public.school_workspace_grants() g;
          rollback;
        `,
          { student: studentId },
        )),
        error: null,
      };
    },
  } as unknown as Pick<Db, "rpc">;
  const service = {
    async rpc(name: string, args: Record<string, string>) {
      assert.equal(name, "classroom_steering_snapshot");
      return {
        data: JSON.parse(await sql(
          `
          set role service_role;
          select coalesce(public.classroom_steering_snapshot(
            :'p_actor_id'::uuid, :'p_class_id'::uuid, :'p_roster_grant_id'::uuid
          ), 'null'::jsonb);
        `,
          args,
        )),
        error: null,
      };
    },
  } as unknown as Pick<Db, "rpc">;
  return bindRosterClassroomSteering(caller, service, studentId, {
    read: async (scope, policy) => {
      assert.equal(scope.language, "fr");
      assert.equal(policy.ageBand, "18_plus");
      return {
        revision: "approved-synthetic-story",
        validUntil: "2099-01-01T00:00:00.000Z",
        focus: [],
        concepts: [],
        items: [{ id: story, language: "fr", kind: "story", eligible: true }],
      };
    },
    isCurrent: async () => {
      if (removeDuringConfirmation) {
        removeDuringConfirmation = false;
        await sql(
          "update public.classroom_assignments set removed_at = now() where id = :'assignment'::uuid",
          { assignment: steeringA },
        );
      }
      return true;
    },
  });
}

function start() {
  const unused = () => {
    throw new Error("Unexpected classroom action in activity journey");
  };
  const authenticate = async (request: Request): Promise<ClassroomSession | null> => {
    if (request.headers.get("Authorization") !== `Bearer ${token}`) return null;
    return {
      actorId: studentId,
      now: () => new Date(),
      readGrant: unused,
      lifecycle: { readClassroom: unused },
      management: { transaction: unused },
      assignments: { assignmentRecipients: unused, inputs: unused, insertAssignment: unused },
      steering: steeringPorts(),
      activity: {
        resolveEvidence: async (actor, operation) => {
          const current = await grant(operation);
          if (
            !current || actor !== studentId || Object.keys(input).some((key) => {
              const field = key as keyof ClassroomActivityInput;
              return input[field] !== operation[field];
            })
          ) return null;
          return {
            ...input,
            studentId,
            policyRevision: Number(current.policy_revision),
            ageBand: current.age_band,
            occurredAt,
            mode: "interpretive",
            attempted: true,
            completed: true,
            accuracy: 0,
            mastered: false,
            foregroundSeconds: 70,
            capSeconds: 60,
          };
        },
        persistActivity: (activity, version, ageBand) => persistClassroomActivity(pts, activity, version, ageBand),
      },
      progress: { now: unused, authorize: unused, readSnapshot: unused, confirmAndAudit: unused },
    };
  };
  return Deno.serve({ onListen: () => {}, hostname: "127.0.0.1", port: 0 }, createClassroomService(authenticate));
}

let server = start();
async function request(action: string, value: object, bearer?: string) {
  const response = await fetch(`http://127.0.0.1:${server.addr.port}/classroom`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      ...(bearer ? { Authorization: `Bearer ${bearer}` } : {}),
    },
    body: JSON.stringify({ action, input: value }),
  });
  assert.equal(response.headers.get("Cache-Control"), "private, no-store");
  return { status: response.status, body: await response.json() };
}

const submit = (value: ClassroomActivityInput, bearer?: string) => request("recordActivity", value, bearer);
const steer = (classId: string, bearer?: string) => request("compileSteering", { classId }, bearer);

try {
  assert.equal((await steer(classA)).status, 401);
  await sql(
    `
    insert into public.classroom_assignments (
      id, class_id, target_kind, subject_kind, subject_id, starts_at, due_at, expires_at, pacing, allow_late
    ) values
      (:'steering_a', :'class_a', 'class', 'item', :'item', now() - interval '1 minute',
       now() + interval '10 minutes', now() + interval '10 minutes', 'all_at_once', false),
      (:'steering_b', :'class_b', 'class', 'item', :'item', now() - interval '1 minute',
       now() + interval '10 minutes', now() + interval '10 minutes', 'all_at_once', false);
  `,
    { steering_a: steeringA, class_a: classA, steering_b: steeringB, class_b: classB, item: story },
  );

  const planA = await steer(classA, token);
  const planB = await steer(classB, token);
  assert.equal(planA.status, 200);
  assert.equal(planB.status, 200);
  assert.deepEqual(planA.body.result.assignments.map((entry: { origin: { assignmentId: string } }) => entry.origin.assignmentId), [steeringA]);
  assert.deepEqual(planB.body.result.assignments.map((entry: { origin: { assignmentId: string } }) => entry.origin.assignmentId), [steeringB]);
  assert.notEqual(planA.body.result.version, planB.body.result.version);
  removeDuringConfirmation = true;
  assert.equal((await steer(classA, token)).status, 404);
  const currentA = await steer(classA, token);
  assert.equal(currentA.status, 200);
  assert.deepEqual(currentA.body.result.assignments, []);
  assert.equal((await steer(classB, token)).body.result.version, planB.body.result.version);

  assert.equal((await submit(input)).status, 401);
  const responses = await Promise.all([submit(input, token), submit(input, token)]);
  assert.deepEqual(responses.map(({ status }) => status), [200, 200]);
  assert.deepEqual(responses.map(({ body }) => body.result.status).sort(), ["credited", "duplicate"]);
  assert.deepEqual(responses.map(({ body }) => body.result.activity.accuracy), [0, 0]);

  await server.shutdown();
  server = start();
  const replay = await submit(input, token);
  assert.equal(replay.status, 200);
  assert.equal(replay.body.result.status, "duplicate");
  assert.equal(replay.body.result.activity.mastered, false);
  assert.equal((await submit({ ...input, classId: classB, grantId: grantB }, token)).status, 403);
  assert.equal((await submit({ ...input, classId: classA, grantId: grantB }, token)).status, 403);
  assert.equal(
    await sql(
      `
    select count(*) = 1 and sum(active_seconds) = 60 and bool_and(class_id = :'class'::uuid)
    from public.classroom_activity_ledger where operation_id = :'operation'::uuid;
  `,
      { class: classA, operation: input.operationId },
    ),
    "t",
  );
  console.log("classroom HTTP: fixture login and real roster + ledger, class steering and revision recheck, concurrent credit and service restart OK");
} finally {
  await server.shutdown();
}
