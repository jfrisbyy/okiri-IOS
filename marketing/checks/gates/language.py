"""Language gate: two independent reviews of every target-language line must both pass.

Reviewer A marks the item against the author's REVIEW.md; reviewer B reads it cold (it never
sees REVIEW.md or A's verdict). Disagreement is a fail: the item is redone or goes to the
owner, never published on one review. On-screen text that is not traced to the narration,
the clip or REVIEW.md is listed as a warning so the reviewers and the owner see it.
"""
import os

from checks.common import norm_words
from checks.gates.base import finish
from checks.item import claims, collect_texts


def bundle_for(ctx):
    item, lang = ctx.item, ctx.lang_cfg
    texts = collect_texts(item, lang)
    review_path = item.get("review") or (item.get("deck_data") or {}).get("review_abs")
    author_review = ""
    if review_path and os.path.exists(review_path):
        with open(review_path, encoding="utf-8") as f:
            author_review = f.read()
    direction = "adaptation" if item.get("source_language", item["lang"]) != item["lang"] else "target"
    return {
        "fill": {"lang_name": lang.get("name", item["lang"]), "handle": lang.get("handle", ""), "standard": lang.get("standard", "")},
        "lang": item["lang"], "type": item["type"], "direction": direction,
        "level": (item.get("script_data") or {}).get("level", "A2-B1"),
        "texts": texts, "claims": [c["text"] for c in claims(item)],
        "author_review": author_review,
    }


def untraced(bundle):
    """Screen texts (events, slides, pin fields) found neither in the narration, the clip
    captions nor the author's review."""
    corpus = norm_words(bundle["author_review"] + " " + " ".join(
        t["text"] for t in bundle["texts"] if t["where"].startswith(("voice", "caption"))))
    return [t for t in bundle["texts"] if not t["where"].startswith(("voice", "caption"))
            and t["lang"] != "en" and norm_words(t["text"]) not in corpus]


def run(ctx):
    b = bundle_for(ctx)
    reviews = [r.review(b) for r in ctx.judges["reviewers"]]
    reasons = []
    verdicts = {r["reviewer"]: r["verdict"] for r in reviews}
    need = len(ctx.cfg["language"]["reviewers"])
    if len(reviews) < need:
        reasons.append(f"only {len(reviews)} of {need} reviews ran")
    if len(set(verdicts.values())) > 1:
        reasons.append("reviewers disagree (" + ", ".join(f"{k}: {v}" for k, v in verdicts.items()) + ")")
    for r in reviews:
        if r["verdict"] != "pass":
            for iss in r["issues"][:6]:
                reasons.append(f"review {r['reviewer']}: {iss.get('problem')} [{iss.get('where')}] {iss.get('text', '')[:80]}")
            if not r["issues"]:
                reasons.append(f"review {r['reviewer']}: fail")
    warnings = [f"untraced on-screen text [{t['where']}]: {t['text'][:80]}" for t in untraced(b)]
    live = all(r.get("live") for r in reviews) and bool(reviews)
    if not live:
        warnings.append("language reviews were offline stand-ins (mock mode): not publishable until two live reviews pass")
    return finish("language", list(dict.fromkeys(reasons)), warnings, live=live,
                  reviews=[{"reviewer": r["reviewer"], "verdict": r["verdict"], "live": r.get("live", False),
                            "issues": r["issues"][:10]} for r in reviews])
