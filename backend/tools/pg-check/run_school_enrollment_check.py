#!/usr/bin/env python3
"""Verify the S08 enrollment transaction against a disposable PostgreSQL 17."""

from contextlib import contextmanager
import os
from pathlib import Path
import secrets
import subprocess
import time

HERE = Path(__file__).resolve().parent
MIGRATIONS = HERE.parent.parent / "migrations"
A = "41000000-0000-4000-8000-000000000001"
B = "41000000-0000-4000-8000-000000000002"
SCHOOL = "42000000-0000-4000-8000-000000000001"
ACTOR = "43000000-0000-4000-8000-000000000001"
FIRST = "44000000-0000-4000-8000-000000000001"
FRESH = "44000000-0000-4000-8000-000000000002"
OTHER = "44000000-0000-4000-8000-000000000003"
ALREADY_ENROLLED = "44000000-0000-4000-8000-000000000004"


def enroll(operation, *, classroom=A, school=SCHOOL, target="fr", age="'18_plus'"):
    return f"school.enroll_student('{classroom}', '{school}', '{target}', '{ACTOR}', '{operation}', {age})"


def expect(label, condition):
    if not condition:
        raise AssertionError(label)
    print(label, flush=True)


def require_state(expression, state):
    # Raise an unhandled P0001 if the protected statement succeeds or rejects
    # with a different SQLSTATE.
    return f"""do $test$ begin
  perform {expression};
  raise exception 'expected {state}';
exception when sqlstate '{state}' then null;
end $test$;"""


class Database:
    def __init__(self, name):
        self.name = name

    def command(self, label):
        return ["docker", "exec", "-i", "-e", f"PGAPPNAME={label}",
                "-e", "PGOPTIONS=-c statement_timeout=20000", self.name,
                "psql", "-XqAt", "-v", "ON_ERROR_STOP=1", "-U", "postgres"]

    def query(self, sql):
        return subprocess.run(self.command("assertion"), input=sql, text=True,
                              stdout=subprocess.PIPE, check=True, timeout=25).stdout.strip()

    @contextmanager
    def transaction(self, sql):
        with subprocess.Popen(self.command("lock-holder"), stdin=subprocess.PIPE,
                              stdout=subprocess.PIPE, text=True) as connection:
            assert connection.stdin and connection.stdout
            connection.stdin.write(f"begin;\n{sql}\n\\echo held\n")
            connection.stdin.flush()
            try:
                for line in connection.stdout:
                    if line.strip() == "held":
                        break
                else:
                    raise RuntimeError("lock holder exited before acquiring the class lock")
                yield
                connection.stdin.write("commit;\n\\q\n")
                connection.stdin.flush()
                if connection.wait(timeout=25) != 0:
                    raise RuntimeError("lock holder failed to commit")
            finally:
                if connection.poll() is None:
                    connection.stdin.close()

    def locked_race(self, holder, contender):
        # The worker remains open after the lock-holder commits so its result
        # can be read without either process waiting on the wrong context.
        child = None
        try:
            with self.transaction(holder):
                child = subprocess.Popen([*self.command("contender"), "-c", contender],
                                         stdout=subprocess.PIPE, text=True)
                for _ in range(70):
                    if self.query("""
                        select exists (
                          select 1 from pg_stat_activity waiter, pg_stat_activity holder
                          where waiter.application_name = 'contender'
                            and holder.application_name = 'lock-holder'
                            and holder.pid = any(pg_blocking_pids(waiter.pid))
                        );""") == "t":
                        break
                    if child.poll() is not None:
                        raise RuntimeError("contender completed before waiting for the class lock")
                    time.sleep(0.05)
                else:
                    raise RuntimeError("contender did not wait on the class lock")
            output, _ = child.communicate(timeout=25)
            if child.returncode:
                raise RuntimeError("contender failed")
            return output.strip()
        finally:
            if child is not None and child.poll() is None:
                child.kill()
                child.communicate(timeout=25)


def verify(db):
    db.query(f"""
insert into auth.users (id) values ('{ACTOR}');
insert into school.orgs (id, kind) values ('{SCHOOL}', 'school');
insert into public.classrooms (
  id, organization_id, name, grade, target_language, target_level, term_starts_at,
  term_ends_at, lifecycle_state, lifecycle_effective_at
)
select id, '{SCHOOL}', 'Synthetic French classroom', 'higher_ed', 'fr', 'A1',
       now() - interval '3 days', now() + interval '3 days', 'active', now() - interval '3 days'
from (values ('{A}'::uuid), ('{B}'::uuid)) fixtures(id);
insert into school.class_memberships (actor_id, class_id, role, age_band, valid_from)
values ('{ACTOR}', '{B}', 'student', '18_plus', now() - interval '1 day');
""")
    call = enroll(FIRST)
    db.query(f"set role authenticated; {require_state(call, '42501')}")
    db.query(f"set role anon; {require_state(call, '42501')}")
    expect("anonymous and authenticated clients cannot issue enrollment", True)
    for invalid in (enroll(FIRST, target="de"), enroll(FIRST, school=B), enroll(FIRST, age="null"),
                    enroll(FIRST, age="'under_13'")):
        db.query(f"set role service_role; {require_state(invalid, 'OK403')}")
    db.query(f"""
update public.classrooms set term_ends_at = now() - interval '1 day' where id = '{A}';
set role service_role; {require_state(call, 'OK403')}
reset role;
update public.classrooms set term_ends_at = now() + interval '3 days', grade = '10' where id = '{A}';
set role service_role; {require_state(call, 'OK403')}
reset role;
update public.classrooms set grade = 'higher_ed' where id = '{A}';
""")
    expect("mismatched school/target, unverified age, ended term and K–12 deny enrollment", True)

    service = "set local role service_role;"
    db.query(f"begin; {service} select {call}; rollback;")
    expect("rolling back redemption rolls back both the grant and receipt", db.query(f"""
select not exists (select 1 from school.class_memberships where class_id = '{A}')
   and not exists (select 1 from school.enrollment_receipts where operation_id = '{FIRST}');""") == "t")
    initial = db.locked_race(f"{service} select {call};", f"set role service_role; select {call};")
    repeat = db.query(f"set role service_role; select {call};")
    expect("duplicate waits for class lock and committed retry returns the original grant", initial == repeat and len(initial) == 36)
    expect("duplicate enrollment persisted exactly one A grant and one receipt", db.query(f"""
select (select count(*) from school.class_memberships where class_id = '{A}') = 1
   and (select count(*) from school.enrollment_receipts where operation_id = '{FIRST}') = 1;""") == "t")
    db.query(f"set role service_role; {require_state(enroll(FIRST, classroom=B), 'OK409')}")
    expect("same actor and operation with a different class is rejected", True)
    expect("separate redemption while already enrolled keeps one active grant",
           db.query(f"set role service_role; select {enroll(ALREADY_ENROLLED)};") == initial)

    db.query(f"update school.class_memberships set revoked_at = clock_timestamp() where id = '{initial}';")
    expect("retry after revocation returns the retired grant ID", db.query(f"set role service_role; select {call};") == initial)
    replacement = db.query(f"set role service_role; select {enroll(FRESH)};")
    b_grant = db.query(f"select id from school.class_memberships where class_id = '{B}' and actor_id = '{ACTOR}';")
    expect("fresh operation issues a distinct grant", len(replacement) == 36 and replacement != initial)

    def can_write(grant, classroom):
        return f"public.school_class_grant('{grant}', '{classroom}', 'fr', 'student', 'use_workspace')"

    claim = f"set request.jwt.claim.sub = '{ACTOR}'; set role authenticated;"
    writes = db.query(f"""
create temporary table fixture_writes (origin uuid);
grant insert, select on fixture_writes to authenticated;
{claim}
insert into fixture_writes select '{A}' where {can_write(initial, A)};
insert into fixture_writes select '{A}' where {can_write(replacement, A)};
insert into fixture_writes select '{B}' where {can_write(b_grant, B)};
select array_agg(origin order by origin) from fixture_writes;
""")
    expect("old A writes are withheld while replacement A and original B remain usable", writes == f"{{{A},{B}}}")

    archived = f"update public.classrooms set lifecycle_state = 'archiving' where id = '{A}';"
    after_archive = db.locked_race(archived, f"""
set role service_role;
select {enroll(FRESH)};
{require_state(enroll(OTHER), 'OK403')}""")
    expect("archiving wins the class lock and refuses new enrollment while exact retry keeps its receipt", after_archive == replacement)
    expect("archive denies both A grants and leaves B available", db.query(f"""
{claim} select not {can_write(initial, A)} and not {can_write(replacement, A)} and {can_write(b_grant, B)};""") == "t")
    expect("account teardown deletes enrollment receipts and grants", db.query(f"""
delete from auth.users where id = '{ACTOR}';
select not exists (select 1 from school.enrollment_receipts where actor_id = '{ACTOR}')
   and not exists (select 1 from school.class_memberships where actor_id = '{ACTOR}');""") == "t")


def main():
    name = f"okiri-enrollment-{secrets.token_hex(4)}"
    image = os.environ.get("PG_IMAGE", "postgres:17")
    subprocess.run(["docker", "run", "-d", "--rm", "--name", name, "-e",
                    "POSTGRES_PASSWORD=local_enrollment_check", image], check=True, stdout=subprocess.DEVNULL)
    try:
        for _ in range(60):
            probe = subprocess.run(["docker", "exec", name, "pg_isready", "-h", "127.0.0.1", "-U", "postgres"],
                                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            if probe.returncode == 0:
                break
            time.sleep(0.5)
        else:
            raise RuntimeError("PostgreSQL did not start")
        db = Database(name)
        db.query((HERE / "supabase_stubs.sql").read_text())
        for migration in ("0002_clip_pool_schema", "0003_clip_pool_rls", "0004_measurement_events",
                          "0007_languages", "0048_school_organizations"):
            db.query((MIGRATIONS / f"{migration}.sql").read_text())
        db.query((HERE / "school_classroom_local_fixture.sql").read_text())
        db.query((MIGRATIONS / "0050_school_roster.sql").read_text())
        verify(db)
    finally:
        subprocess.run(["docker", "rm", "-f", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


if __name__ == "__main__":
    main()
