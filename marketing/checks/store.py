"""The state store: small, file-backed, committed (marketing/state/), behind an interface
so a Supabase adapter can replace it later (contracts/state-store.md).

Two shapes:
  collections  append-only records, one compact JSON object per line:
               state/<name>.log.jsonl e.g. checks/reports, checks/fingerprints
               (same file naming as the ideas store's logs, marketing/ideas/store.mjs)
  documents    one JSON object, replaced whole:
               state/<name>.json      e.g. checks/formats, checks/overrides

Every record gets "ts" (UTC ISO) if it has none. Keep records compact: ids, verdicts,
reasons and numbers; never media or full scripts.
"""
import copy
import json
import os

from checks.common import MARKETING, iso, now_utc, parse_time


class Store:
    """Interface. Implementations: FileStore (default), MemoryStore (tests)."""

    def append(self, collection, record):
        raise NotImplementedError

    def read(self, collection, since=None):
        raise NotImplementedError

    def get_doc(self, name, default=None):
        raise NotImplementedError

    def put_doc(self, name, doc):
        raise NotImplementedError

    def prune(self, collection, keep_after):
        """Drop records older than keep_after (a datetime). Returns how many were dropped."""
        raise NotImplementedError


def _stamp(record):
    r = dict(record)
    r.setdefault("ts", iso(now_utc()))
    return r


def _since(records, since):
    if since is None:
        return records
    s = parse_time(since)
    return [r for r in records if parse_time(r["ts"]) >= s]


class MemoryStore(Store):
    def __init__(self):
        self.cols, self.docs = {}, {}

    def append(self, collection, record):
        r = _stamp(record)
        self.cols.setdefault(collection, []).append(r)
        return r

    def read(self, collection, since=None):
        return _since(copy.deepcopy(self.cols.get(collection, [])), since)

    def get_doc(self, name, default=None):
        return copy.deepcopy(self.docs.get(name, default))

    def put_doc(self, name, doc):
        self.docs[name] = copy.deepcopy(doc)

    def prune(self, collection, keep_after):
        before = self.cols.get(collection, [])
        self.cols[collection] = _since(before, keep_after)
        return len(before) - len(self.cols[collection])


class FileStore(Store):
    def __init__(self, root=None):
        self.root = root or os.environ.get("OKIRI_STATE_DIR") or os.path.join(MARKETING, "state")

    def _path(self, name, ext):
        if ".." in name.split("/") or name.startswith("/"):
            raise ValueError(f"bad store name {name!r}")
        p = os.path.join(self.root, *name.split("/")) + ext
        os.makedirs(os.path.dirname(p), exist_ok=True)
        return p

    def append(self, collection, record):
        r = _stamp(record)
        with open(self._path(collection, ".log.jsonl"), "a", encoding="utf-8") as f:
            f.write(json.dumps(r, ensure_ascii=False, separators=(",", ":"), sort_keys=True) + "\n")
        return r

    def read(self, collection, since=None):
        p = self._path(collection, ".log.jsonl")
        if not os.path.exists(p):
            return []
        with open(p, encoding="utf-8") as f:
            return _since([json.loads(ln) for ln in f if ln.strip()], since)

    def get_doc(self, name, default=None):
        p = self._path(name, ".json")
        if not os.path.exists(p):
            return copy.deepcopy(default)
        with open(p, encoding="utf-8") as f:
            return json.load(f)

    def put_doc(self, name, doc):
        p = self._path(name, ".json")
        tmp = p + ".tmp"
        with open(tmp, "w", encoding="utf-8") as f:
            json.dump(doc, f, ensure_ascii=False, indent=1, sort_keys=True)
            f.write("\n")
        os.replace(tmp, p)

    def prune(self, collection, keep_after):
        before = self.read(collection)
        keep = _since(before, keep_after)
        p = self._path(collection, ".log.jsonl")
        tmp = p + ".tmp"
        with open(tmp, "w", encoding="utf-8") as f:
            for r in keep:
                f.write(json.dumps(r, ensure_ascii=False, separators=(",", ":"), sort_keys=True) + "\n")
        os.replace(tmp, p)
        return len(before) - len(keep)


class DryRunStore(Store):
    """Mock-judge runs: reads see the committed state plus earlier dry-run writes, writes go to
    out/checks-dry-run/state (gitignored), so mock reports and fingerprints never reach git."""

    def __init__(self, base=None, top=None):
        self.base = base or FileStore()
        self.top = top or FileStore(os.path.join(MARKETING, "out", "checks-dry-run", "state"))

    def append(self, collection, record):
        return self.top.append(collection, record)

    def read(self, collection, since=None):
        return self.base.read(collection, since) + self.top.read(collection, since)

    def get_doc(self, name, default=None):
        d = self.top.get_doc(name)
        return d if d is not None else self.base.get_doc(name, default)

    def put_doc(self, name, doc):
        self.top.put_doc(name, doc)

    def prune(self, collection, keep_after):
        return self.top.prune(collection, keep_after)


def default_store(dry_run=False):
    """The committed store. dry_run=True (mock judges, no OKIRI_STATE_DIR): DryRunStore."""
    if dry_run and not os.environ.get("OKIRI_STATE_DIR"):
        return DryRunStore()
    return FileStore()
