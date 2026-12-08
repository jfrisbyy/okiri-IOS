"""Judges: the language reviewers, the rubric judge and the topic classifier.

Interfaces (duck-typed):
  LanguageReviewer.review(bundle)        -> {"verdict": "pass"|"fail", "issues": [...], "notes": [...], "reviewer", "live"}
  RubricJudge.score(item, golden, gates) -> {"scores": {criterion: 1-5}, "notes": [...], "live"}
  TopicClassifier.classify(texts, ctx)   -> {"topics": [...], "evidence": {topic: phrase}, "live"}

Modes (checks.judges.mode, overridden by the env var named in checks.judges.mode_env):
  mock  the default. No network, no spend. Offline stand-ins: reviewer A audits the author's
        REVIEW.md, reviewer B lints structure, the rubric is scored from measurable signals,
        topics come from keywords. Their results carry live: false, and a report whose
        language reviews were not live is not publishable (judges.require_live_to_publish).
  live  Claude through the official anthropic SDK, the key read by the SDK from the env var
        named in checks.judges.key_env. Two reviewers = two separate requests with different
        prompts; B never sees A's output or the author's review.
Tests inject ScriptedReviewer / ScriptedJudge objects instead.
"""
import json
import os
import re

from checks.common import MARKETING, norm_words

PROMPTS = os.path.join(MARKETING, "checks", "prompts")

REVIEW_SCHEMA = {
    "type": "object",
    "properties": {
        "verdict": {"type": "string", "enum": ["pass", "fail"]},
        "issues": {"type": "array", "items": {"type": "object", "properties": {
            "where": {"type": "string"}, "text": {"type": "string"},
            "problem": {"type": "string"}, "fix": {"type": "string"}},
            "required": ["where", "text", "problem", "fix"], "additionalProperties": False}},
        "notes": {"type": "array", "items": {"type": "string"}},
    },
    "required": ["verdict", "issues", "notes"],
    "additionalProperties": False,
}


def rubric_schema(criteria):
    return {
        "type": "object",
        "properties": {
            "scores": {"type": "object", "properties": {c: {"type": "integer"} for c in criteria},
                       "required": list(criteria), "additionalProperties": False},
            "notes": {"type": "array", "items": {"type": "string"}},
        },
        "required": ["scores", "notes"],
        "additionalProperties": False,
    }


TOPIC_SCHEMA = {
    "type": "object",
    "properties": {
        "topics": {"type": "array", "items": {"type": "string"}},
        "evidence": {"type": "object", "additionalProperties": {"type": "string"}},
    },
    "required": ["topics", "evidence"],
    "additionalProperties": False,
}


def load_prompt(name, **fill):
    with open(os.path.join(PROMPTS, f"{name}.md"), encoding="utf-8") as f:
        text = f.read()
    for k, v in fill.items():
        text = text.replace("{" + k + "}", str(v))
    return text


def judge_mode(cfg, mode=None):
    j = cfg["judges"]
    return mode or os.environ.get(j.get("mode_env", ""), "") or j.get("mode", "mock")


# ------------------------------------------------------------------ live adapter
class ClaudeClient:
    """Thin wrapper over the anthropic SDK: one JSON-schema request per call. Only built
    in live mode; never in tests."""

    def __init__(self, cfg):
        j = cfg["judges"]
        key_env = j.get("key_env")
        if key_env and not os.environ.get(key_env):
            raise RuntimeError(f"live judges need {key_env} in the environment")
        try:
            import anthropic  # noqa: F401  (official SDK; installed only where live judges run)
        except ImportError as e:
            raise RuntimeError("live judges need the anthropic package: python3 -m pip install anthropic") from e
        self.client = anthropic.Anthropic()
        self.model = j["model"]
        self.effort = j.get("effort", {})
        self.max_tokens = j.get("max_tokens", 16000)

    def ask(self, system, payload, schema, deep=False):
        resp = self.client.beta.messages.create(
            model=self.model,
            max_tokens=self.max_tokens,
            betas=["server-side-fallback-2026-07-01"],
            fallbacks="default",
            system=system,
            output_config={"effort": self.effort.get("deep" if deep else "standard", "medium"),
                           "format": {"type": "json_schema", "schema": schema}},
            messages=[{"role": "user", "content": json.dumps(payload, ensure_ascii=False)}],
        )
        if resp.stop_reason == "refusal":
            raise RuntimeError("judge request refused")
        text = next(b.text for b in resp.content if b.type == "text")
        return json.loads(text)


class LiveReviewer:
    live = True

    def __init__(self, client, name, deep=False):
        self.client, self.name, self.deep = client, name, deep

    def review(self, bundle):
        system = load_prompt(f"language_review_{self.name}", **bundle["fill"])
        payload = {k: v for k, v in bundle.items() if k not in ("fill", "author_review")}
        if self.name == "a":  # only reviewer A sees the author's own table
            payload["author_review"] = bundle.get("author_review", "")
        r = self.client.ask(system, payload, REVIEW_SCHEMA, self.deep)
        return dict(r, reviewer=self.name, live=True)


class LiveRubricJudge:
    live = True

    def __init__(self, client, criteria, deep=False):
        self.client, self.criteria, self.deep = client, criteria, deep

    def score(self, item_summary, golden, gate_results, fill):
        system = load_prompt("rubric", **fill)
        payload = {"item": item_summary, "golden": golden, "gate_results": gate_results}
        r = self.client.ask(system, payload, rubric_schema(self.criteria), self.deep)
        return dict(r, live=True)


class LiveTopicClassifier:
    live = True

    def __init__(self, client, topics, deep=False):
        self.client, self.topics, self.deep = client, topics, deep

    def classify(self, texts, context):
        system = load_prompt("sensitivity", topics="\n".join(f"- {t}" for t in self.topics))
        r = self.client.ask(system, {"texts": texts, "context": context}, TOPIC_SCHEMA, self.deep)
        r["topics"] = [t for t in r.get("topics", []) if t in self.topics]
        return dict(r, live=True)


# ------------------------------------------------------------------ offline stand-ins
class ReviewFileAuditor:
    """Mock reviewer A: the author's REVIEW.md must exist, cover the item's own spoken and
    captioned target-language lines, and have no open issue (❌ or ⚠)."""
    live = False
    name = "a"

    def review(self, bundle):
        issues = []
        rv = bundle.get("author_review") or ""
        if not rv.strip():
            issues.append({"where": "REVIEW.md", "text": "", "problem": "no written accuracy pass", "fix": "write REVIEW.md (social-engine step 5)"})
        else:
            for ln in rv.splitlines():
                if "❌" in ln or "⚠" in ln:
                    issues.append({"where": "REVIEW.md", "text": ln.strip()[:200], "problem": "open issue in the author's review", "fix": "resolve it, then re-run the review"})
            corpus = norm_words(rv)
            for t in bundle["texts"]:
                if t["lang"] == "target" and t["where"].startswith(("voice", "caption", "slide")) and len(t["text"]) > 3:
                    if norm_words(t["text"]) not in corpus and not _mostly_in(t["text"], corpus):
                        issues.append({"where": t["where"], "text": t["text"], "problem": "line not in the author's review table", "fix": "add it to REVIEW.md with its source and verdict"})
        return {"verdict": "fail" if issues else "pass", "issues": issues, "notes": ["offline stand-in: not a language review"], "reviewer": self.name, "live": False}


def _mostly_in(text, corpus, share=0.8):
    ws = norm_words(text).split()
    return bool(ws) and sum(1 for w in ws if f" {w} " in f" {corpus} ") / len(ws) >= share


class StructureLinter:
    """Mock reviewer B: structural faults a reviewer would always reject: unbalanced « »,
    empty or duplicated adjacent lines, doubled words, stray markup."""
    live = False
    name = "b"

    def __init__(self, allowed_doubles=()):
        # doubled words that are correct in the target language (languages/<code>.json
        # checks.allowed_doubled_words), e.g. reflexive pronouns; nothing language-specific here
        self.allowed_doubles = {w.lower() for w in allowed_doubles}

    def review(self, bundle):
        issues = []
        for t in bundle["texts"]:
            s = t["text"]
            if s.count("«") != s.count("»"):
                issues.append({"where": t["where"], "text": s, "problem": "unbalanced « »", "fix": "close the quote"})
            if re.search(r"\b(\w+) \1\b", s, flags=re.I) and t["lang"] != "source":
                w = re.search(r"\b(\w+) \1\b", s, flags=re.I).group(0)
                if w.lower() not in self.allowed_doubles:
                    issues.append({"where": t["where"], "text": s, "problem": f"doubled word '{w}'", "fix": "check the line"})
            if re.search(r"[{}]|\*\*|</?[a-z]+>", s):
                issues.append({"where": t["where"], "text": s, "problem": "stray markup", "fix": "remove it"})
        return {"verdict": "fail" if issues else "pass", "issues": issues, "notes": ["offline stand-in: not a language review"], "reviewer": self.name, "live": False}


class KeywordTopicClassifier:
    """English keywords (config) plus reviewed per-language terms from languages/<code>.json."""
    live = False

    def __init__(self, keywords, lang_terms=None):
        self.keywords = keywords
        self.lang_terms = lang_terms or {}

    def classify(self, texts, context):
        hay = " " + norm_words(context.get("english", "")) + " "
        tgt = " " + norm_words(" ".join(t["text"] for t in texts)) + " "
        topics, evidence = [], {}
        for topic, words in self.keywords.items():
            for w in words:
                if f" {norm_words(w)} " in hay:
                    topics.append(topic)
                    evidence[topic] = w
                    break
        for topic, words in self.lang_terms.items():
            for w in words:
                if topic not in evidence and f" {norm_words(w)} " in tgt:
                    topics.append(topic)
                    evidence[topic] = w
                    break
        return {"topics": topics, "evidence": evidence, "live": False}


class ScriptedReviewer:
    """Test double: returns a fixed verdict."""

    def __init__(self, name, verdict="pass", issues=None, live=True):
        self.name, self.verdict, self.issues, self.live = name, verdict, issues or [], live
        self.seen = []

    def review(self, bundle):
        self.seen.append(bundle)
        return {"verdict": self.verdict, "issues": list(self.issues), "notes": [], "reviewer": self.name, "live": self.live}


class ScriptedJudge:
    """Test double for the rubric judge."""

    def __init__(self, scores, live=True):
        self.scores, self.live = scores, live

    def score(self, item_summary, golden, gate_results, fill):
        return {"scores": dict(self.scores), "notes": [], "live": self.live}


def make_judges(cfg, lang_cfg, mode=None, deep=False):
    """{"reviewers": [A, B], "rubric": judge or None (None = heuristic scorer), "topics": classifier, "mode"}."""
    m = judge_mode(cfg, mode)
    kw = KeywordTopicClassifier(cfg["sensitivity"]["keywords"], lang_cfg.get("sensitive_terms"))
    if m == "live":
        client = ClaudeClient(cfg)
        topics = cfg["sensitivity"]["never_auto"] + cfg["sensitivity"]["block"]
        return {"mode": m, "reviewers": [LiveReviewer(client, n, deep) for n in cfg["language"]["reviewers"]],
                "rubric": LiveRubricJudge(client, cfg["rubric"]["criteria"], deep),
                "topics": [kw, LiveTopicClassifier(client, topics, deep)]}
    if m != "mock":
        raise ValueError(f"unknown judge mode {m!r} (mock | live)")
    allowed = (lang_cfg.get("checks") or {}).get("allowed_doubled_words", [])
    return {"mode": m, "reviewers": [ReviewFileAuditor(), StructureLinter(allowed)], "rubric": None, "topics": [kw]}
