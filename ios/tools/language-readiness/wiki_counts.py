"""Wikipedia article counts (statistics API) for each language edition; 'none' if the edition does not exist.
Usage: python -I wiki_counts.py out.json"""
import json, sys, urllib.request, time
CODES = {"Swahili":"sw","Yoruba":"yo","Hausa":"ha","Igbo":"ig","Zulu":"zu","Xhosa":"xh","Somali":"so","Wolof":"wo","Lingala":"ln",
 "Luganda":"lg","Nyanja":"ny","Shona":"sn","Northern Sotho":"nso","Oromo":"om","Fula":"ff","Kamba":None,"Luo":None,"Umbundu":None,
 "Afrikaans":"af","Kabuverdianu":None,"Twi":"tw","Akan":"ak","Kinyarwanda":"rw","Kikuyu":"ki","Ewe":"ee","Bambara":"bm","Kongo":"kg",
 "Tshiluba":"lu","Malagasy":"mg","Tswana":"tn","Sesotho":"st","Tsonga":"ts","Venda":"ve","Swati":"ss","Sango":"sg","Kirundi":"rn","Chiga":None}
out = {}
for n, c in CODES.items():
    if not c: out[n] = None; continue
    for attempt in range(6):
      try:
        u = f"https://{c}.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics&format=json"
        s = json.load(urllib.request.urlopen(urllib.request.Request(u, headers={"User-Agent": "okiri-research/0.1 (language readiness study)"}), timeout=30))["query"]["statistics"]
        out[n] = dict(code=c, articles=s["articles"], pages=s["pages"], edits=s["edits"], active_users=s["activeusers"]); break
      except Exception as e:
        out[n] = dict(code=c, error=str(e)[:80]); time.sleep(5 * (attempt + 1))
    time.sleep(1.5)
json.dump(out, open(sys.argv[1], "w"), indent=1, ensure_ascii=False); print(json.dumps({k:(v or {}).get('articles') if v else None for k,v in out.items()}))
