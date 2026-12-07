#!/usr/bin/env python3
"""Merge reviewed staged groups into FoundationContent.json.
Usage: python3 ios/tools/content-staging/b1/merge_groups.py group-1.json [group-2.json ...]
Skill blocks already present in FoundationContent.json are skipped (so re-running is safe).
Ids are written by the authors as <skill>.<n> / <skill>.p<n> starting at 1 (new skills),
and checked here. Skills are kept in taxonomy order. Run the validator afterwards.
"""
import json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
MAIN = os.path.join(ROOT, 'ios', 'FluentFrenchIOS', 'Resources', 'FoundationContent.json')
TAX = os.path.join(ROOT, 'ios', 'FluentFrenchIOS', 'Models', 'ConceptTaxonomy.swift')
order = re.findall(r'c\("([a-z0-9-]+)", "', open(TAX, encoding='utf-8').read())
d = json.load(open(MAIN, encoding='utf-8'))
have = {s['id'] for s in d['skills']}
added = []
for path in sys.argv[1:]:
    for s in json.load(open(path, encoding='utf-8'))['skills']:
        if s['id'] in have: continue
        for n, it in enumerate(s['items'], 1): assert it['id'] == f"{s['id']}.{n}", it['id']
        for n, p in enumerate(s['probes'], 1): assert p['id'] == f"{s['id']}.p{n}", p['id']
        d['skills'].append(s); have.add(s['id']); added.append(s['id'])
d['skills'].sort(key=lambda s: order.index(s['id']))
open(MAIN, 'w', encoding='utf-8').write(json.dumps(d, indent=2, ensure_ascii=False) + '\n')
print('merged', len(added), added)
