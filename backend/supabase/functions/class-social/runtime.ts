import postgres from "npm:postgres@3.4.7";
import { adminClient, callerUserId, json, preflight, requireSecret } from "../_shared/runtime.ts";
import { DEFAULT_DISCUSSION_POLICY, effectiveDiscussionPolicy, validDiscussionLimits } from "../_shared/class_discussion.ts";
import { audit, authorization, bad, type Body, deny, id, keys, type Scope, SocialError, teacher, type Tx } from "./scope.ts";
import { messages } from "./messages.ts";
import { polls } from "./polls.ts";
import { shares, socialRecipients } from "./shares.ts";

type SchoolChecks = Pick<Scope, "scanner" | "safeguard">;

function verifiedMfa(req: Request, accountId: string) {
  try {
    const raw = req.headers.get("authorization")!.split(".")[1].replaceAll(
      "-",
      "+",
    ).replaceAll("_", "/");
    const claims = JSON.parse(atob(raw));
    return claims.sub === accountId && claims.aal === "aal2";
  } catch {
    return false;
  }
}
async function body(req: Request): Promise<Body> {
  const reader = req.body?.getReader();
  if (!reader) bad();
  const chunks: Uint8Array[] = [];
  let size = 0;
  while (true) {
    const part = await reader.read();
    if (part.done) break;
    size += part.value.length;
    if (size > 16384) {
      await reader.cancel();
      throw new SocialError(413, "request_too_large");
    }
    chunks.push(part.value);
  }
  try {
    const bytes = new Uint8Array(size);
    let pos = 0;
    for (const part of chunks) {
      bytes.set(part, pos);
      pos += part.length;
    }
    const parsed = JSON.parse(
      new TextDecoder("utf-8", { fatal: true }).decode(bytes),
    );
    if (parsed?.v !== 1 || typeof parsed.action !== "string") bad();
    return parsed;
  } catch {
    return bad();
  }
}
async function route(s: Scope, b: Body) {
  switch (b.action) {
    case "settings":
      keys(b);
      return {
        messagingEnabled: s.messagingEnabled,
        canEnableMessaging: s.messagingAllowed,
        sharesMode: s.sharesMode,
        canEnableShares: s.sharesAllowed,
        pollsAllowed: s.pollsAllowed,
        allowsItemAttachments: s.attachments,
      };
    case "configure": {
      keys(b, "messagingEnabled", "sharesMode");
      if (!teacher(s)) deny();
      if (
        typeof b.messagingEnabled !== "boolean" ||
        (b.sharesMode !== "off" && b.sharesMode !== "class" &&
          b.sharesMode !== "staff")
      ) bad();
      if (
        (!s.messagingAllowed && b.messagingEnabled) ||
        (!s.sharesAllowed && b.sharesMode !== "off")
      ) deny();
      await s
        .tx`insert into school.social_settings(class_id,messaging_enabled,shares_mode)
        values(${s.classId},${b.messagingEnabled},${b.sharesMode}) on conflict(class_id) do update
        set messaging_enabled=excluded.messaging_enabled,shares_mode=excluded.shares_mode`;
      await audit(s, "configure");
      return { messagingEnabled: b.messagingEnabled, sharesMode: b.sharesMode };
    }
    case "recipients":
      keys(b);
      return await socialRecipients(s);
    case "listPolls":
    case "createPoll":
    case "vote":
      return await polls(s, b);
    case "listThreads":
    case "listMessages":
    case "startThread":
    case "reply":
    case "reportMessage":
    case "messageIncidents":
    case "removeMessage":
    case "parentCopies":
      return await messages(s, b);
    case "sendableItems":
    case "shelf":
    case "sendItem":
    case "receiveShares":
      return await shares(s, b);
    default:
      return bad();
  }
}
export async function runSocialAction(
  tx: Tx,
  accountId: string,
  aal2: boolean,
  b: Body,
  checks: SchoolChecks = {},
) {
  const classId = id(b.classId), grantId = id(b.grantId);
  const parent = b.action === "parentCopies";
  async function grant() {
    if (!parent) {
      return await authorization(tx, classId, accountId, aal2, grantId);
    }
    const [link] = await tx`select m.actor_id from school.social_parent_links l
      join school.class_memberships m on m.id=l.grant_id and m.role='student' and m.age_band='13_17'
      join school.social_policy p on p.class_id=m.class_id and p.parent_copies_allowed
      where l.parent_id=${accountId} and l.grant_id=${grantId} and m.class_id=${classId} and l.valid_until>clock_timestamp()
      for share of l`;
    return link ? await authorization(tx, classId, link.actor_id, false, grantId) : null;
  }
  if (!await grant()) deny();
  await tx`select id from public.classrooms where id=${classId} for no key update`;
  await tx`select id from school.class_memberships where class_id=${classId} for share`;
  const g = await grant();
  if (!g) deny();
  if (
    !validDiscussionLimits(g.limits ?? {}) ||
    !validDiscussionLimits(g.policy ?? {})
  ) deny();
  const policy = effectiveDiscussionPolicy({
    ...DEFAULT_DISCUSSION_POLICY,
    ...g.policy,
  }, g.limits ?? {});
  if (
    policy.closed &&
    (policy.closedRead === "none" ||
      ((g.role === "student") && policy.closedRead !== "members"))
  ) deny();
  const window = policy.postingWindow, now = Date.now();
  const scope: Scope = {
    tx,
    classId,
    grantId,
    accountId,
    orgId: g.organization_id,
    language: g.target_language,
    role: parent ? "parent" : g.role,
    pollsAllowed: g.polls_allowed === true,
    messagingAllowed: g.messaging_allowed === true,
    messagingEnabled: g.messaging_allowed === true &&
      g.messaging_enabled === true,
    sharesAllowed: g.shares_allowed === true,
    sharesMode: g.shares_allowed ? (g.shares_mode ?? "off") : "off",
    teenAllowed: g.teen_social_allowed === true,
    attachments: g.item_attachments_allowed === true,
    writable: !policy.closed &&
      (!window ||
        (now >= Date.parse(window.opensAt) &&
          now < Date.parse(window.closesAt))),
    studentPosting: policy.studentPosting !== "off",
    ...checks,
  };
  const result = await route(scope, b);
  if (Date.now() >= g.valid_until.getTime() || !await grant()) deny();
  return result;
}
export function createSocialEndpoint(checks: SchoolChecks = {}) {
  let db: postgres.Sql | undefined;
  return async (req: Request) => {
    const cors = preflight(req);
    if (cors) return cors;
    const respond = (v: unknown, status = 200) => json(v, status, { "cache-control": "no-store" });
    try {
      if (req.method !== "POST") {
        throw new SocialError(405, "method_not_allowed");
      }
      if (!req.headers.has("authorization")) {
        throw new SocialError(401, "authentication_required");
      }
      const accountId = await callerUserId(req, adminClient());
      if (!accountId) throw new SocialError(401, "authentication_required");
      const b = await body(req);
      db ??= postgres(requireSecret("SUPABASE_DB_URL"), {
        max: 3,
        prepare: false,
        idle_timeout: 3,
        connect_timeout: 5,
      });
      const aal2 = verifiedMfa(req, accountId);
      for (let attempt = 0;; attempt++) {
        try {
          const result = await db.begin("isolation level serializable", async (tx) => {
            await tx`set local lock_timeout='3s'`;
            return await runSocialAction(tx, accountId, aal2, b, checks);
          });
          return respond({ v: 1, ...result });
        } catch (error) {
          // Re-read the committed receipt and grants after a concurrent write to the same operation.
          if (attempt >= 2 || !(error instanceof postgres.PostgresError) || !["40001", "23505"].includes(error.code)) throw error;
        }
      }
    } catch (e) {
      return e instanceof SocialError ? respond({ v: 1, error: e.message }, e.status) : respond({ v: 1, error: "social_unavailable" }, 503);
    }
  };
}
