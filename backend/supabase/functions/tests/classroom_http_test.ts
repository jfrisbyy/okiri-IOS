import { deepStrictEqual as assertEquals } from "node:assert";
import { type ClassroomAction, type ClassroomInput, ClassroomRequestError, createClassroomHandler } from "../_shared/classroom_http.ts";

const classA = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";

function post(action: ClassroomAction, input: ClassroomInput, token?: string) {
  return new Request("http://localhost/classroom", {
    method: "POST",
    body: JSON.stringify({ action, input }),
    headers: token ? { Authorization: `Bearer ${token}` } : {},
  });
}

Deno.test("classroom HTTP requires a verified session and exact scope on each request", async () => {
  const active = new Set([classA, classB]);
  let reads = 0;
  const handler = createClassroomHandler(async (request) => {
    if (request.headers.get("Authorization") !== "Bearer synthetic") return null;
    const denied = async () => {
      throw new ClassroomRequestError("forbidden");
    };
    return {
      readClass: async ({ classId }) => {
        reads++;
        if (!active.has(String(classId))) throw new ClassroomRequestError("unavailable");
        return { classId, targetLanguage: "fr", newsEnabled: classId === classB };
      },
      createClass: denied,
      archiveClass: denied,
      saveAssignment: denied,
      compileSteering: denied,
      recordActivity: denied,
      readDashboard: denied,
      readProgressDataset: denied,
    };
  });

  assertEquals((await handler(post("readClass", { classId: classA }))).status, 401);
  assertEquals((await handler(post("readClass", { classId: classA, actorId: "teacher" }, "synthetic"))).status, 400);
  assertEquals((await handler(post("readClass", { targetLanguage: "fr" }, "synthetic"))).status, 400);
  const a = await handler(post("readClass", { classId: classA }, "synthetic"));
  assertEquals(a.headers.get("Cache-Control"), "private, no-store");
  assertEquals(await a.json(), { result: { classId: classA, targetLanguage: "fr", newsEnabled: false } });
  active.delete(classA);
  assertEquals((await handler(post("readClass", { classId: classA }, "synthetic"))).status, 404);
  const b = await handler(post("readClass", { classId: classB }, "synthetic"));
  assertEquals(await b.json(), { result: { classId: classB, targetLanguage: "fr", newsEnabled: true } });
  assertEquals((await handler(post("readProgressDataset", { classId: classB }, "synthetic"))).status, 403);
  assertEquals((await handler(post("readClass", { classId: classB, excess: "x".repeat(17_000) }, "synthetic"))).status, 413);
  assertEquals(reads, 3);
});
