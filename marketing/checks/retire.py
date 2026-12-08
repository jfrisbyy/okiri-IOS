"""Format retirement: formats that keep underperforming leave the mix.

Input   weekly rows per (lang, platform, format) from the analytics store collection
        "analytics/format_weekly" (contracts/format-weekly.schema.json).
Score   each row is scored against the median format of the same week, language and
        platform (1.0 = median): weighted views per post, completion, shares+saves per view
        and follows per view (checks.retirement.weights). Rows with fewer than
        min_posts_per_week posts are ignored (too little data).
States  active -> probation after probation_after_weeks scored weeks in a row below
        underperform_below; probation -> retired after retire_after_weeks in a row and at
        least min_total_posts posts; probation -> active after recover_weeks above
        recover_above. Retired formats come back as "retest" (trial Reels only) after
        retest_after_days. Protected formats never retire, and a language keeps at least
        min_active_formats active formats per platform.
Output  store document "checks/formats" (contracts/format-status.schema.json) read by the
        idea board and mix tuning, plus the list of decisions.
"""
import datetime as dt
import statistics

from checks.common import iso, load_config, now_utc, parse_time
from checks.store import default_store

ANALYTICS = "analytics/format_weekly"
DOC = "checks/formats"


def ratios(row):
    v = max(row.get("views", 0), 1)
    p = max(row.get("posts", 0), 1)
    return {"views_per_post": row.get("views", 0) / p, "completion_rate": row.get("avg_completion", 0.0),
            "share_save_rate": (row.get("shares", 0) + row.get("saves", 0)) / v, "follow_rate": row.get("follows", 0) / v}


def score_week(rows, weights, min_posts):
    """{format: score} for one (lang, platform, week) group."""
    rows = [r for r in rows if r.get("posts", 0) >= min_posts]
    if len(rows) < 2:
        return {}
    rs = {r["format"]: ratios(r) for r in rows}
    med = {k: statistics.median(x[k] for x in rs.values()) for k in weights}
    out = {}
    for f, x in rs.items():
        out[f] = round(sum(w * (x[k] / med[k] if med[k] else 1.0) for k, w in weights.items()) / sum(weights.values()), 3)
    return out


def evaluate(rows=None, store=None, now=None, cfg=None):
    store = store or default_store()
    cfg = cfg or load_config("checks", store=store)
    rc = cfg["retirement"]
    now = now or now_utc()
    rows = rows if rows is not None else store.read(ANALYTICS)
    doc = store.get_doc(DOC, {"formats": {}})
    fm = doc["formats"]
    groups = {}
    for r in rows:
        groups.setdefault((r["lang"], r["platform"], r["week"]), []).append(r)
    weekly = {}  # key -> [(week, score, posts)]
    for (lang, platform, week), rs in sorted(groups.items(), key=lambda kv: kv[0][2]):
        sc = score_week(rs, rc["weights"], rc["min_posts_per_week"])
        posts = {r["format"]: r.get("posts", 0) for r in rs}
        for f, s in sc.items():
            weekly.setdefault(f"{lang}/{platform}/{f}", []).append((week, s, posts[f]))
    decisions = []
    for key, series in sorted(weekly.items()):
        st = fm.get(key, {"status": "active", "since": iso(now)})
        seen = set(st.get("weeks_seen", []))
        new = [w for w in series if w[0] not in seen]
        for week, s, posts in new:
            st["total_posts"] = st.get("total_posts", 0) + posts
            st["history"] = (st.get("history", []) + [[week, s]])[-12:]
            st["under"] = st.get("under", 0) + 1 if s < rc["underperform_below"] else 0
            st["over"] = st.get("over", 0) + 1 if s >= rc["recover_above"] else 0
            st["weeks_seen"] = (st.get("weeks_seen", []) + [week])[-12:]
        st["last_score"] = series[-1][1]
        fm[key] = st
    # transitions
    lang_platform = {}
    for key, st in fm.items():
        lang_platform.setdefault(key.rsplit("/", 1)[0], []).append(key)
    for key in sorted(fm):
        st = fm[key]
        fmt = key.rsplit("/", 1)[1]
        prev = st["status"]
        to, why = prev, ""
        if prev == "retired" and (now - parse_time(st["since"])).days >= rc["retest_after_days"]:
            to, why = "retest", f"{rc['retest_after_days']} days since retirement: back to trial Reels only"
        elif prev in ("active", "retest") and st.get("under", 0) >= rc["probation_after_weeks"]:
            to, why = "probation", f"{st['under']} weeks below {rc['underperform_below']} of the median format"
        elif prev == "probation":
            if st.get("over", 0) >= rc["recover_weeks"]:
                to, why = "active", f"recovered: {st['over']} weeks at or above {rc['recover_above']}"
            elif st.get("under", 0) >= rc["retire_after_weeks"] and st.get("total_posts", 0) >= rc["min_total_posts"]:
                peers = [k for k in lang_platform[key.rsplit("/", 1)[0]] if fm[k]["status"] in ("active", "probation", "retest") and k != key]
                if fmt in rc["protected"]:
                    why = "protected format: stays on probation"
                elif len(peers) < rc["min_active_formats"]:
                    why = f"kept: fewer than {rc['min_active_formats']} other active formats"
                else:
                    to, why = "retired", f"{st['under']} weeks below {rc['underperform_below']} over {st['total_posts']} posts"
        if to != prev:
            st["status"], st["since"] = to, iso(now)
            if to == "retest":
                st["under"] = st["over"] = 0
            decisions.append({"key": key, "from": prev, "to": to, "why": why})
        elif why:
            decisions.append({"key": key, "from": prev, "to": prev, "why": why})
    doc = {"updated": iso(now), "formats": fm}
    store.put_doc(DOC, doc)
    return {"decisions": decisions, "formats": fm}


def status_of(store, lang, platform, fmt):
    return (store.get_doc(DOC, {"formats": {}})["formats"].get(f"{lang}/{platform}/{fmt}") or {}).get("status", "active")


def iso_week(d):
    y, w, _ = (d if isinstance(d, dt.date) else parse_time(d)).isocalendar()
    return f"{y}-W{w:02d}"
