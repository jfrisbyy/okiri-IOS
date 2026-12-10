#!/usr/bin/env python3
"""The per-language acceptance suite and readiness gate (docs/languages/STANDARD.md §4–§5).

Usage:
  python3 ios/tools/languages/acceptance.py                  # all 44 launch languages
  python3 ios/tools/languages/acceptance.py --lang es de -v  # some languages, every failure message
  python3 ios/tools/languages/acceptance.py --write          # also write docs/languages/acceptance-report.{md,json}
  python3 ios/tools/languages/acceptance.py --require-curriculum es de   # exit 1 if one fails C1-C6
  python3 ios/tools/languages/acceptance.py --require-wired             # exit 1 if a gated/shipped language fails C1-C6

Curriculum gate (documents): C1 map valid, C2 map complete, C3 notes, C4 phonology,
C5 frequency plan licensed, C6 two independent reviews with no open disagreement.
Runtime gate (wiring): R1 device config, R2 server config agrees, R3 lexicon loaded,
R4 speech synthesis, R5 speech recognition route, R6 content seeds, R7 proving content.

Standard library only. Reads files; never writes outside docs/languages/ (and only with --write).
"""
from __future__ import annotations

import argparse
import sys as _sys
_sys.dont_write_bytecode = True  # importing docs/curriculum/validate.py must not leave __pycache__ in docs
import contextlib
import importlib.util
import io
import json
import re
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOCS = ROOT / "docs"
CURR = DOCS / "curriculum"
STANDARD = DOCS / "languages" / "STANDARD.md"
VALIDATE = DOCS / "curriculum" / "validate.py"
CANDO = DOCS / "curriculum" / "can-do.md"
SWIFT_MODELS = ROOT / "ios" / "Okiri" / "Models"
BUNDLED_PACKS = SWIFT_MODELS.parent / "Resources"
SWIFT_TAXONOMY = SWIFT_MODELS / "ConceptTaxonomy.swift"
TS_CONFIG = ROOT / "backend" / "supabase" / "functions" / "_shared" / "config.ts"
SEEDS = ROOT / "backend" / "seed" / "content_seeds"

LEVELS = ["A1", "A2", "B1", "B2", "C1", "C2"]
CATS = ["grammar", "vocabulary", "pronunciation", "phrasing", "register"]

LAUNCH_LANGUAGES = [
    # Romance (session 7)
    "fr", "es", "pt-BR", "it", "ca", "gl", "ro",
    # Germanic, Nordic, Hungarian, English (session 7)
    "de", "nl", "en", "sv", "nb", "da", "fi", "af", "hu",
    # Slavic, Greek, Turkish (session 8)
    "pl", "cs", "sk", "hr", "ru", "el", "tr",
    # Asian (session 8)
    "ja", "ko", "zh", "hi", "ar", "id", "ms", "vi", "tl", "ceb",
    # African and Creole (session 8)
    "sw", "ln", "ht", "jam", "pcm", "so", "tw", "kea", "ha", "am", "zu",
]

# The code a language is configured under on device and server, where it differs from the
# curriculum code. Config codes are lowercase (`TargetLanguageConfig.config(code:)` lowercases),
# and the app's language picker names Portuguese "pt".
CONFIG_CODE = {"pt-BR": "pt"}

# R4: ElevenLabs Eleven v4 model family, supported languages (ISO codes as printed on the page),
# read at https://elevenlabs.io/docs/overview/models on 2026-12-09 [V]. Codes on the page that are
# not launch languages are omitted. Not on the page: ht, pcm, tw, kea.
TTS_SOURCE = "ElevenLabs Eleven v4 supported languages, elevenlabs.io/docs/overview/models, read 2026-12-09"
TTS_LANGUAGES = {
    "af", "am", "ar", "ca", "ceb", "hr", "cs", "da", "nl", "en", "fil", "fi", "fr", "gl", "de", "el",
    "ha", "hi", "hu", "id", "it", "jam", "ja", "ko", "ln", "ms", "zh", "no", "pl", "pt", "ro", "ru",
    "sk", "so", "es", "sw", "sv", "tr", "vi", "zu",
}
TTS_ALIAS = {"tl": "fil", "nb": "no", "pt-BR": "pt"}
# R5: codes as written in CONFIG.speak.routing (agentLanguages, recognisers).
STT_ALIAS = {"pt-BR": "pt", "nb": "no"}

ALLOWED_LICENCES = {
    "cc0-1.0", "cc-by-4.0", "cc-by-3.0", "cc-by-2.5-za", "cc-by-sa-4.0", "cc-by-sa-3.0", "odbl-1.0", "odc-by-1.0",
    "pddl-1.0", "kogl-1", "mit", "apache-2.0", "public-domain", "okiri-own",
}
SEED_MIN_CHANNELS = 3
SEED_MIN_OUTLETS = 2
EVIDENCE = re.compile(r"\[(V|I|V-doc|V-att|V computed|V-computed|V, secondary)[^\]]*\]")
# Evidence grade (STANDARD §4.1, informative): the share of external evidence tags that are [V] or [V-att]
# rather than [I], across the map, notes, phonology and frequency files, plus whether an evidence pass
# (sources fetched, `evidence_pass` in the reviews gate block) is recorded.
TAG = re.compile(r"\[(V-doc|V-att|V computed|V-computed|V|I)(?=[\s,:\]])[^\]]*\]")
GRADE_A, GRADE_B = 0.50, 0.25
NOTE_FIELDS = ["Form", "Use", "Pitfalls", "Teach and prove", "Sources"]
PHON_FIELDS = ["Target", "Common errors", "Minimal pairs", "Scoring", "Sources"]
PHON_SECTIONS = ["Inventory", "Sound and spelling", "Prosody", "Connected speech", "Varieties",
                 "Concept notes", "Speech technology notes"]
FREQ_KEYS = ["language", "primary_source", "primary_url", "primary_licence", "licence_url",
             "licence_checked", "commercial_use", "share_alike", "lemmatised", "lemmatiser", "version_pin"]
FREQ_SECTIONS = ["Sources", "Licence obligations", "Build", "Targets and bands", "Lessons and feed", "Checks"]
REVIEW_KEYS = ["language", "reviewer_a", "reviewer_b", "independent", "open"]
REVIEW_SECTIONS = ["Reviewer A", "Reviewer B", "Disagreement log"]


# MARK: - small parsers

def read(path: Path) -> str | None:
    try:
        return path.read_text(encoding="utf-8")
    except OSError:
        return None


def gate_block(text: str) -> dict[str, str]:
    m = re.search(r"```gate\n(.*?)```", text, re.S)
    out: dict[str, str] = {}
    if not m:
        return out
    for line in m.group(1).splitlines():
        if ":" in line:
            k, v = line.split(":", 1)
            out[k.strip()] = v.strip()
    return out


def h2_sections(text: str) -> list[str]:
    return [m.group(1).strip() for m in re.finditer(r"^## (.+)$", text, re.M)]


def has_section(sections: list[str], name: str) -> bool:
    return any(s.lower().startswith(name.lower()) for s in sections)


def entries(text: str) -> dict[str, str]:
    """`### \\`id\\`` entries -> body text up to the next ### or ## heading."""
    out: dict[str, str] = {}
    matches = list(re.finditer(r"^### `([a-z0-9-]+)`\s*$", text, re.M))
    for i, m in enumerate(matches):
        end = matches[i + 1].start() if i + 1 < len(matches) else len(text)
        body = text[m.end():end]
        nxt = re.search(r"^## ", body, re.M)
        if nxt:
            body = body[:nxt.start()]
        out[m.group(1)] = body
    return out


def field_values(body: str, fields: list[str]) -> dict[str, str]:
    vals: dict[str, str] = {}
    for f in fields:
        m = re.search(r"^\s*- \*\*" + re.escape(f) + r":\*\*\s*(.*?)(?=^\s*- \*\*[A-Z][^*]*:\*\*|\Z)", body, re.M | re.S)
        if m:
            vals[f] = m.group(1).strip()
    return vals


def load_validate():
    spec = importlib.util.spec_from_file_location("okiri_curriculum_validate", VALIDATE)
    mod = importlib.util.module_from_spec(spec)
    assert spec.loader
    spec.loader.exec_module(mod)
    return mod


def load_domains(text: str | None = None) -> list[dict]:
    text = text if text is not None else (read(STANDARD) or "")
    m = re.search(r"```domains\n(.*?)```", text, re.S)
    out = []
    if not m:
        return out
    for line in m.group(1).splitlines():
        if not line.strip():
            continue
        parts = [p.strip() for p in line.split("|")]
        if len(parts) != 5:
            continue
        out.append(dict(id=parts[0], level=parts[1], cat=parts[2], what=parts[3], ref=parts[4]))
    return out


def load_shared_ids(text: str | None = None) -> set[str]:
    text = text if text is not None else (read(CANDO) or "")
    start = text.find("## 2. Shared communicative ids")
    end = text.find("## 3.", start)
    seg = text[start:end] if start >= 0 else ""
    ids: set[str] = set()
    for line in seg.splitlines():
        if line.startswith("|") and "`" in line:
            cells = line.split("|")
            if len(cells) > 3:
                ids.update(re.findall(r"`([a-z0-9-]+)`", cells[3]))
    return ids


def parse_coverage(text: str) -> list[tuple[str, list[str], str]]:
    m = re.search(r"```coverage\n(.*?)```", text, re.S)
    rows = []
    if not m:
        return rows
    for line in m.group(1).splitlines():
        if not line.strip() or line.strip().startswith("#"):
            continue
        parts = [p.strip() for p in line.split("|")]
        if len(parts) < 2:
            continue
        key, ids = parts[0], parts[1]
        note = "|".join(parts[2:]).strip() if len(parts) > 2 else ""
        lst = [] if ids.lower() in ("n/a", "-", "") else [i.strip() for i in ids.split(",") if i.strip()]
        rows.append((key, lst, note if ids.lower() not in ("n/a",) else ("n/a " + note).strip()))
    return rows


def swift_taxonomy() -> dict[str, dict]:
    text = read(SWIFT_TAXONOMY) or ""
    out = {}
    pat = re.compile(r'c\("([a-z0-9-]+)",\s*"((?:[^"\\]|\\.)*)",\s*\.(\w+),\s*\.(\w\d),\s*\[([^\]]*)\]')
    for m in pat.finditer(text):
        pre = re.findall(r'"([a-z0-9-]+)"', m.group(5))
        out[m.group(1)] = dict(name=m.group(2), cat=m.group(3), lvl=m.group(4), pre=sorted(pre))
    return out


# MARK: - configs

def _num_list(s: str) -> list[int]:
    return [int(x.replace("_", "")) for x in re.findall(r"[\d_]+", s)]


def swift_configs() -> dict[str, dict]:
    """Every TargetLanguageConfig(...) literal in ios/Okiri/Models, by code, with shipped/gated flags."""
    out: dict[str, dict] = {}
    names: dict[str, str] = {}
    for path in sorted(SWIFT_MODELS.glob("*.swift")):
        text = read(path) or ""
        for m in re.finditer(r"static let (\w+)\s*(?::\s*TargetLanguageConfig)?\s*=\s*(?:TargetLanguageConfig\(|gatedConfig\()", text):
            body = text[m.end(): m.end() + 6000]
            nxt = re.search(r"\n    static (let|func) ", body)
            body = body[: nxt.start()] if nxt else body
            code = re.search(r'code:\s*"([^"]+)"', body)
            if not code:
                continue
            c = code.group(1)
            def get(key):
                mm = re.search(key + r':\s*"([^"]*)"', body)
                return mm.group(1) if mm else None
            edges = re.search(r"bandEdges:\s*\[([^\]]*)\]", body)
            caps = re.search(r"capabilities:\s*\[([^\]]*)\]", body)
            out[c] = dict(name=m.group(1), file=path.name, tokenizerId=get("tokenizerId"),
                          regionCode=get("regionCode"), bandEdges=_num_list(edges.group(1)) if edges else [],
                          capabilities=set(re.findall(r"\.(\w+)", caps.group(1))) if caps else set(),
                          shipped=False, gated=False)
            names[m.group(1)] = c
    for path in sorted(SWIFT_MODELS.glob("*.swift")):
        text = read(path) or ""
        # `codexGated` is the second half of `gated` (the content-pack languages; `gated = [...] + codexGated`).
        for kind, flag in (("shipped", "shipped"), ("gated", "gated"), ("codexGated", "gated")):
            mm = re.search(r"static let " + kind + r":\s*\[TargetLanguageConfig\]\s*=\s*\[([^\]]*)\]", text)
            if mm:
                for n in re.findall(r"\.(\w+)", mm.group(1)):
                    if n in names:
                        out[names[n]][flag] = True
    return out


def ts_language_blocks(text: str, key: str) -> dict[str, dict]:
    # `languages: {` or, since the script line, `languages: packedFeedLanguages({`.
    m = re.search(r"\n  " + key + r":\s*(?:\w+\()?\{", text)
    if not m:
        return {}
    i, depth = m.end(), 1
    while i < len(text) and depth:
        depth += {"{": 1, "}": -1}.get(text[i], 0)
        i += 1
    block = text[m.end(): i - 1]
    out = {}
    for em in re.finditer(r'\n    "?([\w-]+)"?:\s*\{(.*?)\n    \},', block, re.S):
        body = em.group(2)
        def get(k):
            mm = re.search(k + r':\s*"([^"]*)"', body)
            return mm.group(1) if mm else None
        edges = re.search(r"bandEdges:\s*\[([^\]]*)\]", body)
        lv = re.search(r"lexiconVersion:\s*(null|\d+)", body)
        out[get("code") or em.group(1)] = dict(tokenizerId=get("tokenizerId"), regionCode=get("regionCode"),
                                               bandEdges=_num_list(edges.group(1)) if edges else [],
                                               lexiconVersion=None if not lv or lv.group(1) == "null" else int(lv.group(1)))
    return out


def ts_configs() -> tuple[dict, dict, set[str]]:
    text = read(TS_CONFIG) or ""
    live = ts_language_blocks(text, "languages")
    gated = ts_language_blocks(text, "gatedLanguages")
    stt: set[str] = set()
    m = re.search(r"agentLanguages:\s*\[([^\]]*)\]", text)
    if m:
        stt.update(re.findall(r'"([\w-]+)"', m.group(1)))
    m = re.search(r"recognisers:\s*\{(.*?)\}", text, re.S)
    if m:
        stt.update(re.findall(r'([\w-]+):\s*"(?:liveTagged|liveTarget|chunked)"', m.group(1)))
    return live, gated, stt


def seed_counts() -> tuple[dict, dict]:
    ch: dict[str, int] = defaultdict(int)
    nw: dict[str, int] = defaultdict(int)
    try:
        for c in json.loads(read(SEEDS / "channels.json") or "{}").get("channels", []):
            if c.get("status") not in ("excluded", "hold"):
                ch[c.get("language")] += 1
        for o in json.loads(read(SEEDS / "news.json") or "{}").get("outlets", []):
            if o.get("status") not in ("excluded", "hold"):
                nw[o.get("language")] += 1
    except json.JSONDecodeError:
        pass
    return ch, nw


# MARK: - checks

@dataclass
class Result:
    ok: bool
    messages: list[str] = field(default_factory=list)


@dataclass
class Context:
    candos: set[str]
    domains: list[dict]
    shared: set[str]
    validate_mod: object
    swift: dict
    ts_live: dict
    ts_gated: dict
    stt: set[str]
    channels: dict
    outlets: dict
    taxonomy: dict


def map_rows(ctx: Context, code: str):
    text = read(CURR / f"{code}.md")
    if text is None:
        return None, None
    rows, _ = ctx.validate_mod.parse_rows(text)
    return text, {r["id"]: r for r in rows}


def check_c1(ctx: Context, code: str) -> Result:
    path = CURR / f"{code}.md"
    if not path.exists():
        return Result(False, [f"missing {path.relative_to(ROOT)}"])
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        ok = ctx.validate_mod.validate(str(path), ctx.candos)
    msgs = [l.strip()[2:] for l in buf.getvalue().splitlines() if l.strip().startswith("- ")]
    if code == "fr":
        _, by_id = map_rows(ctx, code)
        tax = ctx.taxonomy
        for cid in sorted(set(tax) - set(by_id or {})):
            msgs.append(f"fr: in ConceptTaxonomy.swift but not in fr.md: {cid}")
        for cid in sorted(set(by_id or {}) - set(tax)):
            msgs.append(f"fr: in fr.md but not in ConceptTaxonomy.swift: {cid}")
        for cid in sorted(set(tax) & set(by_id or {})):
            t, r = tax[cid], by_id[cid]
            if t["cat"] != r["cat"] or t["lvl"] != r["lvl"] or t["pre"] != sorted(r["pre"]):
                msgs.append(f"fr: {cid} differs from Swift (category/level/prerequisites)")
        ok = ok and not any(m.startswith("fr:") for m in msgs)
    return Result(bool(ok), msgs)


def check_c2(ctx: Context, code: str) -> Result:
    text, by_id = map_rows(ctx, code)
    if text is None:
        return Result(False, ["no map"])
    msgs: list[str] = []
    if "## Completeness checklist" not in text:
        msgs.append("no '## Completeness checklist' section")
    rows = parse_coverage(text)
    if not rows:
        return Result(False, msgs + ["no ```coverage block"])
    domains = {d["id"]: d for d in ctx.domains}
    accounted: set[str] = set(i for i in by_id if i in ctx.shared)
    seen_domains: set[str] = set()
    for key, ids, note in rows:
        for i in ids:
            if i not in by_id:
                msgs.append(f"coverage {key}: unknown concept id {i}")
        accounted.update(i for i in ids if i in by_id)
        if key == "specific":
            continue
        if key.startswith("shared:"):
            sid = key[len("shared:"):]
            if sid not in ctx.shared:
                msgs.append(f"coverage: {sid} is not a shared id")
            if not ids and not note.startswith("n/a"):
                msgs.append(f"coverage {key}: needs concept ids or n/a with a reason")
            if note.startswith("n/a") and len(note) < 8:
                msgs.append(f"coverage {key}: n/a needs a reason")
            continue
        if key not in domains:
            msgs.append(f"coverage: unknown domain {key}")
            continue
        seen_domains.add(key)
        if not ids:
            if not note.startswith("n/a") or len(note) < 8:
                msgs.append(f"coverage {key}: n/a needs a reason")
            if key == "g-word-order-clauses":
                msgs.append("coverage g-word-order-clauses: may not be n/a")
            continue
        first = min((LEVELS.index(by_id[i]["lvl"]) for i in ids if i in by_id), default=None)
        if first is not None and first > LEVELS.index(domains[key]["level"]) and not note.lower().startswith("late:"):
            msgs.append(f"coverage {key}: first concept at {LEVELS[first]}, after {domains[key]['level']}, without 'late:'")
    for d in domains:
        if d not in seen_domains:
            msgs.append(f"coverage: domain {d} has no row")
    shared_rows = {k[len('shared:'):] for k, _, _ in rows if k.startswith("shared:")}
    for sid in sorted(ctx.shared - set(by_id) - shared_rows):
        msgs.append(f"coverage: shared id {sid} neither in the map nor marked n/a")
    for cid in sorted(set(by_id) - accounted):
        msgs.append(f"coverage: concept {cid} not accounted for (domain row, shared id or specific)")
    return Result(not msgs, msgs)


def check_c3(ctx: Context, code: str) -> Result:
    _, by_id = map_rows(ctx, code)
    text = read(CURR / "notes" / f"{code}.md")
    if text is None:
        return Result(False, [f"missing docs/curriculum/notes/{code}.md"])
    if by_id is None:
        return Result(False, ["no map"])
    msgs = []
    gate = gate_block(text)
    if gate.get("language") != code:
        msgs.append("gate block: language missing or wrong")
    if str(len(by_id)) != gate.get("concepts", ""):
        msgs.append(f"gate block: concepts={gate.get('concepts')} but the map has {len(by_id)}")
    ent = entries(text)
    for cid in by_id:
        if cid not in ent:
            msgs.append(f"no entry for {cid}")
            continue
        vals = field_values(ent[cid], NOTE_FIELDS)
        for f in NOTE_FIELDS:
            if not vals.get(f):
                msgs.append(f"{cid}: field '{f}' missing or empty")
        if vals.get("Sources") and not EVIDENCE.search(vals["Sources"]):
            msgs.append(f"{cid}: Sources has no evidence tag")
    for cid in ent:
        if cid not in by_id:
            msgs.append(f"entry for an id not in the map: {cid}")
    return Result(not msgs, msgs)


def check_c4(ctx: Context, code: str) -> Result:
    _, by_id = map_rows(ctx, code)
    text = read(CURR / "phonology" / f"{code}.md")
    if text is None:
        return Result(False, [f"missing docs/curriculum/phonology/{code}.md"])
    if by_id is None:
        return Result(False, ["no map"])
    msgs = []
    gate = gate_block(text)
    for k in ("language", "variety", "inventory_source", "pronunciation_concepts"):
        if not gate.get(k):
            msgs.append(f"gate block: {k} missing")
    if gate.get("inventory_source") and not EVIDENCE.search(gate["inventory_source"]):
        msgs.append("gate block: inventory_source has no evidence tag")
    secs = h2_sections(text)
    for s in PHON_SECTIONS:
        if not has_section(secs, s):
            msgs.append(f"section '## {s}' missing")
    pron = [i for i, r in by_id.items() if r["cat"] == "pronunciation"]
    if gate.get("pronunciation_concepts") and gate["pronunciation_concepts"] != str(len(pron)):
        msgs.append(f"gate block: pronunciation_concepts={gate['pronunciation_concepts']} but the map has {len(pron)}")
    ent = entries(text)
    for cid in pron:
        if cid not in ent:
            msgs.append(f"no concept entry for {cid}")
            continue
        vals = field_values(ent[cid], PHON_FIELDS)
        for f in PHON_FIELDS:
            if not vals.get(f):
                msgs.append(f"{cid}: field '{f}' missing or empty")
    return Result(not msgs, msgs)


def normalise_licence(s: str) -> str:
    s = s.strip().lower().replace(" ", "-")
    s = re.sub(r"[^a-z0-9.\-]", "", s)
    return s


def check_c5(ctx: Context, code: str) -> Result:
    text = read(CURR / "frequency" / f"{code}.md")
    if text is None:
        return Result(False, [f"missing docs/curriculum/frequency/{code}.md"])
    msgs = []
    gate = gate_block(text)
    for k in FREQ_KEYS:
        if not gate.get(k):
            msgs.append(f"gate block: {k} missing")
    lic = normalise_licence(gate.get("primary_licence", ""))
    if lic and lic not in ALLOWED_LICENCES:
        msgs.append(f"primary licence '{gate.get('primary_licence')}' is not in the allowed set (no NC, ND, research-only or unknown)")
    if gate.get("commercial_use", "").lower() != "yes":
        msgs.append("commercial_use is not 'yes'")
    lc = gate.get("licence_checked", "")
    if not re.search(r"\d{4}-\d{2}-\d{2}", lc) or "[V" not in lc:
        msgs.append("licence_checked needs a date and [V]")
    for k in ("primary_url", "licence_url"):
        if gate.get(k) and not re.match(r"https?://", gate[k]):
            msgs.append(f"{k} is not a URL")
    secs = h2_sections(text)
    for s in FREQ_SECTIONS:
        if not has_section(secs, s):
            msgs.append(f"section '## {s}' missing")
    return Result(not msgs, msgs)


def check_c6(ctx: Context, code: str) -> Result:
    text = read(CURR / "reviews" / f"{code}.md")
    if text is None:
        return Result(False, [f"missing docs/curriculum/reviews/{code}.md"])
    msgs = []
    gate = gate_block(text)
    for k in REVIEW_KEYS:
        if not gate.get(k):
            msgs.append(f"gate block: {k} missing")
    if gate.get("reviewer_a") and gate.get("reviewer_a") == gate.get("reviewer_b"):
        msgs.append("reviewer_a and reviewer_b are the same")
    if gate.get("independent", "").lower() != "yes":
        msgs.append("independent is not 'yes'")
    if gate.get("open") not in ("0",):
        msgs.append(f"gate block: open={gate.get('open')} (must be 0)")
    secs = h2_sections(text)
    for s in REVIEW_SECTIONS:
        if not has_section(secs, s):
            msgs.append(f"section '## {s}' missing")
    i = text.find("## Disagreement log")
    if i >= 0:
        log = text[i:]
        nxt = re.search(r"^## ", log[3:], re.M)
        log = log[: nxt.start() + 3] if nxt else log
        for line in log.splitlines():
            if line.startswith("|") and not re.match(r"^\|\s*(#|-+)", line):
                cells = [c.strip().lower() for c in line.strip().strip("|").split("|")]
                if cells and cells[-1] == "open":
                    msgs.append(f"open disagreement: {line[:100]}")
    return Result(not msgs, msgs)


def evidence_grade(code: str) -> dict:
    """Counts of evidence tags over the four content files and the grade A-D (n/a when no file exists)."""
    counts = defaultdict(int)
    found = False
    for path in (CURR / f"{code}.md", CURR / "notes" / f"{code}.md", CURR / "phonology" / f"{code}.md",
                 CURR / "frequency" / f"{code}.md"):
        text = read(path)
        if text is None:
            continue
        found = True
        for m in TAG.finditer(text):
            counts[m.group(1).replace("-computed", " computed")] += 1
    rev = read(CURR / "reviews" / f"{code}.md") or ""
    gate = gate_block(rev)
    passed = bool(gate.get("evidence_pass"))
    external = counts["V"] + counts["V-att"]
    denom = external + counts["I"]
    share = external / denom if denom else 0.0
    if not found:
        grade = "n/a"
    elif passed and share >= GRADE_A:
        grade = "A"
    elif passed and share >= GRADE_B:
        grade = "B"
    elif passed or share >= GRADE_B:
        grade = "C"
    else:
        grade = "D"
    return dict(grade=grade, share=round(share, 3), verified=external, unverified=counts["I"], doc=counts["V-doc"],
                computed=counts["V computed"], evidence_pass=gate.get("evidence_pass", ""),
                sources_fetched=gate.get("evidence_sources_fetched", ""),
                sources_unreachable=gate.get("evidence_sources_unreachable", ""))


def check_r(ctx: Context, code: str) -> dict[str, Result]:
    cc = CONFIG_CODE.get(code, code)
    out: dict[str, Result] = {}
    sw = ctx.swift.get(cc)
    out["R1"] = Result(sw is not None, [] if sw else [f"no TargetLanguageConfig with code {cc}"])
    ts = ctx.ts_live.get(cc) or ctx.ts_gated.get(cc)
    if not ts:
        out["R2"] = Result(False, [f"no CONFIG.languages / CONFIG.gatedLanguages entry {cc}"])
    else:
        msgs = []
        if sw:
            for k in ("tokenizerId", "regionCode", "bandEdges"):
                if sw.get(k) != ts.get(k):
                    msgs.append(f"{k} differs: device {sw.get(k)} vs server {ts.get(k)}")
            if sw.get("shipped") != (cc in ctx.ts_live):
                msgs.append("shipped on one side, gated on the other")
        out["R2"] = Result(not msgs, msgs)
    out["R3"] = Result(bool(ts and ts.get("lexiconVersion")), [] if ts and ts.get("lexiconVersion") else ["lexiconVersion not set"])
    tts = TTS_ALIAS.get(code, code)
    out["R4"] = Result(tts in TTS_LANGUAGES, [] if tts in TTS_LANGUAGES else [f"not in {TTS_SOURCE}"])
    stt = STT_ALIAS.get(code, code)
    out["R5"] = Result(stt in ctx.stt, [] if stt in ctx.stt else ["no route in CONFIG.speak.routing"])
    ch, nw = ctx.channels.get(code, 0), ctx.outlets.get(code, 0)
    ok = ch >= SEED_MIN_CHANNELS and nw >= SEED_MIN_OUTLETS
    out["R6"] = Result(ok, [] if ok else [f"seeds: {ch} channels (need {SEED_MIN_CHANNELS}), {nw} outlets (need {SEED_MIN_OUTLETS})"])
    caps = sw["capabilities"] if sw else set()
    ok = bool(caps & {"conceptMap", "starterSet"})
    msgs = [] if ok else ["no conceptMap or starterSet capability"]
    # Codex integration: outside the bundled French curriculum, a declared concept map must be backed by
    # the language's own pack in the app bundle (FoundationContent.<code>.<variety>.json, non-synthetic).
    if ok and "conceptMap" in caps and "starterSet" not in caps and cc != "fr":
        packs = []
        for path in sorted(BUNDLED_PACKS.glob(f"FoundationContent.{cc}.*.json")):
            try:
                pack = json.loads(path.read_text(encoding="utf-8"))
            except (OSError, ValueError):
                continue
            target = pack.get("target") or {}
            if target.get("code") == cc and pack.get("synthetic") is False and pack.get("skills") \
                    and path.name == f"FoundationContent.{cc}.{target.get('variety')}.json":
                packs.append(path)
        if len(packs) != 1:
            ok = False
            msgs.append(f"conceptMap declared but {len(packs)} bundled packs for {cc} (need exactly one)")
    out["R7"] = Result(ok, msgs)
    return out


CURRICULUM_CHECKS = {"C1": check_c1, "C2": check_c2, "C3": check_c3, "C4": check_c4, "C5": check_c5, "C6": check_c6}
RUNTIME_KEYS = ["R1", "R2", "R3", "R4", "R5", "R6", "R7"]


def build_context() -> Context:
    vm = load_validate()
    live, gated, stt = ts_configs()
    ch, nw = seed_counts()
    return Context(candos=vm.load_candos(), domains=load_domains(), shared=load_shared_ids(), validate_mod=vm,
                   swift=swift_configs(), ts_live=live, ts_gated=gated, stt=stt, channels=ch, outlets=nw,
                   taxonomy=swift_taxonomy())


def run(ctx: Context, code: str) -> dict:
    res: dict[str, Result] = {k: fn(ctx, code) for k, fn in CURRICULUM_CHECKS.items()}
    res.update(check_r(ctx, code))
    cur = all(res[k].ok for k in CURRICULUM_CHECKS)
    rt = all(res[k].ok for k in RUNTIME_KEYS)
    cc = CONFIG_CODE.get(code, code)
    sw = ctx.swift.get(cc)
    state = "shipped" if sw and sw["shipped"] else ("gated" if sw and sw["gated"] else "-")
    return dict(code=code, results=res, curriculum=cur, runtime=rt, wired=state, evidence=evidence_grade(code))


def mark(r: Result) -> str:
    return "pass" if r.ok else "FAIL"


def table(rows: list[dict]) -> str:
    keys = list(CURRICULUM_CHECKS) + RUNTIME_KEYS
    head = "| Lang | " + " | ".join(keys[:6]) + " | Evidence | " + " | ".join(keys[6:]) + " | Curriculum gate | Runtime gate | Wired |"
    sep = "|" + "---|" * (len(keys) + 5)
    lines = [head, sep]
    for r in rows:
        cells = [mark(r["results"][k]) for k in keys]
        e = r["evidence"]
        ev = e["grade"] if e["grade"] == "n/a" else f"{e['grade']} ({e['share']:.0%})"
        lines.append(f"| {r['code']} | " + " | ".join(cells[:6]) + f" | {ev} | " + " | ".join(cells[6:]) +
                     f" | {'**pass**' if r['curriculum'] else 'fail'} | {'**pass**' if r['runtime'] else 'fail'} | {r['wired']} |")
    return "\n".join(lines)


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--lang", nargs="*", help="language codes (default: the 44 launch languages)")
    ap.add_argument("-v", "--verbose", action="store_true", help="print every failure message")
    ap.add_argument("--write", action="store_true", help="write docs/languages/acceptance-report.md and .json")
    ap.add_argument("--require-curriculum", nargs="*", metavar="CODE", help="exit 1 if one of these fails C1-C6")
    ap.add_argument("--require-wired", action="store_true", help="exit 1 if a wired (gated or shipped) language fails C1-C6")
    a = ap.parse_args(argv)
    ctx = build_context()
    codes = a.lang or LAUNCH_LANGUAGES
    rows = [run(ctx, c) for c in codes]
    print(table(rows))
    if a.verbose:
        for r in rows:
            for k, res in r["results"].items():
                if not res.ok:
                    print(f"\n{r['code']} {k}:")
                    for m in res.messages[:60]:
                        print(f"  - {m}")
                    if len(res.messages) > 60:
                        print(f"  … {len(res.messages) - 60} more")
    if a.write:
        out = DOCS / "languages"
        cur = sum(r["curriculum"] for r in rows)
        md = ("# Language acceptance report\n\n"
              "Generated by `python3 ios/tools/languages/acceptance.py --write` (the suite in "
              "`docs/languages/STANDARD.md` §5). Do not edit by hand.\n\n"
              f"Curriculum gate: **{cur} of {len(rows)}** pass. Runtime gate: **{sum(r['runtime'] for r in rows)} of {len(rows)}**.\n"
              f"TTS table source: {TTS_SOURCE}.\n"
              "Evidence (informative, next to C6): share of [V]/[V-att] among the external evidence tags of the four "
              f"content files; A = evidence pass recorded and >= {GRADE_A:.0%}, B = pass and >= {GRADE_B:.0%}, "
              f"C = pass recorded or >= {GRADE_B:.0%}, D = neither (the reviewers read nothing).\n\n" + table(rows) + "\n\n## Failures\n")
        for r in rows:
            fails = [(k, res) for k, res in r["results"].items() if not res.ok]
            if fails:
                md += f"\n### {r['code']}\n"
                for k, res in fails:
                    shown = res.messages[:8]
                    more = f" (+{len(res.messages) - 8} more)" if len(res.messages) > 8 else ""
                    md += f"- **{k}:** " + "; ".join(m.replace("|", "/") for m in shown) + more + "\n"
        (out / "acceptance-report.md").write_text(md, encoding="utf-8")
        js = [dict(code=r["code"], curriculum=r["curriculum"], runtime=r["runtime"], wired=r["wired"], evidence=r["evidence"],
                   checks={k: dict(ok=v.ok, messages=v.messages) for k, v in r["results"].items()}) for r in rows]
        (out / "acceptance-report.json").write_text(json.dumps(js, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    rc = 0
    if a.require_curriculum:
        bad = [r["code"] for r in rows if r["code"] in a.require_curriculum and not r["curriculum"]]
        if bad:
            print(f"\ncurriculum gate failed: {', '.join(bad)}", file=sys.stderr)
            rc = 1
    if a.require_wired:
        bad = [r["code"] for r in rows if r["wired"] in ("gated", "shipped") and r["code"] != "fr" and not r["curriculum"]]
        if bad:
            print(f"\nwired but failing the curriculum gate: {', '.join(bad)}", file=sys.stderr)
            rc = 1
    return rc


if __name__ == "__main__":
    sys.exit(main())
