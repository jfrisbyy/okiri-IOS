"""Validation for target-pack schema 1. Paths in errors use JSONPath notation."""

import hashlib
import json
import re
from pathlib import Path


class PackError(Exception):
    def __init__(self, code, path, message):
        self.details = {"code": code, "path": path, "message": message}
        super().__init__(message)


def fail(code, path, message):
    raise PackError(code, path, message)


def read_json(path):
    def unique_keys(pairs):
        result = {}
        for key, value in pairs:
            if key in result:
                raise ValueError(f"duplicate JSON key {key!r}")
            result[key] = value
        return result

    try:
        return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique_keys)
    except (OSError, ValueError) as error:
        fail("INVALID_JSON", "$", str(error))


def record(value, path, fields, optional=""):
    if not isinstance(value, dict):
        fail("INVALID_FIELD", path, "expected an object")
    for key in fields.split():
        if key not in value:
            fail("INVALID_FIELD", f"{path}.{key}", "required field")
    for key in sorted(value.keys() - set(fields.split()) - set(optional.split())):
        fail("INVALID_FIELD", f"{path}[{json.dumps(key)}]", "unknown field")
    return value


def text(value, path, pattern=r"[^\x00]+"):
    if not isinstance(value, str) or not value.strip() or not re.fullmatch(pattern, value):
        fail("INVALID_FIELD", path, "invalid string")
    return value


def integer(value, path, minimum=1, maximum=2**31 - 1):
    if type(value) is not int or not minimum <= value <= maximum:
        fail("INVALID_FIELD", path, f"expected an integer in {minimum}…{maximum}")
    return value


def boolean(value, path):
    if type(value) is not bool:
        fail("INVALID_FIELD", path, "expected a boolean")


def choice(value, path, allowed):
    if value not in allowed:
        fail("INVALID_FIELD", path, f"expected one of {', '.join(allowed)}")


def array(value, path):
    if not isinstance(value, list):
        fail("INVALID_FIELD", path, "expected an array")
    return value


LANGUAGE = r"[a-z]{2,3}"
ID = r"[a-z0-9][a-z0-9_-]{0,63}"
SHA256 = r"[a-f0-9]{64}"
CEFR = ("A1", "A2", "B1", "B2", "C1", "C2")
TABLES = {
    "assets": "id path sha256 mediaType",
    "sources": "id origin rights",
    "items": "id revision sourceId assetIds topicHandles conceptIds readiness",
    "cues": "id itemId assetId startMs endMs",
    "senses": "id cueId conceptId",
    "concepts": "id level category name description prerequisiteIds",
    "probes": "id conceptId promptId answer options",
    "prompts": "id conceptId text",
    "speakingRoutes": "id provider originId promptId",
}
OPTIONAL = {
    "sources": "seriesId",
    "items": "review",
    "concepts": "review items teaching",
    "probes": "review example exampleTranslation",
    "prompts": "review ask",
}
REFS = {
    "probeIds": "probes",
    "conceptIds": "concepts",
    "sourceIds": "sources",
    "cueIds": "cues",
    "senseIds": "senses",
    "starterItemIds": "items",
    "speakingRouteIds": "speakingRoutes",
}
PROFILE_CAPABILITIES = (
    "lexicon", "conceptMap", "packs", "starterSet", "outletCatalogue", "speakingPrompts",
    "speechRecognition", "speechSynthesis",
)
PROFILE_SURFACES = (
    "placement", "content", "feed", "sourceSelection", "segmentation", "readings",
    "imeTiles", "grading", "tracing", "layout", "review", "speak",
)


def validate_admission(target):
    path = "$.target.admission"
    admission = record(target["admission"], path, "capabilities surfaces", "analyzerID")
    if "analyzerID" in admission:
        text(admission["analyzerID"], f"{path}.analyzerID", ID)
    declared = array(admission["capabilities"], f"{path}.capabilities")
    for index, capability in enumerate(declared):
        choice(capability, f"{path}.capabilities[{index}]", PROFILE_CAPABILITIES)
        if capability in declared[:index]:
            fail("DUPLICATE_REFERENCE", f"{path}.capabilities[{index}]", "capability already declared")

    surfaces = record(admission["surfaces"], f"{path}.surfaces", "", " ".join(PROFILE_SURFACES))
    for name, observation in surfaces.items():
        observation_path = f"{path}.surfaces.{name}"
        record(observation, observation_path, "status reason evidence")
        choice(observation["status"], f"{observation_path}.status", ("ready", "limited", "blocked", "unverified"))
        text(observation["reason"], f"{observation_path}.reason")
        text(observation["evidence"], f"{observation_path}.evidence")

    supported = {
        "placement": target["capabilities"]["placement"],
        "content": bool(target["refs"]["starterItemIds"]),
        "feed": target["capabilities"]["feed"] and {"lexicon", "starterSet", "outletCatalogue"}.issubset(declared),
        "sourceSelection": bool(target["refs"]["cueIds"]),
        "segmentation": "analyzerID" in admission,
        "speak": target["capabilities"]["speaking"],
    }
    for name, available in supported.items():
        if not available and surfaces.get(name, {}).get("status") == "ready":
            fail("UNSUPPORTED_CAPABILITY", f"{path}.surfaces.{name}.status", "ready evidence requires the matching pack data")
    supported_capabilities = {
        "lexicon": target["registration"]["lexiconVersion"] is not None,
        "conceptMap": bool(target["refs"]["conceptIds"]),
        "starterSet": target["capabilities"]["lessonStarter"],
        "speakingPrompts": target["capabilities"]["speaking"],
    }
    for index, capability in enumerate(declared):
        if not supported_capabilities.get(capability, True):
            fail("UNSUPPORTED_CAPABILITY", f"{path}.capabilities[{index}]", "capability requires the matching pack data")


def validate_target(target):
    path = "$.target"
    record(target, path, "code variety locale direction registration capabilities refs", "admission")
    code = text(target["code"], f"{path}.code", LANGUAGE)
    text(target["variety"], f"{path}.variety", ID)
    text(
        target["locale"], f"{path}.locale",
        rf"{code}(?:-[A-Z][a-z]{{3}})?(?:-(?:[A-Z]{{2}}|[0-9]{{3}}))?",
    )
    choice(target["direction"], f"{path}.direction", ("ltr", "rtl"))

    path = "$.target.registration"
    registration = record(
        target["registration"], path,
        "displayName regionCode relevanceLanguage chartCategoryIds textSearchConfig tokenizerId bandEdges lexiconVersion",
    )
    text(registration["displayName"], f"{path}.displayName")
    text(registration["regionCode"], f"{path}.regionCode", r"[A-Z]{2}")
    text(registration["relevanceLanguage"], f"{path}.relevanceLanguage", LANGUAGE)
    text(registration["textSearchConfig"], f"{path}.textSearchConfig", r"(?:[a-z_]+\.)?[a-z_]+")
    text(registration["tokenizerId"], f"{path}.tokenizerId", ID)
    for index, category in enumerate(array(registration["chartCategoryIds"], f"{path}.chartCategoryIds")):
        if category is not None:
            text(category, f"{path}.chartCategoryIds[{index}]", r"[0-9]+")
    last_edge = 0
    edges = array(registration["bandEdges"], f"{path}.bandEdges")
    if not 1 <= len(edges) <= 7:
        fail("INVALID_FIELD", f"{path}.bandEdges", "expected one to seven band edges")
    for index, edge in enumerate(edges):
        last_edge = integer(edge, f"{path}.bandEdges[{index}]", last_edge + 1)
    if registration["lexiconVersion"] is not None:
        integer(registration["lexiconVersion"], f"{path}.lexiconVersion", maximum=9999)

    path = "$.target.capabilities"
    capabilities = record(target["capabilities"], path, "feed lessonStarter placement speaking")
    for name, enabled in capabilities.items():
        boolean(enabled, f"{path}.{name}")
    record(target["refs"], "$.target.refs", " ".join(REFS))


def index_tables(manifest):
    tables = {}
    for name, fields in TABLES.items():
        tables[name] = index = {}
        for number, row in enumerate(array(manifest[name], f"$.{name}")):
            path = f"$.{name}[{number}]"
            record(row, path, fields, OPTIONAL.get(name, ""))
            identifier = text(row["id"], f"{path}.id", ID)
            if identifier in index:
                fail("DUPLICATE_ID", f"{path}.id", f"{identifier!r} already appears in {name}")
            index[identifier] = (row, path)
    return tables


def reference(value, path, table, tables):
    identifier = text(value, path, ID)
    if identifier not in tables[table]:
        fail("BROKEN_REFERENCE", path, f"no {table} entry {identifier!r} in this target pack")
    return tables[table][identifier][0]


def references(values, path, table, tables):
    rows = []
    seen = set()
    for index, value in enumerate(array(values, path)):
        item_path = f"{path}[{index}]"
        row = reference(value, item_path, table, tables)
        if value in seen:
            fail("DUPLICATE_REFERENCE", item_path, f"{value!r} already referenced in this list")
        seen.add(value)
        rows.append(row)
    return rows


def read_assets(tables, root):
    assets = {}
    for row, path in tables["assets"].values():
        media_path = text(row["path"], f"{path}.path", r"[a-zA-Z0-9_./-]+")
        if any(part in ("", ".", "..") for part in media_path.split("/")):
            fail("INVALID_FIELD", f"{path}.path", "expected a relative pack path")
        file_path = root / media_path
        sha = text(row["sha256"], f"{path}.sha256", SHA256)
        text(row["mediaType"], f"{path}.mediaType", r"[a-z0-9-]+/[a-z0-9+.-]+")
        try:
            if not file_path.resolve().is_relative_to(root) or not file_path.is_file():
                raise OSError("expected a file inside the pack")
            payload = file_path.read_bytes()
        except (OSError, RuntimeError) as error:
            fail("MISSING_ASSET", f"{path}.path", str(error))
        if hashlib.sha256(payload).hexdigest() != sha:
            fail("CHECKSUM_MISMATCH", f"{path}.sha256", f"asset {media_path!r} failed SHA-256 verification")
        if not payload:
            fail("INVALID_FIELD", f"{path}.path", "expected a non-empty asset")
        assets[sha] = payload
    return assets


def check_review(review, path, status):
    if not isinstance(review, dict):
        fail("MISSING_REVIEW", path, f"{status} revision requires review evidence")
    for field in ("status", "reviewerId", "evidence"):
        if not isinstance(review.get(field), str) or not review[field].strip():
            fail("MISSING_REVIEW", f"{path}.{field}", f"{status} revision requires review evidence")
    record(review, path, "status reviewerId evidence")
    if review["status"] != status:
        fail("MISSING_REVIEW", f"{path}.status", f"expected {status} review")
    text(review["reviewerId"], f"{path}.reviewerId", ID)
    text(review["evidence"], f"{path}.evidence")


def check_items(tables):
    origins = set()
    for row, path in tables["sources"].values():
        origin = record(row["origin"], f"{path}.origin", "provider id")
        text(origin["provider"], f"{path}.origin.provider", ID)
        text(origin["id"], f"{path}.origin.id")
        identity = (origin["provider"], origin["id"])
        if identity in origins:
            fail("DUPLICATE_ORIGIN", f"{path}.origin.id", "source origin already appears in this target")
        origins.add(identity)
        if "seriesId" in row:
            text(row["seriesId"], f"{path}.seriesId", ID)
        rights = record(row["rights"], f"{path}.rights", "status licence evidence")
        choice(rights["status"], f"{path}.rights.status", ("cleared", "withdrawn"))
        text(rights["licence"], f"{path}.rights.licence")
        text(rights["evidence"], f"{path}.rights.evidence")

    for row, path in tables["items"].values():
        integer(row["revision"], f"{path}.revision")
        source = reference(row["sourceId"], f"{path}.sourceId", "sources", tables)
        assets = references(row["assetIds"], f"{path}.assetIds", "assets", tables)
        references(row["conceptIds"], f"{path}.conceptIds", "concepts", tables)
        for index, handle in enumerate(array(row["topicHandles"], f"{path}.topicHandles")):
            text(handle, f"{path}.topicHandles[{index}]", r"[a-z0-9][a-z0-9_./-]*")
        choice(row["readiness"], f"{path}.readiness", ("playable", "withdrawn"))
        status = "approved" if row["readiness"] == "playable" else "withdrawn"
        check_review(row.get("review"), f"{path}.review", status)
        if status == "approved":
            if source["rights"]["status"] != "cleared":
                fail("RIGHTS_NOT_CLEARED", f"{path}.sourceId", "playable item requires cleared source rights")
            if not any(asset["mediaType"].startswith(("audio/", "video/")) for asset in assets):
                fail("MISSING_PLAYABLE_ASSET", f"{path}.assetIds", "playable item requires an audio or video asset")
        elif assets:
            fail("INVALID_FIELD", f"{path}.assetIds", "withdrawn item must not reference assets")


def check_teaching(teaching, path, language, concept_id):
    record(teaching, path, "", "rule examples contrast commonMistake")
    for field in ("rule", "commonMistake"):
        if teaching.get(field) is not None:
            text(teaching[field], f"{path}.{field}")
    for field in ("examples", "contrast"):
        if teaching.get(field) is None:
            continue
        group_path = f"{path}.{field}"
        for index, example in enumerate(array(teaching[field], group_path)):
            example_path = f"{group_path}[{index}]"
            record(example, example_path, "fr en", "note reviewedReading")
            source = text(example["fr"], f"{example_path}.fr")
            text(example["en"], f"{example_path}.en")
            if example.get("note") is not None:
                text(example["note"], f"{example_path}.note")
            if example.get("reviewedReading") is None:
                continue
            aid_path = f"{example_path}.reviewedReading"
            aid = record(example["reviewedReading"], aid_path, "targetLanguageCode conceptId sourceText reading")
            if text(aid["targetLanguageCode"], f"{aid_path}.targetLanguageCode", LANGUAGE) != language:
                fail("BROKEN_REFERENCE", f"{aid_path}.targetLanguageCode", "reading must belong to this pack's target")
            if text(aid["conceptId"], f"{aid_path}.conceptId", ID) != concept_id:
                fail("BROKEN_REFERENCE", f"{aid_path}.conceptId", "reading must belong to the enclosing concept")
            if text(aid["sourceText"], f"{aid_path}.sourceText") != source:
                fail("INVALID_FIELD", f"{aid_path}.sourceText", "reading must preserve the exact worked example text")
            text(aid["reading"], f"{aid_path}.reading")


def check_content(tables, language):
    for row, path in tables["concepts"].values():
        choice(row["level"], f"{path}.level", CEFR)
        choice(row["category"], f"{path}.category", ("vocabulary", "grammar", "pronunciation", "phrasing", "register"))
        text(row["name"], f"{path}.name")
        text(row["description"], f"{path}.description")
        references(row["prerequisiteIds"], f"{path}.prerequisiteIds", "concepts", tables)
        check_review(row.get("review"), f"{path}.review", "approved")
        if "items" in row:
            array(row["items"], f"{path}.items")
        if row.get("teaching") is not None:
            check_teaching(row["teaching"], f"{path}.teaching", language, row["id"])
    for row, path in tables["cues"].values():
        item = reference(row["itemId"], f"{path}.itemId", "items", tables)
        asset = reference(row["assetId"], f"{path}.assetId", "assets", tables)
        if row["assetId"] not in item["assetIds"] or not asset["mediaType"].startswith(("audio/", "video/")):
            fail("BROKEN_REFERENCE", f"{path}.assetId", "cue must refer to media on its playable item")
        start = integer(row["startMs"], f"{path}.startMs", minimum=0)
        integer(row["endMs"], f"{path}.endMs", minimum=start + 1)
    for row, path in tables["senses"].values():
        cue = reference(row["cueId"], f"{path}.cueId", "cues", tables)
        reference(row["conceptId"], f"{path}.conceptId", "concepts", tables)
        item = tables["items"][cue["itemId"]][0]
        if row["conceptId"] not in item["conceptIds"]:
            fail("BROKEN_REFERENCE", f"{path}.conceptId", "sense must refer to a concept on the cue's item")
    for row, path in tables["prompts"].values():
        reference(row["conceptId"], f"{path}.conceptId", "concepts", tables)
        text(row["text"], f"{path}.text")
        if "ask" in row:
            text(row["ask"], f"{path}.ask")
        check_review(row.get("review"), f"{path}.review", "approved")
    for row, path in tables["probes"].values():
        reference(row["conceptId"], f"{path}.conceptId", "concepts", tables)
        prompt = reference(row["promptId"], f"{path}.promptId", "prompts", tables)
        if prompt["conceptId"] != row["conceptId"]:
            fail("BROKEN_REFERENCE", f"{path}.promptId", "prompt must refer to the probe's concept")
        answer = text(row["answer"], f"{path}.answer")
        options = array(row["options"], f"{path}.options")
        for index, option in enumerate(options):
            text(option, f"{path}.options[{index}]")
        if len(options) < 2 or len(set(options)) != len(options) or answer not in options:
            fail("INVALID_FIELD", f"{path}.options", "expected distinct choices including the answer")
        for field in ("example", "exampleTranslation"):
            if field in row:
                text(row[field], f"{path}.{field}")
        check_review(row.get("review"), f"{path}.review", "approved")
    for row, path in tables["speakingRoutes"].values():
        text(row["provider"], f"{path}.provider", ID)
        text(row["originId"], f"{path}.originId")
        reference(row["promptId"], f"{path}.promptId", "prompts", tables)


def check_capabilities(manifest, tables):
    target = manifest["target"]
    refs = target["refs"]
    for name, table in REFS.items():
        references(refs[name], f"$.target.refs.{name}", table, tables)
    for index, item_id in enumerate(refs["starterItemIds"]):
        if tables["items"][item_id][0]["readiness"] != "playable":
            fail("BROKEN_REFERENCE", f"$.target.refs.starterItemIds[{index}]", "starter item must be playable")
    required_refs = {
        "feed": ("sourceIds", "cueIds"),
        "lessonStarter": ("conceptIds", "starterItemIds"),
        "placement": ("conceptIds", "probeIds"),
        "speaking": ("speakingRouteIds",),
    }
    for capability, required in required_refs.items():
        if not target["capabilities"][capability]:
            continue
        for name in required:
            if not refs[name]:
                fail("UNSUPPORTED_CAPABILITY", f"$.target.refs.{name}", f"{capability} requires {name}")

    source_ids = set(refs["sourceIds"])
    concept_ids = set(refs["conceptIds"])
    cue_ids = set(refs["cueIds"])
    if target["capabilities"]["lessonStarter"]:
        if len(concept_ids) > 400:
            fail("INVALID_FIELD", "$.target.refs.conceptIds", "lesson starter accepts at most 400 concepts")
        for index, identifier in enumerate(refs["conceptIds"]):
            text(identifier, f"$.target.refs.conceptIds[{index}]", r"[a-z0-9][a-z0-9_-]{0,59}")
    for index, identifier in enumerate(refs["conceptIds"]):
        concept = tables["concepts"][identifier][0]
        if not concept_ids.issuperset(concept["prerequisiteIds"]):
            fail("BROKEN_REFERENCE", f"$.target.refs.conceptIds[{index}]", "active prerequisite is absent from target conceptIds")
    for name in ("cueIds", "starterItemIds", "probeIds", "senseIds", "speakingRouteIds"):
        for index, identifier in enumerate(refs[name]):
            row = tables[REFS[name]][identifier][0]
            path = f"$.target.refs.{name}[{index}]"
            if name == "cueIds":
                row = tables["items"][row["itemId"]][0]
            if name == "speakingRouteIds":
                row = tables["prompts"][row["promptId"]][0]
            if "sourceId" in row and row["sourceId"] not in source_ids:
                fail("BROKEN_REFERENCE", path, "referenced item source is absent from target sourceIds")
            if "cueId" in row and row["cueId"] not in cue_ids:
                fail("BROKEN_REFERENCE", path, "referenced sense cue is absent from target cueIds")
            if not concept_ids.issuperset(row.get("conceptIds", [])) or (
                "conceptId" in row and row["conceptId"] not in concept_ids
            ):
                fail("BROKEN_REFERENCE", path, "referenced content concept is absent from target conceptIds")


def load_pack(directory):
    root = Path(directory).resolve()
    manifest = read_json(root / "manifest.json")
    if not isinstance(manifest, dict) or type(manifest.get("schemaVersion")) is not int or manifest["schemaVersion"] != 1:
        fail("UNSUPPORTED_SCHEMA", "$.schemaVersion", "expected schema version 1")
    record(manifest, "$", "schemaVersion contentVersion synthetic target " + " ".join(TABLES))
    integer(manifest["contentVersion"], "$.contentVersion")
    boolean(manifest["synthetic"], "$.synthetic")
    validate_target(manifest["target"])
    tables = index_tables(manifest)
    check_items(tables)
    check_content(tables, manifest["target"]["code"])
    check_capabilities(manifest, tables)
    if "admission" in manifest["target"]:
        validate_admission(manifest["target"])
    return manifest, read_assets(tables, root)
