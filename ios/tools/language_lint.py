#!/usr/bin/env python3
"""Language-literal lint for the For you engine (FE-21, build plan §2.15).

Okiri is multi-language and French is only the first configuration: no engine
file may name a language. Every per-language fact lives in
Models/TargetLanguageConfig.swift (device) and CONFIG.languages /
_shared/lang/ (backend). This lint scans the feed engine's Swift files and flags:

  code-literal   a language-code string literal: "fr", "FR", "fr-FR", "fr_CA"
  member         a `.french` member reference (FeedLanguage.french, case .french, = .french)
  catalogue      a French-only catalogue or service used directly
                 (WatchCatalog., FrenchSpeech, "french" text-search config)
  copy           a string literal that names the language in English ("French"):
                 UI copy should read the config's displayName

Scanned: Services/Feed*.swift, Models/Feed*.swift and the engine files the build
plan adds (ENGINE_FILES below, checked when they exist). Exempt: the config
file itself. Comments are ignored. A line may opt out with a trailing
`// language-lint: allow <reason>`; known debt is listed, with a reason, in
ios/tools/language_lint_baseline.txt (one `path | rule | code` per line). The
lint fails on any violation not in the baseline AND on any baseline entry that
no longer matches (so the baseline only shrinks).

    python3 ios/tools/language_lint.py            # check (exit 1 on findings)
    python3 ios/tools/language_lint.py --list     # print every finding, baseline included
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "ios/Okiri"
BASELINE = ROOT / "ios/tools/language_lint_baseline.txt"

GLOBS = ["Services/Feed*.swift", "Models/Feed*.swift"]
# Engine files the build plan adds outside the Feed* names (scanned once they exist).
ENGINE_FILES = [
    "Models/LanguageKeyed.swift",
    "Models/FeedTopicTree.swift",
    "Models/LearnerProfile.swift",
    "Models/NewsPreferences.swift",
    "Services/ConceptTargets.swift",
    "Services/LearningSlotPlanner.swift",
    "Services/MicroPacks.swift",
    "Services/PoolFeedService.swift",
    "Services/ProfilingAsks.swift",
    "Services/SearchHistory.swift",
    "Services/SearchTaste.swift",               # FE-16 smart search taste signal
    "Services/SmartSearchIntent.swift",         # smart search
    "Services/SmartSearchRanking.swift",        # smart search
    "Services/SmartSearchService.swift",        # smart search
    "Services/SmartSearchModel.swift",          # smart search
    "Services/WebPageExtractor.swift",          # smart search
    "Models/SmartSearchModels.swift",           # smart search
    "Services/Telemetry.swift",
    "Services/TelemetryTransport.swift",
    "Services/VocabularyModel.swift",
    "Services/Comprehensibility.swift",       # FE-6
    "Models/ComprehensionContract.swift",     # FE-6
    "Services/RankerConfig.swift",            # FE-10
    "Models/LessonLibraryWire.swift",         # wave 2 lesson library
    "Services/LessonLibrary.swift",           # wave 2 lesson library
    "Services/LessonLibraryClient.swift",     # wave 2 lesson library
    "Models/SpeakSession.swift",              # wave 2 speaking engine
    "Services/CodeSwitchSegmenter.swift",     # wave 2 speaking engine
    "Services/BridgePicker.swift",            # wave 2 speaking engine
    "Services/SpeakAnalysisParser.swift",     # wave 2 speaking engine
    "Services/SpeechEvidenceGuard.swift",     # wave 2 speaking engine
    "Services/SpeakEvidence.swift",           # wave 2 speaking engine
    "Services/SpeakRouting.swift",            # wave 2 speaking engine
    "Services/KiriLanguageRamp.swift",        # wave 2 speaking engine
    "Services/TranscriptService.swift",       # wave 5 privacy package: captions in the active target language
]
EXEMPT = {"Models/TargetLanguageConfig.swift"}
ALLOW_MARK = "language-lint: allow"

CODE_LITERAL = re.compile(r'^(fr|FR)([-_][A-Za-z]{2,4})?$')
MEMBER = re.compile(r'\.french\b')
CATALOGUE = re.compile(r'\bWatchCatalog\.|\bFrenchSpeech\b')
CATALOGUE_STRING = re.compile(r'^french$')
COPY = re.compile(r'\bFrench\b')


def split_line(line: str, in_multiline: bool):
    """Code and string-literal segments of one line, comments dropped.
    Returns (code, strings, comment, still_in_multiline)."""
    code, strings, comment = [], [], ""
    i, n = 0, len(line)
    buf = []
    if in_multiline:
        end = line.find('"""')
        if end < 0:
            return "", [line], "", True
        strings.append(line[:end])
        i = end + 3
    while i < n:
        if line.startswith('"""', i):
            end = line.find('"""', i + 3)
            if end < 0:
                strings.append(line[i + 3:])
                code.append("".join(buf))
                return " ".join(code), strings, comment, True
            strings.append(line[i + 3:end])
            i = end + 3
            continue
        c = line[i]
        if line.startswith("//", i):
            comment = line[i:]
            break
        if line.startswith("/*", i):
            end = line.find("*/", i + 2)
            i = n if end < 0 else end + 2
            continue
        if c == '"':
            j, lit = i + 1, []
            while j < n and line[j] != '"':
                if line[j] == "\\" and j + 1 < n:
                    if line[j + 1] == "(":
                        # Interpolation: keep it as code.
                        depth, k = 1, j + 2
                        while k < n and depth:
                            depth += {"(": 1, ")": -1}.get(line[k], 0)
                            k += 1
                        buf.append(line[j + 2:k - 1])
                        lit.append("\u0000")
                        j = k
                        continue
                    lit.append(line[j:j + 2])
                    j += 2
                    continue
                lit.append(line[j])
                j += 1
            strings.append("".join(lit))
            buf.append('""')
            i = j + 1
            continue
        buf.append(c)
        i += 1
    code.append("".join(buf))
    return " ".join(code), strings, comment, False


def scan(path: Path, rel: str):
    findings = []
    in_multiline = False
    for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        code, strings, comment, in_multiline_next = split_line(line, in_multiline)
        in_multiline = in_multiline_next
        if ALLOW_MARK in comment:
            continue
        rules = []
        if any(CODE_LITERAL.match(s) for s in strings):
            rules.append("code-literal")
        if MEMBER.search(code):
            rules.append("member")
        if CATALOGUE.search(code) or any(CATALOGUE_STRING.match(s) for s in strings):
            rules.append("catalogue")
        if any(COPY.search(s) for s in strings):
            rules.append("copy")
        for rule in rules:
            findings.append((rel, number, rule, line.strip()))
    return findings


def files():
    seen = set()
    for pattern in GLOBS:
        for p in sorted(APP.glob(pattern)):
            seen.add(p)
    for rel in ENGINE_FILES:
        p = APP / rel
        if p.exists():
            seen.add(p)
    return sorted(p for p in seen if p.relative_to(APP).as_posix() not in EXEMPT)


def load_baseline():
    entries = []
    if not BASELINE.exists():
        return entries
    for raw in BASELINE.read_text(encoding="utf-8").splitlines():
        line = raw.split("  #", 1)[0].strip()
        if not line or line.startswith("#"):
            continue
        parts = [x.strip() for x in line.split("|", 2)]
        if len(parts) == 3:
            entries.append(tuple(parts))
    return entries


def main() -> int:
    findings = []
    for p in files():
        findings += scan(p, p.relative_to(APP).as_posix())
    if "--list" in sys.argv[1:]:
        for rel, number, rule, text in findings:
            print(f"{rel}:{number}: {rule}: {text}")
        return 0
    baseline = load_baseline()
    unmatched = list(baseline)
    new = []
    for rel, number, rule, text in findings:
        key = next((b for b in unmatched if b[0] == rel and b[1] == rule and b[2] in text), None)
        if key:
            unmatched.remove(key)
        else:
            new.append((rel, number, rule, text))
    for rel, number, rule, text in new:
        print(f"language_lint: {rel}:{number}: {rule}: {text}")
    for rel, rule, text in unmatched:
        print(f"language_lint: stale baseline entry (fixed? remove it): {rel} | {rule} | {text}")
    if new or unmatched:
        print(f"language_lint: {len(new)} finding(s), {len(unmatched)} stale baseline entr(y/ies). "
              "Read per-language facts from TargetLanguageConfig.")
        return 1
    print(f"language_lint: clean ({len(files())} files, {len(baseline)} baselined)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
