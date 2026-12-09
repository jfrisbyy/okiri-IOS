import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { callerUserId, requireSecret } from "../_shared/runtime.ts";
import { createLiveClassHandler } from "./handler.ts";

export const liveClassHandler = createLiveClassHandler(async (request, displayOnly) => {
  const authorization = request.headers.get("authorization");
  if (!displayOnly && !authorization) return null;
  const publishableKeys = Deno.env.get("SUPABASE_PUBLISHABLE_KEYS");
  const key = (publishableKeys && JSON.parse(publishableKeys)?.default) || requireSecret("SUPABASE_ANON_KEY");
  const db = createClient(requireSecret("SUPABASE_URL"), key, {
    auth: { persistSession: false, autoRefreshToken: false },
    global: !displayOnly && authorization ? { headers: { Authorization: authorization } } : undefined,
  });
  if (!displayOnly && !await callerUserId(request, db)) return null;

  return async (operation, body, signal) => {
    // PostgREST verifies the same JWT; SQL checks current enrollment/role on
    // every read, including repeated reads on a connection already open.
    const { data, error } = await db.rpc("live_class_request", { p_operation: operation, p_body: body }).abortSignal(signal);
    return { data, error };
  };
});
