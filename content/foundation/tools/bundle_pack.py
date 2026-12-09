#!/usr/bin/env python3
"""Project an authored Foundation pack into the iOS bundle through the target-pack pipeline, or check it is in step.

  python3 content/foundation/tools/bundle_pack.py es            # write ios/Okiri/Resources/FoundationContent.es.<variety>.json
  python3 content/foundation/tools/bundle_pack.py es --check    # exit 1 if the bundled file or the Swift profile is stale
  python3 content/foundation/tools/bundle_pack.py es --profile  # also print the admission profile (TargetLanguageProfile JSON)

Steps, all in a temporary folder: build_target_pack.py (pack + pinned map -> manifest), then
backend/tools/target-pack/import_pack.py dry-run, stage, activate, export and admission-profile, then
ios/tools/content-staging/import_foundation_pack.py (the projection the app's loader reads).

Bundling a pack does not make its language learnable and registers nothing on the server: the active export is
never written to backend/supabase/functions/_shared/active_target_packs.json here. Standard library only."""
import argparse
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
TOOLS = ROOT / "content" / "foundation" / "tools"
IMPORT_PACK = ROOT / "backend" / "tools" / "target-pack" / "import_pack.py"
PROJECT = ROOT / "ios" / "tools" / "content-staging" / "import_foundation_pack.py"
RESOURCES = ROOT / "ios" / "Okiri" / "Resources"
SWIFT_CONFIG = ROOT / "ios" / "Okiri" / "Models" / "TargetLanguageConfig.swift"


def run(*command):
    done = subprocess.run([sys.executable, "-B", *map(str, command)], capture_output=True, text=True)
    if done.returncode != 0:
        raise SystemExit(f"{Path(command[0]).name} failed:\n{done.stdout[-2000:]}{done.stderr[-2000:]}")
    return done.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("code")
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--profile", action="store_true")
    parser.add_argument("--content-version", type=int, help="default: 1, or 2 for a pack that carries B1")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as scratch:
        scratch = Path(scratch)
        version = ["--content-version", args.content_version] if args.content_version else []
        report = json.loads(run(TOOLS / "build_target_pack.py", args.code, scratch / "pack", *version))
        code, variety, content_version = report["appCode"], report["variety"], report["contentVersion"]
        store = scratch / "packs.sqlite"
        run(IMPORT_PACK, "dry-run", scratch / "pack")
        run(IMPORT_PACK, "stage", store, scratch / "pack")
        run(IMPORT_PACK, "activate", store, code, content_version)
        run(IMPORT_PACK, "export", store, scratch / "active.json")
        run(IMPORT_PACK, "admission-profile", store, code, scratch / "profile.json")
        (scratch / "ios").mkdir()
        run(PROJECT, scratch / "active.json", code, variety, scratch / "ios")
        name = f"FoundationContent.{code}.{variety}.json"
        projected = (scratch / "ios" / name).read_text(encoding="utf-8")
        profile = json.loads((scratch / "profile.json").read_text(encoding="utf-8"))
    bundled = RESOURCES / name
    if args.profile:
        print(json.dumps(profile, ensure_ascii=False, indent=2))
    if args.check:
        problems = []
        if not bundled.exists() or bundled.read_text(encoding="utf-8") != projected:
            problems.append(f"{bundled.relative_to(ROOT)} is missing or stale")
        swift = SWIFT_CONFIG.read_text(encoding="utf-8")
        versions = re.findall(r'code: "' + code + r'",\s*displayName: "[^"]*",\s*configVersion: "([^"]+)",\s*packVersion: "([^"]+)"', swift)
        if versions != [(profile["configVersion"], profile["packVersion"])]:
            problems.append(f"TargetLanguageConfig.swift: the {code} pack profile does not carry configVersion "
                            f"{profile['configVersion']} and packVersion {profile['packVersion']}")
        for problem in problems:
            print(problem, file=sys.stderr)
        if not problems:
            print(f"{name}: in step ({report['concepts']} concepts, {report['items']} items, {report['probes']} probes)")
        return 1 if problems else 0
    bundled.write_text(projected, encoding="utf-8")
    print(json.dumps({**report, "output": str(bundled.relative_to(ROOT)), "configVersion": profile["configVersion"],
                      "packVersion": profile["packVersion"]}, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
