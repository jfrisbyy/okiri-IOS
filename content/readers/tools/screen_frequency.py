"""Screen only learner-visible story and assessment wording against private C1 tables."""
import argparse
import csv
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import unicodedata
from validate_reader import WORD, read_json

CUTOFF = {'A1': 1000, 'A2': 2000, 'B1': 3000}


def normalize(text, lang):
    if lang == 'tr':
        text = text.replace('I', 'ı').replace('İ', 'i')
    return unicodedata.normalize('NFC', text.casefold().replace('’', "'"))


def table_ranks(directory, lang):
    by_lemma = defaultdict(dict)
    ranks = defaultdict(set)
    with (directory / 'lemmas.tsv').open(encoding='utf-8') as file:
        for row in csv.DictReader(file, delimiter='\t'):
            if not row['rank']:
                continue
            lemma = normalize(row['lemma'], lang)
            rank = int(row['rank'])
            by_lemma[lemma][row['pos']] = rank
            ranks[lemma].add(rank)
    with (directory / 'forms.tsv').open(encoding='utf-8') as file:
        for row in csv.DictReader(file, delimiter='\t'):
            readings = by_lemma.get(normalize(row['lemma'],lang), {})
            if readings:
                references = (readings[row['pos']],) if row['pos'] in readings else readings.values()
                ranks[normalize(row['form'],lang)].update(references)
    return ranks


def classify(ranks, cutoff):
    if not ranks:
        return 'unmatched'
    if max(ranks) <= cutoff:
        return 'all_in_band'
    if min(ranks) > cutoff:
        return 'all_above'
    return 'mixed'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('readers', type=Path, help='one language directory')
    parser.add_argument('tables',type=Path,help='private C1 lemmas.tsv and forms.tsv directory')
    parser.add_argument('--level', choices=tuple(CUTOFF))
    parser.add_argument('--cases', type=Path, help='optional temporary location for manual review of authored words')
    args = parser.parse_args()
    lang = args.readers.name
    ranks = table_ranks(args.tables,lang)
    cases, summaries = [], []
    for path in sorted(args.readers.glob((args.level or '*')+'-*.json')):
        data=read_json(path)
        ask = [data['discussion']]+[line for q in data['questions'] for line in [q['prompt'],*q['options']]]
        sections={'story':[data['title'],*data['paragraphs']], 'assessment':ask}
        row={'id':data['id'], 'sha256':sha256(path.read_bytes()).hexdigest()}
        for section, lines in sections.items():
            words={normalize(w,lang) for line in lines for w in WORD.findall(line)}
            outcomes=Counter()
            for word in sorted(words):
                outcome=classify(ranks.get(word),CUTOFF[data['level']]);outcomes[outcome]+=1
                if outcome != 'all_in_band':cases.append((data['id'],section,word,outcome))
            row[section]=dict(sorted(outcomes.items()))
        summaries.append(row)
    if not summaries:parser.error('no matching readers in this language directory')
    if args.cases:
        with args.cases.open('w',encoding='utf-8',newline='') as target:
            w=csv.writer(target,delimiter='\t');w.writerow(['reader','section','authored_surface','outcome']);w.writerows(cases)
    print(json.dumps({'language':lang,'cutoffs':CUTOFF,'tables':{n:sha256((args.tables/n).read_bytes()).hexdigest() for n in ('lemmas.tsv','forms.tsv')},'readers':summaries},ensure_ascii=False,indent=2))


if __name__=='__main__':main()
