#!/usr/bin/env python3
"""Engine step 7a: turn an authored script.json (beats + anchors) into an absolute
render spec for the Remotion template.

Usage:
  python3 -I marketing/engine/build_spec.py <script.json> <workdir>

Reads   <workdir>/media.json        (written by prep_media.py)
        <workdir>/voice.words.json  (written by align.py; optional for no-voice videos)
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
"""
import json
import os
import re
import sys
import unicodedata

W, H = 1080, 1920
SAFE_TOP = 220


def norm(s):
    s = unicodedata.normalize("NFD", s.lower())
    s = "".join(c for c in s if unicodedata.category(c) != "Mn")
    return re.sub(r"[^a-z0-9']+", "", s.replace("’", "'"))


class Timeline:
    def __init__(self, script, words):
        self.script = script
        self.words = words  # aligned narration words (audio time)
        lines = script.get("voice", {}).get("lines", [])
        # word index ranges per voice line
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
                # small margins so we don't clip consonants; never into the neighbouring words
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


def chunk_voice(words, max_chars=30, max_dur=2.8):
    """Short subtitle chunks; never split a French « » span unless it is very long."""
    chunks, cur = [], []
    for k, w in enumerate(words):
        cur.append(w)
        text = " ".join(x["w"] for x in cur)
        nxt = words[k + 1] if k + 1 < len(words) else None
        in_fr_span = w["fr"] and nxt is not None and nxt["fr"] and w["w"][-1:] not in ".?!"
        if in_fr_span and len(text) < 44:
            continue
        brk = w["w"][-1:] in ".?!:…" or (w["w"][-1:] == "," and len(text) > 14)
        if nxt is not None and nxt["fr"] != w["fr"] and len(text) > 12:
            brk = True
        if len(text) >= max_chars or brk or (cur[-1]["end"] - cur[0]["start"]) > max_dur:
            chunks.append(cur)
            cur = []
    if cur:
        chunks.append(cur)
    return chunks


def main():
    script_path, work = sys.argv[1], sys.argv[2]
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    script = json.load(open(script_path))
    media_meta = json.load(open(os.path.join(work, "media.json")))
    vw_path = os.path.join(work, "voice.words.json")
    words = json.load(open(vw_path))["words"] if os.path.exists(vw_path) else []
    tl = Timeline(script, words)
    at = tl.at

    # ---------- layout ----------
    lay = dict(script.get("layout", {}))
    frame_media = [b["media"] for b in script["beats"] if b.get("media", {}).get("fit", "frame") == "frame"]
    if frame_media:
        m = media_meta[frame_media[0]["src"]]
        aspect = m["width"] / m["height"]
        lay.setdefault("mediaHeight", round(W / aspect))
        lay.setdefault("mediaTop", 420)
        lay.setdefault("captionTop", lay["mediaTop"] + lay["mediaHeight"] + 46)
    else:
        lay.setdefault("mediaHeight", H)
        lay.setdefault("mediaTop", 0)
        lay.setdefault("captionTop", 1150)
    lay.setdefault("cardTop", 430)
    lay.setdefault("voiceTop", lay["captionTop"])
    lay.setdefault("voiceTopCard", 1330)

    spec = {"id": script["id"], "type": script["type"], "lang": script["lang"],
            "handle": script.get("handle", "@okiri"), "langLabel": script.get("langLabel", script["lang"].upper()),
            "duration": round(tl.duration, 3), "layout": lay, "media": [], "audio": tl.audio,
            "captions": [], "voiceCaptions": [], "cards": [], "overlays": [], "dims": []}

    # ---------- media ----------
    for b in script["beats"]:
        if "media" not in b:
            continue
        mm = b["media"]
        bt = tl.beats[b["id"]]
        src = media_meta[mm["src"]]
        item = {"start": round(bt["start"], 3), "end": round(bt["end"], 3), "fit": mm.get("fit", "frame"),
                "credit": mm.get("credit", src.get("credit")), "fadeIn": mm.get("fadeIn", 0.12)}
        if mm.get("extend_to"):
            item["end"] = round(at(mm["extend_to"]), 3)
        if "freeze" in mm:
            item.update(kind="image", src=src["freezes"][str(mm["freeze"])], zoom=mm.get("zoom", [1.0, 1.04]),
                        focus=mm.get("focus", [0.5, 0.5]))
        elif src["kind"] == "video":
            item.update(kind="video", src=src["file"], **({"from": mm.get("from", 0)}))
            if mm.get("volume") is not None:
                v = mm["volume"]
                item["volume"] = [[k[0], k[1]] for k in v] if isinstance(v, list) else [[0, v]]
        else:
            item.update(kind="image", src=src["file"], zoom=mm.get("zoom", [1.03, 1.12]),
                        focus=mm.get("focus", [0.5, 0.5]), pan=mm.get("pan", [0, 0]))
        if mm.get("objectPosition"):
            item["objectPosition"] = mm["objectPosition"]
        spec["media"].append(item)

    # ---------- clip captions (real audio) ----------
    for b in script["beats"]:
        for c in b.get("captions", []):
            t0, t1 = c["t"]
            start = tl.beats[b["id"]]["start"] + t0
            end = at(c["until"]) if c.get("until") else tl.beats[b["id"]]["start"] + t1
            spec["captions"].append(make_caption(c["fr"], c.get("en"), start, end, key=c.get("key"),
                                                 cid=c.get("id"), karaoke=False))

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
                                   karaoke=True, words=ws)
                spec["captions"].append(cap)
            else:
                for ch in chunk_voice(ws):
                    spec["voiceCaptions"].append({
                        "start": round(ch[0]["start"] - 0.06, 3), "end": round(ch[-1]["end"] + 0.12, 3),
                        "words": [{"w": w["w"], "fr": w["fr"], "start": round(w["start"], 3)} for w in ch]})
    # voice captions must not overlap each other
    vc = spec["voiceCaptions"]
    for i in range(len(vc) - 1):
        vc[i]["end"] = min(vc[i]["end"], vc[i + 1]["start"])

    # ---------- taps (attach to caption by id) ----------
    for e in script.get("events", []):
        if e["type"] == "tap":
            cap = next(c for c in spec["captions"] if c.get("id") == e["caption"])
            cap["tapAt"] = round(at(e["at"]), 3)
            cap["end"] = max(cap["end"], cap["tapAt"] + e.get("hold", 0.5))
        elif e["type"] == "card":
            card = {k: v for k, v in e.items() if k not in ("type", "start", "end", "rows", "notes")}
            card["start"] = round(at(e["start"]), 3)
            card["end"] = round(at(e["end"]), 3)
            if e.get("origin_caption"):
                cap = next(c for c in spec["captions"] if c.get("id") == e["origin_caption"])
                card["originY"] = spec["layout"]["captionTop"] + 40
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
                spec["dims"].append({"start": card["start"], "end": card["end"], "amount": e.get("dimAmount", 0.62)})
        elif e["type"] == "dim":
            spec["dims"].append({"start": round(at(e["start"]), 3), "end": round(at(e["end"]), 3),
                                 "amount": e.get("amount", 0.6)})
        else:  # overlays: hook, source, prompt, countdown, reveal, replay, title, endcard, label
            o = {k: v for k, v in e.items() if k not in ("start", "end")}
            o["kind"] = o.pop("type")
            o["start"] = round(at(e["start"]), 3)
            o["end"] = round(at(e["end"]), 3) if e.get("end") is not None else spec["duration"]
            spec["overlays"].append(o)

    # target captions never overlap: a caption ends when the next one starts (taps must land before that)
    caps = sorted(spec["captions"], key=lambda c: c["start"])
    for a, b in zip(caps, caps[1:]):
        if a["end"] > b["start"]:
            if a.get("tapAt") is not None and a["tapAt"] > b["start"] - 0.2:
                print(f"WARNING: the tap on '{a['fr']}' lands after the next caption starts; "
                      "make the tapped line the last line of its beat")
            a["end"] = round(b["start"] - 0.02, 3)
    spec["captions"] = caps

    # narration captions move below an open card
    # (or below a target-language caption that is still on screen, e.g. a held key line)
    for c in spec["voiceCaptions"]:
        under_card = any(cd["start"] - 0.05 <= c["start"] < cd["end"] for cd in spec["cards"])
        over_caption = any(tc["start"] < c["end"] and c["start"] < tc["end"] for tc in spec["captions"])
        c["top"] = lay["voiceTopCard"] if (under_card or over_caption) else lay["voiceTop"]

    if lay.get("captionSize"):
        for c in spec["captions"]:
            c.setdefault("size", lay["captionSize"])
    out = os.path.join(work, "spec.json")
    json.dump(spec, open(out, "w"), ensure_ascii=False, indent=1)
    print(f"spec: {spec['duration']:.2f}s, {len(spec['media'])} media, {len(spec['captions'])} captions, "
          f"{len(spec['voiceCaptions'])} voice lines, {len(spec['cards'])} cards -> {out}")


def make_caption(fr, en, start, end, key=None, cid=None, karaoke=False, words=None):
    # French typography: "soir ?" must never wrap the "?" onto its own line
    fr = re.sub(r" ([?!:;»])", " \\1", fr).replace("« ", "« ")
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
