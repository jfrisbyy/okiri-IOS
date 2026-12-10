"""Pool the selected NKJP 1M interpretations to weight a subtitle spelling's readings."""
import tarfile
import xml.etree.ElementTree as ET

from formats import frequencies, join, key, word


POS = {
    "subst": "NOUN", "depr": "NOUN", "adj": "ADJ", "adja": "ADJ", "adjp": "ADJ",
    "adjc": "ADJ", "adv": "ADV", "ger": "VERB", "fin": "VERB", "praet": "VERB",
    "impt": "VERB", "inf": "VERB", "imps": "VERB", "pact": "VERB", "ppas": "VERB",
    "pcon": "VERB", "pant": "VERB", "bedzie": "AUX", "aglt": "AUX", "winien": "VERB",
    "pred": "VERB", "ppron12": "PRON", "ppron3": "PRON", "siebie": "PRON",
    "prep": "ADP", "conj": "CONJ", "comp": "CONJ", "interj": "INTJ",
    "num": "NUM", "numcol": "NUM", "qub": "X", "part": "X", "burk": "X",
}


def selected_tokens(path, stats):
    documents = analyzed = 0
    with tarfile.open(path, "r|gz") as archive:
        for member in archive:
            if not member.isfile() or member.name.rsplit("/", 1)[-1] != "ann_morphosyntax.xml":
                continue
            documents += 1
            with archive.extractfile(member) as document:
                for _, segment in ET.iterparse(document, events=("end",)):
                    if not segment.tag.endswith("}seg"):
                        continue
                    surface = segment.findtext("{*}fs/{*}f[@name='orth']/{*}string")
                    analysis = segment.findtext(".//{*}f[@name='disamb']/{*}fs/{*}f[@name='interpretation']/{*}string")
                    segment.clear()
                    if not surface or not analysis:
                        continue
                    lemma, separator, features = analysis.partition(":")
                    pos = POS.get(features.split(":", 1)[0])
                    if separator and pos and word(surface) and word(lemma):
                        analyzed += 1
                        yield key(surface, "pl"), key(lemma, "pl"), pos, 1
    if not analyzed:
        raise ValueError("NKJP archive contains no usable selected interpretations")
    stats.update(nkjp_documents=documents, nkjp_selected_word_tokens=analyzed)


def parse(inputs, manifest, stats):
    yield from join(inputs, manifest, stats, frequencies(inputs["frequencies"]),
                    morphology=selected_tokens(inputs["nkjp"], stats))
