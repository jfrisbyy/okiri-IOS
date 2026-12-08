#!/usr/bin/env python3
"""Engine step 7a: turn an authored script.json (beats + anchors) into an absolute
render spec for the Remotion template (template v2, full-bleed).

Usage:
  python3 -I marketing/engine/build_spec.py <script.json> <workdir>

Reads   <workdir>/media.json        (prep_media.py, plus face tracks from focus.py)
        <workdir>/voice.words.json  (align.py; optional for no-voice videos)
Writes  <workdir>/spec.json

Time model
----------
The video is a sequence of beats. A beat lasts either `dur` seconds, or as long as
its slice of narration (voice lines [a, b]) plus `pad` = [before, after]. Every
timed thing (captions, taps, cards, overlays, dims) uses an *anchor*:
  12.5                                   absolute seconds
  {"beat": "explain", "t": 0.4}          seconds after the beat starts (negative = before)
  {"beat": "explain", "end": true, "dt": -0.3}
  {"beat": "explain", "word": "squashed", "n": 1, "edge": "start", "dt": 0}
                                          the n-th occurrence of a narration word inside that beat

Direction (template v2)
-----------------------
A beat's `media` is one segment or a list of segments (each may start at its own
`at` anchor), so footage and photos can alternate every 2–3 s inside one beat.
Each segment is cut into *shots* of 1.5–3 s (theme.motion): alternate framings of the
same footage (wide / mid / tight), each with a slow push-in or a Ken Burns move.
Cuts land on emphasis words (French inside English narration, the tapped key, the
start of each target-language line) and those cuts punch in tight. Segment changes
get a transition (whip, flash or zoom). Taps get a quiet pop, countdowns a tick.

Sound (owner feedback, 9 Dec): a whoosh on every transition was distracting. Whooshes now mark
big moments only, at most one per WHOOSH_GAP_S (15 s; "sfx": {"whoosh_gap_s": N} overrides):
  priority 2  a segment authored with "whoosh": true, the first segment of a beat marked
              "section": true, or a reveal (card variant "reveal")
  priority 1  any other change of beat (the next part of the story)
  never       ordinary cuts inside a beat, and any segment with "whoosh": false
Cues (owner, 8 Dec): a soft sting when a card opens (reveal cards first) and, in the series and
rhymes, a riser into the recap and on authored "cue" lines; our own synthesised sounds
(engine/sfx_synth.py), at most one per CUE_GAP_S (8 s), never on top of a whoosh (plan_cues).
News, story and phrase (and the long-form series) get a CC0 music bed ducked under the voice
(engine/music.py, assets/music/beds.json); viral, song and understand never do. Nothing here is
language-specific.
"""
import json
import os
import re
import sys
import unicodedata

W, H = 1080, 1920
SHOT_MIN, SHOT_TARGET, SHOT_MAX = 1.5, 2.4, 3.0
STAGE_TOP, STAGE_BOTTOM = 430, 1130
SFX = {"pop": ("sfx/pop.mp3", 0.32, 0.3), "whoosh": ("sfx/whoosh.mp3", 1.25, 0.16), "tick": ("sfx/tick.mp3", 0.27, 0.5),
       "sting": ("sfx/sting.mp3", 0.94, 0.6), "riser": ("sfx/riser.mp3", 1.23, 0.5)}
WHOOSH_GAP_S = 15.0
WHOOSH_PEAK = 0.45  # seconds into whoosh.mp3 where it peaks; aligned to the cut
RISER_PEAK = 1.14  # seconds into riser.mp3 where it peaks; it lands on the moment it announces
CUE_GAP_S = 8.0  # audio cues (sting, riser): at most one per 8 s, never within 1.5 s of a whoosh
CUE_CLEAR_OF_WHOOSH_S = 1.5
TRANSITIONS = ["whip", "flash", "zoom"]


def norm(s):
    s = unicodedata.normalize("NFD", s.lower())
    s = "".join(c for c in s if unicodedata.category(c) != "Mn")
    return re.sub(r"[^a-z0-9']+", "", s.replace("’", "'"))


def clamp(v, a, b):
    return max(a, min(b, v))


class Timeline:
    def __init__(self, script, words):
        self.script = script
        self.words = words  # aligned narration words (audio time)
        lines = script.get("voice", {}).get("lines", [])
        self.line_words = []
        i = 0
        from align import tokenize_script  # same tokenizer as align.py
        for ln in lines:
            n = len(tokenize_script(ln["text"]))
            self.line_words.append((i, i + n))
            i += n
        self.beats = {}
        self.order = []
        self.audio = []
        t = 0.0
        for b in script["beats"]:
            pad = b.get("pad", [0.25, 0.35])
            if "voice" in b:
                a, z = b["voice"]
                w0, _ = self.line_words[a]
                _, w1 = self.line_words[z]
                ws = words[w0:w1]
                v0, v1 = ws[0]["start"], ws[-1]["end"]
                prev_end = words[w0 - 1]["end"] if w0 > 0 else 0.0
                next_start = words[w1]["start"] if w1 < len(words) else v1 + 0.6
                a0 = max(prev_end, v0 - 0.08)
                a1 = min(next_start - 0.02, v1 + 0.22)
                start = t + pad[0]
                dur = pad[0] + (a1 - a0) + pad[1]
                if b.get("dur"):
                    dur = max(dur, b["dur"])
                shift = start - a0  # audio time -> timeline time
                self.audio.append({"src": "voice.mp3", "start": round(start, 3),
                                   "from": round(a0, 3), "to": round(a1, 3), "volume": 1})
                self.beats[b["id"]] = {"start": t, "end": t + dur, "shift": shift, "w": (w0, w1)}
            else:
                dur = b["dur"]
                self.beats[b["id"]] = {"start": t, "end": t + dur, "shift": None, "w": None}
            self.order.append(b["id"])
            t += dur
        self.duration = t

    def at(self, a):
        if a is None:
            return None
        if isinstance(a, (int, float)):
            return float(a)
        bt = self.beats[a["beat"]]
        dt = a.get("dt", 0.0)
        if "word" in a:
            w0, w1 = bt["w"]
            target = norm(a["word"])
            n = a.get("n", 1)
            for w in self.words[w0:w1]:
                if norm(w["w"]) == target:
                    n -= 1
                    if n == 0:
                        edge = w["end"] if a.get("edge") == "end" else w["start"]
                        return edge + bt["shift"] + dt
            raise SystemExit(f"anchor word not found: {a}")
        if a.get("end"):
            return bt["end"] + dt
        return bt["start"] + a.get("t", 0.0) + dt

    def narration(self):
        """All narration words in timeline time."""
        out = []
        for bid in self.order:
            bt = self.beats[bid]
            if bt["w"] is None:
                continue
            w0, w1 = bt["w"]
            for w in self.words[w0:w1]:
                out.append(dict(w, start=w["start"] + bt["shift"], end=w["end"] + bt["shift"]))
        return out


def chunk_voice(words, max_chars=26, max_dur=2.4):
    """Short subtitle phrases; never split a French « » span unless it is very long."""
    chunks, cur = [], []
    for k, w in enumerate(words):
        cur.append(w)
        text = " ".join(x["w"] for x in cur)
        nxt = words[k + 1] if k + 1 < len(words) else None
        in_fr_span = w["fr"] and nxt is not None and nxt["fr"] and w["w"][-1:] not in ".?!"
        if in_fr_span and len(text) < 40:
            continue
        brk = w["w"][-1:] in ".?!:…" or (w["w"][-1:] == "," and len(text) > 12)
        if nxt is not None and nxt["fr"] != w["fr"] and len(text) > 12:
            brk = True
        if len(text) >= max_chars or brk or (cur[-1]["end"] - cur[0]["start"]) > max_dur:
            chunks.append(cur)
            cur = []
    if cur:
        chunks.append(cur)
    return chunks


# ---------------------------------------------------------------- direction
def face_at(meta, mm, src_t):
    """Face [cx, cy, h] for a media segment at source time src_t (or None)."""
    if "freeze" in mm:
        return (meta.get("freezeFaces") or {}).get(str(mm["freeze"]))
    if meta["kind"] == "image":
        return meta.get("face")
    faces = meta.get("faces") or []
    k = int(round(src_t / 0.5))
    if 0 <= k < len(faces) and faces[k]:
        return faces[k][1:]
    return None


def plan_cuts(D, punches, cuts):
    """Shot boundaries (local seconds) and why each shot starts: 'open', 'tight' or 'cut'."""
    cand = sorted([(p, "tight") for p in punches] + [(c, "cut") for c in cuts])
    bounds = [(0.0, "open")]
    t = 0.0
    while True:
        window = [c for c in cand if t + SHOT_MIN <= c[0] <= t + SHOT_MAX and D - c[0] >= 1.1]
        pick = next((c for c in window if c[1] == "tight"), None) or (window[0] if window else None)
        if pick is None:
            if D - t <= SHOT_MAX + 0.4:
                break
            nt = t + SHOT_TARGET if D - (t + SHOT_TARGET) >= SHOT_MIN else (t + D) / 2
            pick = (nt, "cut")
        nt = max(t + SHOT_MIN, pick[0] - 0.04)
        bounds.append((nt, pick[1]))
        t = nt
    return bounds


def make_shots(item, mm, meta, D, punches, cuts, seed):
    """Shots for one media segment. Video: wide / mid / tight framings with a push-in and a
    focus path that follows the face. Stills: alternating Ken Burns moves."""
    if mm.get("shots") == "none":
        z = mm.get("zoom", [1.0, 1.06])
        f = mm.get("focus", [0.5, 0.45])
        return [{"t0": 0, "t1": round(D + 1, 3), "z": z, "f": [[0, f[0], f[1]]]}]
    bounds = plan_cuts(D, punches, cuts)
    still = item["kind"] == "image"
    framed = item["fit"] == "framed"
    landscape = item["srcW"] > item["srcH"]
    shots = []
    prev = "wide"
    n_cut = 0
    for i, (t0, why) in enumerate(bounds):
        t1 = bounds[i + 1][0] if i + 1 < len(bounds) else D + 1.0
        if why == "open":
            kind = "wide"
        elif why == "tight":
            kind = "tight"
        else:
            n_cut += 1
            kind = "wide" if prev != "wide" else ("mid" if (n_cut + seed) % 2 else "tight")
        prev = kind
        src0 = item.get("from", 0) + t0
        face = None if mm.get("focus") else face_at(meta, mm, src0)
        fh = face[2] if face else None
        if fh and landscape and not framed and not still:
            # frame by face size: face ~22% / 28% / 36% of the screen height for wide / mid / tight.
            # A wide shot of a close-up may zoom out below full-bleed (min 0.78); the blurred copy
            # of the same frame fills the thin bands, which sit under the app's header and caption UI.
            zw = clamp(0.22 / fh, 0.78, 1.0)
            zm = clamp(0.28 / fh, zw + 0.1, 1.25)
            zt = clamp(0.36 / fh, zw + 0.2, 1.38)
            zz = {"wide": zw, "mid": zm, "tight": zt}[kind]
            z = [zz, zz * (1.05 if kind == "wide" else 1.03)]
        elif kind == "wide":
            z = [1.0, 1.05] if not still else ([1.0, 1.1] if (i + seed) % 2 == 0 else [1.12, 1.03])
        elif kind == "mid":
            z = [1.12, 1.17] if not still else [1.14, 1.2]
        else:
            z = [1.26, 1.3]
        if framed:  # inside a frame the punch-in is gentler
            z = [1 + (z[0] - 1) * 0.6, 1 + (z[1] - 1) * 0.6]
        # focus path, sampled every 0.5 s of the shot
        fpath = []
        steps = max(1, int((t1 - t0) / 0.5))
        for s in range(steps + 1):
            lt = min(t1, t0 + s * 0.5)
            if mm.get("focus"):
                fx, fy = mm["focus"]
            else:
                f = face_at(meta, mm, item.get("from", 0) + lt) if item["kind"] == "video" else face
                if f:
                    zz = (z[0] + z[1]) / 2
                    fx, fy = f[0], f[1] + (0 if framed else 0.12 / zz)
                else:
                    fx, fy = mm.get("center", [0.5, 0.45])
            if kind == "mid":
                fx += 0.05 if (i + seed) % 2 else -0.05
            if still and kind != "tight" and not mm.get("focus"):
                drift = 0.05 * (1 if (i + seed) % 2 else -1) * (s / max(1, steps))
                fx += drift
            fpath.append([round(lt, 2), round(clamp(fx, 0.0, 1.0), 4), round(clamp(fy, 0.0, 1.0), 4)])
            if mm.get("focus") or (still and kind == "tight"):
                break
        shots.append({"t0": round(t0, 3), "t1": round(t1, 3), "z": [round(z[0], 3), round(z[1], 3)], "f": fpath, "kind": kind})
    return shots


def frame_box(sw, sh, shape, tilt):
    a = sw / sh
    if shape == "oval":
        h = 660
        w = clamp(h * a, 480, 640)
    else:
        w = 820
        h = w / a
        if h > 660:
            h = 660
            w = h * a
    return {"w": round(w), "h": round(h), "cx": 510, "cy": round((STAGE_TOP + STAGE_BOTTOM) / 2 - 10), "tilt": tilt, "shape": shape}


def sfx(name, t, vol=None):
    src, dur, v = SFX[name]
    return {"src": src, "start": round(max(0.0, t), 3), "from": 0, "to": dur, "volume": vol if vol is not None else v}


def plan_cues(cands, whooshes, script):
    """Audio cues (owner, 8 Dec 2026: music and cues help, rate-limited). cands: (priority, t, name)
    with name sting (a card opens, a reveal) or riser (lands on t). Highest priority first, then
    time; at most one per CUE_GAP_S ("sfx": {"cue_gap_s": N}), never within CUE_CLEAR_OF_WHOOSH_S of
    a whoosh; "sfx": {"cues": false} turns them off. Returns (audio entries, kept times)."""
    cfg = script.get("sfx") or {}
    if cfg.get("cues") is False:
        return [], []
    gap = cfg.get("cue_gap_s", CUE_GAP_S)
    kept = []
    for pri, t, name in sorted(cands, key=lambda x: (-x[0], x[1])):
        if name not in ("sting", "riser"):
            continue
        if all(abs(t - k) >= gap for k, _ in kept) and all(abs(t - w) >= CUE_CLEAR_OF_WHOOSH_S for w in whooshes):
            kept.append((t, name))
    audio = [sfx(name, t - RISER_PEAK if name == "riser" else t - 0.02) for t, name in sorted(kept)]
    return audio, [{"t": round(t, 2), "cue": name} for t, name in sorted(kept)]


def resolve_items(items, at):
    out = []
    for it in items:
        d = dict(it)
        for k in ("at", "toAt"):
            if d.get(k) is not None:
                d[k] = round(at(d[k]), 3)
        out.append(d)
    return out


def main():
    script_path, work = sys.argv[1], sys.argv[2]
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    script = json.load(open(script_path))
    media_meta = json.load(open(os.path.join(work, "media.json")))
    vw_path = os.path.join(work, "voice.words.json")
    words = json.load(open(vw_path))["words"] if os.path.exists(vw_path) else []
    tl = Timeline(script, words)
    at = tl.at
    narr = tl.narration()

    spec = {"id": script["id"], "type": script["type"], "lang": script["lang"],
            "handle": script.get("handle", "@okiri"), "langLabel": script.get("langLabel", script["lang"].upper()),
            "duration": round(tl.duration, 3), "media": [], "audio": list(tl.audio),
            "captions": [], "voiceCaptions": [], "cards": [], "overlays": [], "dims": [], "flashes": []}

    # ---------- clip captions (real audio) ----------
    for b in script["beats"]:
        for c in b.get("captions", []):
            t0, t1 = c["t"]
            start = tl.beats[b["id"]]["start"] + t0
            end = at(c["until"]) if c.get("until") else tl.beats[b["id"]]["start"] + t1
            # clip captions are in the clip's language (source_language, default: the target language);
            # "text"/"sub" are the language-neutral names of "fr"/"en"
            spec["captions"].append(make_caption(c.get("text", c.get("fr")), c.get("sub", c.get("en")), start, end,
                                                 key=c.get("key"), cid=c.get("id"), karaoke=False,
                                                 lang=script.get("source_language", script["lang"])))

    # ---------- narration captions ----------
    lines = script.get("voice", {}).get("lines", [])
    for b in script["beats"]:
        if "voice" not in b:
            continue
        bt = tl.beats[b["id"]]
        a, z = b["voice"]
        for li in range(a, z + 1):
            ln = lines[li]
            if ln.get("caption") == "none":
                continue
            w0, w1 = tl.line_words[li]
            ws = [dict(w, start=w["start"] + bt["shift"], end=w["end"] + bt["shift"]) for w in words[w0:w1]]
            if not ws:
                continue
            if ln.get("caption") == "target":
                end = ws[-1]["end"] + ln.get("hold", 0.35)
                if ln.get("until"):
                    end = at(ln["until"])
                cap = make_caption(ln.get("display", " ".join(w["w"] for w in ws)), ln.get("en"),
                                   ws[0]["start"] - 0.1, end, key=ln.get("key"), cid=ln.get("id"),
                                   karaoke=True, words=ws, lang=script["lang"])
                spec["captions"].append(cap)
            else:
                for ch in chunk_voice(ws):
                    spec["voiceCaptions"].append({
                        "start": round(ch[0]["start"] - 0.06, 3), "end": round(ch[-1]["end"] + 0.12, 3),
                        "words": [{"w": french_spacing(w["w"]) if (w["fr"] and script["lang"] == "fr") else w["w"],
                                   "fr": w["fr"], "start": round(w["start"], 3)} for w in ch]})
    vc = spec["voiceCaptions"]
    for i in range(len(vc) - 1):
        vc[i]["end"] = min(vc[i]["end"], vc[i + 1]["start"])

    # ---------- events ----------
    taps = []
    for e in script.get("events", []):
        if e["type"] == "tap":
            cap = next(c for c in spec["captions"] if c.get("id") == e["caption"])
            cap["tapAt"] = round(at(e["at"]), 3)
            cap["end"] = max(cap["end"], cap["tapAt"] + e.get("hold", 0.5))
            taps.append(cap["tapAt"])
            spec["audio"].append(sfx("pop", cap["tapAt"] - 0.02))
        elif e["type"] == "card":
            card = {k: v for k, v in e.items() if k not in ("type", "start", "end", "rows", "notes")}
            card["start"] = round(at(e["start"]), 3)
            card["end"] = round(at(e["end"]), 3)
            if e.get("origin_caption"):
                card["originY"] = 1330
                card["originX"] = 510
            card["rows"] = [dict(r, at=round(at(r["at"]), 3),
                                 **({"toAt": round(at(r["toAt"]), 3)} if r.get("toAt") is not None else {}))
                            for r in e.get("rows", [])]
            card["notes"] = [dict(n, at=round(at(n["at"]), 3)) for n in e.get("notes", [])]
            if e.get("chip"):
                card["chip"] = dict(e["chip"], at=round(at(e["chip"]["at"]), 3))
            if e.get("enAt") is not None:
                card["enAt"] = round(at(e["enAt"]), 3)
            spec["cards"].append(card)
            if e.get("dim", True):
                spec["dims"].append({"start": card["start"], "end": card["end"], "amount": e.get("dimAmount", 0.6)})
        elif e["type"] == "dim":
            spec["dims"].append({"start": round(at(e["start"]), 3), "end": round(at(e["end"]), 3),
                                 "amount": e.get("amount", 0.6)})
        else:  # overlays: hook, source, prompt, countdown, replay, endcard, label, number, scribble, swap, kinetic
            o = {k: v for k, v in e.items() if k not in ("start", "end")}
            o["kind"] = o.pop("type")
            o["start"] = round(at(e["start"]), 3)
            o["end"] = round(at(e["end"]), 3) if e.get("end") is not None else spec["duration"]
            if "items" in o:
                o["items"] = resolve_items(o["items"], at)
                for it in o["items"]:
                    it.setdefault("at", o["start"])
            spec["overlays"].append(o)
            if o["kind"] in ("scribble", "swap", "kinetic", "prompt", "number") and e.get("dim", True) is not False:
                spec["dims"].append({"start": o["start"], "end": o["end"], "amount": e.get("dimAmount", 0.42)})
            if o["kind"] == "countdown":
                n = o.get("from", 3)
                step = (o["end"] - o["start"]) / n
                for k in range(n):
                    spec["audio"].append(sfx("tick", o["start"] + k * step))
            if o["kind"] == "swap":
                for it in o["items"]:
                    if it.get("toAt") is not None:
                        spec["audio"].append(sfx("pop", it["toAt"] + 0.3, 0.18))

    # target captions never overlap: a caption ends when the next one starts
    caps = sorted(spec["captions"], key=lambda c: c["start"])
    for a, b in zip(caps, caps[1:]):
        if a["end"] > b["start"]:
            if a.get("tapAt") is not None and a["tapAt"] > b["start"] - 0.2:
                print(f"WARNING: the tap on '{a['fr']}' lands after the next caption starts; "
                      "make the tapped line the last line of its beat")
            a["end"] = round(b["start"] - 0.02, 3)
    spec["captions"] = caps
    # a narrator line and a target line share one caption zone: the newer one wins
    for c in spec["voiceCaptions"]:
        for tc in caps:
            if tc["start"] < c["end"] and c["start"] < tc["end"]:
                if tc["start"] <= c["start"] and (tc.get("tapAt") is None or tc["tapAt"] + 0.3 <= c["start"]):
                    tc["end"] = round(c["start"] - 0.02, 3)
                elif tc["start"] > c["start"]:
                    c["end"] = min(c["end"], round(tc["start"] - 0.02, 3))
                else:
                    c["bottom"] = 1110  # tap still pending on the target line: narrator goes above it
    if script.get("layout", {}).get("captionSize"):
        for c in spec["captions"]:
            c.setdefault("size", script["layout"]["captionSize"])

    # ---------- direction: emphasis times ----------
    punches = list(taps)
    cuts = []
    for k, w in enumerate(narr):  # French inside English narration, at the start of each « » span
        if w["fr"] and (k == 0 or not narr[k - 1]["fr"]):
            punches.append(w["start"])
    for c in caps:
        cuts.append(c["start"] + 0.08)
        for tk in c["tokens"]:
            if tk.get("key") and tk.get("start") is not None:
                punches.append(tk["start"])
                break
    for e in script.get("events", []):
        for a in e.get("emphasis", []):
            punches.append(at(a))

    # ---------- media segments ----------
    segs = []
    for b in script["beats"]:
        if "media" not in b:
            continue
        bt = tl.beats[b["id"]]
        mlist = b["media"] if isinstance(b["media"], list) else [b["media"]]
        starts = []
        for k, mm in enumerate(mlist):
            if k == 0:
                starts.append(bt["start"])
            elif mm.get("at") is not None:
                starts.append(at(mm["at"]))
            else:
                starts.append(None)
        # evenly spread segments without an anchor
        for k in range(len(starts)):
            if starts[k] is None:
                prev_k = max(j for j in range(k) if starts[j] is not None)
                next_k = next((j for j in range(k + 1, len(starts)) if starts[j] is not None), None)
                t_next = starts[next_k] if next_k is not None else bt["end"]
                n_gap = (next_k if next_k is not None else len(starts)) - prev_k
                starts[k] = starts[prev_k] + (t_next - starts[prev_k]) * (k - prev_k) / n_gap
        for k, mm in enumerate(mlist):
            end = starts[k + 1] if k + 1 < len(mlist) else bt["end"]
            if k + 1 == len(mlist) and mm.get("extend_to"):
                end = at(mm["extend_to"])
            segs.append((b, mm, starts[k], end))

    trans_i = 0
    whoosh_cands = []
    for si, (b, mm, start, end) in enumerate(segs):
        src = media_meta[mm["src"]]
        fit = mm.get("fit", "cover")
        if fit == "frame":  # template v1 name
            fit = "cover"
        item = {"start": round(start, 3), "end": round(end, 3), "fit": fit,
                "credit": mm.get("credit", src.get("credit")), "fadeIn": mm.get("fadeIn", 0),
                "srcW": src["width"], "srcH": src["height"]}
        if "freeze" in mm:
            item.update(kind="image", src=src["freezes"][str(mm["freeze"])])
        elif src["kind"] == "video":
            item.update(kind="video", src=src["file"], **({"from": mm.get("from", 0)}))
            if mm.get("volume") is not None:
                v = mm["volume"]
                item["volume"] = [[k[0], k[1]] for k in v] if isinstance(v, list) else [[0, v]]
        else:
            item.update(kind="image", src=src["file"])
        if fit == "framed":
            shape = mm.get("frame", "rect")
            item["frameBox"] = frame_box(src["width"], src["height"], shape, mm.get("tilt", -1.5 if si % 2 else 1.5))
        D = end - start
        lp = [p - start for p in punches if start + 0.2 < p < end - 0.6]
        lc = [c - start for c in cuts if start + 0.2 < c < end - 0.6]
        item["shots"] = make_shots(item, mm, src, D, lp, lc, si)
        # transition in: segments that continue the previous one (fadeIn 0 authored, "cut") stay plain cuts
        if si > 0:
            tr = mm.get("transition")
            if tr is None:
                tr = TRANSITIONS[trans_i % len(TRANSITIONS)]
                trans_i += 1
            item["transIn"] = tr
            item["transDir"] = 1 if si % 2 else -1
            prev = spec["media"][-1]
            if tr == "whip":
                prev["transOut"] = "whip"
                prev["transOutDir"] = item["transDir"]
            if tr == "flash":
                spec["flashes"].append({"t": item["start"]})
            if tr in ("whip", "zoom", "flash") and mm.get("whoosh") is not False:
                first_of_beat = si == 0 or segs[si - 1][0] is not b
                pri = 2 if (mm.get("whoosh") or (first_of_beat and b.get("section"))) else (1 if first_of_beat else 0)
                if pri:
                    whoosh_cands.append((pri, item["start"], 0.16 if tr != "flash" else 0.1))
        spec["media"].append(item)
    for c in spec["cards"]:
        if c.get("variant") == "reveal":
            whoosh_cands.append((2, c["start"], 0.14))
    gap = (script.get("sfx") or {}).get("whoosh_gap_s", WHOOSH_GAP_S)
    kept = []
    for pri, t, vol in sorted(whoosh_cands, key=lambda x: (-x[0], x[1])):
        if all(abs(t - k) >= gap for k in kept):
            kept.append(t)
            spec["audio"].append(sfx("whoosh", t - WHOOSH_PEAK, vol))
    spec["sfx"] = {"whooshes": sorted(round(k, 2) for k in kept), "whoosh_gap_s": gap}
    # cues: a sting when a card opens (reveal cards first), rate-limited
    cands = [(2 if c.get("variant") == "reveal" else 1, c["start"], "sting") for c in spec["cards"]]
    cue_audio, cues = plan_cues(cands, kept, script)
    spec["audio"] += cue_audio
    spec["sfx"]["cues"] = cues

    # ---------- music bed (news, story, phrase; never viral, song, understand) ----------
    from music import plan as music_plan
    clips = []
    for m in spec["media"]:
        if m.get("kind") == "video" and any(v > 0.05 for _, v in m.get("volume", [])):
            clips.append((m["start"], m["end"]))
    mus = music_plan(script, work, spec["duration"], narr, clips)
    if mus and mus.get("missing"):
        spec["music_missing"] = mus["missing"]
    elif mus:
        spec["music"] = mus

    # ---------- cadence report ----------
    changes = sorted({round(m["start"] + s["t0"], 2) for m in spec["media"] for s in m["shots"]} |
                     {round(m["start"], 2) for m in spec["media"]})
    gaps = [b - a for a, b in zip(changes, changes[1:])]
    longest = max(gaps) if gaps else 0
    out = os.path.join(work, "spec.json")
    json.dump(spec, open(out, "w"), ensure_ascii=False, indent=1)
    print(f"spec: {spec['duration']:.2f}s, {len(spec['media'])} media segments, "
          f"{sum(len(m['shots']) for m in spec['media'])} shots (longest hold {longest:.1f}s), "
          f"{len(spec['captions'])} captions, {len(spec['voiceCaptions'])} narrator lines, "
          f"{len(spec['cards'])} cards, {len(spec['overlays'])} overlays, "
          f"{len(spec['sfx']['whooshes'])} whoosh(es), music: {spec.get('music', {}).get('bed', 'none')} -> {out}")


def french_spacing(s):
    """A no-break space before ? ! : ; and inside « », also where the recogniser glued them on."""
    s = re.sub(r"(?<=[^\s\u00a0])([?!:;»])", "\u00a0\\1", s)
    s = re.sub(r" ([?!:;»])", "\u00a0\\1", s)
    return re.sub(r"«\s?", "«\u00a0", s)


def make_caption(fr, en, start, end, key=None, cid=None, karaoke=False, words=None, lang="fr"):
    """`fr` is the main line (in `lang`), `en` the smaller line under it (the names are historical)."""
    if lang == "fr":  # French typography: "soir ?" must never wrap the "?" onto its own line
        fr = french_spacing(fr)
    toks = fr.split(" ")
    out = [{"w": t} for t in toks]
    if words and len(words) == len(toks):
        for o, w in zip(out, words):
            o["start"] = round(w["start"], 3)
    if key:
        kt = [norm(x) for x in key.split()]
        nt = [norm(x) for x in toks]
        for i in range(len(nt) - len(kt) + 1):
            if nt[i:i + len(kt)] == kt:
                for j in range(i, i + len(kt)):
                    out[j]["key"] = True
                break
        else:
            raise SystemExit(f"key '{key}' not in caption '{fr}'")
    return {"id": cid, "fr": fr, "en": en, "start": round(start, 3), "end": round(end, 3),
            "tokens": out, "karaoke": karaoke and bool(words)}


if __name__ == "__main__":
    main()
