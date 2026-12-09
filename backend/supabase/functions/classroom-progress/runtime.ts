import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { createClassroomProgressHandler } from "../_shared/classroom_progress_http.ts";
import { adminClient, callerUserId, requireSecret } from "../_shared/runtime.ts";

export const classroomProgressHandler = createClassroomProgressHandler(async (request, authorization) => {
  const serviceDb = adminClient();
  const actorId = await callerUserId(request, serviceDb);
  if (!actorId) return null;

  const publishableKeys = Deno.env.get("SUPABASE_PUBLISHABLE_KEYS");
  const key = (publishableKeys && JSON.parse(publishableKeys)?.default) || requireSecret("SUPABASE_ANON_KEY");
  const actorDb = createClient(requireSecret("SUPABASE_URL"), key, {
    auth: { persistSession: false, autoRefreshToken: false },
    global: { headers: { Authorization: authorization } },
  });
  return { actorId, serviceDb, actorDb };
});
