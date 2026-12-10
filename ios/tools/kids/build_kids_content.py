#!/usr/bin/env python3
"""Build the bundled Okiri Kids French content pack (docs/okiri-kids-v1-build.md §1 rule 4, §2).

    python3 -I ios/tools/kids/build_kids_content.py           # write ios/OkiriKids/Resources/KidsContent-fr.json
    python3 -I ios/tools/kids/build_kids_content.py --check   # exit 1 if that file is stale or invalid

Never invents target-language text. Every French string is looked up, by exact match, in
  - ios/Okiri/Resources/FoundationContent.json (the checked Foundation content: skill items, teaching
    examples and probes), or
  - ios/tools/kids/rhymes-fr.json (verbatim Wikisource excerpts; the lines are re-derived from the raw
    wikitext here and must match).
This file only SELECTS (which items, which picture, which band). English glosses come from the same
Foundation entries. Emoji pictures are ours (not target-language text). Fox lines are English (the parent's
interface language) and written here.

Stdlib only. Output is deterministic: sorted lists, sorted keys, UTF-8, trailing newline.
"""
from __future__ import annotations

import json
import os
import re
import sys
import unicodedata

HERE = os.path.dirname(os.path.abspath(__file__))
IOS = os.path.normpath(os.path.join(HERE, "..", ".."))
FOUNDATION = os.path.join(IOS, "Okiri", "Resources", "FoundationContent.json")
RHYMES = os.path.join(HERE, "rhymes-fr.json")
OUT = os.path.join(IOS, "OkiriKids", "Resources", "KidsContent-fr.json")

PACK_VERSION = "2026-12-10.1"
BANDS = ("4-6", "7-9", "10-12")
FOUNDATION_SOURCE = {"title": "Okiri Foundation content (checked)", "licence": "Okiri", "url": None,
                     "credit": None}

# --------------------------------------------------------------------------------------------------
# Words: (Foundation skill, exact `fr`, category, minBand, picture).
# The entry is found in that skill's items first, then its teaching examples/contrasts, then its probes.
# Category is the vocabulary skill's theme; words borrowed from grammar/pronunciation skills get the
# theme they belong to (animals, transport, ...). Pictures must be unique across the pack.
# --------------------------------------------------------------------------------------------------
WORDS = [
    # colors-vocab
    ("colors-vocab", "rouge", "colors", "4-6", "🔴"),
    ("colors-vocab", "bleu", "colors", "4-6", "🔵"),
    ("colors-vocab", "vert", "colors", "4-6", "🟢"),
    ("colors-vocab", "jaune", "colors", "4-6", "🟡"),
    ("colors-vocab", "noir", "colors", "4-6", "⚫"),
    ("colors-vocab", "blanc", "colors", "4-6", "⚪"),
    ("colors-vocab", "gris", "colors", "7-9", "🩶"),
    ("colors-vocab", "orange", "colors", "4-6", "🟠"),
    ("colors-vocab", "rose", "colors", "4-6", "🩷"),
    ("colors-vocab", "marron", "colors", "4-6", "🟤"),
    ("colors-vocab", "violet", "colors", "4-6", "🟣"),
    ("colors-vocab", "bleu clair", "colors", "7-9", "🩵"),
    # numbers-time
    ("numbers-time", "deux", "numbers", "4-6", "2️⃣"),
    ("numbers-time", "trois", "numbers", "4-6", "3️⃣"),
    ("numbers-time", "cinq", "numbers", "4-6", "5️⃣"),
    ("numbers-time", "dix", "numbers", "4-6", "🔟"),
    ("numbers-time", "cent", "numbers", "10-12", "💯"),
    ("numbers-time", "midi", "numbers", "7-9", "🕛"),
    # body-vocab
    ("body-vocab", "la main", "body", "4-6", "✋"),
    ("body-vocab", "le bras", "body", "4-6", "💪"),
    ("body-vocab", "la jambe", "body", "4-6", "🦵"),
    ("body-vocab", "le pied", "body", "4-6", "🦶"),
    ("body-vocab", "les yeux", "body", "4-6", "👀"),
    ("body-vocab", "la bouche", "body", "4-6", "👄"),
    ("body-vocab", "le nez", "body", "4-6", "👃"),
    ("body-vocab", "le cœur", "body", "7-9", "❤️"),
    ("describing-people", "la barbe", "body", "7-9", "🧔"),
    # family-vocab
    ("family-vocab", "la mère", "family", "4-6", "👩"),
    ("family-vocab", "le père", "family", "4-6", "👨"),
    ("family-vocab", "le frère", "family", "4-6", "👦"),
    ("family-vocab", "la sœur", "family", "4-6", "👧"),
    ("family-vocab", "la famille", "family", "4-6", "👨‍👩‍👧‍👦"),
    ("family-vocab", "l'enfant", "family", "7-9", "🧒"),
    ("family-vocab", "les grands-parents", "family", "7-9", "👴👵"),
    ("accent-marks", "le bébé", "family", "4-6", "👶"),
    # food-drink-vocab (+ food words from other skills)
    ("food-drink-vocab", "le lait", "food", "4-6", "🥛"),
    ("food-drink-vocab", "le fromage", "food", "4-6", "🧀"),
    ("food-drink-vocab", "la pomme", "food", "4-6", "🍎"),
    ("food-drink-vocab", "le pain", "food", "4-6", "🍞"),
    ("food-drink-vocab", "le poisson", "food", "4-6", "🐟"),
    ("food-drink-vocab", "la viande", "food", "7-9", "🥩"),
    ("food-drink-vocab", "les légumes", "food", "7-9", "🥕🥦"),
    ("food-drink-vocab", "le repas", "food", "7-9", "🍽️"),
    ("food-drink-vocab", "le thé", "food", "7-9", "🍵"),
    ("everyday-vocab", "l'eau", "food", "4-6", "💧"),
    ("guttural-r", "le riz", "food", "4-6", "🍚"),
    ("rhythm-and-stress", "la banane", "food", "4-6", "🍌"),
    ("rhythm-and-stress", "le chocolat", "food", "4-6", "🍫"),
    ("elision", "le jus d'orange", "food", "7-9", "🧃"),
    ("partitive-articles", "de la soupe", "food", "7-9", "🍲"),
    ("plurals", "des gâteaux", "food", "7-9", "🍰"),
    ("liaison", "les haricots", "food", "7-9", "🫘"),
    # home-vocab (+ things at home)
    ("home-vocab", "le lit", "home", "4-6", "🛏️"),
    ("home-vocab", "la salle de bains", "home", "7-9", "🛁"),
    ("home-vocab", "le salon", "home", "7-9", "🛋️"),
    ("home-vocab", "la porte", "home", "4-6", "🚪"),
    ("home-vocab", "la fenêtre", "home", "4-6", "🪟"),
    ("home-vocab", "la chaise", "home", "4-6", "🪑"),
    ("home-vocab", "la maison", "home", "4-6", "🏠"),
    ("home-vocab", "les toilettes", "home", "7-9", "🚽"),
    ("home-vocab", "l'appartement", "home", "10-12", "🏢"),
    ("accent-marks", "la clé", "home", "4-6", "🔑"),
    ("daily-routine-vocab", "le réveil", "home", "7-9", "⏰"),
    ("everyday-vocab", "le téléphone", "home", "7-9", "☎️"),
    ("technology-internet-vocab", "l'ordinateur", "home", "10-12", "💻"),
    ("silent-final-consonants", "le sac", "home", "7-9", "👜"),
    # clothing-vocab
    ("clothing-vocab", "le pantalon", "clothes", "4-6", "👖"),
    ("clothing-vocab", "la chemise", "clothes", "7-9", "👔"),
    ("clothing-vocab", "la robe", "clothes", "4-6", "👗"),
    ("clothing-vocab", "les chaussures", "clothes", "4-6", "👟"),
    ("clothing-vocab", "le manteau", "clothes", "4-6", "🧥"),
    ("clothing-vocab", "le chapeau", "clothes", "4-6", "👒"),
    ("clothing-vocab", "les chaussettes", "clothes", "4-6", "🧦"),
    ("clothing-vocab", "le tee-shirt", "clothes", "4-6", "👕"),
    ("describing-people", "les lunettes", "clothes", "7-9", "👓"),
    # weather-vocab (+ seasons)
    ("weather-vocab", "le soleil", "weather", "4-6", "☀️"),
    ("weather-vocab", "le vent", "weather", "7-9", "🌬️"),
    ("weather-vocab", "la pluie", "weather", "4-6", "🌧️"),
    ("weather-vocab", "le nuage", "weather", "4-6", "☁️"),
    ("weather-vocab", "il neige", "weather", "7-9", "🌨️"),
    ("weather-vocab", "il fait froid", "weather", "7-9", "🥶"),
    ("weather-vocab", "il fait chaud", "weather", "7-9", "🥵"),
    ("days-months-seasons", "le printemps", "weather", "7-9", "🌷"),
    ("days-months-seasons", "l'automne", "weather", "7-9", "🍂"),
    ("days-months-seasons", "l'hiver", "weather", "7-9", "⛄"),
    # places and nature
    ("guttural-r", "la mer", "places", "4-6", "🌊"),
    ("accent-marks", "la forêt", "places", "4-6", "🌲"),
    ("noun-gender", "la plage", "places", "4-6", "🏖️"),
    ("places-town-vocab", "l'école", "places", "4-6", "🏫"),
    ("nasal-vowels", "le pont", "places", "7-9", "🌉"),
    ("places-town-vocab", "le parc", "places", "7-9", "🏞️"),
    ("places-town-vocab", "le magasin", "places", "7-9", "🏪"),
    ("places-town-vocab", "la gare", "places", "7-9", "🚉"),
    ("leisure-sports-vocab", "la piscine", "places", "7-9", "🏊"),
    ("everyday-vocab", "la ville", "places", "7-9", "🏙️"),
    ("nasal-vowels", "le monde", "places", "7-9", "🌍"),
    # transport
    ("definite-articles", "le train", "transport", "4-6", "🚆"),
    ("definite-articles", "l'avion", "transport", "4-6", "✈️"),
    ("sound-spelling-patterns", "le bateau", "transport", "4-6", "⛵"),
    ("indefinite-articles", "une voiture", "transport", "4-6", "🚗"),
    ("indefinite-articles", "un vélo", "transport", "4-6", "🚲"),
    ("plurals", "des bus", "transport", "4-6", "🚌"),
    ("travel-transport-vocab", "le métro", "transport", "7-9", "🚇"),
    ("travel-transport-vocab", "la valise", "transport", "7-9", "🧳"),
    ("vowel-contrasts", "la roue", "transport", "7-9", "🛞"),
    # animals
    ("indefinite-articles", "un chien", "animals", "4-6", "🐶"),
    ("plurals", "des chats", "animals", "4-6", "🐱"),
    ("e-muet", "le cheval", "animals", "4-6", "🐴"),
    ("colors-vocab", "un chat noir", "animals", "7-9", "🐈‍⬛"),
    ("plurals", "des animaux", "animals", "7-9", "🐾"),
    # things, school and fun
    ("indefinite-articles", "des fleurs", "things", "4-6", "🌸"),
    ("nasal-vowels", "la chanson", "things", "7-9", "🎵"),
    ("vowel-contrasts", "la fête", "things", "7-9", "🎉"),
    ("rhythm-and-stress", "l'anniversaire", "things", "7-9", "🎂"),
    ("jobs-vocab", "le professeur", "things", "7-9", "🧑‍🏫"),
    ("nasal-vowels", "le matin", "things", "7-9", "🌅"),
    ("sound-spelling-patterns", "le soir", "things", "7-9", "🌆"),
    ("indefinite-articles", "une idée", "things", "10-12", "💡"),
    ("leisure-sports-vocab", "les jeux vidéo", "things", "10-12", "🎮"),
    ("leisure-sports-vocab", "le match", "things", "10-12", "⚽"),
    ("leisure-sports-vocab", "la lecture", "things", "10-12", "📚"),
    ("e-muet", "les devoirs", "things", "10-12", "📝"),
    ("vowel-contrasts", "l'élève", "things", "10-12", "🧑‍🎓"),
    # actions (common-verbs and friends)
    ("common-verbs", "manger", "actions", "4-6", "🍴"),
    ("common-verbs", "boire", "actions", "4-6", "🥤"),
    ("leisure-sports-vocab", "courir", "actions", "4-6", "🏃"),
    ("common-verbs", "lire", "actions", "7-9", "📖"),
    ("common-verbs", "voir", "actions", "7-9", "👁️"),
    ("imperative", "Écoute !", "actions", "7-9", "👂"),
    ("leisure-sports-vocab", "gagner", "actions", "7-9", "🏆"),
    ("daily-routine-vocab", "s'endormir", "actions", "7-9", "😴"),
    ("daily-routine-vocab", "se doucher", "actions", "7-9", "🚿"),
    ("leisure-sports-vocab", "se promener", "actions", "10-12", "🚶"),
    # feelings-vocab (+ avoir expressions, describing-people)
    ("feelings-vocab", "content", "feelings", "4-6", "😊"),
    ("feelings-vocab", "triste", "feelings", "4-6", "😢"),
    ("feelings-vocab", "surpris", "feelings", "7-9", "😮"),
    ("feelings-vocab", "énervé", "feelings", "7-9", "😠"),
    ("feelings-vocab", "inquiet", "feelings", "10-12", "😟"),
    ("avoir-expressions", "avoir faim", "feelings", "7-9", "😋"),
    ("describing-people", "drôle", "feelings", "7-9", "😂"),
    # describing
    ("common-adjectives", "bon", "describing", "7-9", "👍"),
    ("common-adjectives", "mauvais", "describing", "7-9", "👎"),
    # greetings
    ("greetings-politeness", "bonjour", "greetings", "4-6", "👋"),
    ("greetings-politeness", "merci", "greetings", "4-6", "🙏"),
    # directions
    ("directions-vocab", "à gauche", "directions", "7-9", "⬅️"),
    ("directions-vocab", "à droite", "directions", "7-9", "➡️"),
    ("directions-vocab", "tout droit", "directions", "7-9", "⬆️"),
]

# --------------------------------------------------------------------------------------------------
# Sentences: (Foundation skill, exact sentence). Looked up as an item/probe `ex` (gloss `exEn`) or a
# teaching example / probe `fr` (gloss `en`). minBand: up to 5 words → 7-9, 6-7 words → 10-12.
# --------------------------------------------------------------------------------------------------
SENTENCES = [
    ("colors-vocab", "Je mange une pomme rouge."),
    ("colors-vocab", "Le ciel est bleu aujourd'hui."),
    ("colors-vocab", "La pomme est verte."),
    ("colors-vocab", "Le soleil est jaune."),
    ("colors-vocab", "Il a un chat noir."),
    ("colors-vocab", "La neige est blanche."),
    ("colors-vocab", "C'est une fleur rose."),
    ("colors-vocab", "Elle porte une robe rouge."),
    ("everyday-vocab", "Je bois de l'eau."),
    ("family-vocab", "J'ai un frère."),
    ("family-vocab", "Ma mère est gentille."),
    ("family-vocab", "J'aime ma famille."),
    ("food-drink-vocab", "J'adore le fromage."),
    ("food-drink-vocab", "Je mange une pomme."),
    ("food-drink-vocab", "Mange tes légumes !"),
    ("food-drink-vocab", "Le repas est prêt."),
    ("food-drink-vocab", "Le fromage est sur la table."),
    ("food-drink-vocab", "Elle boit du lait."),
    ("home-vocab", "Ferme la porte."),
    ("home-vocab", "Regarde par la fenêtre."),
    ("home-vocab", "Ma maison est grande."),
    ("home-vocab", "Je vais au lit."),
    ("home-vocab", "Le chat dort dans la chambre."),
    ("home-vocab", "Le lit est dans la chambre."),
    ("body-vocab", "Lave-toi les mains."),
    ("body-vocab", "Ouvre la bouche."),
    ("body-vocab", "Elle a les yeux bleus."),
    ("clothing-vocab", "Il porte un tee-shirt bleu."),
    ("clothing-vocab", "Mon manteau est chaud."),
    ("clothing-vocab", "Je mets des chaussettes rouges."),
    ("weather-vocab", "Regarde, il neige !"),
    ("weather-vocab", "Il y a un gros nuage gris."),
    ("weather-vocab", "Il y a du soleil ce matin."),
    ("clothing-vocab", "Il pleut, mets ton manteau."),
    ("common-verbs", "Je veux voir la mer."),
    ("places-town-vocab", "Les enfants jouent au parc."),
    ("days-months-seasons", "Au printemps, les fleurs poussent."),
    ("days-months-seasons", "En automne, les feuilles tombent."),
    ("feelings-vocab", "Je suis fier de toi !"),
]

# --------------------------------------------------------------------------------------------------
# Fox lines: English, scripted, short (pre-readers hear them). Warm; never guilt, never selling,
# never a score, never "one more".
# --------------------------------------------------------------------------------------------------
FOX_LINES = {
    "hello.1": "Hello, friend! Ready for today's adventure?",
    "intro.listenAndTap": "Listen to the word, then tap its picture!",
    "intro.memoryMatch": "Let's find the pairs. Flip two cards!",
    "intro.singAlong": "Time to sing! Sing along with me.",
    "intro.teachTheFox": "Oh no, I forgot a word! Can you teach me?",
    "intro.sentenceBlocks": "Let's build a sentence, one block at a time.",
    "intro.listenAndRepeat": "Listen to me, then you say it too!",
    "intro.homeHunt": "Let's go on a hunt around your home!",
    "intro.story": "Get cosy. Here comes a story.",
    "intro.colouring": "Let's colour a picture! Pick a colour, then tap a part.",
    "intro.simonSays": "Let's play Simon says! Listen, then show me with your body.",
    "simon.says": "Simon says…",
    "simon.which": "Which one did you touch?",
    "simon.giggle": "Hee hee! So wiggly! Here comes the next one.",
    "colouring.done": "What a beautiful picture! You made it.",
    "praise.1": "Great try! Listen again…",
    "praise.2": "You did it!",
    "praise.3": "Nice listening!",
    "praise.4": "Ooh, good one!",
    "praise.5": "Great try! Let's hear it once more.",
    "praise.6": "Thank you for teaching me!",
    "praise.7": "You found it! Well done.",
    "stretch.1": "Time for a stretch! Reach up high like a tree.",
    "stretch.2": "Let's wiggle and take a big, slow breath.",
    "sleep.done": "All done for today! See you tomorrow.",
    "sleep.limit": "That's our playtime for today. Time to rest. See you soon.",
    # Learn-together turns (spec §5.7): the child always goes first.
    "turn.child": "Your turn!",
    "turn.grownUp": "Grown-up's turn!",
    # Guided talk (spec §3.1): a fixed script. The fox asks, the child taps a picture (or says the word).
    "intro.guidedTalk": "Let's have a little chat! I'll ask, you point.",
    "talk.q.1": "Which one do you like best?",
    "talk.q.2": "Which one would you take on a walk?",
    "talk.q.3": "Which one would you show a friend?",
    "talk.q.4": "Which one would you like to see tomorrow?",
    "talk.chose": "Ooh, you chose…",
    "talk.sayIt": "Can you say it with me?",
    "talk.tapIt": "Now tap it when I say it!",
    "talk.bye": "What a lovely chat! Thank you.",
}
FOX_MAX_WORDS = 12

# --------------------------------------------------------------------------------------------------
# Simon says commands (optional in the pack; Simon says falls back to body words without them).
# Filled by a content session ONLY with text found verbatim in checked content, e.g.
#   {"id": "fr.command.touche-ton-nez", "target": "Touche ton nez.", "english": "Touch your nose.",
#    "minBand": "4-6", "words": ["fr.body.nez"], "audio": None, "source": dict(FOUNDATION_SOURCE)}
# Never write target-language text here from memory.
# --------------------------------------------------------------------------------------------------
COMMANDS: list[dict] = []
COMMAND_BANDS = ("4-6", "7-9")   # Simon says is for 4-6 and 7-9 only

# --------------------------------------------------------------------------------------------------
# Kid-suitability: whole-word denylists. Any hit fails the build.
# --------------------------------------------------------------------------------------------------
DENY_EN = {
    "beer", "wine", "alcohol", "drunk", "drink alcohol", "vodka", "whisky", "cigarette", "smoke",
    "kill", "killed", "die", "died", "dead", "death", "murder", "gun", "guns", "weapon", "knife", "blood",
    "war", "money", "euro", "euros", "cash", "price", "prices", "pay", "expensive", "bank", "cost", "costs",
    "pain", "hurt", "hurts", "ache", "headache", "sick", "ill", "illness", "hospital", "doctor", "medicine",
    "fever", "flu", "broken", "kiss", "kissing", "boyfriend", "girlfriend", "husband", "wife", "sexy", "date",
    "work", "job", "boss", "news",
    # fear (the kids suitability judge, backend/supabase/functions/_shared/kids_suitability.ts, flags these too)
    "afraid", "scared", "scary", "fear", "monster", "ghost", "nightmare",
}
DENY_FR = {"vin", "bière", "alcool", "argent", "euros", "mal", "malade", "hôpital", "médecin", "mort",
           "tuer", "fusil", "bisou", "travail", "prix", "coûte", "peur", "monstre", "fantôme"}

# Leading articles stripped to get the bare word the speech matcher also accepts.
ARTICLE = re.compile(r"^(le |la |les |l'|un |une |des |du |de la |de l')", re.IGNORECASE)


def slug(text: str) -> str:
    t = text.replace("œ", "oe").replace("Œ", "OE").replace("æ", "ae")
    t = unicodedata.normalize("NFKD", t).encode("ascii", "ignore").decode("ascii").lower()
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def bare(fr: str) -> str:
    return ARTICLE.sub("", fr, count=1).strip()


def tokens(text: str) -> list[str]:
    return re.findall(r"[a-zà-ÿœæ'’-]+", text.lower())


def denied(text: str, deny: set[str]) -> list[str]:
    low = text.lower().replace("’", "'")
    hits = []
    for d in deny:
        if re.search(r"(?<![a-zà-ÿœ])" + re.escape(d) + r"(?![a-zà-ÿœ])", low):
            hits.append(d)
    return sorted(hits)


# ---------------------------------------------------------------- Foundation lookup

def clean_en(en: str) -> str:
    """Drop a trailing grammatical-gender marker from a gloss ("the beach (f)" -> "the beach")."""
    return re.sub(r"\s*\((m|f)\)$", "", en)


def load_foundation() -> dict[str, dict]:
    with open(FOUNDATION, encoding="utf-8") as f:
        return {s["id"]: s for s in json.load(f)["skills"]}


def find_word(skills: dict, skill_id: str, fr: str) -> tuple[str, list[str]]:
    """Return (english, extra accepted forms) for an exact `fr` in the skill."""
    s = skills.get(skill_id)
    if s is None:
        raise SystemExit(f"unknown Foundation skill {skill_id}")
    for it in s["items"]:
        if it["fr"] == fr:
            # `blank` is the gap in the item's example sentence: keep it only when it is a real word
            # form (a 1-2 letter blank such as "as" in "Tu as faim ?" is not a way to say the word).
            blank = it.get("blank") or ""
            extra = ([blank] if len(blank) >= 3 or blank in it["fr"] else []) + list(it.get("alts") or [])
            return clean_en(it["en"]), [x for x in extra if x]
    t = s.get("teaching", {})
    for e in t.get("examples", []) + t.get("contrast", []) + s.get("probes", []):
        if e["fr"] == fr:
            return clean_en(e["en"]), []
    raise SystemExit(f"word '{fr}' not found in Foundation skill {skill_id}")


def find_sentence(skills: dict, skill_id: str, fr: str) -> str:
    s = skills.get(skill_id)
    if s is None:
        raise SystemExit(f"unknown Foundation skill {skill_id}")
    for e in s["items"] + s.get("probes", []):
        if e.get("ex") == fr and e.get("exEn"):
            return e["exEn"]
    t = s.get("teaching", {})
    for e in t.get("examples", []) + t.get("contrast", []) + s.get("probes", []):
        if e["fr"] == fr and not e["en"].startswith("("):
            return e["en"]
    raise SystemExit(f"sentence '{fr}' not found in Foundation skill {skill_id}")


def split_blocks(sentence: str) -> list[str]:
    """Words in order; a free-standing punctuation mark (French spacing: ' !', ' ?') joins the last block."""
    blocks: list[str] = []
    for tok in sentence.split(" "):
        if blocks and re.fullmatch(r"[!?;:…]+", tok):
            blocks[-1] = blocks[-1] + " " + tok
        else:
            blocks.append(tok)
    return blocks


# ---------------------------------------------------------------- rhymes

MARKUP = re.compile(r'\\markup \{ \\concat \{ "([^"]*)" \{[^{}]*\}\s*([^{}]*)\}\}')


def derive_lines(raw: dict) -> list[str]:
    mode, text = raw["derive"], raw["text"]
    out = []
    for line in text.split("\n"):
        if mode == "poem":
            line = re.sub(r"\{\{em\|[\d.]+\}\}", "", line)
        elif mode in ("lilypond-keep-hyphen", "lilypond-drop-hyphen"):
            line = MARKUP.sub(lambda m: m.group(1) + m.group(2), line)
            line = line.replace(" -- ", "")
            line = line.replace("- ", "-" if mode == "lilypond-keep-hyphen" else "")
            line = line.replace("_", " ")
        else:
            raise SystemExit(f"unknown derive mode {mode}")
        line = line.strip()
        if line:
            out.append(line)
    return out


def norm_words(text: str) -> str:
    return " " + " ".join(tokens(text.replace("’", "'"))) + " "


def build_rhymes(words: list[dict]) -> tuple[list[dict], list[str]]:
    errs: list[str] = []
    with open(RHYMES, encoding="utf-8") as f:
        data = json.load(f)
    rhymes = []
    for r in data["rhymes"]:
        derived = derive_lines(r["raw"])
        if derived != r["lines"]:
            errs.append(f"rhyme {r['id']}: lines differ from the raw Wikisource text: {derived!r}")
        if "crossCheck" in r and derive_lines(r["crossCheck"]) != r["lines"]:
            errs.append(f"rhyme {r['id']}: lines differ from the cross-check text")
        full = norm_words(" ".join(r["lines"]))
        keys = []
        for w in words:
            forms = {w["target"], bare(w["target"])}
            if any(f" {' '.join(tokens(x.replace('’', chr(39))))} " in full for x in forms if tokens(x)):
                keys.append(w["id"])
        rhymes.append({
            "id": r["id"],
            "title": r["title"],
            "kind": r["kind"],
            "lines": [{"text": t, "english": None, "start": None, "end": None} for t in r["lines"]],
            "audio": None,
            "minBand": r["minBand"],
            "keyWords": sorted(keys),
            "source": {k: r["source"].get(k) for k in ("title", "url", "licence", "credit")},
        })
    return rhymes, errs


# ---------------------------------------------------------------- build + validate

def build() -> tuple[dict, list[str]]:
    skills = load_foundation()
    errs: list[str] = []
    words = []
    for skill_id, fr, cat, band, pic in WORDS:
        en, extra = find_word(skills, skill_id, fr)
        accepted = []
        for a in extra + [bare(fr)]:
            if a and a.lower() != fr.lower() and a.lower() not in {x.lower() for x in accepted}:
                accepted.append(a)
        words.append({
            "id": f"fr.{cat}.{slug(bare(fr))}",
            "target": fr,
            "english": en,
            "picture": pic,
            "category": cat,
            "minBand": band,
            "audio": None,
            "accepted": accepted,
            "source": dict(FOUNDATION_SOURCE),
        })
    sentences = []
    for skill_id, fr in SENTENCES:
        en = find_sentence(skills, skill_id, fr)
        blocks = split_blocks(fr)
        n = len([b for b in fr.split(" ") if not re.fullmatch(r"[!?;:…]+", b)])
        sentences.append({
            "id": f"fr.sentence.{slug(fr)}",
            "target": fr,
            "english": en,
            "blocks": blocks,
            "minBand": "7-9" if n <= 5 else "10-12",
            "audio": None,
            "source": dict(FOUNDATION_SOURCE),
            "_n": n,
        })
    rhymes, rerrs = build_rhymes(words)
    errs += rerrs
    fox = [{"id": k, "text": v, "audio": None} for k, v in FOX_LINES.items()]
    commands = [dict(c) for c in COMMANDS]

    # ---- validation
    ids = [x["id"] for x in words + sentences + rhymes + commands] + [x["id"] for x in fox]
    dup = sorted({i for i in ids if ids.count(i) > 1})
    if dup:
        errs.append(f"duplicate ids: {dup}")
    pics = [w["picture"] for w in words]
    dpic = sorted({p for p in pics if pics.count(p) > 1})
    if dpic:
        errs.append(f"duplicate pictures: {dpic}")
    targets = [w["target"] for w in words]
    dtar = sorted({t for t in targets if targets.count(t) > 1})
    if dtar:
        errs.append(f"duplicate word targets: {dtar}")
    for w in words:
        if not w["picture"].strip():
            errs.append(f"word {w['id']} has no picture")
        if not w["source"].get("title") or not w["source"].get("licence"):
            errs.append(f"word {w['id']} has no source")
        if w["minBand"] not in BANDS:
            errs.append(f"word {w['id']} bad band {w['minBand']}")
        for h in denied(w["english"], DENY_EN) + denied(w["target"], DENY_FR):
            errs.append(f"word {w['id']}: not kid-suitable ('{h}')")
    for s in sentences:
        if " ".join(s["blocks"]) != s["target"]:
            errs.append(f"sentence {s['id']}: blocks do not rebuild the target")
        if s.pop("_n") > 7:
            errs.append(f"sentence {s['id']}: longer than 7 words")
        for h in denied(s["english"], DENY_EN) + denied(s["target"], DENY_FR):
            errs.append(f"sentence {s['id']}: not kid-suitable ('{h}')")
    word_ids = {w["id"] for w in words}
    for r in rhymes:
        if r["kind"] not in ("song", "rhyme", "tale"):
            errs.append(f"rhyme {r['id']}: bad kind {r['kind']}")
        if r["minBand"] not in BANDS:
            errs.append(f"rhyme {r['id']}: bad band")
        for k in r["keyWords"]:
            if k not in word_ids:
                errs.append(f"rhyme {r['id']}: keyWord {k} is not a pack word")
        if not r["source"].get("url") or not r["source"].get("licence"):
            errs.append(f"rhyme {r['id']} has no source")
        for line in r["lines"]:
            if not line["text"].strip():
                errs.append(f"rhyme {r['id']}: empty line")
            for h in denied(line["text"], DENY_FR):
                errs.append(f"rhyme {r['id']}: not kid-suitable ('{h}')")
    for c in commands:
        if not (c.get("target") or "").strip() or not (c.get("english") or "").strip():
            errs.append(f"command {c.get('id')}: empty text")
        if c.get("minBand") not in COMMAND_BANDS:
            errs.append(f"command {c.get('id')}: band must be one of {COMMAND_BANDS}")
        if not (c.get("source") or {}).get("title") or not (c.get("source") or {}).get("licence"):
            errs.append(f"command {c.get('id')} has no source")
        for k in c.get("words", []):
            if k not in word_ids:
                errs.append(f"command {c.get('id')}: word {k} is not a pack word")
        for h in denied(c.get("english") or "", DENY_EN) + denied(c.get("target") or "", DENY_FR):
            errs.append(f"command {c.get('id')}: not kid-suitable ('{h}')")
    for f in fox:
        if not f["text"].strip() or len(f["text"].split()) > FOX_MAX_WORDS:
            errs.append(f"fox line {f['id']}: empty or over {FOX_MAX_WORDS} words")
        for h in denied(f["text"], DENY_EN | {"streak", "lose", "lost", "buy", "subscribe", "upgrade",
                                               "hurry", "one more"}):
            errs.append(f"fox line {f['id']}: not allowed ('{h}')")
    kinds = ("listenAndTap", "memoryMatch", "singAlong", "teachTheFox", "sentenceBlocks",
             "listenAndRepeat", "homeHunt", "story", "colouring", "simonSays", "guidedTalk")
    fox_ids = {f["id"] for f in fox}
    for k in kinds:
        if f"intro.{k}" not in fox_ids:
            errs.append(f"fox line intro.{k} is missing")
    for need in ("sleep.done", "sleep.limit", "praise.1", "stretch.1", "turn.child", "turn.grownUp",
                 "simon.says", "simon.which", "simon.giggle", "colouring.done",
                 "talk.q.1", "talk.q.2", "talk.q.3", "talk.q.4", "talk.chose", "talk.sayIt", "talk.tapIt", "talk.bye"):
        if need not in fox_ids:
            errs.append(f"fox line {need} is missing")

    pack = {
        "schemaVersion": 1,
        "language": "fr",
        "languageName": "French",
        "packVersion": PACK_VERSION,
        "words": sorted(words, key=lambda x: x["id"]),
        "rhymes": sorted(rhymes, key=lambda x: x["id"]),
        "sentences": sorted(sentences, key=lambda x: x["id"]),
        "foxLines": sorted(fox, key=lambda x: x["id"]),
        "commands": sorted(commands, key=lambda x: x["id"]),
    }
    return pack, errs


def render(pack: dict) -> str:
    return json.dumps(pack, ensure_ascii=False, indent=2, sort_keys=True) + "\n"


def summary(pack: dict) -> str:
    from collections import Counter
    c = Counter((w["category"], w["minBand"]) for w in pack["words"])
    cats = sorted({k[0] for k in c})
    lines = [f"words {len(pack['words'])}, sentences {len(pack['sentences'])}, "
             f"rhymes {len(pack['rhymes'])}, fox lines {len(pack['foxLines'])}, "
             f"commands {len(pack['commands'])}"]
    for cat in cats:
        lines.append(f"  {cat:11s} " + "  ".join(f"{b}:{c[(cat, b)]}" for b in BANDS))
    sb = Counter(s["minBand"] for s in pack["sentences"])
    lines.append("  sentences   " + "  ".join(f"{b}:{sb[b]}" for b in BANDS))
    return "\n".join(lines)


def main(argv: list[str]) -> int:
    check = "--check" in argv
    pack, errs = build()
    if errs:
        for e in errs:
            print("ERROR", e, file=sys.stderr)
        return 1
    text = render(pack)
    if check:
        try:
            with open(OUT, encoding="utf-8") as f:
                current = f.read()
        except FileNotFoundError:
            current = ""
        if current != text:
            print(f"STALE {os.path.relpath(OUT, IOS)}: run python3 -I ios/tools/kids/build_kids_content.py",
                  file=sys.stderr)
            return 1
        print("ok " + summary(pack))
        return 0
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w", encoding="utf-8") as f:
        f.write(text)
    print(f"wrote {os.path.relpath(OUT, IOS)}\n" + summary(pack))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
