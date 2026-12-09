"""Small original fixtures for the Italian paradigm and Polish TEI readers."""
import io
from pathlib import Path
import sys
import tarfile
import tempfile
import unittest

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
import build_lexicon


class ParadigmReaders(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)

    def run_reader(self, code, resource, member, document, frequency, observation=None):
        archive = self.root / 'sample.tar.gz'
        with tarfile.open(archive, 'w:gz') as stream:
            data = tarfile.TarInfo(member)
            data.size = len(document)
            stream.addfile(data, io.BytesIO(document))
        frequencies = self.root / 'frequency.txt'
        frequencies.write_text(frequency, encoding='utf-8')
        adapter = build_lexicon.read_adapter(HERE / 'languages' / code / 'adapter.py')
        stats = {}
        inputs = {resource: archive, 'frequencies': frequencies}
        if observation:
            inputs['morph0'] = self.root / 'observations.conllu'
            inputs['morph0'].write_text(observation, encoding="utf-8")
        return list(adapter.parse(inputs, {'language': code}, stats)), stats

    def test_morphit_uses_other_forms_and_withholds_a_tie(self):
        data = ('tuffè\ttoffa\tNOUN-F:p\n'
                'tufo\ttoffa\tNOUN-F:s\n'
                'tufo\ttifo\tVER:ind+pres\n'
                'nuzza\tnuzzi\tNOUN-M:s\n'
                'nuzza\tnuzze\tNOUN-F:s\n')
        rows, stats = self.run_reader('it','morphit','current_version/morph-it_048.txt',
                                     data.encode('iso-8859-1'), 'tufo 20\ntuffè 5\nnuzza 2\nmissing 7\n')
        self.assertCountEqual(rows,[('tuffè','toffa','NOUN',5),('tufo','toffa','NOUN',20)])
        self.assertEqual((stats['source_token_mass'],stats['unresolved_tied_mass'],stats['absent_mass']), (34,2,7))

    def test_observed_italian_reading_can_recover_a_noun_with_no_unique_form(self):
        data = 'fario\tfario\tNOUN-M:s\nfario\tfariare\tVER:ind\nfaria\tfariare\tVER:ind\n'
        evidence = '1\tfario\tfario\tNOUN\t_\t_\t0\troot\t_\t_\n'
        rows, stats = self.run_reader('it','morphit','current_version/morph-it_048.txt',
                                     data.encode(), 'fario 12\nfaria 7\n', evidence)
        self.assertIn(('fario', 'fario', 'NOUN', 12), rows)
        self.assertEqual(stats['corpus_disambiguated_mass'], 12)

    def test_nkjp_reads_selected_interpretation_only(self):
        def seg(tag):
            return ('<seg><fs><f name="orth"><string>kibu</string></f>'
                    '<f name="interps"><string>kibo:subst</string></f>'
                    '<f name="disamb"><fs><f name="interpretation">'
                    '<string>'+tag+'</string></f></fs></f></fs></seg>')
        xml = '<TEI xmlns="http://www.tei-c.org/ns/1.0">'+seg('kib:subst:sg')+seg('kib:subst:sg')+seg('kibać:fin:sg')+'</TEI>'
        rows,stats = self.run_reader('pl','nkjp','./example/ann_morphosyntax.xml',xml.encode(), 'kibu 30\nunused 5\n')
        self.assertCountEqual(rows,[('kibu','kib','NOUN',20),('kibu','kibać','VERB',10)])
        self.assertEqual((stats['nkjp_documents'],stats['source_token_mass'],stats['unmatched_weight']),(1,35,5))
