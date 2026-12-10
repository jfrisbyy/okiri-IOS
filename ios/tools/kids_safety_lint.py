#!/usr/bin/env python3
"""Okiri Kids safety lint (docs/okiri-kids-v1-build.md §1).

Fails (exit 1) when Kids code could send child data to a third party, open the web, take free text
from a child, or record audio. Runs on every Kids harness run (ios/tools/kidsbuild/run.sh) and on its own:

    python3 -I ios/tools/kids_safety_lint.py            # lint the repo
    python3 -I ios/tools/kids_safety_lint.py --self-test

Rules
  K1  imports: only Apple frameworks on the allowlist (no SDKs, no WebKit/SafariServices/AdSupport/ATT;
      Security is allowed for the keychain).
  K2  no third-party vendor names or ad/analytics identifiers anywhere in Kids code or content.
  K3  network: URL literals only in Platform/ and Views/Parent/, and only to allowlisted first-party hosts.
  K4  speech: any SFSpeechRecognitionRequest must set requiresOnDeviceRecognition = true; no AVAudioRecorder,
      no writing microphone buffers to files.
  K5  free text and links: TextField / SecureField / TextEditor / Link / openURL / UIApplication.open only
      in Views/Parent/ (behind the parental gate).
  K6  views: no closure-valued ternaries (house rule; they crash the Xcode type checker).
  K7  project: the OkiriKids target has no Swift package dependencies, no camera/location/contacts/photos
      usage strings, and its folder is ios/OkiriKids.
  K8  privacy manifest: no tracking, no tracking domains.
  K9  content packs: every word, sentence and rhyme names a source; no rhyme or fox line is empty.
"""
from __future__ import annotations

import json
import os
import re
import sys

IOS = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
KIDS = os.path.join(IOS, "OkiriKids")
PBX = os.path.join(IOS, "Okiri.xcodeproj", "project.pbxproj")

# Apple frameworks only. Security is the keychain (the parent session and this device's family token live there).
ALLOWED_IMPORTS = {
    "Foundation", "SwiftUI", "Observation", "AVFoundation", "AVFAudio", "Speech", "UIKit", "Combine",
    "os", "CryptoKit", "Security", "Testing",
}
VENDOR_TOKENS = [
    "elevenlabs", "openrouter", "perplexity", "supadata", "deepgram", "youtube", "googleapis", "gemini",
    "openai", "anthropic", "firebase", "crashlytics", "mixpanel", "amplitude", "segment.io", "sentry",
    "appsflyer", "adjust.com", "facebook", "fbsdk", "branch.io", "onesignal", "revenuecat", "posthog",
    "datadog", "bugsnag", "admob", "applovin", "unityads", "azure", "speech.microsoft", "soniox",
    "ASIdentifierManager", "advertisingIdentifier", "ATTrackingManager", "identifierForVendor",
]
# First-party hosts Kids may ever call (parent sync + legal pages, parent area only).
ALLOWED_HOSTS = {"ubclvjqvddglcsvgxlaz.supabase.co", "okiri.app", "www.okiri.app"}
FREE_TEXT_OR_LINK = re.compile(
    r"\b(TextField|SecureField|TextEditor|Link\s*\(|openURL|UIApplication\.shared\.open|\.onOpenURL)")
URL_LITERAL = re.compile(r"https?://([A-Za-z0-9.\-]+)")
CLOSURE_TERNARY = re.compile(r"\?\s*\{[^{}]*\}\s*:\s*(nil|\{)")
FORBIDDEN_PLIST_KEYS = ("NSCameraUsageDescription", "NSLocation", "NSContactsUsageDescription",
                        "NSPhotoLibrary", "NSUserTrackingUsageDescription", "NSBluetooth")


def strip_comments(src: str) -> str:
    """Drop // and /* */ comments but keep string literals (a URL's // is not a comment)."""
    out, i, n, in_str, depth = [], 0, len(src), False, 0
    while i < n:
        c = src[i]
        if depth:  # inside a block comment (Swift block comments nest)
            if src.startswith("/*", i):
                depth, i = depth + 1, i + 2
            elif src.startswith("*/", i):
                depth, i = depth - 1, i + 2
            else:
                out.append("\n" if c == "\n" else "")
                i += 1
            continue
        if in_str:
            out.append(c)
            if c == "\\" and i + 1 < n:
                out.append(src[i + 1])
                i += 2
                continue
            if c == '"' or c == "\n":
                in_str = False
            i += 1
            continue
        if c == '"':
            in_str = True
        elif src.startswith("//", i):
            j = src.find("\n", i)
            i = n if j < 0 else j
            continue
        elif src.startswith("/*", i):
            depth, i = 1, i + 2
            continue
        out.append(c)
        i += 1
    return "".join(out)


def lint_swift(path: str, rel: str, src: str) -> list[str]:
    errs: list[str] = []
    code = strip_comments(src)
    in_parent = "/Views/Parent/" in "/" + rel or rel.startswith("Views/Parent/")
    in_platform = rel.startswith("Platform/")
    for n, line in enumerate(code.splitlines(), 1):
        m = re.match(r"\s*(?:@testable\s+|@preconcurrency\s+)?import\s+(?:struct\s+|class\s+|enum\s+)?([A-Za-z_][A-Za-z0-9_]*)", line)
        if m and m.group(1) not in ALLOWED_IMPORTS and m.group(1) != "OkiriKids":
            errs.append(f"K1 {rel}:{n}: import {m.group(1)} is not on the Kids allowlist")
        low = line.lower()
        for tok in VENDOR_TOKENS:
            if tok.lower() in low:
                errs.append(f"K2 {rel}:{n}: third-party name '{tok}' in Kids code")
        for host in URL_LITERAL.findall(line):
            if not (in_parent or in_platform):
                errs.append(f"K3 {rel}:{n}: URL literal outside Platform/ or Views/Parent/")
            elif host.lower() not in ALLOWED_HOSTS:
                errs.append(f"K3 {rel}:{n}: host {host} is not a first-party Kids host")
        if "AVAudioRecorder" in line:
            errs.append(f"K4 {rel}:{n}: AVAudioRecorder: Kids never records audio")
        if re.search(r"requiresOnDeviceRecognition\s*=\s*false", line):
            errs.append(f"K4 {rel}:{n}: requiresOnDeviceRecognition must be true")
        if re.search(r"\bAVAudioFile\s*\(\s*forWriting", line):
            errs.append(f"K4 {rel}:{n}: writing audio to a file")
        if not in_parent and FREE_TEXT_OR_LINK.search(line):
            errs.append(f"K5 {rel}:{n}: free text or link outside Views/Parent/ ({FREE_TEXT_OR_LINK.search(line).group(1)})")
        if rel.startswith("Views/") and CLOSURE_TERNARY.search(line):
            errs.append(f"K6 {rel}:{n}: closure-valued ternary in a view")
    if re.search(r"SFSpeech\w*RecognitionRequest", code) and not re.search(
            r"requiresOnDeviceRecognition\s*=\s*true", code):
        errs.append(f"K4 {rel}: builds a speech request without requiresOnDeviceRecognition = true")
    return errs


def lint_project(pbx: str) -> list[str]:
    errs: list[str] = []
    m = re.search(r"/\* OkiriKids \*/ = \{\s*isa = PBXNativeTarget;(.*?)\n\t\t\};", pbx, flags=re.S)
    if not m:
        return ["K7 project: no OkiriKids native target"]
    body = m.group(1)
    deps = re.search(r"packageProductDependencies = \((.*?)\);", body, flags=re.S)
    if deps and deps.group(1).strip():
        errs.append("K7 project: OkiriKids has Swift package dependencies")
    if not re.search(r"/\* OkiriKids \*/ = \{\s*isa = PBXFileSystemSynchronizedRootGroup;\s*path = OkiriKids;", pbx):
        errs.append("K7 project: the OkiriKids folder group must be path = OkiriKids")
    cfg_list = re.search(r"buildConfigurationList = (\w+)", body).group(1)
    lst = re.search(cfg_list + r" /\*[^*]*\*/ = \{\s*isa = XCConfigurationList;\s*buildConfigurations = \((.*?)\);", pbx, flags=re.S)
    for cid in re.findall(r"(\w{24})", lst.group(1) if lst else ""):
        cfg = re.search(cid + r" /\*[^*]*\*/ = \{\s*isa = XCBuildConfiguration;(.*?)\n\t\t\};", pbx, flags=re.S)
        text = cfg.group(1) if cfg else ""
        for key in FORBIDDEN_PLIST_KEYS:
            if key in text:
                errs.append(f"K7 project: OkiriKids asks for {key}")
        if "SWIFT_PACKAGE" in text or "OTHER_LDFLAGS" in text:
            errs.append("K7 project: OkiriKids links extra libraries")
    return errs


def lint_manifest(text: str) -> list[str]:
    errs = []
    if not re.search(r"<key>NSPrivacyTracking</key>\s*<false/>", text):
        errs.append("K8 PrivacyInfo: NSPrivacyTracking must be false")
    if not re.search(r"<key>NSPrivacyTrackingDomains</key>\s*<array/>", text):
        errs.append("K8 PrivacyInfo: NSPrivacyTrackingDomains must be empty")
    return errs


def lint_pack(rel: str, pack: dict) -> list[str]:
    errs = []
    for key in ("words", "sentences", "rhymes"):
        for item in pack.get(key, []):
            src = item.get("source") or {}
            if not src.get("title") or not src.get("licence"):
                errs.append(f"K9 {rel}: {key} {item.get('id')} has no source")
    for r in pack.get("rhymes", []):
        if not r.get("lines") or any(not (l.get("text") or "").strip() for l in r["lines"]):
            errs.append(f"K9 {rel}: rhyme {r.get('id')} has an empty line")
    for f in pack.get("foxLines", []):
        if not (f.get("text") or "").strip():
            errs.append(f"K9 {rel}: fox line {f.get('id')} is empty")
    blob = json.dumps(pack).lower()
    for tok in VENDOR_TOKENS:
        if tok.lower() in blob:
            errs.append(f"K2 {rel}: third-party name '{tok}' in a content pack")
    return errs


def run() -> list[str]:
    errs: list[str] = []
    if not os.path.isdir(KIDS):
        return ["K7 ios/OkiriKids is missing"]
    for root, _, files in os.walk(KIDS):
        for f in sorted(files):
            p = os.path.join(root, f)
            rel = os.path.relpath(p, KIDS).replace(os.sep, "/")
            if f.endswith(".swift"):
                errs += lint_swift(p, rel, open(p, encoding="utf-8").read())
            elif f.startswith("KidsContent-") and f.endswith(".json"):
                errs += lint_pack(rel, json.load(open(p, encoding="utf-8")))
            elif f == "PrivacyInfo.xcprivacy":
                errs += lint_manifest(open(p, encoding="utf-8").read())
    if not os.path.exists(os.path.join(KIDS, "Resources", "PrivacyInfo.xcprivacy")):
        errs.append("K8 ios/OkiriKids/Resources/PrivacyInfo.xcprivacy is missing")
    tests = os.path.join(IOS, "OkiriKidsTests")
    for root, _, files in os.walk(tests) if os.path.isdir(tests) else []:
        for f in files:
            if f.endswith(".swift"):
                p = os.path.join(root, f)
                rel = "OkiriKidsTests/" + os.path.relpath(p, tests)
                errs += [e for e in lint_swift(p, rel, open(p, encoding="utf-8").read()) if e.startswith(("K1", "K2"))]
    errs += lint_project(open(PBX, encoding="utf-8").read())
    return errs


def self_test() -> None:
    bad = 'import Firebase\nlet u = URL(string: "https://api.elevenlabs.io/v1")\nTextField("name", text: $t)\n'
    e = lint_swift("x", "Views/Home.swift", bad)
    assert any(x.startswith("K1") for x in e) and any(x.startswith("K2") for x in e)
    assert any(x.startswith("K3") for x in e) and any(x.startswith("K5") for x in e), e
    ok = 'import SwiftUI\nTextField("Nickname", text: $t)\nLink("Privacy", destination: URL(string: "https://okiri.app/kids/privacy")!)\n'
    assert lint_swift("x", "Views/Parent/Settings.swift", ok) == [], lint_swift("x", "Views/Parent/Settings.swift", ok)
    sp = "import Speech\nlet r = SFSpeechAudioBufferRecognitionRequest()\n"
    assert any(x.startswith("K4") for x in lint_swift("x", "Platform/S.swift", sp))
    assert lint_swift("x", "Platform/S.swift", sp + "r.requiresOnDeviceRecognition = true\n") == []
    assert any(x.startswith("K6") for x in lint_swift("x", "Views/V.swift", "let a = c ? { go() } : nil\n"))
    assert lint_swift("x", "Views/V.swift", "// https://evil.example TextField\n") == []
    print("kids_safety_lint self-test: ok")


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        self_test()
        sys.exit(0)
    problems = run()
    for p in problems:
        print(p)
    print(f"kids_safety_lint: {len(problems)} problem(s)")
    sys.exit(1 if problems else 0)
