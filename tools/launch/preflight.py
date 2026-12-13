#!/usr/bin/env python3
"""Offline G13 checks for the adult Xcode target and production legal site."""
import argparse
import json
import plistlib
import re
import subprocess
import tempfile
from pathlib import Path
from xml.parsers.expat import ExpatError

ROOT = Path(__file__).resolve().parents[2]
FAMILIES = {"iphone": "1", "iphone-ipad": "1,2"}
APPLE_KEYS = {"team_id", "bundle_id", "device_family", "latest_build"}


def adult_configs(project):
    """Follow Okiri's own configuration list. Only handle literal Xcode project settings."""
    text = re.sub(r"/\*.*?\*/", "", project, flags=re.S)
    objects = dict(re.findall(r"^\t\t(\w{24})\s*=\s*\{\s*(.*?)^\t\t\};", text, re.M | re.S))
    target, = [obj for obj in objects.values() if obj.startswith("isa = PBXNativeTarget;")
               and re.search(r'^\s*name = "?Okiri"?;', obj, re.M)
               and 'productType = "com.apple.product-type.application";' in obj]
    list_id, = re.findall(r"buildConfigurationList = (\w{24})\s*;", target)
    configs = {}
    for config_id in re.findall(r"(\w{24})\s*,", objects[list_id]):
        obj = objects[config_id]
        if not obj.startswith("isa = XCBuildConfiguration;"):
            raise ValueError()
        name, = re.findall(r'^\s*name = "?(\w+)"?;', obj, re.M)
        if name not in ("Debug", "Release"):
            continue
        if name in configs or "baseConfigurationReference" in obj or re.search(r'"\w+\[', obj):
            raise ValueError()
        settings, = re.findall(r"buildSettings = \{(.*?)\n\s*\};", obj, re.S)
        configs[name] = {key: value.strip('"') for key, value in
                         re.findall(r'^\s*(\w+) = (.*?);$', settings, re.M)}
    return configs


def has_apple_signin(ios, setting):
    try:
        file = (ios / setting).resolve()
        file.relative_to(ios.resolve())
        with file.open("rb") as source:
            values = plistlib.load(source)
        return isinstance(values, dict) and values.get("com.apple.developer.applesignin") == ["Default"]
    except (OSError, ValueError, plistlib.InvalidFileException, ExpatError):
        return False


def check_apple(ios, approved, notes):
    issues = []
    if (not isinstance(approved, dict) or set(approved) != APPLE_KEYS
            or not all(isinstance(approved[k], str) for k in APPLE_KEYS - {"latest_build"})
            or approved["device_family"] not in FAMILIES
            or type(approved["latest_build"]) is not int or approved["latest_build"] < 0):
        issues.append("Supply --apple with team_id, bundle_id, device_family and latest_build.")
        approved = None

    try:
        configs = adult_configs((ios / "Okiri.xcodeproj/project.pbxproj").read_text())
    except (KeyError, OSError, ValueError):
        return issues + ["Cannot resolve Okiri Debug and Release settings. Inspect project format and overrides."]

    for name in ("Debug", "Release"):
        if name not in configs:
            issues.append(f"Missing Okiri {name} configuration.")
            continue
        config = configs[name]
        team = config.get("DEVELOPMENT_TEAM", "")
        bundle = config.get("PRODUCT_BUNDLE_IDENTIFIER", "")
        family = config.get("TARGETED_DEVICE_FAMILY", "").replace(" ", "")
        if not re.fullmatch(r"[A-Z0-9]{10}", team) or (approved and team != approved["team_id"]):
            issues.append(f"{name} DEVELOPMENT_TEAM must match the approved 10-character Team ID.")
        if bundle.lower().startswith("app.rork."):
            issues.append(f"{name} PRODUCT_BUNDLE_IDENTIFIER still uses the Rork placeholder.")
        elif (not re.fullmatch(r"[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)+", bundle)
              or (approved and bundle != approved["bundle_id"])):
            issues.append(f"{name} PRODUCT_BUNDLE_IDENTIFIER must match the final adult ID.")
        if (config.get("CODE_SIGN_STYLE") not in ("Automatic", "Manual")
                or any(config.get(key) == "NO" for key in ("CODE_SIGNING_ALLOWED", "CODE_SIGNING_REQUIRED"))):
            issues.append(f"{name} CODE_SIGN settings must enable signing.")
        if not has_apple_signin(ios, config.get("CODE_SIGN_ENTITLEMENTS", "")):
            issues.append(f"{name} Sign in with Apple entitlement missing or invalid. Check CODE_SIGN_ENTITLEMENTS.")
        else:
            notes.append(f"{name} declares the Sign in with Apple entitlement.")
        if family not in FAMILIES.values() or (approved and family != FAMILIES[approved["device_family"]]):
            issues.append(f"{name} TARGETED_DEVICE_FAMILY must match the approved device scope.")
        if name == "Release":
            if family == "1,2":
                notes.append("Release targets iPhone and iPad. Include iPad testing and 13-inch screenshots.")
            elif family == "1":
                notes.append("Release targets iPhone only.")
            version = config.get("MARKETING_VERSION", "")
            build = config.get("CURRENT_PROJECT_VERSION", "")
            if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version):
                issues.append("Release MARKETING_VERSION must be a three-part version.")
            elif re.fullmatch(r"[0-9]+", build):
                notes.append(f"Release version {version} ({build}).")
            if not re.fullmatch(r"[1-9][0-9]*", build) or (approved and int(build) <= approved["latest_build"]):
                issues.append("Increase Release CURRENT_PROJECT_VERSION to an integer above the last TestFlight build.")
    return issues


def check_site(company, notes):
    """Use the actual production builder in an isolated directory, even if signing is incomplete."""
    try:
        values = json.loads(company.read_text())
        site = values["site_url"].rstrip("/")
    except (OSError, ValueError, TypeError, KeyError, AttributeError):
        return ["Provide a readable --company JSON file with site_url."]
    issues = []
    tuning = (ROOT / "ios/Okiri/Services/Tuning.swift").read_text()
    listing = (ROOT / "docs/launch-kit/okiri-18-submission.md").read_text()
    urls = {"legalPrivacyPolicyURL": "/privacy", "legalTermsURL": "/terms", "legalSupportURL": "/support"}
    for key, route in urls.items():
        links = re.findall(rf'^\s*static let {key}: String = "([^"]+)"', tuning, re.M)
        if links != [site + route]:
            issues.append(f"Tuning.{key} must match site_url and {route}.")
    for label, route in [("Privacy Policy", "/privacy"), ("Support", "/support"), ("Marketing", "")]:
        links = re.findall(rf"^\| {label} URL \| `([^`]+)`", listing, re.M)
        if links != [site + route]:
            issues.append(f"Submission sheet {label} URL must match the site.")
    if not issues:
        notes.append("App and submission sheet URLs match the site.")
    with tempfile.TemporaryDirectory(prefix="okiri-g13-") as scratch:
        out = Path(scratch) / "site"
        result = subprocess.run(["node", ROOT / "web/build.mjs", "--quiet", "--company", company, "--out", out],
                                capture_output=True, text=True)
        if result.returncode:
            # Do not forward arbitrary file contents or parser messages to logs.
            keys = re.findall(r"^  \{\{(\w+)\}\}", result.stderr, re.M)
            keys += re.findall(r"^  (\w+) must ", result.stderr, re.M)
            fields = ", ".join(sorted({k.lower() for k in keys}))
            return issues + [f"Production site blocked. Check {fields or 'web/build.mjs and the public JSON file'}."]
        for route in ["", *urls.values(), "/delete-account"]:
            page = out / route.lstrip("/") / "index.html"
            html = page.read_text() if page.is_file() else ""
            if (f'<link rel="canonical" href="{site}{route}/">' not in html
                    or "draft-banner" in html or 'content="noindex"' in html or "{{" in html or "}}" in html):
                issues.append(f"Missing or incomplete production page at {route}/.")
            if route == "/support" and 'href="/delete-account/"' not in html:
                issues.append("Support must link to /delete-account/.")
            if route == "/delete-account" and f'href="mailto:{values.get("privacy_email")}?' not in html:
                issues.append("Deletion instructions must use the privacy inbox.")
    if not issues:
        notes.append("Production home, support, privacy, terms and deletion pages built locally.")
    return issues


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apple", type=Path, help="Owner choices JSON. See docs/launch-kit/release-inputs.md.")
    parser.add_argument("--company", type=Path, default=ROOT / "web/company.json", help="Public site inputs JSON.")
    args = parser.parse_args()
    try:
        approved = json.loads(args.apple.read_text()) if args.apple else None
    except (OSError, ValueError):
        approved = None
    notes = []
    issues = check_apple(ROOT / "ios", approved, notes)
    try:
        issues.extend(check_site(args.company, notes))
    except OSError:
        issues.append("Cannot run site checks. Verify Node.js, repository paths and temporary directory access.")
    for line in notes:
        print(f"INFO  {line}")
    for line in issues:
        print(f"HOLD  {line}")
    print("Local checks only. Verify archive, Apple account, devices, listing, legal review and live site separately.")
    return int(bool(issues))


if __name__ == "__main__":
    raise SystemExit(main())
