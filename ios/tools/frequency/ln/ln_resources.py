"""Hand-made resources for the Lingala frequency build (small, reviewable lists).

Everything here is judgement from the author's knowledge of Lingala (Meeuwis 2020, APiCS) and
from reading the top of the corpus counts; none of it is native-speaker reviewed. The build
reports which lists it used so the owner can see what to hand to a native reviewer.
"""

# Verb citation forms (tone-stripped, final -a unless irregular) used as a SEED. The build adds
# every verb whose infinitive ("ko" + X, written joined or apart) occurs 3 or more times.
SEED_VERBS = """
mona yoka koma sala loba zala bima kota tuna pesa bwaka solola tanga lia nwa tia kamata zwa
luka tala tika yeba sepela linga kanisa fanda telema tambola seka lela pema mema bunda tomba
sombela teka futa yaka baluka lata bwa tinda lakisa banda suka bongisa zonga lala loka
longola kufa kaba kata kanga kangisa koka kosa tuka tonda waka wela yamba yebisa bika bimisa
buka kweya
""".split()

# Irregular or contracted verb surface forms, regex on the normalised form -> citation form.
# 'eza/aza/baza/oza/naza/toza/boza' are the Kinshasa contractions of 'ezali' etc.
IRREGULAR = [
    (r"^(na|o|a|e|to|bo|ba)(zo|ko)?za$", "zala"),
    (r"^(na|o|a|e|to|bo|ba)(zo|ko)?(kei|kende|kei)$", "kende"),
    (r"^(na|o|a|to|bo|ba)(zo|ko)?(yei|yaki|yaka)$", "yaka"),
]

# Surface-spelling aliases applied when forming the stem (not to the form counts): spelling
# variants seen in the transcripts (o/u alternation, short forms).
ALIASES = {
    "pe": "mpe", "nionso": "nyonso", "muana": "mwana", "mutu": "moto", "motu": "moto",
    "mutuka": "motuka", "ndaku": "ndako", "sapatu": "sapato", "batu": "bato", "mai": "mayi",
    "mulai": "molai", "molayi": "molai", "nali": "nazali",
}

# Stems forced by hand where the generic rules would be wrong or cannot see the pair.
FORCE_STEM = {"elamba": "elamba", "bilamba": "elamba", "eloko": "eloko", "biloko": "eloko",
              "bakiti": "kiti", "kiti": "kiti",
              "langi": "langi", "balangi": "langi", "molangi": "langi", "milangi": "langi",
              "bamolangi": "langi", "bamilangi": "langi", "babalangi": "langi"}

# Frequent words that look like inflected verbs or class-prefixed nouns but must not be
# stemmed (found by reading the top of the list): they stay their own stem.
NO_STEM = set("""
kati kata ndako mbote pembeni balabala babe libanda elongo kasi ekoli ebele nyonso
nakati suki elongi tomate mibale misato minei mitano bango bozinga mingi
""".split())

# Tokens that exist in the French lexicon but are Lingala (or are universal kin terms and
# interjections used as Lingala). Never tagged as French loans. Reviewed on the top 600 only.
FR_EXCLUDE = set("""
mai solo pete ata ete mama papa moto mesa mosusu kasi mwa nde bien ata ndeko mobali ngai nga bana basi bato
ye yo biso bino bango mingi boye bongo noki mpo mpe ndenge liboso kati likolo awa wana oyo yango
eza ezali moko mibale misato minei mitano ndambo mpasi mpamba tala mosika mabe malamu nzete
""".split())

# CEFR hints: normalised form or stem -> (level, concept id in docs/curriculum/ln.md).
# Only the obvious cases: a word is listed when it is the headword of a closed class or the
# standard example of a named concept. Everything else is left blank on purpose.
CEFR = {}


def _add(level, concept, words):
    for w in words.split():
        CEFR.setdefault(w, (level, concept))


_add("A1", "independent-pronouns", "ngai nga yo ye biso bino bango")
_add("A1", "subject-markers", "na")  # also preposition-na
_add("A1", "connective-ya", "ya")
_add("A1", "copula-to-be", "zala ezali eza")
_add("A1", "negation-te", "te")
_add("A1", "demonstratives-lingala", "oyo wana yango awa")
_add("A1", "infinitive-ko", "ko")
_add("A1", "numbers-time", "moko mibale misato minei mitano motoba sambo mwambe libwa zomi nkama")
_add("A1", "colors-vocab", "langi pembe motane mwindu moindo")
_add("A1", "common-verbs", "mona kende sala loba yoka kota bima pesa lia nwa zwa luka tala yeba linga")
_add("A1", "quality-words", "kitoko monene mokemoke malamu mabe")
_add("A1", "places-transport-vocab", "ndako esika balabala motuka")
_add("A1", "family-vocab", "mwana bana mama papa ndeko mwasi mobali")
_add("A1", "questions-lingala", "nini nani wapi boni")
_add("A1", "adjectives-after-noun", "mosusu nyonso mingi")
_add("A2", "everyday-connectors", "mpe kasi mpo boye bongo soko")
_add("A2", "degree-words", "mwa mingi")
_add("B1", "if-clauses", "soki")
_add("B1", "focus-nde", "nde")
_add("B1", "spoken-fillers", "neti se")
