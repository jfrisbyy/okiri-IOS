"""Technical QA.

Video:     ffprobe (duration vs spec and type range, size, 1080x1920, 30 fps, H.264 yuv420p,
           AAC 48 kHz), loudness (about -14 LUFS, true peak), frame sampling (black or flat
           frames), safe-zone boxes from the render spec, caption timing, softness warnings.
Carousel:  slide count, each slide's size, format and bytes, element boxes inside the slide's
           safe area, text that fits its box.
Pin:       image size and 2:3 ratio, bytes.
Boxes are estimated from the render spec and the template's layout rules (theme.js); OCR is
not needed for the check. A missing render fails the gate unless the run is --pre-render.
"""
import math
import os

from checks.common import load_json
from checks.gates.base import finish, result


# ------------------------------------------------------------------ text boxes from the spec
def _lines(text, px, width, char_w):
    return max(1, math.ceil(len(str(text)) * px * char_w / width))


def spec_boxes(spec, tc):
    """[{kind, label, x0, y0, x1, y1, start, end, lines}] for everything the template writes."""
    s, t = tc["safe"], tc["text"]
    width = s["right"] - s["left"]
    cx = (s["left"] + s["right"]) / 2
    boxes = []

    def text_box(kind, label, text, px, top=None, bottom=None, extra_h=0, start=0, end=0, n_lines=None):
        ln = n_lines or _lines(text, px, width, t["char_w"])
        w = min(width, len(str(text)) * px * t["char_w"])
        h = ln * px * t["line_h"] + extra_h
        if top is None:
            top = bottom - h
        boxes.append({"kind": kind, "label": str(label)[:60], "x0": round(cx - w / 2), "x1": round(cx + w / 2),
                      "y0": round(top), "y1": round(top + h), "start": start, "end": end, "lines": ln})

    for c in spec.get("captions", []):
        px = c.get("size", t["caption_px"])
        sub_h = t["sub_px"] * t["line_h"] * _lines(c.get("en") or "", t["sub_px"], width, t["char_w"]) if c.get("en") else 0
        text_box("caption", c["fr"], c["fr"], px, bottom=c.get("bottom", s["caption_bottom"]), extra_h=sub_h,
                 start=c["start"], end=c["end"])
    for c in spec.get("voiceCaptions", []):
        txt = " ".join(w["w"] for w in c["words"])
        text_box("voice", txt, txt, t["voice_px"], bottom=c.get("bottom", s["caption_bottom"]), start=c["start"], end=c["end"])
    for c in spec.get("cards", []):
        rows = len(c.get("rows", [])) + len(c.get("notes", []))
        phrase = c.get("phrase", "")
        extra = 60 + (40 if c.get("kicker") else 0) + rows * 72 + (50 if c.get("en") else 0)
        text_box("card", phrase, phrase, t["card_px"], top=c.get("top", s["stage_top"]), extra_h=extra,
                 start=c["start"], end=c["end"])
    defaults = tc["overlay_defaults"]
    for o in spec.get("overlays", []):
        k = o["kind"]
        if k not in defaults:
            continue
        top, px = defaults[k]
        top, px = o.get("top", top), o.get("size", px)
        items = o.get("items") or []
        txt = o.get("text") or " / ".join(str(i.get("text") or i.get("to") or "") for i in items)
        n = None
        if k in ("swap",) and items:
            n = len(items) * (2 if o.get("layout") == "stack" else 1)
            px = o.get("toSize", px)
        if k == "endcard":
            continue  # the end card is a full-screen layer, laid out by the template
        text_box(k, txt, txt, px, top=top, start=o["start"], end=o["end"], n_lines=n)
    return boxes


def check_boxes(boxes, tc, warnings):
    s = tc["safe"]
    reasons = []
    for b in boxes:
        out = []
        if b["y0"] < s["top"]:
            out.append(f"top {b['y0']} < {s['top']}")
        if b["y1"] > s["bottom"]:
            out.append(f"bottom {b['y1']} > {s['bottom']}")
        if b["x0"] < s["left"] or b["x1"] > s["right"]:
            out.append(f"x {b['x0']}-{b['x1']} outside {s['left']}-{s['right']}")
        if out:
            reasons.append(f"{b['kind']} outside the safe zone ({', '.join(out)}) at {b['start']:.1f}s: {b['label']}")
        if b["kind"] == "caption" and b["lines"] > tc["text"]["max_caption_lines"]:
            warnings.append(f"caption wraps to about {b['lines']} lines (auto-shrinks) at {b['start']:.1f}s: {b['label']}")
        if b["kind"] in ("card",) and b["y1"] > s["stage_bottom"] + 120:
            warnings.append(f"card may run past the stage (to y {b['y1']}) at {b['start']:.1f}s: {b['label']}")
    return reasons


def check_caption_timing(spec, tc, reasons, warnings):
    cc = tc["captions"]
    D = spec.get("duration", 0)
    for kind in ("captions", "voiceCaptions"):
        caps = sorted(spec.get(kind, []), key=lambda c: c["start"])
        for c in caps:
            label = c.get("fr") or " ".join(w["w"] for w in c.get("words", []))
            if c["end"] <= c["start"]:
                reasons.append(f"{kind[:-1]} ends before it starts at {c['start']:.2f}s: {label[:50]}")
                continue
            if c["end"] - c["start"] < cc["min_visible_s"] and c.get("tapAt") is None:
                warnings.append(f"{kind[:-1]} on screen only {c['end'] - c['start']:.2f}s at {c['start']:.2f}s: {label[:50]}")
            if c["end"] > D + 0.05:
                reasons.append(f"{kind[:-1]} runs past the end ({c['end']:.2f}s > {D:.2f}s): {label[:50]}")
            words = c.get("words") or [tk for tk in c.get("tokens", []) if tk.get("start") is not None]
            for w in words:
                if w.get("start") is None:
                    continue
                if not (c["start"] - cc["token_slack_s"] <= w["start"] <= c["end"] + cc["token_slack_s"]):
                    reasons.append(f"word '{w['w']}' highlighted at {w['start']:.2f}s outside its caption "
                                   f"{c['start']:.2f}-{c['end']:.2f}s (caption out of sync)")
                    break
            if words and words[0].get("start") is not None:
                lead = words[0]["start"] - c["start"]
                if lead > cc["max_lead_s"] + 0.1:
                    warnings.append(f"{kind[:-1]} appears {lead:.2f}s before its first word at {c['start']:.2f}s: {label[:50]}")
            if c.get("tapAt") is not None and not (c["start"] <= c["tapAt"] <= c["end"]):
                reasons.append(f"tap at {c['tapAt']:.2f}s outside its caption {c['start']:.2f}-{c['end']:.2f}s")
        if kind == "voiceCaptions":
            for a, b in zip(caps, caps[1:]):
                if a["end"] > b["start"] + 0.02:
                    reasons.append(f"narrator captions overlap at {b['start']:.2f}s")


def softness(item, spec, tc, media, warnings):
    """Effective upscale of each media segment: output pixels per source pixel, with the
    deepest punch-in. Uses the original download when it can be probed (prep_media
    normalises to 1280 px tall, which hides low-res sources)."""
    sc = tc["softness"]
    W, H = tc["video"]["width"], tc["video"]["height"]
    work = item.get("workdir") or (os.path.dirname(item["spec"]) if item.get("spec") else None)
    mm = load_json(os.path.join(work, "media.json"), {}) if work else {}
    by_file = {v.get("file"): k for k, v in mm.items()}
    by_freeze = {f: k for k, v in mm.items() for f in (v.get("freezes") or {}).values()}
    srcs = (item.get("script_data") or {}).get("sources", {})
    rows, seen = [], set()
    for m in spec.get("media", []):
        sid = by_file.get(m["src"]) or by_freeze.get(m["src"])
        ow, oh, exact = m["srcW"], m["srcH"], False
        orig = os.path.expandvars((srcs.get(sid) or {}).get("file", "")) if sid else ""
        if orig and media and os.path.exists(orig):
            try:
                p = media.probe(orig)
                ow, oh, exact = p["width"], p["height"], True
                crop = srcs[sid].get("crop")
                if crop:
                    ow, oh = crop[2], crop[3]
            except Exception:  # unreadable download: keep the normalised size
                pass
        zoom = max([s["z"][1] for s in m.get("shots", [])] or [1.0])
        if m.get("fit") == "framed" and m.get("frameBox"):
            scale = max(m["frameBox"]["w"] / ow, m["frameBox"]["h"] / oh) * zoom
        else:
            scale = max(W / ow, H / oh) * zoom
        key = (m["src"], round(scale, 1))
        if key in seen:
            continue
        seen.add(key)
        rows.append({"src": m["src"], "upscale": round(scale, 2), "exact": exact})
        if scale >= sc["strong_upscale"]:
            warnings.append(f"soft: {m['src']} shown at {scale:.1f}x its {'source' if exact else 'prepared'} resolution "
                            f"(from {m['start']:.1f}s): use a better source or fit framed")
        elif scale >= sc["warn_upscale"]:
            warnings.append(f"may look soft: {m['src']} at {scale:.1f}x (from {m['start']:.1f}s)")
    return rows


# ------------------------------------------------------------------ per format
def video(ctx):
    tc, item, media = ctx.cfg["technical"], ctx.item, ctx.media
    v = tc["video"]
    reasons, warnings, data = [], [], {}
    spec = item.get("spec_data")
    if spec:
        boxes = spec_boxes(spec, tc)
        reasons += check_boxes(boxes, tc, warnings)
        check_caption_timing(spec, tc, reasons, warnings)
        data["boxes"] = len(boxes)
        data["softness"] = softness(item, spec, tc, media, warnings)
        changes = sorted({round(m["start"] + s["t0"], 2) for m in spec.get("media", []) for s in m.get("shots", [])} |
                         {round(m["start"], 2) for m in spec.get("media", [])})
        gaps = [b - a for a, b in zip(changes, changes[1:])]
        data["longest_hold_s"] = round(max(gaps), 2) if gaps else None
        data["spec_duration_s"] = spec.get("duration")
        if spec.get("music_missing"):
            msg = f"music bed {spec['music_missing']} was not downloaded when the spec was built"
            (warnings if ctx.pre_render else reasons).append(msg)
        if spec.get("music"):
            data["music_bed"] = spec["music"].get("bed")
        data["whooshes"] = len((spec.get("sfx") or {}).get("whooshes", [])) if spec.get("sfx") else None
    else:
        warnings.append("no render spec: safe-zone and caption checks skipped")
    path = item.get("video")
    if not path or not os.path.exists(path):
        if ctx.pre_render or not tc.get("require_render", True):
            warnings.append("no render yet: file, loudness and frame checks skipped")
            return finish("technical", reasons, warnings, **data)
        reasons.append("no rendered video to check")
        return finish("technical", reasons, warnings, **data)
    p = media.probe(path)
    data["probe"] = p
    lo, hi = ctx.type_cfg.get("duration_s", [0, 1e9])
    if not lo <= p["duration"] <= hi:
        reasons.append(f"duration {p['duration']:.1f}s outside {lo}-{hi}s for {item['type']}")
    if spec and abs(p["duration"] - spec["duration"]) > tc["duration_tolerance_s"]:
        reasons.append(f"render is {p['duration']:.2f}s but the spec is {spec['duration']:.2f}s (truncated render?)")
    for k in ("width", "height", "vcodec", "pix_fmt", "acodec", "sample_rate"):
        if p.get(k) != v[k]:
            reasons.append(f"{k} is {p.get(k)}, expected {v[k]}")
    if p["fps"] is None or abs(p["fps"] - v["fps"]) > 0.01:
        reasons.append(f"fps is {p['fps']}, expected {v['fps']}")
    if p["bytes"] > v["max_bytes"]:
        reasons.append(f"file is {p['bytes'] / 1e6:.0f} MB, over {v['max_bytes'] / 1e6:.0f} MB")
    if p.get("acodec"):
        ld = media.loudness(path)
        lc = tc["loudness"]
        data["loudness"] = ld
        if ld is None:
            reasons.append("loudness could not be measured")
        else:
            if abs(ld["i"] - lc["target_lufs"]) > lc["tolerance_lu"]:
                reasons.append(f"loudness {ld['i']:.1f} LUFS, target {lc['target_lufs']} ± {lc['tolerance_lu']}")
            if ld["tp"] > lc["max_true_peak_db"]:
                reasons.append(f"true peak {ld['tp']:.1f} dBTP over {lc['max_true_peak_db']}")
    fc = tc["frames"]
    n = fc["deep_samples"] if ctx.deep else fc["samples"]
    stats = []
    for k in range(n):
        st = media.frame_stats(path, p["duration"] * (k + 0.5) / n)
        if st:
            stats.append(st)
    bad = [s for s in stats if s["mean"] < fc["black_luma"] or s["std"] < fc["flat_std"]]
    data["frames"] = stats
    if len(bad) > max(1, n // 4):
        reasons.append(f"{len(bad)} of {n} sampled frames are black or flat (first at {bad[0]['t']}s)")
    elif bad:
        warnings.append(f"black or flat frame at {', '.join(str(b['t']) for b in bad)}s")
    return finish("technical", reasons, warnings, **data)


def element_boxes(deck, sl, safe, text_cfg, reasons, warnings, i):
    for el in sl.get("elements", []):
        x, y, w, h = el["box"]
        out = []
        if y < safe["top"] or y + h > safe["bottom"]:
            out.append(f"y {y}-{y + h} outside {safe['top']}-{safe['bottom']}")
        if x < safe["left"] or x + w > safe["right"]:
            out.append(f"x {x}-{x + w} outside {safe['left']}-{safe['right']}")
        if out:
            reasons.append(f"slide {i + 1} {el.get('role')}: outside the safe area ({', '.join(out)})")
        if el.get("text"):
            px = el.get("size", text_cfg["body"])
            need = _lines(el["text"], px, w, text_cfg["char_w"]) * px * text_cfg["line_h"]
            if need > h * 1.15:
                warnings.append(f"slide {i + 1} {el.get('role')}: text may not fit ({need:.0f}px in {h}px)")


def carousel(ctx):
    vc = ctx.cfg_variants["carousel"]
    deck = ctx.item.get("deck_data") or {}
    reasons, warnings, data = [], [], {}
    n = len(deck.get("slides", []))
    if not vc["slides"]["min"] <= n <= vc["slides"]["max"]:
        reasons.append(f"{n} slides; carousels have {vc['slides']['min']}-{vc['slides']['max']}")
    size = deck.get("size")
    if size not in vc["sizes"]:
        reasons.append(f"slide size {size} not one of {vc['sizes']}")
    safe = vc["safe"].get(f"{size[0]}x{size[1]}") if size else None
    if safe:
        for i, sl in enumerate(deck.get("slides", [])):
            element_boxes(deck, sl, safe, vc["text"], reasons, warnings, i)
    files = ctx.item.get("slides") or deck.get("rendered") or []
    if not files:
        if ctx.pre_render or not ctx.cfg["technical"].get("require_render", True):
            warnings.append("slides not rendered yet: file checks skipped")
        else:
            reasons.append("no rendered slides to check")
        return finish("technical", reasons, warnings, **data)
    if len(files) != n:
        reasons.append(f"{len(files)} rendered slides for {n} in the deck")
    probes = []
    for f in files:
        if not os.path.exists(f):
            reasons.append(f"missing slide file {os.path.basename(f)}")
            continue
        p = ctx.media.probe(f)
        probes.append({"file": os.path.basename(f), "w": p["width"], "h": p["height"], "bytes": p["bytes"], "codec": p["vcodec"]})
        if size and [p["width"], p["height"]] != list(size):
            reasons.append(f"{os.path.basename(f)} is {p['width']}x{p['height']}, expected {size[0]}x{size[1]}")
        if p["vcodec"] not in ("mjpeg", "webp"):
            reasons.append(f"{os.path.basename(f)} is {p['vcodec']}; TikTok photo posts need JPEG or WebP")
        if p["bytes"] > vc["max_bytes"]:
            reasons.append(f"{os.path.basename(f)} is over {vc['max_bytes'] / 1e6:.0f} MB")
    data["slides"] = probes
    return finish("technical", reasons, warnings, **data)


def pin(ctx):
    pc = ctx.type_cfg
    p = ctx.item.get("pin") or {}
    reasons, warnings = [], []
    img = p.get("image")
    if not img or not os.path.exists(img):
        if ctx.pre_render:
            return result("technical", "pass", [], ["pin image not rendered yet"])
        return result("technical", "fail", ["no pin image"])
    pr = ctx.media.probe(img)
    w, h = pr["width"], pr["height"]
    if w < pc["min_width"]:
        reasons.append(f"pin image is {w}px wide, min {pc['min_width']}")
    if abs(w / h - pc["ratio"]) > pc["ratio_tolerance"]:
        reasons.append(f"pin image ratio {w}:{h} is not 2:3")
    if pr["bytes"] > pc["max_bytes"]:
        reasons.append("pin image too large")
    return finish("technical", reasons, warnings, probe={"w": w, "h": h, "bytes": pr["bytes"]})


def run(ctx):
    f = ctx.item["format"]
    if f == "carousel":
        return carousel(ctx)
    if f == "pin":
        return pin(ctx)
    return video(ctx)
