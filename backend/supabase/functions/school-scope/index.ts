import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import { callerUserId, requireSecret } from "../_shared/runtime.ts";
import { handleSchoolScope } from "../_shared/school_scope_api.ts";
import type { SchoolScopeConnection } from "../_shared/school_scope_api.ts";

const connect: SchoolScopeConnection = async (request) => {
  const authorization = request.headers.get("authorization");
  if (!authorization) return null;
  const publishableKeys = Deno.env.get("SUPABASE_PUBLISHABLE_KEYS");
  const key = (publishableKeys && JSON.parse(publishableKeys)?.default) || requireSecret("SUPABASE_ANON_KEY");
  const db = createClient(requireSecret("SUPABASE_URL"), key, {
    auth: { persistSession: false, autoRefreshToken: false },
    global: { headers: { Authorization: authorization } },
  });
  if (!await callerUserId(request, db)) return null;

  // PostgREST verifies the same user's JWT and supplies auth.uid() to SQL.
  return async (input) => {
    if (input.action === "resolve") {
      return db.rpc("school_resolve_scope", {
        p_workspace: input.workspaceId === "personal" ? null : input.workspaceId,
        p_target_language: input.targetLanguage,
        p_require_adult: input.requireAdult,
      });
    }
    return db.rpc("school_student_record", {
      p_class: input.workspaceId,
      p_target_language: input.targetLanguage,
      p_subject: input.subjectId,
      p_action: input.action,
      p_reason: input.reason,
    });
  };
};

Deno.serve((req) => handleSchoolScope(req, connect));
