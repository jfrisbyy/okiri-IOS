#!/usr/bin/env python3
"""Engine step 1c: find where the subject is, so the 9:16 crop follows it.

Usage:
  python3 -I marketing/engine/focus.py <workdir>

Reads <workdir>/media.json (written by prep_media.py) and adds, per source:
  video  "faces": [[t, cx, cy, h] | null, ...] every 0.5 s of the normalised clip,
         cx/cy = face centre, h = face height, all as fractions of the frame;
         smoothed so the virtual camera pans gently instead of jittering.
         "freezeFaces": {t: [cx, cy, h] | null} for each freeze frame.
  image  "face": [cx, cy, h] | null
build_spec.py turns this into a focus path per shot. A hand-set "focus" on a beat
always wins over detection (use it for cartoons, crowds, or when the speaker is
not the largest face). OpenCV's bundled Haar cascades only; nothing is downloaded.
Without OpenCV the step is skipped and the crop falls back to the frame centre.
"""
import json
import os
import sys

STEP = 0.5


def detector():
    import cv2
    base = cv2.data.haarcascades
    return cv2, [cv2.CascadeClassifier(os.path.join(base, n)) for n in
                 ("haarcascade_frontalface_default.xml", "haarcascade_profileface.xml")]


def faces_in(cv2, cascades, img):
    h, w = img.shape[:2]
    scale = 640.0 / w if w > 640 else 1.0
    small = cv2.resize(img, (int(w * scale), int(h * scale))) if scale != 1.0 else img
    gray = cv2.equalizeHist(cv2.cvtColor(small, cv2.COLOR_BGR2GRAY))
    sh, sw = gray.shape
    out = []
    for k, c in enumerate(cascades):
        for flip in ((False, True) if k == 1 else (False,)):
            g = cv2.flip(gray, 1) if flip else gray
            for (x, y, fw, fh) in c.detectMultiScale(g, scaleFactor=1.1, minNeighbors=6, minSize=(int(sh * 0.08),) * 2):
                if flip:
                    x = sw - x - fw
                out.append(((x + fw / 2) / sw, (y + fh / 2) / sh, fh / sh))
    return out


def pick(cands, prev):
    if not cands:
        return None
    big = max(c[2] for c in cands)
    cands = [c for c in cands if c[2] >= 0.55 * big]
    if prev is not None:
        return min(cands, key=lambda c: (c[0] - prev[0]) ** 2 + (c[1] - prev[1]) ** 2)
    return max(cands, key=lambda c: c[2])


def track_video(cv2, cascades, path):
    cap = cv2.VideoCapture(path)
    fps = cap.get(cv2.CAP_PROP_FPS) or 30
    n = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    raw, prev, i = [], None, 0
    t = 0.0
    while t * fps < n:
        cap.set(cv2.CAP_PROP_POS_FRAMES, int(t * fps))
        ok, img = cap.read()
        if not ok:
            break
        f = pick(faces_in(cv2, cascades, img), prev)
        raw.append(f)
        prev = f or prev
        t += STEP
    cap.release()
    # fill short gaps (<= 1.5 s) by holding the neighbour, then smooth valid runs
    out = list(raw)
    for k, v in enumerate(out):
        if v is None:
            near = [out[j] for j in range(max(0, k - 3), min(len(out), k + 4)) if raw[j] is not None]
            out[k] = near[0] if near else None
    sm = []
    for k, v in enumerate(out):
        if v is None:
            sm.append(None)
            continue
        win = [out[j] for j in range(max(0, k - 2), min(len(out), k + 3)) if out[j] is not None]
        sm.append([round(k * STEP, 2)] + [round(sum(w[d] for w in win) / len(win), 4) for d in range(3)])
    return sm


def main():
    work = sys.argv[1]
    mp = os.path.join(work, "media.json")
    meta = json.load(open(mp))
    try:
        cv2, cascades = detector()
    except Exception as e:  # noqa: BLE001
        print(f"focus: OpenCV not available ({e}); crops will use the frame centre or hand-set focus")
        return
    for sid, m in meta.items():
        path = os.path.join(work, m["file"])
        stamp = os.path.getmtime(path)
        if m.get("focus_stamp") == stamp:
            continue
        if m["kind"] == "video":
            m["faces"] = track_video(cv2, cascades, path)
            m["freezeFaces"] = {}
            for t, fp in (m.get("freezes") or {}).items():
                img = cv2.imread(os.path.join(work, fp))
                m["freezeFaces"][t] = pick(faces_in(cv2, cascades, img), None)
            hit = sum(1 for f in m["faces"] if f)
            print(f"focus {sid}: face in {hit}/{len(m['faces'])} samples")
        else:
            img = cv2.imread(path)
            f = pick(faces_in(cv2, cascades, img), None)
            m["face"] = [round(x, 4) for x in f] if f else None
            print(f"focus {sid}: {m['face']}")
        m["focus_stamp"] = stamp
    json.dump(meta, open(mp, "w"), indent=1)


if __name__ == "__main__":
    main()
