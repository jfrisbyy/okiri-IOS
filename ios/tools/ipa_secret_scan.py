#!/usr/bin/env python3
"""Scan a built Okiri .ipa / .app / binary for third-party secrets before it goes to App Store Connect.

Rork regenerates `ios/Okiri/Config.swift` from every EXPO_PUBLIC_* / RORK_PUBLIC_* variable in the Rork env, and
`Config.allValues` references them all, so any paid-provider key set there is compiled into the app binary (store
audit 9 Dec, blocker 13). Only the Supabase URL and anon key may ship. Run this on the release build:

    python3 ios/tools/ipa_secret_scan.py path/to/Okiri.ipa      # or Okiri.app, or the Mach-O binary

Exit 0: nothing found. Exit 1: a likely secret (prints the pattern name and a redacted sample, never the value).
`--self-test` checks the patterns against synthetic strings.
"""
from __future__ import annotations

import base64
import json
import re
import sys
import zipfile
from pathlib import Path

# name -> regex over bytes. Each is a shape that never belongs in the app.
PATTERNS: dict[str, re.Pattern[bytes]] = {
    "openrouter": re.compile(rb"sk-or-v1-[0-9a-f]{32,}"),
    "perplexity": re.compile(rb"pplx-[A-Za-z0-9]{32,}"),
    "openai": re.compile(rb"sk-(?:proj-)?[A-Za-z0-9_-]{40,}"),
    "anthropic": re.compile(rb"sk-ant-[A-Za-z0-9_-]{32,}"),
    "google-api-key": re.compile(rb"AIza[0-9A-Za-z_-]{35}"),
    "elevenlabs": re.compile(rb"sk_[0-9a-f]{48}"),
    "supabase-secret": re.compile(rb"sb_secret_[A-Za-z0-9_-]{20,}"),
    "private-key": re.compile(rb"-----BEGIN (?:EC |RSA )?PRIVATE KEY-----"),
}
# Bare 64-hex strings are how the older ElevenLabs keys look; flag them only next to an env-style name.
HEX64_NEAR_NAME = re.compile(rb"(?i)(?:xi-api-key|ELEVENLABS|XI_API|DEEPGRAM|AZURE_SPEECH|SUPADATA|NEWSAPI|YOUTUBE)[A-Z_]*\W{0,8}([0-9a-f]{32,64})")
JWT = re.compile(rb"eyJ[A-Za-z0-9_-]{8,}\.(eyJ[A-Za-z0-9_-]{8,})\.[A-Za-z0-9_-]{8,}")
# Env names whose presence with a non-empty value means a paid key was set in the Rork env.
PAID_ENV = ("OPENROUTER", "PERPLEXITY", "ELEVENLABS", "DEEPGRAM", "AZURE_SPEECH_KEY", "SUPADATA", "NEWSAPI",
            "YOUTUBE_API_KEY", "TOOLKIT_SECRET")


def redact(raw: bytes) -> str:
    text = raw.decode("ascii", "replace")
    return text[:6] + "…" + f"({len(text)} chars)"


def jwt_role(payload_b64: bytes) -> str | None:
    try:
        padded = payload_b64 + b"=" * (-len(payload_b64) % 4)
        return json.loads(base64.urlsafe_b64decode(padded)).get("role")
    except (ValueError, json.JSONDecodeError):
        return None


def scan_bytes(data: bytes, where: str) -> list[str]:
    hits = []
    for name, pattern in PATTERNS.items():
        for m in pattern.finditer(data):
            hits.append(f"{where}: {name} {redact(m.group(0))}")
    for m in HEX64_NEAR_NAME.finditer(data):
        hits.append(f"{where}: hex key next to {m.group(0)[:20].decode('ascii', 'replace')}… {redact(m.group(1))}")
    for m in JWT.finditer(data):
        role = jwt_role(m.group(1))
        if role not in (None, "anon"):
            hits.append(f"{where}: JWT with role={role} (only the anon key may ship)")
    return hits


def iter_files(target: Path):
    if target.is_file() and zipfile.is_zipfile(target):
        with zipfile.ZipFile(target) as z:
            for info in z.infolist():
                if not info.is_dir():
                    yield f"{target.name}!{info.filename}", z.read(info)
    elif target.is_dir():
        for p in sorted(target.rglob("*")):
            if p.is_file():
                yield str(p.relative_to(target)), p.read_bytes()
    else:
        yield target.name, target.read_bytes()


def self_test() -> int:
    fake = {
        "openrouter": b"x sk-or-v1-" + b"a" * 64 + b" y",
        "perplexity": b"pplx-" + b"B" * 48,
        "google-api-key": b"AIza" + b"C" * 35,
        "elevenlabs": b"sk_" + b"d" * 48,
    }
    ok = all(any(name in h for h in scan_bytes(blob, "t")) for name, blob in fake.items())
    service = base64.urlsafe_b64encode(json.dumps({"role": "service_role"}).encode()).rstrip(b"=")
    anon = base64.urlsafe_b64encode(json.dumps({"role": "anon"}).encode()).rstrip(b"=")
    ok &= bool(scan_bytes(b"eyJhbGciOiJIUzI1NiJ9." + service + b".sig_sig_sig", "t"))
    ok &= not scan_bytes(b"eyJhbGciOiJIUzI1NiJ9." + anon + b".sig_sig_sig", "t")
    ok &= bool(scan_bytes(b"EXPO_PUBLIC_ELEVENLABS_API_KEY\x00" + b"e" * 64, "t"))
    ok &= not scan_bytes(b"https://example.supabase.co plain text " + b"f" * 64, "t")
    print("self-test", "passed" if ok else "FAILED")
    return 0 if ok else 1


def main(argv: list[str]) -> int:
    if argv[1:] == ["--self-test"]:
        return self_test()
    if len(argv) != 2:
        print(__doc__)
        return 2
    target = Path(argv[1])
    hits: list[str] = []
    for where, data in iter_files(target):
        hits.extend(scan_bytes(data, where))
    for h in hits:
        print("SECRET?", h)
    print(f"{len(hits)} finding(s). Paid-provider env names to unset in Rork if set: {', '.join(PAID_ENV)}")
    return 1 if hits else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
