"""Rank FrequencyWords using the pinned, Latin-1 Morph-it! 0.4.8 archive."""
from collections import Counter, defaultdict
import io
import tarfile

from formats import annotated, frequencies, key, word


POS = {
    "ABL": "VERB", "ADJ": "ADJ", "ADV": "ADV", "ART": "DET", "ARTPRE": "ADP",
    "ASP": "VERB", "AUX": "AUX", "CAU": "VERB", "CON": "CONJ", "DET": "DET",
    "INT": "INTJ", "MOD": "VERB", "NOUN": "NOUN", "NPR": "NOUN", "PRE": "ADP",
    "PRO": "PRON", "VER": "VERB", "WH": "X", "CI": "X", "CE": "X", "NE": "X",
    "SI": "X", "SMI": "X", "TALE": "X",
}


def read_analyses(path):
    table = defaultdict(set)
    with tarfile.open(path, "r:gz") as archive:
        member = archive.getmember("current_version/morph-it_048.txt")
        if not member.isfile():
            raise ValueError("expected the Morph-it! 0.4.8 text member")
        with io.TextIOWrapper(archive.extractfile(member), encoding="iso-8859-1") as rows:
            for line_number, line in enumerate(rows, 1):
                fields = line.split()
                if len(fields) != 3:
                    raise ValueError(f"Morph-it! line {line_number} has an unexpected format")
                surface, lemma = (key(v, "it") for v in fields[:2])
                category = fields[2].split(":", 1)[0].split("-", 1)[0]
                if category in POS and word(surface) and word(lemma):
                    table[surface].add((lemma, POS[category]))
    return table


def parse(inputs, manifest, stats):
    analyses = read_analyses(inputs["morphit"])
    observations = defaultdict(Counter)
    for surface, lemma, pos, n in annotated(inputs, "it"):
        observations[surface][lemma] += n
    unambiguous = Counter()
    pending = []
    total = matched = ambiguous = tie = corroborated = 0
    for spelling, count in frequencies(inputs["frequencies"]):
        total += count
        form = key(spelling, "it")
        candidates = analyses.get(form)
        if not candidates:
            continue
        matched += count
        lemmas = {lemma for lemma, _ in candidates}
        if len(lemmas) > 1:
            pending.append((form, count))
            ambiguous += count
            continue
        lemma = next(iter(lemmas))
        pos = next(iter(candidates))[1] if len(candidates) == 1 else "X"
        unambiguous[lemma] += count
        yield form, lemma, pos, count

    for form, count in pending:
        candidates = analyses[form]
        seen = observations.get(form, {})
        observed = {lemma: seen[lemma] for lemma, _ in candidates if lemma in seen}
        if observed:
            total_evidence = sum(observed.values())
            for lemma, n in observed.items():
                tags = {pos for candidate, pos in candidates if candidate == lemma}
                pos = next(iter(tags)) if len(tags) == 1 else "X"
                yield form, lemma, pos, count * n / total_evidence
            corroborated += count
            continue
        best = max(unambiguous[lemma] for lemma, _ in candidates)
        winners = {(lemma, pos) for lemma, pos in candidates if unambiguous[lemma] == best}
        lemmas = {lemma for lemma, _ in winners}
        if len(lemmas) != 1:
            tie += count
            continue
        lemma = next(iter(lemmas))
        pos = next(iter(winners))[1] if len(winners) == 1 else "X"
        yield form, lemma, pos, count
    stats.update(source_token_mass=total, morphit_surface_count=len(analyses),
                 dictionary_matched_mass=matched, absent_mass=total-matched,
                 ambiguous_mass=ambiguous, corpus_disambiguated_mass=corroborated,
                 prior_disambiguated_mass=ambiguous-corroborated-tie, unresolved_tied_mass=tie)
