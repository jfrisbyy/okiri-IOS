import random,collections,sys
sys.path.insert(0,'.')
from placement import *
rng=random.Random(7); cnt=collections.Counter(); tot=0
for _ in range(20000):
    e=Engine(BANK,rng)
    while True:
        q=e.next()
        if q is None: break
        e.record(q, rng.random()<0.25)
    lvl,b,v,g=e.result()
    if v==2:
        tot+=1
        p=[q for q in e.asked if q['cat']=='vocabulary' and q['band']==1]
        h=sum(1 for q in p if q['id'] not in e.missed)
        cnt[(len(p),h)]+=1
print('guessers with vocab band 2 cleared:',tot,'of 20000; (band1 vocab asked, hit):',sorted(cnt.items()))
