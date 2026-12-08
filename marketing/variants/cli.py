#!/usr/bin/env python3
"""Variants command line.

  python3 -I marketing/variants/cli.py derive <script.json> --out <dir> [--plan '[{"hook":"cold_open"}]'] [--n 3]
         [--trial idea-entry.json]   (the idea board's trial plan from the production order)
      writes <dir>/<variant id>/script.json (video) or deck.json (carousel) and <dir>/variants.json
  python3 -I marketing/variants/cli.py build <dir>/<variant id> --parent-workdir <W> --out-workdir <W2>
         [--take take.mp3 --take-words take.words.json] [--render out.mp4]
      links the parent's prepared media and voice, runs engine/build_spec.py on the variant
  python3 -I marketing/variants/cli.py copy-check <script.json> ...
      checks each copy sidecar (content/<lang>/<nn-type>/variants.json) against its script and REVIEW.md
  python3 -I marketing/variants/cli.py carousel <script.json> --out <dir> [--size 1080x1350 ...]
      one deck.json per size; render each with variants/carousel/render.mjs

The plan usually comes from the idea board's trial plan (ideas.trial.dimensions); without one,
variants.default_plan is used. Nothing is posted and no voice is generated here.
"""
import argparse
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from checks.common import load_config, load_json, load_language  # noqa: E402
from variants.build import build_variant, item_descriptor, run_render  # noqa: E402
from variants.carousel import build_deck  # noqa: E402
from variants.derive import check_copy, derive_variants, load_copy, plan_from_order  # noqa: E402


def write(path, data):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=1)
        f.write("\n")


def review_of(script_path):
    r = os.path.join(os.path.dirname(os.path.abspath(script_path)), "REVIEW.md")
    return r if os.path.exists(r) else None


def main(argv=None):
    ap = argparse.ArgumentParser(prog="variants")
    sub = ap.add_subparsers(dest="cmd", required=True)
    d = sub.add_parser("derive")
    d.add_argument("script")
    d.add_argument("--out", required=True)
    d.add_argument("--plan")
    d.add_argument("--trial", help="a production-order idea entry (or its trial object) as JSON file")
    d.add_argument("--n", type=int)
    b = sub.add_parser("build")
    b.add_argument("variant_dir")
    b.add_argument("--parent-workdir", required=True)
    b.add_argument("--out-workdir", required=True)
    b.add_argument("--take")
    b.add_argument("--take-words")
    b.add_argument("--render")
    k = sub.add_parser("copy-check")
    k.add_argument("scripts", nargs="+")
    c = sub.add_parser("carousel")
    c.add_argument("script")
    c.add_argument("--out", required=True)
    c.add_argument("--size", nargs="*")
    a = ap.parse_args(argv)
    vc = load_config("variants")

    if a.cmd == "derive":
        script = load_json(os.path.abspath(a.script))
        lang = load_language(script["lang"])
        plan = json.loads(a.plan) if a.plan else None
        if a.trial:
            t = load_json(a.trial)
            plan = plan_from_order(t.get("trial", t))
        res = derive_variants(script, vc, lang, plan=plan, n=a.n, copy_=load_copy(a.script, vc, script))
        manifest = {"parent": res["parent"], "skipped": res["skipped"], "variants": []}
        for v in res["variants"]:
            vdir = os.path.join(a.out, v["id"])
            v["review"] = review_of(a.script)
            if v["kind"] == "carousel":
                if v["review"]:
                    v["deck"]["review"] = v["review"]
                write(os.path.join(vdir, "deck.json"), v["deck"])
            else:
                write(os.path.join(vdir, "script.json"), v["script"])
            meta = {k: x for k, x in v.items() if k not in ("script", "deck")}
            write(os.path.join(vdir, "variant.json"), meta)
            manifest["variants"].append(meta)
            dims = ", ".join(f"{k}={x}" for k, x in v["dims"].items()) or "parent as made"
            print(f"{v['id']}: {dims} ({v['kind']}"
                  + (f", needs {v['voice_chars']} chars of new voice" if v["needs_voice"] else ", reuses the narration") + ")")
        for s in res["skipped"]:
            print(f"skipped {s['spec']}: {s['why']}")
        write(os.path.join(a.out, "variants.json"), manifest)
        return 0
    if a.cmd == "build":
        meta = load_json(os.path.join(a.variant_dir, "variant.json"))
        meta["script"] = load_json(os.path.join(a.variant_dir, "script.json"))
        take = {"mp3": a.take, "words": a.take_words} if a.take else None
        spec = build_variant(meta, a.parent_workdir, a.out_workdir, vc, new_take=take)
        video = run_render(a.out_workdir, a.render) if a.render else None
        write(os.path.join(a.out_workdir, "item.json"), item_descriptor(meta, a.out_workdir, video))
        print(f"{meta['id']}: {spec}" + (f" -> {video}" if video else ""))
        return 0
    if a.cmd == "copy-check":
        bad = 0
        for sp in a.scripts:
            script = load_json(os.path.abspath(sp))
            side = os.path.join(os.path.dirname(os.path.abspath(sp)), vc["copy_sidecar"])
            if not os.path.exists(side):
                print(f"{sp}: no copy sidecar")
                continue
            rv = review_of(sp)
            probs = check_copy(script, load_json(side), open(rv, encoding="utf-8").read() if rv else "")
            bad += bool(probs)
            print(f"{sp}: " + ("ok" if not probs else "; ".join(probs)))
        return 1 if bad else 0
    if a.cmd == "carousel":
        script = load_json(os.path.abspath(a.script))
        lang = load_language(script["lang"])
        sizes = [list(map(int, s.split("x"))) for s in a.size] if a.size else vc["carousel"]["sizes"]
        for size in sizes:
            deck, why = build_deck(script, lang, size, vc, review=review_of(a.script))
            if deck is None:
                print(f"no carousel: {why}")
                return 1
            p = os.path.join(a.out, f"{deck['id']}.json")
            write(p, deck)
            print(f"{p}: {len(deck['slides'])} slides")
        return 0
    return 2


if __name__ == "__main__":
    sys.exit(main())
