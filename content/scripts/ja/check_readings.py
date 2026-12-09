"""Check authored example readings and mora segmentation against a private JMdict snapshot."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET


def hiragana(text):
    return "".join(chr(ord(c) - 96) if "ァ" <= c <= "ヶ" else c for c in text)


def morae(kana):
    result = []
    for char in hiragana(kana):
        if char in "ゃゅょぁぃぅぇぉ" and result:
            result[-1] += char
        else:
            result.append(char)
    return result


def check_primer(primer):
    wanted = set()
    prior = set()
    for unit in primer["units"]:
        current = set()
        for symbol in unit["symbols"]:
            form = symbol["forms"][0]
            if not set(symbol.get("components", [])) <= prior:
                raise ValueError(f"compound introduced before components: {form}")
            current.add(symbol["id"])
            for example in symbol["examples"]:
                practice = example["practice_spelling"]
                reading = example["kana_reading"]
                if hiragana(practice) != hiragana(reading):
                    raise ValueError(f"practice and dictionary reading differ: {practice}")
                member = form in practice if form in "ゃゅょャュョ" else hiragana(form) in morae(practice)
                if not member:
                    raise ValueError(f"{form} absent from the reading of {example['word']}")
                if form[0] != hiragana(form[0]) and practice == hiragana(practice):
                    raise ValueError(f"katakana lesson using hiragana practice: {practice}")
                wanted.add((example["word"], reading, example["jmdict_entry"]))
        if not current.intersection(t["id"] for t in unit["reading"]["tokens"]):
            raise ValueError(f"reading omits the current unit: {unit['id']}")
        prior |= current
    return wanted


def check_dictionary(file_path, wanted):
    by_id = {}
    for word, reading, entry_id in wanted:
        by_id.setdefault(entry_id, set()).add((word, reading))
    missing = wanted.copy()
    with gzip.open(file_path, "rb") as stream:
        root = None
        for event, element in ET.iterparse(stream, events=("start", "end")):
            if root is None:
                root = element
            if event != "end" or element.tag != "entry":
                continue
            entry_id = element.findtext("ent_seq")
            spellings = {k.findtext("keb") for k in element.findall("k_ele")}
            if entry_id in by_id:
                for record in element.findall("r_ele"):
                    kana = record.findtext("reb")
                    restrict = {r.text for r in record.findall("re_restr")}
                    permitted = set() if record.find("re_nokanji") is not None else restrict or spellings
                    for word, reading in by_id[entry_id]:
                        if reading == kana and (word == kana or word in permitted):
                            missing.discard((word, reading, entry_id))
            root.remove(element)
    if missing:
        raise ValueError(f"absent spelling/reading/entry combinations: {sorted(missing)}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jmdict", type=Path, help="private JMdict_e.gz")
    args = parser.parse_args()
    primer = json.loads(Path(__file__).with_name("primer.json").read_text(encoding="utf-8"))
    words = check_primer(primer)
    if args.jmdict:
        with args.jmdict.open("rb") as source:
            actual = hashlib.file_digest(source, "sha256").hexdigest()
        expected = "ac05e84acc04950a0ec45a737f7a0bc0312b35f3fb565beaa9279f0b62cf4c3a"
        if actual != expected:
            sys.exit("JMdict snapshot mismatch. Review the new edition before re-auditing.")
        check_dictionary(args.jmdict, words)
    print(f"{len(words)} distinct spelling/reading/entry tuples; {len(primer['units'])} cumulative readings")


if __name__ == "__main__":
    main()
