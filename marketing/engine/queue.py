#!/usr/bin/env python3
"""Engine step 9: the review queue the owner approves in batches.

  python3 -I marketing/engine/queue.py add <script.json> <video.mp4> <spec.json>
  python3 -I marketing/engine/queue.py approve <id> [note]
  python3 -I marketing/engine/queue.py reject  <id> <note>
  python3 -I marketing/engine/queue.py list

State lives next to the videos: <dir of video>/review-queue.json (or $QUEUE), and a
static review-queue.html is regenerated on every change so the owner can watch each
video beside its script, sources, teaching moment and accuracy notes, then approve
the batch. Nothing is posted from here: posting is a separate, later step.
"""
import datetime
import html
import json
import os
import sys


def qpath(hint_dir=None):
    if os.environ.get("QUEUE"):
        return os.environ["QUEUE"]
    d = hint_dir or os.environ.get("OUT") or "."
    return os.path.join(d, "review-queue.json")


def load(p):
    return json.load(open(p)) if os.path.exists(p) else {"items": []}


def save(p, q):
    json.dump(q, open(p, "w"), ensure_ascii=False, indent=1)
    render_html(p, q)


def render_html(p, q):
    rows = []
    for it in q["items"]:
        badge = {"pending": "#FF6A1A", "approved": "#2FA36B", "rejected": "#C8384A"}[it["status"]]
        srcs = "".join(f"<li>{html.escape(s.get('what', ''))} — <a href='{html.escape(s.get('url', ''))}'>{html.escape(s.get('url', '') or 'generated')}</a></li>"
                       for s in it["sources"])
        rows.append(f"""
<section>
  <video src="{html.escape(os.path.basename(it['video']))}" controls playsinline preload="metadata"></video>
  <div class="meta">
    <span class="badge" style="background:{badge}">{it['status']}</span>
    <h2>{html.escape(it['title'])}</h2>
    <p class="muted">{html.escape(it['id'])} · {it['type']} · {it['lang']} · {it['duration']:.1f}s · voice {html.escape(it['voice'])}</p>
    <p><b>Teaching moment:</b> {html.escape(it['teaching_moment'])}</p>
    <ul>{srcs}</ul>
    <p class="muted">Script + accuracy notes: {html.escape(it['script'])} (REVIEW.md beside it)</p>
    {'<p><b>Note:</b> ' + html.escape(it.get('note', '')) + '</p>' if it.get('note') else ''}
  </div>
</section>""")
    page = f"""<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Okiri review queue</title>
<style>
:root{{--bg:#0D0D0F;--fg:#fff;--muted:#B9B9C2;--accent:#FF6A1A}}
body{{background:var(--bg);color:var(--fg);font:16px/1.45 system-ui,sans-serif;margin:0;padding:24px 16px}}
h1{{margin:0 0 20px}} section{{display:flex;gap:24px;flex-wrap:wrap;border-top:1px solid #2a2a30;padding:24px 0}}
video{{width:270px;max-width:100%;border-radius:14px;background:#000}} .meta{{flex:1;min-width:260px}}
.badge{{color:#111;font-weight:800;border-radius:8px;padding:3px 9px;text-transform:uppercase;font-size:12px;letter-spacing:1px}}
.muted{{color:var(--muted)}} a{{color:var(--accent)}} h2{{margin:10px 0 4px}}
</style><h1>okiri<span style="color:var(--accent)">.</span> review queue</h1>
<p class="muted">Approve or reject with <code>python3 -I marketing/engine/queue.py approve|reject &lt;id&gt; [note]</code>. Updated {datetime.datetime.now().isoformat(timespec='minutes')}.</p>
{''.join(rows)}
</html>"""
    open(os.path.splitext(p)[0] + ".html", "w").write(page)


def main():
    cmd = sys.argv[1]
    if cmd == "add":
        script_path, video, spec_path = sys.argv[2:5]
        p = qpath(os.path.dirname(os.path.abspath(video)))
        q = load(p)
        s = json.load(open(script_path))
        spec = json.load(open(spec_path))
        item = {
            "id": s["id"], "type": s["type"], "lang": s["lang"], "title": s.get("title", s["id"]),
            "teaching_moment": s.get("teaching_moment", ""), "video": os.path.abspath(video),
            "script": os.path.relpath(script_path), "duration": spec["duration"],
            "voice": f"{s.get('voice', {}).get('voice_name', '-')} ({s.get('voice', {}).get('model', '-')})",
            "sources": list(s.get("sources", {}).values()) + ([s["article"]] if s.get("article") else []),
            "status": "pending", "added": datetime.datetime.now().isoformat(timespec="seconds"),
        }
        q["items"] = [it for it in q["items"] if it["id"] != item["id"]] + [item]
        q["items"].sort(key=lambda it: os.path.basename(it["video"]))
        save(p, q)
        print(f"queued {item['id']} -> {p}")
    elif cmd in ("approve", "reject"):
        p = qpath()
        q = load(p)
        for it in q["items"]:
            if it["id"] == sys.argv[2]:
                it["status"] = "approved" if cmd == "approve" else "rejected"
                if len(sys.argv) > 3:
                    it["note"] = sys.argv[3]
        save(p, q)
    elif cmd == "list":
        for it in load(qpath())["items"]:
            print(f"{it['status']:9} {it['id']:22} {it['duration']:5.1f}s  {it['title']}")


if __name__ == "__main__":
    main()
