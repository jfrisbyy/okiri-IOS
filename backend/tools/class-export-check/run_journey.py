"""Run the synthetic export journey against a disposable Supabase CLI project."""

import argparse
import json
import os
from pathlib import Path
import subprocess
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
    parser.add_argument("--media-fixture", action="store_true", help="Use synthetic scanner output with the local private media bucket.")
    parser.add_argument("--delegated-fixture", action="store_true", help="Use a durable synthetic progress confirmation and crash a worker after private upload.")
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
            "SUPABASE_ANON_KEY": config["ANON_KEY"],
        }
    except (ValueError, KeyError, TypeError):
        parser.exit(1, "The local project status is missing loopback endpoints or fixture credentials.\n")
    # The runtime prefers SUPABASE_SECRET_KEYS when present. Use only this CLI project's credentials.
    env.pop("SUPABASE_SECRET_KEYS", None)
    env.pop("SUPABASE_PUBLISHABLE_KEYS", None)

    functions = Path(__file__).resolve().parents[2] / "supabase" / "functions"
    child_permission = []
    if args.delegated_fixture:
        executable = subprocess.check_output(
            [args.deno, "eval", "console.log(Deno.execPath())"], cwd=functions, env=env, text=True
        ).strip()
        child_permission = [f"--allow-run={executable}"]
    result = subprocess.run(
        [
            args.deno,
            "run",
            "--check",
            "--config=deno.json",
            "--frozen",
            f"--allow-net=127.0.0.1,{api_address},{database_address}",
            "--allow-env",
            "--allow-read=tests/fixtures/class_media/photo.png",
            *child_permission,
            "../../tools/class-export-check/journey.ts",
            *(["--media-fixture"] if args.media_fixture else []),
            *(["--delegated-fixture"] if args.delegated_fixture else []),
        ],
        cwd=functions,
        env=env,
        check=False,
    )
    return result.returncode


if __name__ == "__main__":
    raise SystemExit(main())
