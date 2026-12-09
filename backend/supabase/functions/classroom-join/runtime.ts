import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { createClassroomJoinHandler } from "../_shared/classroom_join_http.ts";
import { adminClient, callerUserId, requireSecret } from "../_shared/runtime.ts";

export const classroomJoinHandler = createClassroomJoinHandler(async (request, authorization) => {
  if (!await callerUserId(request, adminClient())) return null;
  const publishableKeys = Deno.env.get("SUPABASE_PUBLISHABLE_KEYS");
  const key = (publishableKeys && JSON.parse(publishableKeys)?.default) || requireSecret("SUPABASE_ANON_KEY");
  return createClient(requireSecret("SUPABASE_URL"), key, {
    auth: { persistSession: false, autoRefreshToken: false },
    global: { headers: { Authorization: authorization } },
  });
});
