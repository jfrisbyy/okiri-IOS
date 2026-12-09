import assert from "node:assert/strict";
import postgres from "npm:postgres@3.4.7";
import { createDiscussionEndpoint } from "../../supabase/functions/class-discussion/runtime.ts";
import { createSocialEndpoint } from "../../supabase/functions/class-social/runtime.ts";
import { createClassMediaEndpoint } from "../../supabase/functions/class-media/runtime.ts";
import { createModerationEndpoint } from "../../supabase/functions/class-moderation/runtime.ts";
import { classroomStaffHandler } from "../../../web/classroom-staff/server.ts";
import {
  account,
  anonKey,
  baseUrl,
  dbUrl,
} from "../school-services-check/local.ts";
import { seed } from "../school-services-check/fixtures.ts";

const sql = postgres(dbUrl, { max: 2, onnotice() {} });
const teacher = await account(true);
const learner = await account(false);
assert.ok("browser" in teacher && teacher.browser);
const classes = await seed(sql, {
  teacherId: teacher.id,
  learnerId: learner.id,
});
await sql`insert into school.discussion_identities (class_id, actor_id, display_name)
  values (${classes.classA}, ${teacher.id}, 'Professor Laurent')`;
await sql`insert into school.social_policy (class_id, polls_allowed) values (${classes.classA}, true)`;
const scanner = { checkText: () => Promise.resolve("clear" as const) };
const routes = new Map([
  ["/functions/v1/class-discussion", createDiscussionEndpoint({ scanner })],
  ["/functions/v1/class-media", createClassMediaEndpoint()],
  ["/functions/v1/class-moderation", createModerationEndpoint()],
  ["/functions/v1/class-social", createSocialEndpoint({ scanner })],
]);
let staff: ReturnType<typeof classroomStaffHandler>;
const server = Deno.serve(
  { hostname: "127.0.0.1", port: 0, onListen() {} },
  (request) => (routes.get(new URL(request.url).pathname) ?? staff)(request),
);
const endpoint = `http://127.0.0.1:${server.addr.port}`;
staff = classroomStaffHandler({ supabase: baseUrl, anonKey, edge: endpoint });
try {
  const child = new Deno.Command("node", {
    args: [new URL("./staff_browser.mjs", import.meta.url).pathname],
    stdin: "piped",
    stdout: "inherit",
    stderr: "inherit",
  }).spawn();
  const writer = child.stdin.getWriter();
  await writer.write(new TextEncoder().encode(JSON.stringify({
    ...teacher.browser,
    url: endpoint + "/classroom-staff/",
    video: new URL(
      "../../supabase/functions/tests/fixtures/class_media/video.mp4",
      import.meta.url,
    ).pathname,
  })));
  await writer.close();
  assert.equal((await child.status).code, 0);
  const [records] = await sql`
    select count(*)::int as count, count(*) filter(where payload->>'pinned' = 'true')::int as pinned
    from school.discussion_posts where class_id = ${classes.classA} and payload->>'state'='published'`;
  assert.deepEqual({ ...records }, { count: 2, pinned: 1 });
} finally {
  await server.shutdown();
  await sql.end();
}
