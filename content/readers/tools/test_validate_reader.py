import copy
from pathlib import Path
import unittest
from validate_reader import validate


class ReaderTests(unittest.TestCase):
    def setUp(self):
        self.path = Path('fr/A1-demo.json')
        self.data = dict(id='fr:A1:demo', language='fr', level='A1', title='Chemin',
                         source=dict(work='Test', author='Traditional', edition='Test edition', year=1880,
                                     url='https://example.org/work', rights='Test grounds.', rights_url='https://example.org/rights'),
                         paragraphs=[' '.join(['chemin'] * 120)], glossary=[dict(term='chemin', meaning_en='path')],
                         questions=[dict(prompt=s, options=['À gauche','Au marché','Par ici','Dans le pré'], answer=i)
                                    for i, s in enumerate(['Qui ?', 'Quand ?', 'Pourquoi ?', 'Où ?'])], discussion='Et chez toi ?')

    def test_inclusive_boundaries(self):
        for level, low, high in [('A1',120,200),('A2',200,350),('B1',350,550)]:
            for count in [low-1,low,high,high+1]:
                with self.subTest(level=level,count=count):
                    self.data.update(id=f'fr:{level}:demo', level=level, paragraphs=[' '.join(['chemin'] * count)])
                    path = Path(f'fr/{level}-demo.json')
                    if low <= count <= high:
                        self.assertEqual(validate(self.data, path), count)
                    else:
                        with self.assertRaises(ValueError): validate(self.data,path)

    def test_invalid_entries(self):
        cases = [lambda r: r.pop('source'), lambda r: r['source'].pop('rights_url'),
                 lambda r: r.update(title='e\u0301'), lambda r: r['source'].update(year=2001),
                 lambda r: r.update(id='es:A1:demo'), lambda r: r['questions'].pop(),
                 lambda r: r['questions'][0].update(answer=True), lambda r: r['questions'][0].update(answer=4),
                 lambda r: r['questions'][0]['options'].pop(),lambda r: r['questions'][0]['options'].__setitem__(1,'À gauche!'),
                 lambda r: r.update(glossary=r['glossary']*9), lambda r: r['glossary'][0].update(term='absent')]
        for mutate in cases:
            data = copy.deepcopy(self.data)
            mutate(data)
            with self.subTest(mutation=mutate), self.assertRaises(ValueError): validate(data,self.path)


if __name__ == '__main__': unittest.main()
