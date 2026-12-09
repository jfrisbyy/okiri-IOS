import { deepStrictEqual, equal } from "node:assert/strict";
import { createClassroomProgressHandler } from "../_shared/classroom_progress_http.ts";

const classA = "10000000-0000-4000-8000-0000000000a1";
const teacher = "10000000-0000-4000-8000-000000000011";
const student = "10000000-0000-4000-8000-000000000012";
const from = "2026-11-01T00:00:00Z";
const until = "2026-12-01T00:00:00Z";
const assurance = `Bearer fixture.${btoa(JSON.stringify({ sub: teacher, aal: "aal2" }))}.fixture`;
const lowAssurance = `Bearer fixture.${btoa(JSON.stringify({ sub: teacher, aal: "aal1" }))}.fixture`;

function request(authorization?: string, action = "readDashboard", extra: Record<string, unknown> = {}): Request {
  return new Request("http://localhost/classroom-progress", {
    method: "POST",
    headers: authorization ? { Authorization: authorization } : {},
    body: JSON.stringify({ action, input: { classId: classA, from, until, ...extra } }),
  });
}

Deno.test("dashboard entry route binds the verified actor, limits actions and withholds an unaudited snapshot", async () => {
  let audited = false;
  let auditCalls = 0;
  const handler = createClassroomProgressHandler(async (_request, authorization) => {
    if (authorization !== assurance && authorization !== lowAssurance) return null;
    return {
      actorId: teacher,
      serviceDb: {
        async rpc(name, params) {
          if (name === "resolve_classroom_progress_grant") {
            equal("p_actor_id" in params && params.p_actor_id, teacher);
            return {
              data: {
                classId: classA,
                targetLanguage: "fr",
                termStartsAt: from,
                termEndsAt: "2027-01-01T00:00:00Z",
                active: true,
                role: "teacher",
                revision: "original",
                staffMfa: "p_staff_mfa" in params && params.p_staff_mfa,
                exportReauthenticated: false,
                schoolAuthorizedParent: false,
                studentIds: [student],
              },
              error: null,
            };
          }
          return {
            data: {
              classId: classA,
              targetLanguage: "fr",
              assignments: [],
              activity: [{ studentId: student, attempts: 1, completions: 1, activeSeconds: 45 }],
            },
            error: null,
          };
        },
      },
      actorDb: {
        async rpc(name, input) {
          auditCalls++;
          equal(name, "confirm_classroom_progress_read");
          deepStrictEqual(input, {
            p_class_id: classA,
            p_student_id: null,
            p_target_language: "fr",
            p_from: from,
            p_until: until,
            p_for_export: false,
            p_revision: "original",
          });
          return { data: audited, error: null };
        },
      },
    };
  }, () => new Date("2026-12-08T12:00:00Z"));

  equal((await handler(request())).status, 401);
  equal((await handler(request("Bearer invalid"))).status, 401);
  equal((await handler(request(assurance, "readProgressDataset"))).status, 404);
  equal((await handler(request(assurance, "readDashboard", { actorId: student }))).status, 400);
  equal((await handler(request(lowAssurance))).status, 403);
  equal(auditCalls, 0);
  equal((await handler(request(assurance))).status, 403);
  equal(auditCalls, 1);
  audited = true;
  const result = await handler(request(assurance));
  equal(result.status, 200);
  equal(result.headers.get("Cache-Control"), "private, no-store");
  const body = await result.json();
  equal(body.result.activity[0].student_id, student);
  equal(body.result.activity[0].active_seconds, 45);
  equal(auditCalls, 2);
});
