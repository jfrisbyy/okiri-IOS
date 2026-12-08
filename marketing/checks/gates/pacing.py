"""Writing and pacing gate (owner, 8 Dec 2026: faster, to the point, no AI-sounding punchlines).

The rules are written in .claude/skills/social-engine/SKILL.md ("Writing and pacing"); this gate
checks the ones a machine can check, on the script before any voice credit is spent (timings
estimated at config checks.pacing.rates_wpm) and again once takes or a built spec exist
(measured timings win over the estimate):

  banned phrases     AI-tell templates ("That's not X, that's Y", "Plot twist:", "Imagine...",
                     explained puns, stock hype) in every line we wrote; fail or warn per pattern
  agree-then-fact    a character line that opens by agreeing and then adds a fact
  callback           the last character line repeating the first one (an over-neat callback): warning
  time to point      the line marked point: true (else the first key or card) starts by 3 s in a
                     short, 10 s in long-form; a short's hook event starts by 3 s
  first beat         the first key or card (warning only)
  dialogue runs      consecutive character lines with no key, card, chalk diagram or info: true
                     line: warn over 6 s, fail over 8 s
  speaking rate      measured words per minute per take (narrator, characters); performances and
                     lines marked pace: slow are reported, not failed
  visual hold        the longest time with no visual change in the built spec
  editor pass        the independent editor pass is recorded, not stale, and cut enough words
  music              a format with its own audio keeps its bed (music: false needs music_off_reason)

Nothing here is language-specific: extra target-language patterns come from
languages/<code>.json checks.banned_phrases [{id, pattern, why, level}] and checks.agree_openers.
"""
import json
import os
import re

from checks.gates.base import finish

TAG = re.compile(r"\[[^\]]*\]")
WORD = re.compile(r"\w", re.UNICODE)
LEAD_S = 0.35


def spoken_words(text):
    """Words as they are spoken: audio tags removed, split on spaces and hyphens
    (« quatre-vingt-dix-sept » is four spoken words)."""
    t = TAG.sub(" ", str(text or "")).replace("«", " ").replace("»", " ")
    return [w for w in re.split(r"[\s\-‐‑–—]+", t) if WORD.search(w)]


def _plain(text):
    return TAG.sub(" ", str(text or "")).replace("’", "'").strip()


# ------------------------------------------------------------------ the script's lines
def script_lines(s):
    """Every spoken line we wrote: [{text, en, speaker, role, take, key, point, info, perform, pace, i}].
    role: narrator | character | performance."""
    out = []
    if s.get("takes"):
        cast = s.get("cast", {})
        for tk in s["takes"]:
            sp = tk.get("speaker", "narrator")
            for j, ln in enumerate(tk.get("lines", [])):
                perform = bool(ln.get("perform") or tk.get("perform"))
                role = "performance" if perform else ("narrator" if sp == "narrator" else "character")
                out.append({"text": ln.get("text", ""), "en": ln.get("en"), "speaker": sp, "role": role, "take": tk["id"],
                            "key": ln.get("key"), "point": bool(ln.get("point")), "info": bool(ln.get("info")),
                            "perform": perform, "pace": ln.get("pace") or tk.get("pace"), "cue": ln.get("cue"),
                            "lang": cast.get(sp, {}).get("lang", "en"), "j": j})
    else:
        used = set()
        for b in s.get("beats", []):
            if "voice" in b:
                used.update(range(b["voice"][0], b["voice"][1] + 1))
        for i, ln in enumerate((s.get("voice") or {}).get("lines", [])):
            if used and i not in used:
                continue
            out.append({"text": ln.get("text", ""), "en": ln.get("en"), "speaker": "narrator", "role": "narrator", "take": None,
                        "key": ln.get("key"), "point": bool(ln.get("point")), "info": False, "perform": False,
                        "pace": ln.get("pace"), "lang": None, "i": i})
    return out


def word_count(s):
    """The words we wrote (a performed, sourced text is not ours to cut, so it is not counted)."""
    return sum(len(spoken_words(ln["text"])) for ln in script_lines(s) if not ln["perform"])


# ------------------------------------------------------------------ timing (takes-based scripts)
def _rate_for(pc, s, ln, item_lang):
    r = pc["rates_wpm"]
    if ln["role"] == "performance":
        return r["performance"]
    if ln["role"] == "narrator":
        return r["narrator"]
    return r["character"]


def _measured_take(workdir, take_id):
    if not workdir:
        return None
    p = os.path.join(workdir, "takes", f"{take_id}.words.json")
    if not os.path.exists(p):
        return None
    with open(p, encoding="utf-8") as f:
        return json.load(f)


def takes_timeline(item, pc):
    """Line start/end on the episode timeline, as engine/series_spec.py lays it out: measured
    take timings when <workdir>/takes/<id>.words.json exist, else the planning rates.
    Returns (lines with start/end/dur, measured takes {id: (words, dur)}, end)."""
    s = item["script_data"]
    pacing = s.get("pacing") or {}
    gap = pacing.get("gap_s", 0.3)
    chapter_gap = pacing.get("chapter_gap_s", 1.3)
    card_pause = pacing.get("card_pause_s", 0.9)
    cards_after = {c["after"] for c in s.get("cards", [])}
    chapter_cards = s.get("chapter_cards", True)
    lines = script_lines(s)
    by_take = {}
    for ln in lines:
        by_take.setdefault(ln["take"], []).append(ln)
    workdir = item.get("workdir")
    t = pacing.get("lead_s", LEAD_S)
    n_ch = 0
    measured = {}
    for tk in s["takes"]:
        if tk.get("chapter"):
            n_ch += 1
            if n_ch > 1 and chapter_cards:
                t += 0.2 + chapter_gap
        tl = by_take.get(tk["id"], [])
        wj = _measured_take(workdir, tk["id"])
        if wj and wj.get("words"):
            ws = wj["words"]
            a0 = ws[0]["start"]
            i = 0
            for ln in tl:
                n = max(1, len(_tokens(ln["text"])))
                seg = ws[i:i + n] or ws[-1:]
                ln["start"], ln["end"] = round(t + seg[0]["start"] - a0, 3), round(t + seg[-1]["end"] - a0, 3)
                i += n
            dur = ws[-1]["end"] - a0 + 0.28
            measured[tk["id"]] = (sum(len(spoken_words(ln["text"])) for ln in tl), ws[-1]["end"] - ws[0]["start"])
        else:
            dur = 0.0
            for ln in tl:
                d = len(spoken_words(ln["text"])) / _rate_for(pc, s, ln, item["lang"]) * 60 + 0.15
                ln["start"], ln["end"] = round(t + dur, 3), round(t + dur + d, 3)
                dur += d
            dur += 0.28
        t += dur + gap
        if tk["id"] in cards_after:
            t += card_pause
    for ln in lines:
        ln["dur"] = round(ln["end"] - ln["start"], 3)
    return lines, measured, t


def _tokens(text):
    import sys
    eng = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), "engine")
    if eng not in sys.path:
        sys.path.insert(0, eng)
    from align import tokenize_script
    return tokenize_script(text)


# ------------------------------------------------------------------ timing (beat-based shorts)
def beats_timeline(item, pc):
    """Approximate beat starts for a short: voice beats at the narration rate (+ pads), fixed
    beats by dur. Returns ({beat id: start}, total)."""
    s = item["script_data"]
    vl = (s.get("voice") or {}).get("lines", [])
    narr_target = item.get("source_language", item["lang"]) == item["lang"] and s.get("type") in ("news", "story")
    rate = pc["rates_wpm"]["target_narration" if narr_target else "narrator"]
    starts, t = {}, 0.0
    for b in s.get("beats", []):
        starts[b["id"]] = t
        if "voice" in b:
            a, z = b["voice"]
            words = sum(len(spoken_words(vl[i]["text"])) for i in range(a, z + 1) if i < len(vl))
            pad = b.get("pad", [0.3, 0.3])
            t += pad[0] + words / rate * 60 + pad[1]
        else:
            t += float(b.get("dur", 0))
    return starts, t


def _anchor_estimate(a, starts):
    if isinstance(a, (int, float)):
        return float(a)
    if isinstance(a, dict) and a.get("beat") in starts:
        return starts[a["beat"]] + float(a.get("t", 0) or 0)
    return None


# ------------------------------------------------------------------ checks
def banned_hits(texts, patterns):
    hits = []
    for where, text, first in texts:
        plain = _plain(text)
        for p in patterns:
            rx = re.compile(p["pattern"], re.I | re.M)
            if p["id"] == "imagine_opener" and not first:
                continue
            if rx.search(plain):
                hits.append((p, where, plain))
    return hits


def _overlap(a, b):
    wa, wb = set(w.lower() for w in spoken_words(a)), set(w.lower() for w in spoken_words(b))
    if not wa or not wb:
        return 0.0
    return len(wa & wb) / min(len(wa), len(wb))


def _longest_hold(spec):
    if spec.get("panels"):
        ps = spec["panels"]
        return max((p["end"] - p["start"] for p in ps[:-1]), default=0.0)
    media = spec.get("media") or []
    changes = sorted({round(m["start"] + sh["t0"], 2) for m in media for sh in m.get("shots", [])} | {round(m["start"], 2) for m in media})
    gaps = [b - a for a, b in zip(changes, changes[1:])]
    return max(gaps) if gaps else 0.0


def run(ctx):
    pc = ctx.cfg["pacing"]
    item = ctx.item
    s = item.get("script_data") or {}
    reasons, warnings, data = [], [], {}
    if not s:
        return finish("pacing", [], ["no script: nothing to check"])
    t = item["type"]
    long_form = t in pc.get("long_types", ["series"])
    kind = "long" if long_form else "short"
    lines = script_lines(s)

    # ---- banned phrases (every line we wrote, both the spoken text and its gloss)
    patterns = list(pc.get("banned", [])) + list((ctx.lang_cfg.get("checks") or {}).get("banned_phrases", []))
    texts = []
    for k, ln in enumerate(lines):
        where = f"{ln['take'] or 'voice'}:{ln.get('j', ln.get('i', k))}"
        if not ln["perform"]:  # the performed text is a sourced text, verbatim: never ours to rewrite
            texts.append((where, ln["text"], k == 0))
            if ln.get("en"):
                texts.append((where + ":en", ln["en"], False))
    for p, where, text in banned_hits(texts, patterns):
        msg = f"{p['why']} [{where}] {text[:90]}"
        (reasons if p.get("level", "fail") == "fail" else warnings).append(msg)

    # ---- agree-then-fact on character lines
    agree = pc.get("agree_then_fact")
    if agree:
        rxs = [re.compile(agree["pattern"], re.I)]
        rxs += [re.compile(p, re.I) for p in (ctx.lang_cfg.get("checks") or {}).get("agree_openers", [])]
        for ln in lines:
            if ln["role"] != "character":
                continue
            for cand in (ln["text"], ln.get("en") or ""):
                if any(rx.search(_plain(cand)) for rx in rxs):
                    msg = f"a character agrees, then adds a fact (AI dialogue tic) [{ln['take']}] {_plain(ln['text'])[:80]}"
                    (reasons if agree.get("level", "fail") == "fail" else warnings).append(msg)
                    break

    # ---- over-neat callback
    chars = [ln for ln in lines if ln["role"] == "character"]
    if len(chars) >= 3 and _overlap(chars[0]["text"], chars[-1]["text"]) >= pc.get("callback_overlap", 0.7):
        warnings.append(f"the last character line repeats the first (over-neat callback?): {_plain(chars[-1]['text'])[:80]}")

    # ---- timing
    if s.get("takes"):
        tl, measured, total = takes_timeline(item, pc)
        data["estimated" if not measured else "measured_takes"] = len(measured) if measured else True
        data["duration_est_s"] = round(total + 4.5, 1)
        point = next((ln for ln in tl if ln["point"]), None) or next((ln for ln in tl if ln["key"]), None)
        cards_after = {c["after"] for c in s.get("cards", [])}
        # the first language beat: a key, a card, or (in a rhyme) the performed piece itself
        first_card = next((ln for ln in tl if ln["take"] in cards_after or ln["key"] or ln["perform"]), None)
        if point is None:
            reasons.append("no line marks the point (point: true) and no key line: the promise must be explicit")
        else:
            data["time_to_point_s"] = round(point["start"], 2)
            lim = pc["time_to_point_s"][kind]
            if point["start"] > lim:
                reasons.append(f"the point lands at {point['start']:.1f} s (max {lim:.0f} s for {kind}-form) [{point['take']}]")
        if first_card is not None:
            data["first_beat_s"] = round(first_card["start"], 2)
            if first_card["start"] > pc["first_beat_s"][kind]:
                warnings.append(f"first key beat at {first_card['start']:.1f} s (aim for {pc['first_beat_s'][kind]:.0f} s)")
        # dialogue runs
        fx_takes = {f.get("take") for f in s.get("fx", [])}
        run_start, run_end, longest, run_takes = None, None, 0.0, []
        dr = pc["dialogue_run_s"]

        def close():
            nonlocal longest
            if run_start is None:
                return
            d = run_end - run_start
            longest = max(longest, d)
            span = f"{run_takes[0]}..{run_takes[-1]}"
            if d > dr["fail"]:
                reasons.append(f"{d:.1f} s of dialogue with no new information ({span}; max {dr['fail']:.0f} s)")
            elif d > dr["warn"]:
                warnings.append(f"{d:.1f} s of dialogue with no new information ({span}; aim under {dr['warn']:.0f} s)")

        for ln in tl:
            new_info = ln["key"] or ln["info"] or ln["take"] in cards_after or ln["take"] in fx_takes
            if ln["role"] != "character" or new_info:
                close()
                run_start, run_takes = None, []
                continue
            if run_start is None:
                run_start = ln["start"]
            run_end = ln["end"]
            if not run_takes or run_takes[-1] != ln["take"]:
                run_takes.append(ln["take"])
        close()
        data["longest_dialogue_run_s"] = round(longest, 2)
        # measured speaking rate per take
        rates = {}
        mn = pc["min_wpm"]
        for tk in s["takes"]:
            if tk["id"] not in measured:
                continue
            n, d = measured[tk["id"]]
            if d <= 0:
                continue
            wpm = n / d * 60
            tls = [ln for ln in tl if ln["take"] == tk["id"]]
            role = tls[0]["role"] if tls else "narrator"
            rates[tk["id"]] = round(wpm)
            if role == "performance" or any(ln["pace"] == "slow" for ln in tls) or n < pc["min_words_for_rate"]:
                continue
            lim = mn["narrator" if role == "narrator" else "character"]
            if wpm < lim["fail"]:
                reasons.append(f"{tk['id']} ({role}) speaks at {wpm:.0f} wpm (min {lim['fail']}): regenerate faster or speed the take up (voice_tempo)")
            elif wpm < lim["warn"]:
                warnings.append(f"{tk['id']} ({role}) speaks at {wpm:.0f} wpm (aim {lim['warn']}+)")
        if rates:
            data["wpm"] = rates
    else:
        starts, total = beats_timeline(item, pc)
        data["duration_est_s"] = round(total, 1)
        hook = next((e for e in s.get("events", []) if e.get("type") == "hook"), None)
        lim = pc["time_to_point_s"][kind]
        if hook is None:
            point_beat = next((b for b in s.get("beats", []) if any(ln.get("point") for ln in (s.get("voice") or {}).get("lines", [])[b["voice"][0]:b["voice"][1] + 1])), None) if s.get("beats") else None
            if point_beat is None:
                warnings.append("no hook event and no point: true line: the promise should be on screen by 3 s")
            else:
                data["time_to_point_s"] = round(starts[point_beat["id"]], 2)
        else:
            at = _anchor_estimate(hook.get("start", 0), starts)
            if item.get("spec_data"):
                hk = next((o for o in item["spec_data"].get("overlays", []) if o.get("kind") == "hook"), None)
                if hk:
                    at = hk.get("start", at)
            data["time_to_point_s"] = round(at, 2) if at is not None else None
            if at is not None and at > lim:
                reasons.append(f"the hook appears at {at:.1f} s (max {lim:.0f} s)")
        if item.get("workdir"):
            p = os.path.join(item["workdir"], "voice.words.json")
            if os.path.exists(p):
                with open(p, encoding="utf-8") as f:
                    ws = json.load(f).get("words", [])
                if len(ws) >= pc["min_words_for_rate"]:
                    n = sum(len(spoken_words(ln["text"])) for ln in lines)
                    spoken = sum(max(0.0, w["end"] - w["start"]) for w in ws) * 1.15  # words plus short joins
                    wpm = n / max(spoken, 0.1) * 60
                    data["wpm"] = {"voice": round(wpm)}
                    lim = pc["min_wpm"]["narrator"]
                    if wpm < lim["warn"]:
                        warnings.append(f"narration speaks at about {wpm:.0f} wpm (aim {lim['warn']}+)")

    # ---- visual hold (built spec)
    spec = item.get("spec_data")
    if spec:
        hold = _longest_hold(spec)
        mh = (s.get("pacing") or {}).get("max_hold_s", pc["max_hold_s"][kind])
        data["longest_hold_s"] = round(hold, 2)
        if hold > mh + 1.0:
            reasons.append(f"{hold:.1f} s without a visual change (max {mh:.0f} s)")
        elif hold > mh:
            warnings.append(f"{hold:.1f} s without a visual change (aim {mh:.0f} s or less)")

    # ---- editor pass
    ep_cfg = pc["editor_pass"]
    ep = s.get("editor_pass")
    required = t in ep_cfg["required"]
    bucket = reasons if required else warnings
    if not ep:
        bucket.append("no editor_pass recorded: run the independent editor pass before any voice credit")
    else:
        now_words = word_count(s)
        before, after = ep.get("words_before"), ep.get("words_after")
        if not before or not after:
            bucket.append("editor_pass needs words_before and words_after")
        else:
            if abs(now_words - after) > max(3, ep_cfg["stale_tolerance"] * after):
                bucket.append(f"editor_pass is stale: it recorded {after} words, the script now has {now_words}; re-run it")
            cut = 1 - after / before
            data["editor_cut"] = round(cut, 3)
            if cut < ep_cfg["min_cut"]:
                if ep.get("cut_waived"):
                    warnings.append(f"editor pass cut {cut:.0%} (waived: {ep['cut_waived']})")
                else:
                    bucket.append(f"editor pass cut {cut:.0%} of the words (min {ep_cfg['min_cut']:.0%})")
        if not ep.get("by"):
            warnings.append("editor_pass.by is empty (who or what did the cold read?)")

    # ---- music bed: always on for formats with their own audio
    if s.get("music") is False and not s.get("music_off_reason"):
        warnings.append("music bed turned off without music_off_reason (beds are standard on every format with our own audio)")

    return finish("pacing", list(dict.fromkeys(reasons)), list(dict.fromkeys(warnings)), **data)
