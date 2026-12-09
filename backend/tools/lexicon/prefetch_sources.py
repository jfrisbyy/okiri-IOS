#!/usr/bin/env python3
"""Fetch a language's pinned lexicon inputs with curl into a digest-named cache for
`build_lexicon.py --source-cache` (the builder still verifies every SHA-256). For environments whose proxy
refuses urllib. Usage, from the repository root: prefetch_sources.py <cache-dir> <code> [<code> ...]"""
import json,sys,subprocess,hashlib,pathlib
cache=pathlib.Path(sys.argv[1]); cache.mkdir(exist_ok=True)
for code in sys.argv[2:]:
    m=json.load(open(f"backend/tools/lexicon/languages/{code}/manifest.json"))
    for r in m["resources"]:
        dest=cache/r["sha256"]
        if dest.exists(): continue
        tmp=cache/("tmp-"+r["sha256"])
        rc=subprocess.run(["curl","-sSL","--fail","--max-time","600","-o",str(tmp),r["url"]]).returncode
        if rc!=0: print(code,r["id"],"CURL FAIL",rc,r["url"]); continue
        h=hashlib.sha256(tmp.read_bytes()).hexdigest()
        if h!=r["sha256"]: print(code,r["id"],"SHA MISMATCH",r["url"]); tmp.unlink(); continue
        tmp.rename(dest)
    print(code,"done")
