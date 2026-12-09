"""Run the synthetic discussion journey against a disposable Supabase CLI project."""

import argparse
import json
import os
import select
import signal
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from urllib.parse import urlsplit, urlunsplit


def loopback_url(value, schemes):
    parsed = urlsplit(value)
    if parsed.scheme not in schemes or parsed.hostname not in ("localhost", "127.0.0.1") or not parsed.port:
        raise ValueError("The fixture requires a loopback Supabase service with an explicit port.")
    userinfo, separator, _ = parsed.netloc.rpartition("@")
    address = f"127.0.0.1:{parsed.port}"
    return urlunsplit(parsed._replace(netloc=f"{userinfo}{separator}{address}")), address


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path, help="Disposable Supabase CLI project directory")
    parser.add_argument("--supabase", default="supabase")
    parser.add_argument("--deno", default="deno")
    parser.add_argument("--check-entry", action="store_true", help="Exercise the checked-in no-scanner entry as a separate Deno process")
    args = parser.parse_args()

    status = subprocess.run(
        [args.supabase, "--workdir", str(args.project.resolve()), "status", "-o", "json"],
        capture_output=True,
        check=False,
    )
    if status.returncode:
        parser.exit(1, "Could not read the local Supabase project status. Check that the project is running.\n")
    try:
        config = json.loads(status.stdout)
        api_url, api_address = loopback_url(config["API_URL"], {"http"})
        database_url, database_address = loopback_url(config["DB_URL"], {"postgresql", "postgres"})
        env = os.environ | {
            "SUPABASE_URL": api_url,
            "SUPABASE_DB_URL": database_url,
            "SUPABASE_SERVICE_ROLE_KEY": config["SERVICE_ROLE_KEY"],
            "OKIRI_LOCAL_ANON_KEY": config["ANON_KEY"],
        }
    except (ValueError, KeyError, TypeError):
        parser.exit(1, "The local project status is missing loopback endpoints or fixture credentials.\n")
    # The runtime prefers SUPABASE_SECRET_KEYS when present. Use only this CLI project's credentials.
    env.pop("SUPABASE_SECRET_KEYS", None)

    functions = Path(__file__).resolve().parents[2] / "supabase" / "functions"
    command = [
        args.deno,
        "run",
        "--config=deno.json",
        "--frozen",
        f"--allow-net=127.0.0.1,{api_address},{database_address}",
        "--allow-env",
    ]
    journey = [*command, "../../tools/class-discussion-check/journey.ts"]
    if not args.check_entry:
        return subprocess.run(journey, cwd=functions, env=env, check=False).returncode

    # Preserve the production handler and dependencies. Override only where the server listens.
    with TemporaryDirectory(prefix="okiri-discussion-entry-") as temp:
        preload = Path(temp) / "loopback.ts"
        preload.write_text(
            'const serve = Deno.serve;\n'
            'Deno.serve = (handler) => serve({hostname: "127.0.0.1", port: 0, '
            'onListen: ({port}) => console.log(port)}, handler);\n',
            encoding="utf-8",
        )
        worker = subprocess.Popen(
            [*command, "--preload", str(preload), "class-discussion/index.ts"],
            cwd=functions,
            env=env,
            stdout=subprocess.PIPE,
            text=True,
            start_new_session=True,
        )
        try:
            if not select.select([worker.stdout], [], [], 15)[0]:
                parser.exit(1, "The local discussion entry did not listen within 15 seconds.\n")
            port = worker.stdout.readline().strip()
            if not port.isdecimal() or not 1 <= int(port) <= 65535:
                parser.exit(1, "The local discussion entry exited before providing a port.\n")
            env["OKIRI_DISCUSSION_DEFAULT_URL"] = f"http://127.0.0.1:{port}/functions/v1/class-discussion"
            return subprocess.run(journey, cwd=functions, env=env, check=False).returncode
        finally:
            # Package-manager shims can fork Deno. Close the entire session we created.
            try:
                os.killpg(worker.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
            try:
                worker.communicate(timeout=5)
            except subprocess.TimeoutExpired:
                try:
                    os.killpg(worker.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                worker.communicate(timeout=5)



if __name__ == "__main__":
    raise SystemExit(main())
