"""Shared helpers for the checks and variants packages: config, language files, text
normalisation and time. Nothing here is language-specific.

Config comes from marketing/config/pipeline.json (sections "checks" and "variants"),
with audit tightenings from the state store (state/checks/overrides.json) merged on top.
"""
import copy
import datetime as dt
import json
import os
import re
import unicodedata

MARKETING = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CONFIG_PATH = os.path.join(MARKETING, "config", "pipeline.json")


def load_json(path, default=None):
    if not os.path.exists(path):
        return copy.deepcopy(default)
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def set_dotted(d, dotted, value):
    keys = dotted.split(".")
    for k in keys[:-1]:
        d = d.setdefault(k, {})
    d[keys[-1]] = value


def get_dotted(d, dotted, default=None):
    for k in dotted.split("."):
        if not isinstance(d, dict) or k not in d:
            return default
        d = d[k]
    return d


def load_config(section, path=None, store=None):
    """One package section of pipeline.json. For "checks", audit overrides from the
    store (dotted keys -> values) are applied on top."""
    cfg = load_json(path or CONFIG_PATH, {})
    if section not in cfg:
        raise KeyError(f"{path or CONFIG_PATH} has no {section!r} section")
    out = copy.deepcopy(cfg[section])
    if section == "checks" and store is not None:
        for k, v in (store.get_doc("checks/overrides", {}) or {}).get("values", {}).items():
            set_dotted(out, k, v)
    return out


def load_language(code, languages_dir=None):
    """languages/<code>.json. Every per-language choice (handle, voice, narration
    language per type, standard, optional sensitive_terms) comes from here.
    OKIRI_LANGUAGES_DIR overrides the folder (the dry-run day uses it to add fixture languages)."""
    folder = languages_dir or os.environ.get("OKIRI_LANGUAGES_DIR") or os.path.join(MARKETING, "languages")
    p = os.path.join(folder, f"{code}.json")
    lang = load_json(p)
    if lang is None:
        raise FileNotFoundError(f"no language config {p}")
    return lang


def norm(s):
    """Same normalisation as engine/build_spec.py: lower case, no accents, letters and
    digits only (apostrophes kept)."""
    s = unicodedata.normalize("NFD", str(s).lower())
    s = "".join(c for c in s if unicodedata.category(c) != "Mn")
    return re.sub(r"[^\w']+", "", s.replace("’", "'").replace("_", ""))


def norm_words(s):
    s = unicodedata.normalize("NFD", str(s).lower().replace("’", "'"))
    s = "".join(c for c in s if unicodedata.category(c) != "Mn")
    return " ".join(re.findall(r"[\w']+", s))


def strip_marks(s):
    return str(s).replace("**", "")


TAG = re.compile(r"\[[^\]]*\]")
QUOTED = re.compile(r"«\s*(.*?)\s*»")


def split_quoted(text):
    """(quoted spans, the text outside them) for narration with target language in « »."""
    text = TAG.sub(" ", text)
    spans = QUOTED.findall(text)
    rest = re.sub(r"\s+", " ", QUOTED.sub(" … ", text)).strip()
    return spans, rest


def now_utc():
    return dt.datetime.now(dt.timezone.utc)


def parse_time(s):
    if isinstance(s, dt.datetime):
        return s if s.tzinfo else s.replace(tzinfo=dt.timezone.utc)
    t = dt.datetime.fromisoformat(str(s).replace("Z", "+00:00"))
    return t if t.tzinfo else t.replace(tzinfo=dt.timezone.utc)


def iso(t):
    return parse_time(t).astimezone(dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


URL = re.compile(r"https?://[^\s;,)\]]+")


def urls_in(s):
    return URL.findall(str(s or ""))


def domain_of(url):
    host = re.sub(r"^https?://", "", url).split("/")[0].split(":")[0].lower()
    parts = [p for p in host.split(".") if p]
    if parts and parts[0] == "www":
        parts = parts[1:]
    # registrable-ish domain: the last two labels, three for short second-level labels (co.uk)
    if len(parts) >= 3 and len(parts[-2]) <= 3 and len(parts[-1]) == 2:
        return ".".join(parts[-3:])
    return ".".join(parts[-2:])
