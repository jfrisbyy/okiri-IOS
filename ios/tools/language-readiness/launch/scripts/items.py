import json, os, re, unicodedata
def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()
def items(lang, sample, root):
    s = json.load(open(sample))
    if lang == "sw":
        return [(r["sid"], os.path.join(root, "test", r["sw"]["file"]), r["sw"]["raw"]) for r in s]
    return [(r["uid"], os.path.join(root, r["uid"] + ".wav"), r["text"]) for r in s]
