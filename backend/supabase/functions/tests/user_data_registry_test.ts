// The user-data registry check (AS-1a; docs/app-store-submission-kit.md §5.3): every table column that can
// identify a learner must have a deletion or retention path. This scans EVERY migration (and the
// speech worker's schema) on each run, so a table another package adds later fails here until it is covered:
//   • a uuid `user_id` column in public or speech is covered by the main account sweep;
//   • any other learner column (a foreign key to auth.users not named user_id, an install id, a `subject`,
//     an owner/account/device reference, an email) must be in the explicit list, which must equal the
//     `explicit` list in `user_data_coverage()` (the same rule, checked live by the pg-check).
//   • separately authorized school columns belong to the school registry below.
// The live check (backend/tools/pg-check/account_deletion_check.sql) runs the function on a seeded database.

import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";

const MIGRATIONS = new URL("../../../migrations/", import.meta.url);
const SPEECH_SQL = new URL("../../../../speech-worker/sql/", import.meta.url);

/** The learner columns delete_user_data handles by name (schema.table.column), besides the user_id sweep. */
const EXPLICIT = [
  "public.events.install_id",
  "public.rewrite_usage.subject",
  "public.unplayable_reports.install_id",
  "public.anon_usage.subject",
  "public.account_deletions.retry_user_id",
  "public.ios_progress_snapshots.user_id",
  "public.conversation_sessions.user_id",
  "public.profiles.id",
  "speech.clips.user_id",
  // 0035: kept for accounting and unlinked (user_id set null), never deleted (monetization spec §10.2).
  "public.revenue_events.user_id",
  "public.store_subscriptions.user_id",
];

const SCHOOL_SCOPE = {
  "school.org_memberships.actor_id": "authorization; revoke with organization membership or remove with login",
  "school.enrollment_receipts.actor_id": "redemption receipt; remove with login",
  "school.class_memberships.actor_id": "authorization; revoke with class membership or remove with login",
  "school.support_class_grants.actor_id": "authorization; revoke with support grant or remove with login",
  "school.data_access_log.actor_id": "school audit; retain under the school's DPA and legal holds",
  "school.data_access_log.subject_id": "school audit; retain under the school's DPA and legal holds",
};

// School-owned records stay scoped to their DPA and legal holds, and have a cleanup path.
const SCHOOL_RECORDS = new Set([
  // Education-record audit identities follow the term and hold cleanup in 0062.
  "school.social_audit.actor_id",
]);

// OPEN DELETION GAPS (audit codex-school-0912, "account deletion coverage"; roadmap §10.3, item SCH-1).
// These learner columns have NO deletion or retention path yet: when a student's account is deleted, the
// rows stay. They pass here only while the school stack is dark (migrations 0048–0068 are not deployed).
// Never add to this list. SCH-1 sweeps or cascades each column and empties it BEFORE any school migration
// is deployed; the pin test at the end of this file fails if the list grows. `classroom_focus_plans.target_id`
// and the gradebook snapshots are part of the same gap (a `target_id` may name a student).
const SCHOOL_DELETION_GAPS = new Set([
  "public.classroom_activity_ledger.student_id",
  "public.classroom_assignments.target_id",
]);

const LEARNER_NAME = /^(user_id|install_id|subject|owner|owner_id|account_id|learner_id|created_by|device_id|device_token|email|actor_id|subject_id|child_ref)$|user_id$|install_id$|learner_id$/;

interface Column {
  file: string;
  table: string;
  column: string;
  type: string;
  authFk: boolean;
  authDeleteCascade?: boolean;
  authDeleteSetNull?: boolean;
}

function sqlFiles(dir: URL): { name: string; text: string }[] {
  let entries: { name: string; isFile: boolean }[];
  try {
    entries = [...Deno.readDirSync(dir)];
  } catch {
    return [];
  }
  return entries.filter((e) => e.isFile && e.name.endsWith(".sql")).map((e) => e.name).sort()
    .map((name) => ({ name, text: Deno.readTextFileSync(new URL(name, dir)) }));
}

function stripComments(sql: string): string {
  return sql.replace(/--[^\n]*/g, "");
}

/** Splits at top-level commas (outside parentheses and quotes). */
function splitTop(body: string): string[] {
  const out: string[] = [];
  let depth = 0;
  let quote = false;
  let cur = "";
  for (const ch of body) {
    if (ch === "'") quote = !quote;
    if (!quote) {
      if (ch === "(") depth++;
      if (ch === ")") depth--;
      if (ch === "," && depth === 0) {
        out.push(cur);
        cur = "";
        continue;
      }
    }
    cur += ch;
  }
  if (cur.trim()) out.push(cur);
  return out;
}

const CONSTRAINT = /^(primary|foreign|unique|check|constraint|exclude|like)\b/i;

/** Columns of every `create table` and `alter table … add column` in a migration. */
export function learnerColumns(file: string, sql: string): Column[] {
  const text = stripComments(sql);
  const cols: Column[] = [];
  const create = /create\s+table\s+(?:if\s+not\s+exists\s+)?([a-z_][a-z0-9_]*\.)?([a-z_][a-z0-9_]*)\s*\(/gi;
  let m: RegExpExecArray | null;
  while ((m = create.exec(text)) !== null) {
    const table = `${(m[1] ?? "public.").toLowerCase()}${m[2].toLowerCase()}`;
    let depth = 1;
    let i = create.lastIndex;
    for (; i < text.length && depth > 0; i++) {
      if (text[i] === "(") depth++;
      if (text[i] === ")") depth--;
    }
    const body = text.slice(create.lastIndex, i - 1);
    for (const raw of splitTop(body)) {
      const def = raw.trim().replace(/\s+/g, " ");
      if (!def) continue;
      if (CONSTRAINT.test(def)) {
        const fk = /foreign key \(([^)]*)\) references auth\.users/i.exec(def);
        if (fk) for (const c of fk[1].split(",")) cols.push({ file, table, column: c.trim().toLowerCase(), type: "uuid", authFk: true });
        continue;
      }
      const [name, type = ""] = def.split(" ");
      cols.push({ file, table, column: name.replace(/"/g, "").toLowerCase(), type: type.toLowerCase(), authFk: /references auth\.users/i.test(def),
        authDeleteCascade: /references auth\.users\s*\([^)]*\) on delete cascade\b/i.test(def),
        authDeleteSetNull: /references auth\.users\s*\([^)]*\) on delete set null\b/i.test(def) });
    }
  }
  const alter = /alter\s+table\s+(?:if\s+exists\s+)?(?:only\s+)?([a-z_][a-z0-9_]*\.)?([a-z_][a-z0-9_]*)\s+add\s+column\s+(?:if\s+not\s+exists\s+)?([a-z_][a-z0-9_]*)\s+([a-z0-9_]+)([^;,]*)/gi;
  while ((m = alter.exec(text)) !== null) {
    const table = `${(m[1] ?? "public.").toLowerCase()}${m[2].toLowerCase()}`;
    cols.push({ file, table, column: m[3].toLowerCase(), type: m[4].toLowerCase(), authFk: /references auth\.users/i.test(m[5]) });
  }
  return cols.filter((c) => {
    const name = `${c.table}.${c.column}`;
    return c.authFk || LEARNER_NAME.test(c.column) || SCHOOL_RECORDS.has(name) || SCHOOL_DELETION_GAPS.has(name);
  });
}

// Account deletion drops these school links through the declared auth foreign keys.
const SCHOOL_DISCUSSION_CASCADES = new Set([
  "school.discussion_posts.author_id",
  "school.discussion_identities.actor_id",
  "school.social_parent_links.parent_id",
  "school.social_ballots.learner_id",
  "school.discussion_reactions.author_id",
  "school.discussion_reports.reporter_id",
  "school.discussion_blocks.blocker_id",
  "school.discussion_blocks.blocked_id",
  "school.class_export_extra_grants.account_id",
]);

const LIVE_CLASS_ACCOUNT_CASCADES = new Set([
  "school.live_class_answers.student_id",
  "school.live_class_scores.student_id",
]);

function covered(c: Column): boolean {
  const schoolColumn = `${c.table}.${c.column}`;
  if (SCHOOL_DISCUSSION_CASCADES.has(schoolColumn) || LIVE_CLASS_ACCOUNT_CASCADES.has(schoolColumn)) {
    return c.authDeleteCascade === true;
  }
  if (schoolColumn === "school.discussion_moderation_audit.actor_id") return c.authDeleteSetNull === true;
  // The school cleanup worker needs the origin until it removes private objects and the reservation.
  if (schoolColumn === "school.class_media_reservations.account_id") return c.type === "uuid";
  // Expiry removes the artifacts before account-deleted export tombstones can be purged.
  if (schoolColumn === "school.class_export_jobs.account_id") return c.type === "uuid";

  if (Object.hasOwn(SCHOOL_SCOPE, schoolColumn) || SCHOOL_RECORDS.has(schoolColumn)) return true;
  if (SCHOOL_DELETION_GAPS.has(schoolColumn)) return true; // Tolerated while the school stack is dark; see the list.
  if (schoolColumn === "school.class_export_audit.actor_id") return c.type === "uuid"; // 0052 purge_class_export_audit.
  // 0044: Kids rows hang off the parent's family. families.user_id cascades from auth.users and delete_user_data's
  // guarded Kids block deletes the family; consent_records cascade from the family (family_id on delete cascade).
  if (schoolColumn === "kids.families.user_id") return c.authDeleteCascade === true;
  if (schoolColumn === "kids.consent_records.user_id") return c.type === "uuid";
  // 0080: an HQ owner-admin's audit row keeps the bare uuid (no FK) after their account goes; never a learner.
  if (schoolColumn === "public.hq_audit_log.actor_id") return c.type === "uuid" && !c.authFk;
  // 0081: the id of the ops_alerts row or hq_approvals row a notification was about; never a learner.
  if (schoolColumn === "public.hq_notifications.subject_id") return c.type === "bigint" && !c.authFk;
  if (schoolColumn === "public.classroom_assignments.subject_id") return c.type === "text"; // Content item or concept.
  if (EXPLICIT.includes(`${c.table}.${c.column}`)) return true;
  if (c.table === "school.classroom_join_codes" && (c.column === "issuer_id" || c.column === "learner_id")) {
    return c.authDeleteCascade === true;
  }
  return /^(public|speech)\./.test(c.table) && c.column === "user_id" && c.type === "uuid";
}

const files = [...sqlFiles(MIGRATIONS), ...sqlFiles(SPEECH_SQL).map((f) => ({ ...f, name: `speech-worker/${f.name}` }))];

Deno.test("registry: the scan sees the known learner tables", () => {
  assert(files.length >= 20, "the migrations are readable");
  const all = files.flatMap((f) => learnerColumns(f.name, f.text));
  const tables = new Set(all.map((c) => c.table));
  for (const t of ["public.events", "public.user_seen", "public.user_follows", "public.proxy_usage", "public.rewrite_usage",
    "public.user_consents", "public.ai_reports", "public.speak_transcribe_sessions", "public.lesson_outcome_votes", "speech.clips"]) {
    assert(tables.has(t), `${t} is found by the scan`);
  }
});

Deno.test("registry: every learner column in every migration has a scoped disposition", () => {
  const uncovered = files.flatMap((f) => learnerColumns(f.name, f.text)).filter((c) => !covered(c));
  assertEquals(
    uncovered.map((c) => `${c.file}: ${c.table}.${c.column} (${c.type}${c.authFk ? ", references auth.users" : ""})`),
    [],
    "name the learner column user_id (uuid) so the sweep covers it, or handle it explicitly in delete_user_data and add it to " +
      "EXPLICIT here and to the explicit list in user_data_coverage()",
  );
});

/** The newest migration that (re-)creates `public.<name>`: what a fresh database ends with (0021, 0028, 0035, …). */
function latestDefinition(name: string): { file: string; sql: string } {
  const head = new RegExp(`create or replace function public\\.${name}\\(`);
  const hits = sqlFiles(MIGRATIONS).filter((f) => !f.name.includes("OWNER_APPROVAL") && head.test(stripComments(f.text)));
  assert(hits.length > 0, `${name} is defined in a migration`);
  const last = hits[hits.length - 1];
  return { file: last.name, sql: stripComments(last.text) };
}

Deno.test("registry: the explicit list matches user_data_coverage() and delete_user_data handles each one", () => {
  const coverage = latestDefinition("user_data_coverage");
  const block = /explicit\(s, t, col, how\) as \(values([\s\S]*?)\n\s*\)\n/.exec(coverage.sql);
  assert(block, `the explicit list is in ${coverage.file}`);
  const listed = [...block[1].matchAll(/\('([a-z_]+)', '([a-z_]+)', '([a-z_]+)'/g)].map((m) => `${m[1]}.${m[2]}.${m[3]}`).sort();
  assertEquals(listed, [...EXPLICIT].sort());
  const latest = latestDefinition("delete_user_data");
  const fn = /create or replace function public\.delete_user_data[\s\S]*?\n\$\$;/.exec(latest.sql)?.[0] ?? "";
  const sql = stripComments(Deno.readTextFileSync(new URL("0021_app_store_blockers.sql", MIGRATIONS)));
  assert(/delete from public\.events\s+where user_id = p_user or \(user_id is null and install_id = any\(v_installs\)\)/.test(fn));
  assert(fn.includes("delete from public.rewrite_usage where subject = any(v_subjects)"));
  assert(fn.includes("delete from public.unplayable_reports where install_id = any($1)' using v_installs"), "0026's install reports");
  assert(fn.includes("delete from public.anon_usage where subject = any($1)' using v_subjects"), "0027's signed-out allowance rows");
  const guest = /create or replace function public\.delete_install_data[\s\S]*?\n\$\$;/.exec(sql)?.[0] ?? "";
  assert(guest.includes("delete from public.unplayable_reports where install_id = $1"), "a guest's install reports");
  assert(guest.includes("delete from public.anon_usage where subject = $1"), "a guest's signed-out allowance rows");
  assert(fn.includes("delete from public.ios_progress_snapshots where user_id::text = $1::text"), "the snapshot table predates the migrations");
  assert(fn.includes("delete from public.conversation_sessions where user_id::text = $1::text"), "the legacy conversation table (0028)");
  assert(fn.includes("delete from speech.clips"));
  assert(fn.includes("c.column_name = 'user_id'") && fn.includes("c.data_type = 'uuid'"), "the sweep");
});

Deno.test("registry: account deletion keeps financial records, unlinked (0035; monetization §10.2, privacy policy §8)", () => {
  const latest = latestDefinition("delete_user_data");
  const fn = /create or replace function public\.delete_user_data[\s\S]*?\n\$\$;/.exec(latest.sql)?.[0] ?? "";
  assert(fn.includes("update public.revenue_events set user_id = null where user_id = $1"), "revenue rows are unlinked");
  assert(fn.includes("update public.store_subscriptions set user_id = null, app_account_token = null"), "subscription rows are unlinked");
  assert(/not \(c\.table_schema = 'public' and c\.table_name in \('revenue_events', 'store_subscriptions'\)\)/.test(fn),
    "the sweep skips the financial tables");
  // The unlinking runs before the sweep (which would otherwise delete them).
  assert(fn.indexOf("update public.revenue_events") < fn.indexOf("for r in"), "unlinked before the sweep");
  assert(!/delete from public\.(revenue_events|store_subscriptions)/.test(fn), "never deleted by name");
});

Deno.test("registry: the parser catches a learner column that is not named user_id", () => {
  const sql = `create table if not exists public.push_tokens (
    learner uuid not null references auth.users (id) on delete cascade,
    device_token text not null, primary key (learner, device_token));
    alter table public.extra add column if not exists owner_id uuid references auth.users (id);
    create table public.ok (user_id uuid not null, x text, check (x <> ''));`;
  const cols = learnerColumns("x.sql", sql).filter((c) => !covered(c)).map((c) => `${c.table}.${c.column}`);
  assertEquals(cols, ["public.push_tokens.learner", "public.push_tokens.device_token", "public.extra.owner_id"]);
});


Deno.test("registry: private classroom join codes cascade on staff or learner deletion", () => {
  const migration = files.find((file) => file.name === "0056_classroom_join_codes.sql");
  assert(migration);
  const parties = learnerColumns(migration.name, migration.text).filter((column) =>
    column.table === "school.classroom_join_codes" && ["issuer_id", "learner_id"].includes(column.column)
  );
  assertEquals(parties.map((column) => column.column).sort(), ["issuer_id", "learner_id"]);
  assert(parties.every((column) => column.authFk && column.authDeleteCascade && covered(column)));
});

Deno.test("registry: the main account sweep does not cover learner keys in independent stores", () => {
  const sql = `create table school.data_access_log (actor_id uuid not null, subject_id uuid not null);
    create table school.pending_work (user_id uuid not null);
    create table kids.profiles (child_ref uuid not null);`;
  const cols = learnerColumns("scope.sql", sql);
  assertEquals(cols.filter(covered).map((c) => `${c.table}.${c.column}`), [
    "school.data_access_log.actor_id", "school.data_access_log.subject_id",
  ]);
  assertEquals(cols.filter((c) => !covered(c)).map((c) => `${c.table}.${c.column}`), [
    "school.pending_work.user_id", "kids.profiles.child_ref",
  ]);
});

Deno.test("registry: the open school deletion gaps are pinned and may only shrink (SCH-1, before any school deploy)", () => {
  const allowed = ["public.classroom_activity_ledger.student_id", "public.classroom_assignments.target_id"];
  assert([...SCHOOL_DELETION_GAPS].every((column) => allowed.includes(column)), "no new deletion gap may be exempted");
  assert([...SCHOOL_DELETION_GAPS].every((column) => !SCHOOL_RECORDS.has(column) && !Object.hasOwn(SCHOOL_SCOPE, column)),
    "a gap is not a retention scope");
});
