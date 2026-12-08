#!/usr/bin/env python3
"""Privacy manifest lint (docs/app-store-submission-kit.md §4.4, package AS-3).

Checks ios/Okiri/PrivacyInfo.xcprivacy against the code and the kit:
  1. Every "required reason" API the Swift sources use has its category declared, with a reason.
  2. No tracking: NSPrivacyTracking is false, no tracking domains, no collected type marked tracking.
  3. The collected data types equal the App Privacy label in the kit (§4.3), and every label row this lint
     maps is still in the kit (so the manifest and the label move together).
  4. Every NS*UsageDescription key in the project has a matching collected type (and a known mapping); a
     new key fails until it is mapped here and has a row in the kit.
  5. The microphone purpose string names no particular language (the app teaches many).
Exit 0 when clean. Run from anywhere; wired into ios/tools/linuxbuild/run.sh before the build.
"""
import os
import plistlib
import re
import sys

IOS = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROOT = os.path.dirname(IOS)
MANIFEST = os.path.join(IOS, "Okiri", "PrivacyInfo.xcprivacy")
PBXPROJ = os.path.join(IOS, "Okiri.xcodeproj", "project.pbxproj")
KIT = os.path.join(ROOT, "docs", "app-store-submission-kit.md")

# Required-reason API symbol (regex over code with comments and strings removed) -> category.
REQUIRED_REASON = [
    (r"\bUserDefaults\b|@AppStorage\b|\bNSUbiquitousKeyValueStore\b", "NSPrivacyAccessedAPICategoryUserDefaults"),
    (r"\b(contentModificationDateKey|creationDateKey|contentAccessDateKey|attributeModificationDateKey|"
     r"fileModificationDate|modificationDate|creationDate|NSFileModificationDate|NSFileCreationDate)\b|"
     r"\battributesOfItem\b|\bgetattrlist\b|\bstat\(|\bfstat\(|\blstat\(",
     "NSPrivacyAccessedAPICategoryFileTimestamp"),
    (r"\bsystemUptime\b|\bmach_absolute_time\b", "NSPrivacyAccessedAPICategorySystemBootTime"),
    (r"\b(volumeAvailableCapacity|volumeAvailableCapacityForImportantUsage|volumeAvailableCapacityForOpportunisticUsage|"
     r"volumeTotalCapacity|systemFreeSize|systemSize|statfs|statvfs)\b", "NSPrivacyAccessedAPICategoryDiskSpace"),
    (r"\bactiveInputModes\b", "NSPrivacyAccessedAPICategoryActiveKeyboards"),
]

# The App Privacy label (§4.3) as manifest types, each with the kit row text that must stay in the kit.
LABEL = {
    "NSPrivacyCollectedDataTypeName": "Contact Info → **Name**",
    "NSPrivacyCollectedDataTypeEmailAddress": "Contact Info → **Email Address**",
    "NSPrivacyCollectedDataTypeAudioData": "User Content → **Audio Data**",
    "NSPrivacyCollectedDataTypeOtherUserContent": "User Content → **Other User Content**",
    "NSPrivacyCollectedDataTypeProductInteraction": "Usage Data → **Product Interaction**",
    "NSPrivacyCollectedDataTypeUserID": "Identifiers → **User ID**",
    "NSPrivacyCollectedDataTypeDeviceID": "Identifiers → **Device ID**",
    "NSPrivacyCollectedDataTypePurchaseHistory": "Purchases → **Purchase History**",
    "NSPrivacyCollectedDataTypeSearchHistory": "Search History",
    "NSPrivacyCollectedDataTypeOtherDataTypes": "Other Data Types",
}
# Types the label says are NOT linked to the user.
NOT_LINKED = {"NSPrivacyCollectedDataTypeSearchHistory"}

# Purpose-string key -> the collected type that must be declared for it.
USAGE_KEYS = {
    "NSMicrophoneUsageDescription": "NSPrivacyCollectedDataTypeAudioData",
    "NSSpeechRecognitionUsageDescription": "NSPrivacyCollectedDataTypeAudioData",
}

LANGUAGE_NAMES = r"\b(French|Spanish|German|Italian|Portuguese|English|Lingala|Swahili|Kiswahili|Creole|Kreyol|Igbo|Yoruba|" \
                 r"Japanese|Korean|Chinese|Mandarin|Arabic|Russian|Hindi|Greek|Dutch|Polish|Turkish|Tagalog)\b"


def strip_swift(src):
    s = re.sub(r"/\*.*?\*/", "", src, flags=re.S)
    s = re.sub(r"//[^\n]*", "", s)
    s = re.sub(r'"""(?:.|\n)*?"""', '""', s)
    return re.sub(r'"(?:[^"\\\n]|\\.)*"', '""', s)


def swift_sources():
    for root, _, files in os.walk(os.path.join(IOS, "Okiri")):
        for fn in files:
            if fn.endswith(".swift"):
                yield os.path.join(root, fn)


def main():
    errors = []
    try:
        with open(MANIFEST, "rb") as f:
            manifest = plistlib.load(f)
    except (OSError, plistlib.InvalidFileException, ValueError) as e:
        print(f"privacy_manifest_lint: {MANIFEST} is missing or not a plist ({e})")
        return 1

    # 1. Required-reason APIs.
    declared = {}
    for entry in manifest.get("NSPrivacyAccessedAPITypes", []):
        reasons = entry.get("NSPrivacyAccessedAPITypeReasons") or []
        declared[entry.get("NSPrivacyAccessedAPIType")] = reasons
        if not reasons:
            errors.append(f"{entry.get('NSPrivacyAccessedAPIType')} is declared without a reason code")
    used = {}
    for path in swift_sources():
        code = strip_swift(open(path, encoding="utf-8", errors="replace").read())
        for pattern, category in REQUIRED_REASON:
            if re.search(pattern, code):
                used.setdefault(category, os.path.relpath(path, ROOT))
    for category, first in sorted(used.items()):
        if category not in declared:
            errors.append(f"{first} uses a required-reason API of {category}, which the manifest does not declare")

    # 2. No tracking.
    if manifest.get("NSPrivacyTracking") is not False:
        errors.append("NSPrivacyTracking must be false (Okiri does not track; kit §4.3)")
    if manifest.get("NSPrivacyTrackingDomains"):
        errors.append("NSPrivacyTrackingDomains must be empty")

    # 3. Collected types == the label.
    collected = {}
    for entry in manifest.get("NSPrivacyCollectedDataTypes", []):
        t = entry.get("NSPrivacyCollectedDataType")
        collected[t] = entry
        if entry.get("NSPrivacyCollectedDataTypeTracking") is not False:
            errors.append(f"{t}: NSPrivacyCollectedDataTypeTracking must be false")
        if not entry.get("NSPrivacyCollectedDataTypePurposes"):
            errors.append(f"{t}: no purposes")
        linked = entry.get("NSPrivacyCollectedDataTypeLinked")
        if linked is not (t not in NOT_LINKED):
            errors.append(f"{t}: NSPrivacyCollectedDataTypeLinked must be {t not in NOT_LINKED} (kit §4.3)")
    for t in sorted(set(LABEL) - set(collected)):
        errors.append(f"the label (kit §4.3) collects {t}, the manifest does not")
    for t in sorted(set(collected) - set(LABEL)):
        errors.append(f"the manifest collects {t}, which has no row in the label (kit §4.3) or in this lint")
    try:
        kit = open(KIT, encoding="utf-8").read()
    except OSError:
        kit = ""
        errors.append(f"{KIT} is missing")
    if kit:
        for t, row in LABEL.items():
            if row not in kit:
                errors.append(f"the kit's label table no longer has the row '{row}' for {t}")

    # 4 and 5. Purpose strings.
    try:
        pbx = open(PBXPROJ, encoding="utf-8").read()
    except OSError:
        pbx = ""
        errors.append(f"{PBXPROJ} is missing")
    for key, value in sorted(set(re.findall(r'INFOPLIST_KEY_(NS\w+UsageDescription) = "((?:[^"\\]|\\.)*)";', pbx))):
        need = USAGE_KEYS.get(key)
        if need is None:
            errors.append(f"{key} has no mapping here: add its collected type, a row in the kit's label (§4.3) and the mapping")
        elif need not in collected:
            errors.append(f"{key} is set but the manifest does not collect {need}")
        if key == "NSMicrophoneUsageDescription":
            named = re.search(LANGUAGE_NAMES, value)
            if named:
                errors.append(f"the microphone purpose string names a language ('{named.group(0)}'); Okiri teaches many")

    for e in errors:
        print(f"privacy_manifest_lint: {e}")
    print(f"---\n{len(errors)} privacy manifest problems")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
