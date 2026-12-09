import random,collections,sys
sys.path.insert(0,'.')
import placement as P
from placement import *
def make_cleared(noskip, ratio):
    def cleared(s,cat):
        fp=s.fully(); v=0
        for cid in fp:
            bs=[q['band'] for q in s.asked if q['cat']==cat and q['cid']==cid]
            if bs: v=max(v,min(bs))
        cl=0
        for b in range(1,5):
            pool=[q for q in s.asked if q['cat']==cat and q['band']==b]
            hit=sum(1 for q in pool if q['id'] not in s.missed)
            if len(pool)<3:
                if b<=v: cl=b
                elif s.supply(cat,b)<3 and hit==len(pool) and hit>=2: cl=b
                elif noskip and b>cl and len(pool)==0 and b==1: break
                continue
            if hit/len(pool)>=ratio or b<=v: cl=b
            else: break
        return cl
    return cleared
orig=Engine.cleared
def table(label):
    print(label)
    for true in ['beginner','A1','A2','B1','B2']:
        rng=random.Random(7); c=collections.Counter(); N=3000
        for _ in range(N):
            (lvl,b,v,g),k=run(learner(true,know=0.9),rng); c[lvl]+=1
        print(' ',true.ljust(8),{l:round(c[l]/N*100,1) for l in LV[:4]})
table('baseline (know .9, +1 band .15, guess .25)')
Engine.cleared=make_cleared(False,0.67); table('clear ratio 2/3')
Engine.cleared=orig
# beginner A2 cause analysis
rng=random.Random(7); cnt=collections.Counter()
for _ in range(5000):
    e=Engine(BANK,rng)
    while True:
        q=e.next()
        if q is None: break
        e.record(q, rng.random()<0.25)
    lvl,b,v,g=e.result()
    if lvl=='A2':
        v1=sum(1 for q in e.asked if q['cat']=='vocabulary' and q['band']==1)
        cnt['vocab band1 asked=%d'%v1 if v==2 else 'grammar-led']+=1
print('guesser placed A2 causes',cnt)
