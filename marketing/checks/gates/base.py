"""What every gate returns, and the context it gets."""


def result(gate, status="pass", reasons=None, warnings=None, **data):
    """status: pass | fail | skip. Warnings never fail an item; they show on the review page."""
    return {"gate": gate, "status": status, "reasons": list(reasons or []), "warnings": list(warnings or []), "data": data}


def finish(gate, reasons, warnings=None, **data):
    return result(gate, "fail" if reasons else "pass", reasons, warnings, **data)


class Ctx:
    """Everything a gate may read. Gates read results of earlier gates via ctx.results."""

    def __init__(self, item, cfg, lang_cfg, judges, store, now, deep=False, pre_render=False, media=None, fetcher=None, cfg_variants=None):
        self.item, self.cfg, self.lang_cfg, self.judges, self.store = item, cfg, lang_cfg, judges, store
        self.now, self.deep, self.pre_render = now, deep, pre_render
        self.type_cfg = cfg["content_types"].get(item["type"], {})
        self.media = media
        self.fetcher = fetcher
        self.cfg_variants = cfg_variants or {}
        self.results = {}
