import re,sys,json
html=open(sys.argv[1],encoding='utf-8').read()
pages=html.split('<page ')
out={}
for pi,p in enumerate(pages):
    words=[(float(a),float(b),float(c),float(d),w) for a,b,c,d,w in re.findall(r'xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)<',p)]
    if pi!=24: continue
    rows=[(x0,y0) for x0,y0,x1,y1,w in words if w=='large-v2']
    for x0,y0,x1,y1,w in words:
        if not re.match(r'^[A-Z][a-z]+$',w) or w in ('Whisper','Model','Table','WER','Fleurs','Robust','Speech','Recognition','Large','Scale','Weak','Supervision','Creole'): continue
        if (y1-y0) <= (x1-x0): continue  # labels are rotated (tall boxes)
        xc=(x0+x1)/2
        cands=[(ry-y1,ry) for rx,ry in rows if ry>y1 and ry-y1<120]
        if not cands: continue
        ry=min(cands)[1]
        nums=sorted((abs((a+c)/2-xc),ww) for a,b,c,d,ww in words if abs(b-ry)<2 and re.match(r'^[\d.]+$|^nan$',ww))
        if nums and nums[0][0]<12: out[w]=nums[0][1]
json.dump(out,open(sys.argv[2],'w'),indent=0,sort_keys=True); print(len(out)); print(out)
