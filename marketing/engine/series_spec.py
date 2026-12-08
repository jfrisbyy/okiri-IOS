#!/usr/bin/env python3
"""Long-form series (skill: social-series): voice plan, take import, visual prep and the render
spec for the Remotion "Series" composition (src/Series.jsx), plus the TikTok part and trial-Reel
cut lists.

  python3 -I marketing/engine/series_spec.py voice-plan <script.json>
      one row per take: speaker, voice_id, model, the exact text to send, characters (= credits)
  python3 -I marketing/engine/series_spec.py import-take <script.json> <workdir> <take id> <take.mp3> [<words.json>]
      copies the take to <workdir>/takes/<id>.mp3 and times it: words.json is the TTS word timing
      ([{word|w|text, start, end}] or a transcribe.py transcript); without it, transcribe.py runs
  python3 -I marketing/engine/series_spec.py prep <script.json> <workdir>
      visuals -> <workdir>/img/<id>.jpg, pre-cropped and pre-scaled so the render needs no filters
  python3 -I marketing/engine/series_spec.py build <script.json> <workdir>
      -> <workdir>/spec.json (+ music.m4a) and <workdir>/cuts.json (TikTok parts, trial-Reel ranges)

The script (content/<lang>/series/<nn-slug>/script.json) holds the cast (one ElevenLabs voice per
character, each speaking their own language), chapters, takes (one take = one generation: a run of
narrator lines, or one character line), per-line visuals, the language beats (a tapped key on a
character line + a card), chalk diagrams, the recap, the part splits and the trial-Reel ranges.
Timing comes from each take's words; nothing here invents text: every line on screen is a script
line that went through REVIEW.md.
"""
import json
import math
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from align import align_words, matched_mask, norm, tokenize_script  # noqa: E402
from build_spec import SFX, WHOOSH_PEAK, chunk_voice, french_spacing, make_caption, sfx  # noqa: E402

W, H = 1080, 1920
COVER_W, COVER_H = 1188, 2112  # 10% over the frame, room for Ken Burns
LEAD_S = 0.35
GAP_S = 0.3
CHAPTER_GAP_S = 1.3
CARD_PAUSE_S = 0.9
SHOT_MAX_S = 3.4
SHOT_MIN_S = 1.3
FADE_S = 0.25
CAPTION_BOTTOM = 1330
WHOOSH_GAP_S = 15.0
DOODLE_DIM = 0.42


def load(p):
    with open(p, encoding="utf-8") as f:
        return json.load(f)


def dump(p, obj):
    with open(p, "w", encoding="utf-8") as f:
        json.dump(obj, f, ensure_ascii=False, indent=1)


def take_text(take):
    return " ".join(ln["text"] for ln in take["lines"])


def expand(path):
    return os.path.expandvars(path)


# ------------------------------------------------------------------ voice plan / takes
def voice_plan(script):
    rows = []
    model = script.get("voice_model", "eleven_v4")
    for tk in script["takes"]:
        c = script["cast"][tk["speaker"]]
        txt = take_text(tk)
        rows.append({"take": tk["id"], "speaker": tk["speaker"], "voice_id": c["voice_id"], "voice_name": c.get("voice_name"),
                     "model": model, "lang": c.get("lang"), "text": txt, "chars": len(txt)})
    return rows


def rec_words(words_json):
    """TTS word timings or a transcribe.py transcript -> [{w, start, end}]."""
    j = load(words_json)
    if isinstance(j, dict) and "segments" in j:
        return [w for s in j["segments"] for w in s["words"]]
    if isinstance(j, dict) and "words" in j:
        j = j["words"]
    out = []
    for w in j:
        t = w.get("w") or w.get("word") or w.get("text") or ""
        if not t.strip() or w.get("type") in ("spacing", "audio_event"):
            continue
        out.append({"w": t.strip(), "start": float(w["start"]), "end": float(w["end"])})
    return out


def import_take(script, work, take_id, mp3, words_json=None):
    tk = next(t for t in script["takes"] if t["id"] == take_id)
    d = os.path.join(work, "takes")
    os.makedirs(d, exist_ok=True)
    dst = os.path.join(d, f"{take_id}.mp3")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", mp3, "-ac", "1", "-ar", "44100", "-c:a", "libmp3lame", "-b:a", "160k", dst], check=True)
    if words_json:
        rec = rec_words(words_json)
    else:
        lang = script["cast"][tk["speaker"]].get("lang", "en")
        tr = os.path.join(d, f"{take_id}.transcript.json")
        subprocess.run([sys.executable, "-I", os.path.join(HERE, "transcribe.py"), dst, tr, "--lang", "fr" if lang == "ht" else lang], check=True)
        rec = rec_words(tr)
    words, matched = align_words(take_text(tk), rec)
    dur = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", dst],
                               capture_output=True, text=True, check=True).stdout.strip())
    words = repair_timing(words, matched_mask(take_text(tk), rec), speech_bounds(dst, dur))
    dump(os.path.join(d, f"{take_id}.words.json"), {"duration": dur, "matched": matched, "total": len(words), "words": words})
    print(f"{take_id}: {dur:.2f}s, {matched}/{len(words)} words timed")


def speech_bounds(mp3, dur):
    """(first sound, last sound) of a take, from ffmpeg silencedetect."""
    r = subprocess.run(["ffmpeg", "-hide_banner", "-nostats", "-i", mp3, "-af", "silencedetect=n=-38dB:d=0.12", "-f", "null", "-"],
                       capture_output=True, text=True)
    starts = [float(x) for x in re.findall(r"silence_start: (-?[0-9.]+)", r.stderr)]
    ends = [float(x) for x in re.findall(r"silence_end: ([0-9.]+)", r.stderr)]
    s0 = ends[0] if starts and starts[0] <= 0.05 and ends else 0.0
    s1 = dur
    if starts and starts[-1] > s0 and (len(ends) < len(starts) or ends[-1] >= dur - 0.06):
        s1 = starts[-1]  # trailing silence (reported with or without its end at the end of the file)
    return max(0.0, s0), min(dur, s1)


def _spread(words, idx, t0, t1):
    """Times for words[idx] spread over [t0, t1] by character length."""
    if not idx or t1 <= t0:
        return
    weights = [max(2, len(words[i]["w"])) + 2 for i in idx]
    tot = sum(weights)
    t = t0
    for i, wgt in zip(idx, weights):
        d = (t1 - t0) * wgt / tot
        words[i]["start"], words[i]["end"] = round(t, 3), round(t + d * 0.92, 3)
        t += d


def repair_timing(words, mask, bounds):
    """The recogniser misses words (numbers written as digits, names, other languages). Words it
    did not match at the head or tail of a take are spread over the voiced audio by length, and a
    take it barely matched is timed proportionally from start to end of the sound."""
    s0, s1 = bounds
    n = len(words)
    if not n:
        return words
    if sum(mask) < 0.5 * n:
        _spread(words, list(range(n)), s0, s1)
        return words
    first = mask.index(True)
    last = n - 1 - mask[::-1].index(True)
    _spread(words, list(range(0, first)), s0, words[first]["start"] - 0.02)
    _spread(words, list(range(last + 1, n)), words[last]["end"] + 0.02, s1)
    return words


# ------------------------------------------------------------------ visuals
def probe_size(p):
    out = subprocess.run(["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries", "stream=width,height", "-of", "json", p],
                         capture_output=True, text=True, check=True)
    s = json.loads(out.stdout)["streams"][0]
    return s["width"], s["height"]


def frame_box(w, h):
    bw, bh = 860, 740  # inside the stage (y 430-1170), clear of the captions
    s = min(bw / w, bh / h)
    fw, fh = round(w * s), round(h * s)
    return {"w": fw, "h": fh, "top": round(430 + (bh - fh) / 2)}


def prep(script, work):
    d = os.path.join(work, "img")
    os.makedirs(d, exist_ok=True)
    meta = {}
    for vid, v in script["visuals"].items():
        src = expand(v["file"])
        if not os.path.exists(src) or os.path.getsize(src) == 0:
            print(f"missing visual {vid}: {src}")
            continue
        try:
            w, h = probe_size(src)
        except subprocess.CalledProcessError:
            print(f"unreadable visual {vid}: {src}")
            continue
        dst = os.path.join(d, f"{vid}.jpg")
        if v.get("fit") == "framed":
            box = frame_box(w, h)
            vf = f"scale={box['w'] * 2 // 2}:{box['h'] * 2 // 2}:flags=lanczos"
            ow, oh = box["w"], box["h"]
        else:
            fx, fy = v.get("focus", [0.5, 0.5])
            if w / h > COVER_W / COVER_H:  # wider than 9:16: crop width around the focus
                cw, ch = round(h * COVER_W / COVER_H), h
            else:
                cw, ch = w, round(w * COVER_H / COVER_W)
            cx = min(max(0, round(fx * w - cw / 2)), w - cw)
            cy = min(max(0, round(fy * h - ch / 2)), h - ch)
            vf = f"crop={cw}:{ch}:{cx}:{cy},scale={COVER_W}:{COVER_H}:flags=lanczos"
            ow, oh = COVER_W, COVER_H
            box = None
        # flatten transparent maps (PNG/SVG thumbnails) onto white paper, then crop/scale
        fc = f"color=c=white:s={w}x{h}[bg];[bg][0:v]overlay=shortest=1:format=auto,{vf}[o]"
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", src, "-filter_complex", fc, "-map", "[o]", "-q:v", "3", "-frames:v", "1", dst], check=True)
        meta[vid] = {"src": f"img/{vid}.jpg", "w": ow, "h": oh, "fit": v.get("fit", "cover"), "box": box,
                     "source_size": [w, h], "credit": panel_credit(v)}
        print(f"{vid}: {w}x{h} -> {ow}x{oh} ({meta[vid]['fit']})")
    dump(os.path.join(work, "visuals.json"), meta)


def panel_credit(v):
    if v.get("kind") == "generated":
        return "Illustration: generated (generic scene, no real people)"
    if v.get("kind") == "diagram":
        return None
    parts = [v.get("author") or v.get("credit")]
    if v.get("license"):
        parts.append(v["license"])
    parts.append(v.get("via", "Wikimedia Commons"))
    return " · ".join(p for p in parts if p)


# ------------------------------------------------------------------ build
class Takes:
    """Each take on the timeline: its audio slice, its lines' timed words (timeline time)."""

    def __init__(self, script, work):
        self.script, self.work = script, work
        self.items, self.chapters = {}, []
        chap = {c["id"]: c for c in script["chapters"]}
        cards_after = {c["after"] for c in script.get("cards", [])}
        t = LEAD_S
        n_ch = 0
        self.audio = []
        for k, tk in enumerate(script["takes"]):
            if tk.get("chapter"):
                n_ch += 1
                c = chap[tk["chapter"]]
                if n_ch > 1:
                    t += 0.2
                self.chapters.append({"n": n_ch, "id": c["id"], "title": c["title"], "start": round(t, 3), "card": n_ch > 1})
                if n_ch > 1:
                    t += CHAPTER_GAP_S
            wj = load(os.path.join(work, "takes", f"{tk['id']}.words.json"))
            words = wj["words"]
            a0 = max(0.0, words[0]["start"] - 0.06)
            a1 = min(wj["duration"], words[-1]["end"] + 0.22)
            shift = t - a0
            tw = [dict(w, start=round(w["start"] + shift, 3), end=round(w["end"] + shift, 3)) for w in words]
            # words per line (same tokenizer as align.py)
            lines, i = [], 0
            for ln in tk["lines"]:
                n = len(tokenize_script(ln["text"]))
                lines.append(tw[i:i + n])
                i += n
            self.audio.append({"src": f"takes/{tk['id']}.mp3", "start": round(t, 3), "from": round(a0, 3), "to": round(a1, 3), "volume": 1})
            self.items[tk["id"]] = {"take": tk, "start": round(t, 3), "end": round(t + a1 - a0, 3), "words": tw, "lines": lines, "k": k}
            t += (a1 - a0) + GAP_S
            if tk["id"] in cards_after:
                t += CARD_PAUSE_S
        self.end = t

    def anchor(self, a):
        it = self.items[a["take"]]
        if "word" in a:
            target = norm(a["word"])
            n = a.get("n", 1)
            for w in it["words"]:
                if norm(w["w"]) == target:
                    n -= 1
                    if n == 0:
                        return (w["end"] if a.get("edge") == "end" else w["start"]) + a.get("dt", 0.0)
            raise SystemExit(f"anchor word not found: {a}")
        if a.get("end"):
            return it["end"] + a.get("dt", 0.0)
        return it["start"] + a.get("t", 0.0)


def ken_burns(k, focus):
    fx, fy = focus
    d = 0.04 if k % 2 == 0 else -0.04
    if k % 3 == 2:
        return [1.16, 1.04], [fx + d, fy, fx - d, fy]
    if k % 2 == 0:
        return [1.0, 1.1], [fx, fy, fx + d, fy - 0.02]
    return [1.12, 1.02], [fx - d, fy + 0.02, fx, fy]


def plan_panels(script, tl, vmeta, duration):
    """One panel every 2-4 s: each line's visuals share its time; a long slot is re-framed
    (same still, new Ken Burns); a line without visuals continues the previous list."""
    slots = []
    prev_list, cursor = None, 0
    order = list(tl.items.values())
    for i, it in enumerate(order):
        for li, ln in enumerate(it["take"]["lines"]):
            ws = it["lines"][li]
            if not ws:
                continue
            start = ws[0]["start"] - 0.1
            want = ln.get("v") or prev_list or []
            avail = [v for v in want if v in vmeta]
            vis = avail if avail else (prev_list or [])  # nothing downloaded for this line: keep the last stills
            prev_list = vis
            # slot end: the next line's start (or the end of the video)
            nxt = None
            if li + 1 < len(it["lines"]) and it["lines"][li + 1]:
                nxt = it["lines"][li + 1][0]["start"] - 0.1
            elif i + 1 < len(order):
                nxt = order[i + 1]["lines"][0][0]["start"] - 0.1
            end = nxt if nxt is not None else duration
            vis = [v for v in vis if v in vmeta] or [None]
            span = (end - start) / len(vis)
            for vi, v in enumerate(vis):
                s0 = start + vi * span
                n = max(1, math.ceil(span / SHOT_MAX_S))
                for k in range(n):
                    slots.append({"v": v, "start": s0 + k * span / n, "end": s0 + (k + 1) * span / n})
    if not slots:
        return []
    slots[0]["start"] = 0.0
    slots[-1]["end"] = duration
    # merge slivers into the previous panel
    merged = []
    for s in slots:
        if merged and (s["end"] - s["start"] < SHOT_MIN_S):
            merged[-1]["end"] = s["end"]
            continue
        if merged:
            s["start"] = merged[-1]["end"]
        merged.append(s)
    panels = []
    for k, s in enumerate(merged):
        v = s["v"]
        if v is None:
            continue
        m = vmeta[v]
        vis = script["visuals"][v]
        z, f = ken_burns(k, vis.get("focus_frame", [0.5, 0.5]))
        same = bool(panels) and panels[-1]["vid"] == v
        p = {"vid": v, "start": round(s["start"], 3), "end": round(s["end"], 3), "src": m["src"], "w": m["w"], "h": m["h"],
             "fit": m["fit"], "z": z, "f": [round(x, 3) for x in f], "fadeIn": 0 if (same or not panels) else FADE_S,
             "credit": m.get("credit")}
        if m["fit"] == "framed":
            p["box"] = m["box"]
            p["tilt"] = 1.2 if k % 2 else -1.2
        panels.append(p)
    return panels


def build(script, work):
    tl = Takes(script, work)
    vmeta = load(os.path.join(work, "visuals.json"))
    cast = script["cast"]
    endcard_s = 4.2
    duration = round(tl.end + 0.3 + endcard_s, 3)
    spec = {"composition": "Series", "id": script["id"], "type": "series", "format": script.get("format"),
            "lang": script["lang"], "handle": script.get("handle", "@okiri"), "langLabel": script.get("langLabel", script["lang"].upper()),
            "duration": duration, "banner": script.get("banner", {}), "chapters": tl.chapters,
            "audio": list(tl.audio), "captions": [], "voiceCaptions": [], "speakers": [], "cards": [], "overlays": [],
            "dims": [], "media": [], "flashes": []}
    all_words = []
    taps = []
    cards_by_take = {c["after"]: c for c in script.get("cards", [])}
    for it in tl.items.values():
        tk = it["take"]
        c = cast[tk["speaker"]]
        all_words += it["words"]
        if c.get("lang", "en") == "en" and tk["speaker"] == "narrator":
            for li, ln in enumerate(tk["lines"]):
                ws = it["lines"][li]
                for ch in chunk_voice(ws, max_chars=30, max_dur=2.6):
                    spec["voiceCaptions"].append({
                        "start": round(ch[0]["start"] - 0.06, 3), "end": round(ch[-1]["end"] + 0.15, 3), "bottom": CAPTION_BOTTOM, "size": 68,
                        "words": [{"w": french_spacing(w["w"]) if w["fr"] else w["w"], "fr": w["fr"], "start": round(w["start"], 3)} for w in ch]})
            continue
        # a character line: a big caption in the character's language (+ English), with a speaker tag
        for li, ln in enumerate(tk["lines"]):
            ws = it["lines"][li]
            lang = c.get("lang", "fr")
            text = ln.get("display", " ".join(w["w"] for w in ws))
            cid = f"{tk['id']}-{li}"
            cap = make_caption(text, ln.get("en"), ws[0]["start"] - 0.1, ws[-1]["end"] + 0.5, key=ln.get("key"), cid=cid,
                               karaoke=True, words=ws, lang=lang if lang in ("fr", "en") else "xx")
            cap["bottom"] = CAPTION_BOTTOM
            if lang != "en":
                for tok in cap["tokens"]:
                    tok.setdefault("fr", True)
            card = cards_by_take.get(tk["id"]) if li == len(tk["lines"]) - 1 else None
            if ln.get("key") and card:
                key_toks = [k for k in cap["tokens"] if k.get("key")]
                last_key = max((ws[i]["end"] for i, k in enumerate(cap["tokens"]) if k.get("key") and i < len(ws)), default=ws[-1]["end"])
                cap["tapAt"] = round(last_key + 0.12, 3)
                taps.append(cap["tapAt"])
                spec["audio"].append(sfx("pop", cap["tapAt"] - 0.02))
                cs = cap["tapAt"] + 0.15
                ce = cs + card.get("dur", 4.0)
                cap["end"] = round(max(cap["end"], cs + 0.4), 3)
                cd = {k: v for k, v in card.items() if k not in ("after", "dur", "rows", "notes")}
                cd.update(start=round(cs, 3), end=round(ce, 3), originX=510, originY=CAPTION_BOTTOM - 60)
                cd["rows"] = [dict(r, at=round(cs + 0.6 + 0.45 * j, 3)) for j, r in enumerate(card.get("rows", []))]
                cd["notes"] = [dict(n, at=round(cs + 0.8 + 0.45 * (j + len(cd["rows"])), 3)) for j, n in enumerate(card.get("notes", []))]
                spec["cards"].append(cd)
                spec["dims"].append({"start": cd["start"], "end": cd["end"], "amount": 0.5})
                del key_toks
            spec["captions"].append(cap)
            est_lines = max(1, math.ceil(len(text) * 0.55 * 74 / 876)) + (1 if ln.get("en") else 0)
            spec["speakers"].append({"start": cap["start"], "end": cap["end"], "name": c["name"], "color": c.get("color", "#333"),
                                     "langTag": c.get("langTag"), "y": CAPTION_BOTTOM - est_lines * 88 - 24})
    # overlaps at the bottom: the newer line wins
    bottom = sorted([("c", x) for x in spec["captions"]] + [("v", x) for x in spec["voiceCaptions"]], key=lambda p: p[1]["start"])
    for (ka, a), (kb, b) in zip(bottom, bottom[1:]):
        if a["end"] > b["start"] - 0.02:
            a["end"] = round(b["start"] - 0.02, 3)
    for s in spec["speakers"]:
        cap = next(c for c in spec["captions"] if c["start"] == s["start"])
        s["end"] = cap["end"]

    # chalk diagrams (scribble / number / kinetic) on narration words
    for fx in script.get("fx", []):
        st = tl.anchor({k: fx[k] for k in ("take", "word", "n", "dt", "t", "end") if k in fx})
        o = {k: v for k, v in fx.items() if k not in ("take", "word", "n", "dt", "t", "dur", "type")}
        o.update(kind=fx["type"], start=round(st, 3), end=round(st + fx.get("dur", 2.5), 3))
        o.setdefault("top", 560)
        spec["overlays"].append(o)
        spec["dims"].append({"start": o["start"], "end": o["end"], "amount": DOODLE_DIM})

    # recap
    r = script.get("recap")
    if r:
        it = tl.items[r["take"]]
        items = []
        for x in r["items"]:
            items.append({"text": x["text"], "en": x["en"], "at": round(tl.anchor({"take": r["take"], "word": x["word"], "n": x.get("n", 1)}) - 0.05, 3)})
        nxt = [t for t in tl.items.values() if t["k"] == it["k"] + 1]
        end = (nxt[0]["start"] - 0.1) if nxt else it["end"] + 1.0
        spec["recap"] = {"start": round(it["start"] - 0.2, 3), "end": round(max(end, items[-1]["at"] + 2.5), 3), "kicker": r.get("kicker", "Recap"),
                         "title": r["title"], "items": items}

    # end card
    ec = script.get("endcard") or {}
    spec["overlays"].append({"kind": "endcard", "start": round(tl.end + 0.3, 3), "end": duration, "text": ec.get("text"), "credits": ec.get("credits", [])})

    # panels
    spec["panels"] = plan_panels(script, tl, vmeta, duration)

    # whooshes: chapter changes and the recap only, at most one per WHOOSH_GAP_S
    cands = [c["start"] for c in tl.chapters if c["card"]] + ([spec["recap"]["start"]] if r else [])
    kept = []
    for t in sorted(cands):
        if all(abs(t - k) >= WHOOSH_GAP_S for k in kept):
            kept.append(t)
            spec["audio"].append(sfx("whoosh", t - WHOOSH_PEAK + 0.1, 0.14))
    spec["sfx"] = {"whooshes": [round(k, 2) for k in kept], "whoosh_gap_s": WHOOSH_GAP_S, "pops": len(taps)}

    # music bed, levelled to the narrator and ducked under every voice
    from music import plan as music_plan
    narr = [t for t in tl.items.values() if t["take"]["speaker"] == "narrator"]
    longest = max(narr, key=lambda t: t["end"] - t["start"]) if narr else None
    mus = music_plan(script, work, duration, all_words, kind=f"series_{script.get('format', 'story')}",
                     voice_file=f"takes/{longest['take']['id']}.mp3" if longest else "voice.mp3")
    if mus and not mus.get("missing"):
        spec["music"] = mus

    dump(os.path.join(work, "spec.json"), spec)
    write_description(script, spec, work)

    # cut lists: TikTok parts (2-3, each ending on a cliffhanger) and the 60-90 s trial Reel
    parts, t0 = [], 0.0
    for p in script.get("parts", []):
        it = tl.items[p["end_after"]]
        end = it["end"] + 0.6
        parts.append({"start": round(t0, 3), "end": round(end, 3), "cliff": p.get("cliff")})
        t0 = it["end"] + 0.1
    parts.append({"start": round(t0, 3), "end": duration, "cliff": None})
    for i, p in enumerate(parts):
        p.update(n=i + 1, of=len(parts))
    trial = []
    for a, b in script.get("trial", []):
        trial.append([round(max(0.0, tl.items[a]["start"] - 0.25), 3), round(tl.items[b]["end"] + 0.45, 3)])
    trial_len = sum(b - a for a, b in trial)
    dump(os.path.join(work, "cuts.json"), {"duration": duration, "parts": parts, "trial": trial, "trial_s": round(trial_len, 2)})
    gaps = [p["end"] - p["start"] for p in spec["panels"]]
    beats = ", ".join(f"{c['start']:.0f}s" for c in spec["cards"])
    print(f"series spec: {duration:.1f}s, {len(tl.items)} takes, {len(tl.chapters)} chapters, {len(spec['panels'])} panels "
          f"(longest {max(gaps):.1f}s), {len(spec['cards'])} language beats at "
          f"{beats}, {len(spec['overlays'])} overlays, "
          f"music: {spec.get('music', {}).get('bed', 'none')}; parts {[round(p['end'] - p['start']) for p in parts]} s; trial {trial_len:.0f} s")


def write_description(script, spec, work):
    """<work>/description.txt: chapters with timestamps and every credit, for the YouTube description."""
    lines = [script.get("title", ""), ""]
    for c in spec["chapters"]:
        m, sec = divmod(int(c["start"]), 60)
        lines.append(f"{m}:{sec:02d} {c['title']}")
    lines += ["", "Images:"]
    used = {p["vid"] for p in spec["panels"]}
    for vid, v in script["visuals"].items():
        if vid not in used:
            continue
        if v.get("kind") == "generated":
            continue
        lines.append(f"- {v.get('what', vid)}: {v.get('author', '?')}, {v.get('license', '?')}, {v.get('url', '')}")
    if any(script["visuals"][v].get("kind") == "generated" for v in used):
        lines.append("- Other scenes: generated illustrations of generic scenes (no real people).")
    if spec.get("music"):
        lines += ["", f"Music: {spec['music']['credit']} {spec['music'].get('url', '')}"]
    voices = sorted({c.get("voice_name", "") for c in script["cast"].values()})
    lines += ["", "Voices: ElevenLabs (" + ", ".join(v.split(" - ")[0] for v in voices if v) + ")."]
    with open(os.path.join(work, "description.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")


def main(argv):
    cmd = argv[0] if argv else ""
    if cmd == "voice-plan":
        rows = voice_plan(load(argv[1]))
        print(json.dumps({"takes": rows, "total_chars": sum(r["chars"] for r in rows)}, ensure_ascii=False, indent=1))
        return 0
    if cmd == "import-take":
        import_take(load(argv[1]), argv[2], argv[3], argv[4], argv[5] if len(argv) > 5 else None)
        return 0
    if cmd == "prep":
        prep(load(argv[1]), argv[2])
        return 0
    if cmd == "build":
        build(load(argv[1]), argv[2])
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
