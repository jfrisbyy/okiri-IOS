"""Pick 20+20 FLORES devtest line numbers by SHA-1 of 'flores-<lang>-<n>' and write the
English side (for en->X) and the X side (for X->en) to separate files, never both together.
Usage: python -I pick_flores.py devtest_dir lang outdir"""
import sys, hashlib, os, json
d, lang, out = sys.argv[1:4]
en = open(os.path.join(d, "eng_Latn.devtest"), encoding="utf-8").read().splitlines()
x = open(os.path.join(d, f"{lang}.devtest"), encoding="utf-8").read().splitlines()
order = sorted(range(len(en)), key=lambda i: hashlib.sha1(f"flores-{lang}-{i}".encode()).hexdigest())
a, b = order[:20], order[20:40]
json.dump(dict(en2x=a, x2en=b), open(os.path.join(out, f"{lang}_ids.json"), "w"))
open(os.path.join(out, f"{lang}_src_en.txt"), "w").write("\n".join(en[i] for i in a) + "\n")
open(os.path.join(out, f"{lang}_src_x.txt"), "w").write("\n".join(x[i] for i in b) + "\n")
open(os.path.join(out, f"{lang}_ref_x.txt"), "w").write("\n".join(x[i] for i in a) + "\n")
open(os.path.join(out, f"{lang}_ref_en.txt"), "w").write("\n".join(en[i] for i in b) + "\n")
print(lang, len(en), "picked")
