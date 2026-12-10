"""Check every new publication record and its corresponding source dossier, offline."""
from pathlib import Path
import json
import re


def validate(root):
    areas = root / 'content' / 'rhymes'
    issues = []
    count = 0
    for language in sorted(path for path in areas.iterdir() if path.is_dir() and not path.name.startswith('_')):
        catalogue = root / 'marketing' / 'ideas' / 'data' / 'rhymes' / (language.name + '.json')
        data = json.loads(catalogue.read_text())
        if data['lang'] != language.name:
            issues.append(f'{catalogue}: language does not match path')
        items = {item['id']: item for item in data['items']}
        if len(items) != len(data['items']):
            issues.append(f'{catalogue}: duplicate ID')
        for path in sorted(language.glob('*.md')):
            item = items.get(path.stem)
            if item is None:
                issues.append(f'{path}: missing catalogue entry')
                continue
            text = path.read_text()
            sections = re.split(r'^## .+\n', text, flags=re.MULTILINE)
            headings = re.findall(r'^## (.+)$', text, flags=re.MULTILINE)
            if headings != ['Original text', 'Source', 'Rights', 'Okiri gloss', 'Age suitability', 'Flags']:
                issues.append(f'{path}: sections missing or out of order')
                continue
            original = re.findall(r'^    (.+)$', sections[1], re.MULTILINE)
            gloss = re.findall(r'^    (.+)$', sections[4], re.MULTILINE)
            if not original or len(original) != len(gloss):
                issues.append(f'{path}: original/gloss line mismatch')
            if item.get('text_checked') is not True or item['source'].get('verified') is not True:
                issues.append(f'{path}: text or source unverified')
            if item['source']['url'] not in sections[2] or 'RIGHTS-OK' not in sections[3]:
                issues.append(f'{path}: source or rights receipt missing')
            if not re.search(r'`[0-9a-f]{64}`', sections[3]):
                issues.append(f'{path}: missing source checksum')
            count += 1
    if issues:
        raise SystemExit('\n'.join(issues))
    return count


if __name__ == '__main__':
    print(f'{validate(Path(__file__).resolve().parents[2])} checked dossiers')
