#!/usr/bin/env python3
"""Run the published school-scope Edge entry point with real local Auth and PostgREST."""

import argparse
import base64
from contextlib import contextmanager
import hashlib
import hmac
import http.server
import json
import os
from pathlib import Path
import secrets
import socket
import struct
import subprocess
import tempfile
import threading
import time
import urllib.error
import urllib.request

ROOT = Path(__file__).resolve().parents[3]
CLASS_A = "10000000-0000-4000-8000-0000000000a1"
CLASS_B = "10000000-0000-4000-8000-0000000000b1"
IMAGE_AUTH = "supabase/gotrue:v2.177.0"
IMAGE_REST = "postgrest/postgrest:v12.2.12"


def run(*args, **kwargs):
    return subprocess.run(args, check=True, **kwargs)


def git_show(ref, path):
    return run("git", "-C", str(ROOT), "show", f"{ref}:{path}", capture_output=True, text=True).stdout


def request(url, data=None, token=None, headers=None):
    req = urllib.request.Request(url, None if data is None else json.dumps(data).encode(), {
        "content-type": "application/json", **(headers or {}), **({"authorization": f"Bearer {token}"} if token else {}),
    })
    try:
        response = urllib.request.urlopen(req, timeout=10)
    except urllib.error.HTTPError as error:
        response = error
    with response:
        return response.status, json.loads(response.read()), response.headers


def wait_for(check, label):
    for _ in range(100):
        if check():
            return
        time.sleep(0.2)
    raise RuntimeError(f"Timed out waiting for {label}")


def expect(name, condition):
    if not condition:
        raise AssertionError(name)
    print(name, flush=True)


@contextmanager
def services(roster_ref, classroom_ref):
    prefix = f"okiri-school-scope-{secrets.token_hex(4)}"
    db, auth, rest = (f"{prefix}-{service}" for service in ("db", "auth", "rest"))
    password = secrets.token_hex(16)
    jwt_secret = secrets.token_hex(32)

    def start(name, image, env, *options):
        flags = [flag for key, value in env.items() for flag in ("-e", f"{key}={value}")]
        run("docker", "run", "-d", "--rm", "--name", name, "--network", prefix, *options, *flags, image,
            stdout=subprocess.DEVNULL)

    def psql(sql):
        return run("docker", "exec", "-i", db, "psql", "-v", "ON_ERROR_STOP=1", "-XqAt", "-U", "postgres",
                   input=sql, stdout=subprocess.PIPE, text=True).stdout.strip()

    def url(name, port):
        address = run("docker", "port", name, f"{port}/tcp", capture_output=True, text=True).stdout.strip()
        return f"http://{address}"

    run("docker", "network", "create", prefix, stdout=subprocess.DEVNULL)
    try:
        start(db, "postgres:17", {"POSTGRES_PASSWORD": password}, "--network-alias", "database")
        wait_for(lambda: subprocess.run(["docker", "exec", db, "pg_isready", "-h", "127.0.0.1", "-U", "postgres"],
                                        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0, "PostgreSQL")
        psql(f"""
create role anon nologin;
create role authenticated nologin;
create role service_role nologin bypassrls;
create role authenticator noinherit login password '{password}';
grant anon, authenticated, service_role to authenticator;
create schema auth;
alter role postgres set search_path = auth, public;
grant usage on schema auth, public to anon, authenticated, service_role;
alter default privileges in schema public grant all on tables to service_role;
alter default privileges in schema public grant all on sequences to service_role;
""")
        start(auth, IMAGE_AUTH, {
            "GOTRUE_API_HOST": "0.0.0.0", "GOTRUE_API_PORT": "9999", "GOTRUE_SITE_URL": "http://localhost",
            "API_EXTERNAL_URL": "http://localhost", "GOTRUE_DB_DRIVER": "postgres", "GOTRUE_DB_NAMESPACE": "auth",
            "GOTRUE_DB_DATABASE_URL": f"postgres://postgres:{password}@database:5432/postgres",
            "GOTRUE_JWT_SECRET": jwt_secret, "GOTRUE_JWT_AUD": "authenticated", "GOTRUE_JWT_DEFAULT_GROUP_NAME": "authenticated",
            "GOTRUE_EXTERNAL_EMAIL_ENABLED": "true", "GOTRUE_MAILER_AUTOCONFIRM": "true",
            "GOTRUE_MFA_TOTP_ENROLL_ENABLED": "true", "GOTRUE_MFA_TOTP_VERIFY_ENABLED": "true",
        }, "-p", "127.0.0.1::9999")
        auth_url = url(auth, 9999)

        def auth_ready():
            try:
                return request(f"{auth_url}/health")[0] == 200
            except OSError:
                return False

        wait_for(auth_ready, "Supabase Auth")
        migrations = [
            *((roster_ref, migration) for migration in (
                "0002_clip_pool_schema", "0003_clip_pool_rls", "0004_measurement_events", "0007_languages", "0048_school_organizations",
            )),
            (classroom_ref, "0049_classrooms"), (roster_ref, "0050_school_roster"),
            (classroom_ref, "0051_classroom_assignments_activity"),
        ]
        for ref, migration in migrations:
            psql(git_show(ref, f"backend/migrations/{migration}.sql"))
        start(rest, IMAGE_REST, {
            "PGRST_DB_URI": f"postgres://authenticator:{password}@database:5432/postgres", "PGRST_DB_ANON_ROLE": "anon",
            "PGRST_JWT_SECRET": jwt_secret, "PGRST_DB_TX_END": "commit-allow-override",
        }, "-p", "127.0.0.1::3000")
        yield auth_url, url(rest, 3000), psql
    finally:
        subprocess.run(["docker", "rm", "-f", rest, auth, db], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        subprocess.run(["docker", "network", "rm", prefix], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


@contextmanager
def edge_server(auth, rest, root, deno):
    # Both Supabase services bind to loopback. Expose just their usual SDK URL prefixes.
    class Gateway(http.server.BaseHTTPRequestHandler):
        def do_GET(self):
            self.forward()

        def do_POST(self):
            self.forward()

        def log_message(self, *_):
            return

        def forward(self):
            if self.path.startswith("/auth/v1/"):
                dest = auth + self.path.removeprefix("/auth/v1")
            elif self.path.startswith("/rest/v1/"):
                dest = rest + self.path.removeprefix("/rest/v1")
            else:
                self.send_error(404)
                return
            length = self.headers.get("content-length")
            payload = self.rfile.read(int(length)) if length else None
            req = urllib.request.Request(dest, payload, {k: v for k, v in self.headers.items() if k.lower() != "host"},
                                         method=self.command)
            try:
                response = urllib.request.urlopen(req, timeout=10)
            except urllib.error.HTTPError as error:
                response = error
            with response:
                self.send_response(response.status)
                self.send_header("content-type", "application/json")
                self.end_headers()
                self.wfile.write(response.read())

    proxy = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Gateway)
    threading.Thread(target=proxy.serve_forever, daemon=True).start()
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        port = listener.getsockname()[1]
    functions = root / "backend/supabase/functions"
    wrapper = root / "edge.ts"
    wrapper.write_text(f'''const serve = Deno.serve;
Deno.serve = ((handler) => serve({{ hostname: "127.0.0.1", port: {port} }}, handler)) as typeof Deno.serve;
await import({json.dumps((functions / 'school-scope/index.ts').as_uri())});
''')
    env = {**os.environ, "SUPABASE_URL": f"http://127.0.0.1:{proxy.server_port}", "SUPABASE_ANON_KEY": "local-fixture-key"}
    env.setdefault("DENO_TLS_CA_STORE", "system")
    with subprocess.Popen([deno, "run", "--config", str(functions / "deno.json"), "--allow-env", "--allow-net=127.0.0.1", str(wrapper)],
                          cwd=functions, env=env) as server:
        def listening():
            if server.poll() is not None:
                raise RuntimeError("The school-scope Edge process exited")
            try:
                with socket.create_connection(("127.0.0.1", port), 0.2):
                    return True
            except OSError:
                return False

        try:
            wait_for(listening, "school-scope")
            yield f"http://127.0.0.1:{port}/functions/v1/school-scope"
        finally:
            server.terminate()
            proxy.shutdown()
            proxy.server_close()


def claims(token):
    segment = token.split(".")[1]
    return json.loads(base64.urlsafe_b64decode(segment + "=" * (-len(segment) % 4)))


def signed_in_fixtures(auth, psql):
    accounts = {}
    ids = {}
    for actor in ("teacher", "student", "b_student", "teen"):
        status, session, _ = request(f"{auth}/signup", {"email": f"{actor}@example.test", "password": secrets.token_urlsafe(24)})
        expect(f"created local {actor} session", status == 200 and session.get("access_token"))
        accounts[actor] = session["access_token"]
        ids[actor] = claims(accounts[actor])["sub"]
    school = "25000000-0000-4000-8000-000000000001"
    receipts = psql(f"""
begin;
insert into school.orgs (id, kind) values ('{school}', 'school');
insert into public.classrooms (id, organization_id, name, target_language, target_level, grade, term_starts_at, term_ends_at,
  lifecycle_state, lifecycle_effective_at)
values ('{CLASS_A}', '{school}', 'Synthetic French A', 'fr', 'A1', 'higher_ed', now() - interval '2 days',
        now() + interval '2 days', 'active', now() - interval '2 days'),
       ('{CLASS_B}', '{school}', 'Synthetic French B', 'fr', 'A1', 'higher_ed', now() - interval '2 days',
        now() + interval '2 days', 'active', now() - interval '2 days');
insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
values ('{CLASS_A}', '{ids['teacher']}', 'teacher', null, now() - interval '2 days'),
       ('{CLASS_A}', '{ids['student']}', 'student', '18_plus', now() - interval '2 days'),
       ('{CLASS_B}', '{ids['student']}', 'student', '18_plus', now() - interval '2 days'),
       ('{CLASS_B}', '{ids['b_student']}', 'student', '18_plus', now() - interval '2 days'),
       ('{CLASS_A}', '{ids['teen']}', 'student', '13_17', now() - interval '2 days');
set local role service_role;
select public.persist_classroom_activity(
  class_id, actor_id, id, age_band, gen_random_uuid(), gen_random_uuid(), null, 'fr', 'synthetic-item', 'presentational',
  true, false, null, false, case when class_id = '{CLASS_A}' then 80 else 400 end, now() - interval '1 day', 1
) ->> 'status'
from school.class_memberships where actor_id = '{ids['student']}';
reset role;
insert into public.events(user_id, install_id, session_id, event_name, properties, client_ts)
values ('{ids['student']}', gen_random_uuid(), 'personal-speak', 'speak_session_complete',
  '{{"targetLanguage":"fr","activeSeconds":9999}}', now());
commit;
""")
    expect("the classroom activity writer credited each exact class", receipts.splitlines() == ["credited", "credited"])
    return accounts, ids


def verify_totp(auth, token):
    status, factor, _ = request(f"{auth}/factors", {"factor_type": "totp", "friendly_name": "Synthetic test"}, token)
    expect("teacher enrolled TOTP in local Supabase Auth", status == 200)
    path = f"{auth}/factors/{factor['id']}"
    status, challenge, _ = request(f"{path}/challenge", {}, token)
    expect("local Supabase Auth issued a TOTP challenge", status == 200)
    secret = factor["totp"]["secret"]
    key = base64.b32decode(secret + "=" * (-len(secret) % 8))
    digest = hmac.new(key, struct.pack(">Q", int(time.time()) // 30), hashlib.sha1).digest()
    offset = digest[-1] & 0xf
    code = f"{(struct.unpack('>I', digest[offset:offset + 4])[0] & 0x7fffffff) % 1_000_000:06}"
    status, upgraded, _ = request(f"{path}/verify", {"challenge_id": challenge["id"], "code": code}, token)
    expect("local Supabase Auth accepted the TOTP challenge", status == 200)
    token = upgraded["access_token"]
    proof = claims(token)
    expect("Supabase Auth issued an AAL2 JWT with a TOTP method", proof["aal"] == "aal2" and
           any(method["method"] == "totp" for method in proof["amr"]))
    return token


def check(endpoint, auth, rest, psql, accounts, ids):
    resolve = {"v": 1, "action": "resolve", "workspaceId": CLASS_A, "targetLanguage": "fr"}
    view = {**resolve, "action": "read", "subjectId": ids["student"], "reason": "instruction"}
    export = {**view, "action": "export", "reason": "gradebook"}
    personal = {**resolve, "workspaceId": "personal"}
    teacher, student, teen = (accounts[actor] for actor in ("teacher", "student", "teen"))
    status, result, _ = request(endpoint, resolve)
    expect("unsigned route returns 401", status == 401 and result["error"] == "authentication_required")
    status, result, _ = request(endpoint, personal, student)
    expect("French Personal resolves independently with unknown age", status == 200 and result["ageTier"] == "unknown" and
           result["workspaceId"] == "personal" and result["classId"] is None)
    status, result, _ = request(endpoint, {**personal, "requireAdult": True}, student)
    expect("Personal adult route fails closed before a trusted age decision", status == 403 and result["error"] == "adult_required")
    psql(f"""create or replace view school.personal_age_scope as
select '{ids['student']}'::uuid as actor_id, '18_plus'::text as age_tier, 'synthetic-adult-1'::text as revision
union all select '{ids['teen']}'::uuid, '13_17', 'synthetic-teen-1';""")
    status, result, _ = request(endpoint, {**personal, "requireAdult": True}, student)
    expect("trusted adult Personal scope carries no school authority", status == 200 and result["ageTier"] == "18_plus" and
           result["actorId"] == ids["student"] and result["schoolId"] is None and result["grantId"] is None)
    for workspace in (CLASS_A, CLASS_B):
        status, result, _ = request(endpoint, {**resolve, "workspaceId": workspace, "requireAdult": True}, student)
        expect(f"adult resolves exact class {workspace[-2].upper()} and its French grant", status == 200 and
               result["classId"] == workspace and result["targetLanguage"] == "fr" and result["ageTier"] == "18_plus" and result["grantId"])
    status, result, _ = request(endpoint, resolve, accounts["b_student"])
    expect("B-only learner sees class A denial", status == 403 and result["error"] == "scope_denied")
    status, result, _ = request(endpoint, {**resolve, "requireAdult": True}, teen)
    expect("university teen cannot open the adult route", status == 403 and result["error"] == "adult_required")
    status, result, _ = request(endpoint, view, teacher)
    expect("teacher cannot view records at AAL1", status == 403 and result["error"] == "scope_denied")
    teacher = verify_totp(auth, teacher)
    view_status, view_body, view_headers = request(endpoint, view, teacher)
    export_status, export_body, _ = request(endpoint, export, teacher)
    expect("AAL2 record view returns class A 80 seconds; excludes B 400 and Personal 9,999 seconds", view_status == 200 and
           view_headers["cache-control"] == "no-store" and view_body["summaries"][0]["activity"][0]["activeSeconds"] == 80)
    expect("fresh TOTP gradebook export returns the same scoped rollup", export_status == 200 and export_body["summaries"] == view_body["summaries"])
    audit_where = f"actor_id = '{ids['teacher']}' and subject_id = '{ids['student']}' and class_id = '{CLASS_A}' and target_language = 'fr'"
    rows = psql(f"select action || ':' || reason from school.data_access_log where {audit_where} order by action;")
    expect("two committed audit rows tie actor, student, French A and purpose together", rows.splitlines() == ["export:gradebook", "read:instruction"])
    status, result, _ = request(f"{rest}/rpc/school_student_record", {
        "p_class": CLASS_A, "p_target_language": "fr", "p_subject": ids["student"], "p_action": "read", "p_reason": "instruction",
    }, teacher, {"prefer": "tx=rollback"})
    expect("direct PostgREST call with a rollback preference cannot disclose rollups", status == 400 and result.get("code") == "OK400")
    psql("""
create function school.fixture_fail_audit() returns trigger language plpgsql as $$ begin return null; end $$;
create trigger fixture_fail_audit before insert on school.data_access_log
for each row execute function school.fixture_fail_audit();
""")
    for action in (view, export):
        status, result, _ = request(endpoint, action, teacher)
        expect(f"audit fault returns 503 before {action['action']} disclosure", status == 503 and result == {"v": 1, "error": "audit_unavailable"})
    expect("faulted calls committed no additional audit rows", psql("select count(*) from school.data_access_log;") == "2")
    psql(f"""drop trigger fixture_fail_audit on school.data_access_log;
update school.class_memberships set revoked_at = clock_timestamp() where class_id = '{CLASS_A}' and actor_id = '{ids['teacher']}';""")
    status, result, _ = request(endpoint, export, teacher)
    expect("export retry loses authority when the teacher's class A grant is revoked", status == 403 and result["error"] == "scope_denied")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--roster-ref", default="9da8c1013c56924472624c730baf1d53ef3f6421")
    parser.add_argument("--classroom-ref", default="2b90014c76dad17fa475a896204446a895cdbfc1")
    parser.add_argument("--deno", default="deno")
    args = parser.parse_args()
    for ref in (args.roster_ref, args.classroom_ref):
        run("git", "-C", str(ROOT), "rev-parse", "--verify", f"{ref}^{{commit}}")
    with tempfile.TemporaryDirectory(prefix="okiri-school-scope-") as scratch:
        root = Path(scratch)
        tree = run("git", "-C", str(ROOT), "archive", args.roster_ref, "backend/supabase/functions", capture_output=True).stdout
        run("tar", "-xf", "-", "-C", str(root), input=tree)
        with services(args.roster_ref, args.classroom_ref) as (auth, rest, psql):
            accounts, ids = signed_in_fixtures(auth, psql)
            with edge_server(auth, rest, root, args.deno) as endpoint:
                check(endpoint, auth, rest, psql, accounts, ids)


if __name__ == "__main__":
    main()
