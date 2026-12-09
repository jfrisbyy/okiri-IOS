"""Validate reader files without fetching sources or disclosing vocabulary tables."""
import argparse
import json
from pathlib import Path
import re
import unicodedata
from urllib.parse import urlsplit

LANGUAGES = {'fr', 'es', 'de', 'it', 'pt-BR', 'nl', 'sv', 'pl', 'tr', 'id'}
LIMITS = {'A1': (120, 200), 'A2': (200, 350), 'B1': (350, 550)}
WORD = re.compile(r"[^\W\d_]+(?:[-'’][^\W\d_]+)*")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def fields(obj, keys):
    require(isinstance(obj, dict) and set(obj) == set(keys.split()), f'expected fields: {keys}')


def nonempty_text(value):
    return isinstance(value, str) and bool(value.strip()) and value == unicodedata.normalize('NFC', value)


def strings(values, name):
    require(isinstance(values, list) and values and all(nonempty_text(x) for x in values), f'{name} needs nonempty NFC strings')


def comparison(text):
    return ' '.join(WORD.findall(unicodedata.normalize('NFC', text.casefold().replace('’', "'"))))


def unique(values, name):
    require(len({comparison(v) for v in values}) == len(values), f'duplicate {name}')


def valid_url(value):
    parsed = urlsplit(value)
    return parsed.scheme in {'https', 'http'} and parsed.hostname and not parsed.username and not parsed.password


def validate(data, path):
    fields(data, 'id language level title source paragraphs glossary questions discussion')
    language, level = data['language'], data['level']
    require(isinstance(language, str) and language in LANGUAGES and language == path.parent.name, 'language does not match path')
    require(isinstance(level, str) and level in LIMITS, 'unknown level')
    match = re.fullmatch(r'(A1|A2|B1)-([a-z0-9]+(?:-[a-z0-9]+)*)\.json', path.name)
    require(match and level == match[1] and data['id'] == f'{language}:{level}:{match[2]}', 'ID or level does not match filename')
    strings([data['title'], data['discussion']], 'title/discussion')
    source = data['source']
    fields(source, 'work author edition year url rights rights_url')
    strings([source[k] for k in source if k != 'year'], 'source')
    require(valid_url(source['url']) and valid_url(source['rights_url']), 'invalid source or rights URL')
    require(type(source['year']) is int and 1 <= source['year'] <= 1930, 'source needs qualifying original print year')
    strings(data['paragraphs'], 'paragraphs')
    unique(data['paragraphs'], 'paragraphs')
    story = ' '.join(data['paragraphs'])
    count = len(WORD.findall(story))
    low, high = LIMITS[level]
    require(low <= count <= high, f'{level} story has {count} words; expected {low}–{high}')
    glossary = data['glossary']
    require(isinstance(glossary, list) and len(glossary) <= 8, 'glossary maximum is eight')
    padded = ' ' + comparison(story) + ' '
    for entry in glossary:
        fields(entry, 'term meaning_en')
        strings(list(entry.values()), 'glossary')
        require(' ' + comparison(entry['term']) + ' ' in padded, 'glossary term is absent from story')
    unique([entry['term'] for entry in glossary], 'glossary terms')
    require(isinstance(data['questions'], list) and len(data['questions']) == 4, 'four comprehension questions required')
    for question in data['questions']:
        fields(question, 'prompt options answer')
        strings([question['prompt']], 'question prompt')
        strings(question['options'], 'answer options')
        require(len(question['options']) == 4, 'each question needs four options')
        unique(question['options'], 'answer options')
        require(type(question['answer']) is int and 0 <= question['answer'] < 4, 'answer must be a zero-based integer index')
    unique([q['prompt'] for q in data['questions']], 'question prompts')
    return count


def read_json(path):
    def collect(pairs):
        obj = dict(pairs)
        require(len(obj) == len(pairs), 'duplicate JSON field')
        return obj
    return json.loads(path.read_text(encoding='utf-8'), object_pairs_hook=collect)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('path', type=Path)
    args = parser.parse_args()
    paths = sorted(args.path.glob('*/*.json')) if args.path.is_dir() else [args.path]
    seen, errors, total = set(), [], 0
    for path in paths:
        try:
            data = read_json(path)
            total += validate(data, path)
            key = (data['language'], comparison(data['source']['work']), data['source']['edition'])
            require(key not in seen, 'this target already has this story from this edition')
            seen.add(key)
        except (OSError, ValueError, TypeError, KeyError) as exc:
            errors.append(f'{path}: {exc}')
    if errors:
        parser.exit(1, '\n'.join(errors) + '\n')
    print(f'{len(paths)} valid readers, {total} story words')


if __name__ == '__main__':
    main()
