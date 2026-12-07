import re,sys
html=open(sys.argv[1],encoding='utf-8').read()
pages=html.split('<page ')
for pi,p in enumerate(pages):
    words=[(float(a),float(b),float(c),float(d),w) for a,b,c,d,w in re.findall(r'xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)<',p)]
    if not any(w=='Fleurs' for *_,w in words) : continue
    for lang in sys.argv[2:]:
        for x0,y0,x1,y1,w in words:
            if w==lang:
                xc=(x0+x1)/2
                # rows: find 'large-v2' tokens below the label
                for rx0,ry0,rx1,ry1,rw in words:
                    if rw in ('small','medium','large-v2') and ry0>y1 and ry0-y1<120:
                        nums=[(abs((a+c)/2-xc),ww) for a,b,c,d,ww in words if abs(b-ry0)<2 and re.match(r'^[\d.]+$|^nan$',ww)]
                        nums.sort()
                        tiny=[]
                        print(pi,lang,rw,'->',nums[0][1] if nums else None)
