"""Stream a revision-checked text-only projection of the public datasets-server pages."""
import json
from urllib.parse import urlencode
from urllib.request import Request, urlopen

def copy_split(resource, output):
    config, split = resource["config"], resource["split"]
    if config not in {"aka_asr","lin_asr"} or split not in {"train","validation","test"}:
        raise ValueError("unsupported WAXAL release selection")
    offset, total = resource.get("offset",0), None
    take = resource.get("limit")
    end = offset + take if take is not None else None
    if offset < 0 or (take is not None and take < 1):
        raise ValueError("invalid WAXAL projection range")
    while (total is None or offset < total) and (end is None or offset < end):
        query = urlencode(dict(dataset="google/WaxalNLP",config=config,split=split,offset=offset,length=100 if end is None else min(100,end-offset)))
        url = "https://datasets-server.huggingface.co/rows?" + query
        with urlopen(Request(url, headers={"User-Agent":"Okiri-lexicon/1.0"}),timeout=45) as response:
            if response.headers.get("x-revision") != resource["revision"]:
                raise ValueError("WAXAL dataset revision changed")
            data = json.load(response)
        count = data["num_rows_total"]
        if (total is not None and count != total) or data.get("partial"):
            raise ValueError("WAXAL split is partial or changed")
        total = count
        if not data["rows"] and offset < total:
            raise ValueError("incomplete WAXAL page")
        for entry in data["rows"]:
            idx = entry["row_idx"]
            if idx != offset or "transcription" in entry.get("truncated_cells",[]):
                raise ValueError("WAXAL row missing or truncated")
            text = entry["row"]["transcription"]
            if not isinstance(text,str):
                raise ValueError("missing WAXAL transcription")
            output.write((json.dumps([idx,text],ensure_ascii=False,separators=(",",":"))+"\n").encode())
            offset += 1
        if offset > total:
            raise ValueError("WAXAL page exceeds declared row count")
    return offset - resource.get("offset",0)
