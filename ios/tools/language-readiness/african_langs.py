"""Shared table for the African-language study: FLEURS folder, MMS adapter code, Whisper code.
FLEURS folder list verified against the google/fleurs repo tree on 7 December 2026.
MMS adapter codes verified against facebook/mms-1b-all vocab.json (1198 keys).
Whisper codes from faster_whisper's tokenizer language list (the 99 Whisper languages)."""
# name: (fleurs_dir, mms_adapter, whisper_code or None)
LANGS = {
    "Swahili":        ("sw_ke",  "swh", "sw"),
    "Yoruba":         ("yo_ng",  "yor", "yo"),
    "Hausa":          ("ha_ng",  "hau", "ha"),
    "Igbo":           ("ig_ng",  "ibo", None),
    "Zulu":           ("zu_za",  "zul", None),
    "Xhosa":          ("xh_za",  "xho", None),
    "Somali":         ("so_so",  "som", "so"),
    "Wolof":          ("wo_sn",  "wol", None),
    "Lingala":        ("ln_cd",  "lin", "ln"),
    "Luganda":        ("lg_ug",  "lug", None),
    "Nyanja":         ("ny_mw",  "nya", None),
    "Shona":          ("sn_zw",  "sna", "sn"),
    "Northern Sotho": ("nso_za", "nso", None),
    "Oromo":          ("om_et",  "orm", None),
    "Fula":           ("ff_sn",  "ful", None),
    "Kamba":          ("kam_ke", "kam", None),
    "Luo":            ("luo_ke", "luo", None),
    "Umbundu":        ("umb_ao", "umb", None),
    "Afrikaans":      ("af_za",  "afr", "af"),
    "Kabuverdianu":   ("kea_cv", "kea", None),
}
