#!/usr/bin/env python3
"""Validate multilingual FoundationContent v2 against its pinned curriculum snapshot."""

import argparse
from dataclasses import dataclass
import json
from pathlib import Path
import re
import sys
import unicodedata

FOUNDATION = Path(__file__).resolve().parents[2] / 'content' / 'foundation'
LANGUAGES = ('es', 'de', 'it', 'pt-BR', 'nl', 'sv', 'pl', 'tr', 'id')
LEVELS = ('A1', 'A2')
IDENTIFIER = re.compile(r'[a-z0-9]+(?:-[a-z0-9]+)*')


@dataclass(frozen=True)
class Concept:
    category: str
    level: str
    recognition: bool
    prerequisites: tuple = ()


def read_map(path, language):
    text = path.read_text(encoding='utf-8')
    pin = rf'<!-- Source commit: [0-9a-f]{{40}}; path: docs/curriculum/{re.escape(language)}\.md -->'
    if not re.fullmatch(pin, text.partition('\n')[0]):
        raise ValueError(f'{path}: missing exact source pin for {language}')
    concepts = {}
    for block in re.findall(r'^```concepts[ \t]*\n(.*?)^```[ \t]*$', text, re.M | re.S):
        for line in block.splitlines():
            if not line.strip():
                continue
            parts = [field.strip() for field in line.split('|', 6)]
            if len(parts) != 7 or not IDENTIFIER.fullmatch(parts[0]):
                raise ValueError(f'{path}: malformed concept row: {line}')
            key, _, category, level, parents, _, description = parts
            if key in concepts or level not in (*LEVELS, 'B1', 'B2', 'C1', 'C2'):
                raise ValueError(f'{path}: duplicate concept or invalid level: {key}')
            # A standalone marker scopes the rule to the entire concept.
            # Some descriptions mark only a particular construction as receptive.
            recognition = bool(re.search(r'(?:^|[.;])\s*recognition[ -]only[.!]?\s*$', description, re.I))
            prerequisites = tuple(p.strip() for p in parents.split(',') if p.strip() not in {'', '-', '—'})
            concepts[key] = Concept(category, level, recognition, prerequisites)
    if not all(any(c.level == level for c in concepts.values()) for level in LEVELS):
        raise ValueError(f'{path}: missing A1 or A2 machine-readable concepts')
    return concepts


def distinct_fields(pairs):
    record = {}
    for key, value in pairs:
        if key in record:
            raise ValueError(f'duplicate JSON field: {key}')
        record[key] = value
    return record


def check_strings(value, path, errors):
    if isinstance(value, str):
        if not value.strip() or not unicodedata.is_normalized('NFC', value):
            errors.append(f'{path}: empty or not NFC')
    elif isinstance(value, list):
        for index, child in enumerate(value):
            check_strings(child, f'{path}[{index}]', errors)
    elif isinstance(value, dict):
        for name, child in value.items():
            check_strings(child, f'{path}.{name}', errors)


def objects(owner, field, minimum, where, errors):
    rows = owner.get(field)
    if not isinstance(rows, list):
        errors.append(f'{where}.{field}: expected an array')
        return []
    if len(rows) < minimum:
        errors.append(f'{where}.{field}: expected at least {minimum}, found {len(rows)}')
    if any(not isinstance(row, dict) for row in rows):
        errors.append(f'{where}.{field}: every entry must be an object')
    return [row for row in rows if isinstance(row, dict)]


def required(record, fields, where, errors):
    for key in fields.split():
        if not isinstance(record.get(key), str) or not record[key].strip():
            errors.append(f'{where}.{key}: missing text')


def key_for(value):
    return unicodedata.normalize('NFC', value.strip().casefold())


def string_list(v):
    return isinstance(v, list) and all(isinstance(s, str) and s.strip() for s in v)


def prior_requirements(key, concepts, trail=()):
    if key in trail:
        raise ValueError('cyclic B1 prerequisite: ' + ' -> '.join((*trail, key)))
    concept = concepts.get(key)
    if concept is None or concept.level not in (*LEVELS, 'B1'):
        raise ValueError(f'invalid B1 prerequisite: {key}')
    if concept.level in LEVELS:
        return {key}
    result = set()
    for parent in concept.prerequisites:
        result.update(prior_requirements(parent, concepts, (*trail, key)))
    return result


def sibling_skills(pack, language, concepts):
    if not isinstance(pack, dict) or pack.get('version') != 2 or pack.get('language') != language:
        raise ValueError('expected matching v2 A1/A2 sibling')
    rows = pack.get('skills')
    if not isinstance(rows, list) or not rows:
        raise ValueError('expected skills in A1/A2 sibling')
    seen = set()
    for skill in rows:
        sid = skill.get('id') if isinstance(skill, dict) else None
        if not isinstance(sid, str) or sid not in concepts or concepts[sid].level not in LEVELS or sid in seen:
            raise ValueError(f'invalid A1/A2 sibling skill: {sid!r}')
        seen.add(sid)
    return seen


def validate(pack, language, concepts, level=None, full=False, sibling=None):
    errors = []
    allowed = ('B1',) if level == 'B1' else LEVELS
    if not isinstance(pack, dict):
        return ['file root must be an object']
    if pack.get('language') != language or pack.get('version') != 2:
        errors.append('expected v2 and matching language')
    check_strings(pack, '$', errors)
    seen_skills, seen_content, seen_forms = set(), set(), set()
    for skill in objects(pack, 'skills', 1, '$', errors):
        sid = skill.get('id')
        if not isinstance(sid, str) or sid not in concepts:
            errors.append(f'unrecognized concept: {sid!r}')
            continue
        if sid in seen_skills:
            errors.append(f'{sid}: duplicate skill')
        seen_skills.add(sid)
        concept = concepts[sid]
        if concept.level not in allowed or skill.get('level', concept.level) != concept.level or skill.get('category') != concept.category:
            errors.append(f'{sid}: wrong level/category')
        if level == 'B1' and concept.level == 'B1':
            try:
                required_prior = prior_requirements(sid, concepts)
                if sibling is None:
                    errors.append(f'{sid}: missing A1/A2 sibling pack')
                elif required_prior - sibling:
                    errors.append(f'{sid}: missing sibling prerequisites: ' + ', '.join(sorted(required_prior - sibling)))
                if 'prerequisites' in skill:
                    # Q4: a B1 skill names its direct prerequisites, which may be B1 skills (the order the app
                    # unlocks in). They must resolve, through B1 ids, to exactly the mapped A1/A2 foundations.
                    named = skill['prerequisites']
                    resolved = set()
                    for parent in named if string_list(named) else ():
                        resolved.update(prior_requirements(parent, concepts, (sid,)))
                    if not string_list(named) or len(named) != len(set(named)) or resolved != required_prior:
                        errors.append(f'{sid}: explicit prerequisites must resolve to the mapped A1/A2 foundations')
            except ValueError as error:
                errors.append(f'{sid}: {error}')
        teaching = skill.get('teaching')
        if not isinstance(teaching, dict):
            errors.append(f'{sid}: missing teaching')
        else:
            required(teaching, 'rule commonMistake', sid + '.teaching', errors)
            if not isinstance(teaching.get('rule'), str) or len(teaching['rule'].strip()) < 60:
                errors.append(f'{sid}: teaching.rule needs at least 60 characters')
            for field, minimum in [('examples', 2), ('contrast', 1)]:
                for row in objects(teaching, field, minimum, sid, errors):
                    required(row, 'fr en note', f'{sid}.teaching.{field}', errors)
        seen_english = set()
        for field, minimum, prefix in [('items', 10, ''), ('probes', 3, 'p')]:
            rows = objects(skill, field, minimum, sid, errors)
            if field == 'probes' and len(rows) != 3:
                errors.append(f'{sid}: expected exactly three probes')
            for index, row in enumerate(rows):
                pos = f'{sid}.{field}[{index}]'
                cid = row.get('id')
                if not isinstance(cid, str) or not re.fullmatch(rf'{re.escape(sid)}\.{prefix}[1-9][0-9]*', cid):
                    errors.append(f'{pos}: invalid stable ID {cid!r}')
                elif cid in seen_content:
                    errors.append(f'{pos}: repeated stable ID {cid}')
                else:
                    seen_content.add(cid)
                required(row, 'fr en ex exEn', pos, errors)
                if field == 'probes':
                    opts = row.get('options')
                    if not string_list(opts) or len(opts) != 3 or len(set(map(key_for, opts))) != 3:
                        errors.append(f'{pos}: expected three distinct distractors')
                    elif isinstance(row.get('en'), str) and key_for(row['en']) in set(map(key_for, opts)):
                        errors.append(f'{pos}: answer is a distractor')
                    cue, ask = row.get('fr'), row.get('ask')
                    if 'ask' in row and (not isinstance(ask, str) or not ask.strip()):
                        errors.append(f'{pos}: ask must be non-empty text')
                    if isinstance(ask, str) and isinstance(cue, str) and '___' in cue and '___' not in ask:
                        errors.append(f'{pos}: displayed custom question omits its cloze')
                    if concept.recognition and (row.get('mode') != 'recognition' or not isinstance(cue, str)
                                                or '___' in cue or (isinstance(ask, str) and '___' in ask)):
                        errors.append(f'{pos}: recognition-only needs a recognition question')
                    continue
                required(row, 'note blank', pos, errors)
                if row.get('diff') not in (None, 'easy', 'okay', 'hard') or not string_list(row.get('alts', [])):
                    errors.append(f'{pos}: invalid diff or alts')
                testable = row.get('testable', True)
                if not isinstance(testable, bool) or (concept.recognition and testable):
                    errors.append(f'{pos}: invalid production/testable setting')
                blank, example = row.get('blank'), row.get('ex')
                if isinstance(blank, str) and isinstance(example, str) and blank:
                    if blank not in example:
                        errors.append(f'{pos}: blank absent from example')
                    elif testable and len(re.findall(r"(?<![\w'’])" + re.escape(blank) + r'(?!\w)', example)) != 1:
                        errors.append(f'{pos}: testable blank must occur once at whole-word boundaries')
                for key, used in [('en', seen_english), ('fr', seen_forms)]:
                    if isinstance(row.get(key), str):
                        val = key_for(row[key])
                        if val in used:
                            errors.append(f'{pos}: duplicate {key}: {row[key]}')
                        used.add(val)
    scope = {key for key, val in concepts.items() if val.level in ((level,) if level else LEVELS)}
    if full and scope - seen_skills:
        errors.append('missing concepts: ' + ', '.join(sorted(scope - seen_skills)))
    return errors


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('pack', type=Path)
    parser.add_argument('--lang', choices=LANGUAGES)
    parser.add_argument('--level', choices=(*LEVELS, 'B1'))
    parser.add_argument('--full', action='store_true')
    args = parser.parse_args()
    b1_name = args.pack.stem.removesuffix('-b1') if args.pack.stem.endswith('-b1') else None
    if b1_name is not None and (b1_name not in LANGUAGES or args.lang not in (None, b1_name)
                                or args.level not in (None, 'B1')):
        parser.error('a <code>-b1.json file requires its matching language and B1 level')
    language = args.lang or b1_name
    if language is None:
        parser.error('--lang is required unless the filename is <code>-b1.json')
    level = 'B1' if b1_name is not None else args.level
    try:
        concepts = read_map(FOUNDATION / '_maps' / f'{language}.md', language)
        if level == 'B1' and not any(c.level == 'B1' for c in concepts.values()):
            raise ValueError(f'{language}: map has no B1 concepts')
        pack = json.loads(args.pack.read_text(encoding='utf-8'), object_pairs_hook=distinct_fields)
        sibling = None
        if level == 'B1':
            path = args.pack.with_name(f'{language}.json')
            sibling = sibling_skills(json.loads(path.read_text(encoding='utf-8'),
                                                object_pairs_hook=distinct_fields), language, concepts)
        problems = validate(pack, language, concepts, level, args.full, sibling)
    except (OSError, ValueError) as error:
        print(error, file=sys.stderr)
        return 1
    if problems:
        print('\n'.join(problems), file=sys.stderr)
        return 1
    selected = [k for k,c in concepts.items() if c.level in ((level,) if level else LEVELS)]
    actual = sum(s['id'] in selected for s in pack['skills'])
    print(f'{language} {level or "A1+A2"}: {actual}/{len(selected)} skills covered; structural checks passed.')
    return 0


if __name__ == '__main__':
    sys.exit(main())
