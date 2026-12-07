#!/usr/bin/env python3
"""Check one staged group against the shipped content.
Usage: python3 ios/tools/content-staging/b1/check_group.py ios/tools/content-staging/b1/group-N.json
Merges the group (in memory, into a temp file) with FoundationContent.json, runs the
validator on the result, then adds the engine-side checks the validator does not make:
  - exEn must not contain the blank form (lesson-10-4: the fill-blank would lose its caption);
  - fr headword at most 10 words (Tuning.maxCaptureWords) so typed recall is possible;
  - between 10 and 15 items, ids <skill>.<n> / <skill>.p<n> numbered from 1;
  - most items testable, with alts that include the blank.
Exit 0 only when all pass.
"""
import json, os, re, subprocess, sys, tempfile, unicodedata
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
MAIN = os.path.join(ROOT, 'ios', 'FluentFrenchIOS', 'Resources', 'FoundationContent.json')
VAL = os.path.join(ROOT, 'ios', 'tools', 'validate_foundation_content.py')
def fold(s):
    s = unicodedata.normalize('NFD', s.lower().replace('’', "'"))
    return ''.join(c for c in s if unicodedata.category(c) != 'Mn')
def whole(form, text):
    return re.search(r"(?<![\w'])" + re.escape(form) + r"(?![\w])", text) is not None
def main():
    path = sys.argv[1]
    g = json.load(open(path, encoding='utf-8'))
    d = json.load(open(MAIN, encoding='utf-8'))
    have = {s['id'] for s in d['skills']}
    errs = []
    for s in g['skills']:
        sid = s['id']
        if sid in have: errs.append(f'{sid}: already in FoundationContent.json (merged?)')
        items = s.get('items', [])
        if not 10 <= len(items) <= 15: errs.append(f'{sid}: {len(items)} items (want 10-15, normally 12)')
        for n, it in enumerate(items, 1):
            if it.get('id') != f'{sid}.{n}': errs.append(f'{sid}: items[{n-1}].id should be {sid}.{n}')
            fr = it.get('fr', ''); blank = it.get('blank', ''); exEn = it.get('exEn', '')
            if len(fr.split()) > 10: errs.append(f'{sid}.{n}: fr has more than 10 words')
            if blank and (whole(fold(blank), fold(exEn))):
                errs.append(f'{sid}.{n}: exEn "{exEn}" contains the blank "{blank}" (fill-blank hint leak)')
            if it.get('testable', True) and blank and blank not in (it.get('alts') or [blank]):
                errs.append(f'{sid}.{n}: alts should include the blank form "{blank}"')
        for n, p in enumerate(s.get('probes', []), 1):
            if p.get('id') != f'{sid}.p{n}': errs.append(f'{sid}: probes[{n-1}].id should be {sid}.p{n}')
        nt = sum(1 for it in items if it.get('testable', True))
        if nt < max(8, len(items) - 2): errs.append(f'{sid}: only {nt} testable items')
    merged = dict(d); merged['skills'] = d['skills'] + [s for s in g['skills'] if s['id'] not in have]
    with tempfile.NamedTemporaryFile('w', suffix='.json', delete=False, encoding='utf-8') as f:
        json.dump(merged, f, ensure_ascii=False); tmp = f.name
    r = subprocess.run([sys.executable, VAL, tmp], capture_output=True, text=True)
    os.unlink(tmp)
    out = r.stdout.strip().splitlines()
    if r.returncode != 0: errs += [l for l in out if not l.startswith('INVALID')]
    for e in errs: print(e)
    print('GROUP OK' if not errs else f'GROUP INVALID: {len(errs)} problem(s)')
    sys.exit(1 if errs else 0)
main()
