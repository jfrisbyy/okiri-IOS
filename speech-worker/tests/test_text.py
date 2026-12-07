from okiri_speech.text import cer, normalize, wer


def test_normalize_matches_measurement_scripts():
    assert normalize("Bato bayebi, biloko ya ntina!") == "bato bayebi biloko ya ntina"
    assert normalize("l’homme") == "l homme"


def test_wer_cer():
    assert wer(["a b c d"], ["a x c d"]) == 0.25
    assert wer(["a b"], ["a b"]) == 0.0
    assert cer(["abcd"], ["abed"]) == 0.25
    # corpus-level: total errors / total reference words
    assert wer(["a b", "c d e f"], ["a", "c d e f"]) == 1 / 6
