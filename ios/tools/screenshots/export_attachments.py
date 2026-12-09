#!/usr/bin/env python3
"""Export the PNG screenshots attached to an .xcresult bundle, named after their attachment.

    python3 ios/tools/screenshots/export_attachments.py Screens.xcresult out/light

The tests in ios/OkiriUITests/AppStoreScreenshotTests.swift name each capture ("01-feed",
"02-reader", ...); this writes out/light/01-feed.png and so on. Text notes the tests attach
(a screen that did not settle) are written as notes.txt beside them.

Xcode 16+: `xcresulttool export attachments` with its manifest.json. Older Xcode: the
legacy object graph (`xcresulttool get --legacy`), walked for attachments, each exported
with `xcresulttool export --legacy --type file`.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile

# "01-feed_0_6F1C...-....png" -> "01-feed"
SUFFIX = re.compile(r"^(?P<name>.+?)_\d+_[0-9A-Fa-f-]{36}(?P<ext>\.\w+)?$")


def run(args):
    return subprocess.run(["xcrun", "xcresulttool"] + args, check=True, capture_output=True, text=True).stdout


def clean_name(name, fallback):
    stem = os.path.splitext(name or "")[0]
    match = SUFFIX.match(name or "")
    if match:
        stem = match.group("name")
    stem = re.sub(r"[^A-Za-z0-9._-]+", "-", stem).strip("-")
    return stem or fallback


def place(src, out_dir, name, notes):
    if name == "note" or src.endswith(".txt"):
        with open(src, encoding="utf-8", errors="replace") as handle:
            notes.append(handle.read().strip())
        return
    dest = os.path.join(out_dir, name + ".png")
    n = 2
    while os.path.exists(dest):
        dest = os.path.join(out_dir, f"{name}-{n}.png")
        n += 1
    shutil.copyfile(src, dest)
    print("exported", os.path.basename(dest))


def export_modern(bundle, out_dir, notes):
    raw = tempfile.mkdtemp(prefix="attachments-")
    run(["export", "attachments", "--path", bundle, "--output-path", raw])
    with open(os.path.join(raw, "manifest.json")) as handle:
        manifest = json.load(handle)
    count = 0
    for test in manifest:
        for item in test.get("attachments", []):
            exported = item.get("exportedFileName")
            if not exported:
                continue
            name = clean_name(item.get("suggestedHumanReadableName"), os.path.splitext(exported)[0])
            place(os.path.join(raw, exported), out_dir, name, notes)
            count += 1
    return count


def legacy_get(bundle, ref=None):
    args = ["get", "--legacy", "--format", "json", "--path", bundle]
    if ref:
        args += ["--id", ref]
    return json.loads(run(args))


def walk(node, found):
    """Collect every ActionTestAttachment under a legacy JSON node."""
    if isinstance(node, dict):
        if node.get("_type", {}).get("_name") == "ActionTestAttachment":
            found.append(node)
        for value in node.values():
            walk(value, found)
    elif isinstance(node, list):
        for value in node:
            walk(value, found)


def refs(node, type_name, found):
    """Collect the ids of every Reference whose target type is type_name."""
    if isinstance(node, dict):
        if node.get("_type", {}).get("_name") == "Reference" and \
                node.get("targetType", {}).get("name", {}).get("_value") == type_name:
            found.append(node["id"]["_value"])
        for value in node.values():
            refs(value, type_name, found)
    elif isinstance(node, list):
        for value in node:
            refs(value, type_name, found)


def export_legacy(bundle, out_dir, notes):
    root = legacy_get(bundle)
    plans = []
    refs(root, "ActionTestPlanRunSummaries", plans)
    summaries = []
    for plan in plans:
        refs(legacy_get(bundle, plan), "ActionTestSummary", summaries)
    attachments = []
    for summary in summaries:
        walk(legacy_get(bundle, summary), attachments)
    count = 0
    raw = tempfile.mkdtemp(prefix="attachments-")
    for i, item in enumerate(attachments):
        payload = item.get("payloadRef", {}).get("id", {}).get("_value")
        if not payload:
            continue
        name = clean_name(item.get("name", {}).get("_value"), f"attachment-{i}")
        ext = ".txt" if "text" in item.get("uniformTypeIdentifier", {}).get("_value", "") else ".png"
        src = os.path.join(raw, f"{i}{ext}")
        run(["export", "--legacy", "--type", "file", "--path", bundle, "--id", payload, "--output-path", src])
        place(src, out_dir, name, notes)
        count += 1
    return count


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    bundle, out_dir = sys.argv[1], sys.argv[2]
    os.makedirs(out_dir, exist_ok=True)
    notes = []
    try:
        count = export_modern(bundle, out_dir, notes)
    except (subprocess.CalledProcessError, FileNotFoundError, json.JSONDecodeError) as error:
        print("modern export unavailable, using --legacy:", error, file=sys.stderr)
        count = export_legacy(bundle, out_dir, notes)
    if notes:
        with open(os.path.join(out_dir, "notes.txt"), "w") as handle:
            handle.write("\n".join(notes) + "\n")
    print(f"{count} attachment(s) from {bundle}")
    if count == 0:
        sys.exit("no attachments exported")


if __name__ == "__main__":
    main()
