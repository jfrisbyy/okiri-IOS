import math,random
LV=['A1','A2','B1','B2','C1','C2']
floor={'A1':-1e9,'A2':-0.4,'B1':0.4,'B2':1.2,'C1':2.0,'C2':2.6}
irt={'A1':-0.8,'A2':0.0,'B1':0.8,'B2':1.5,'C1':2.2,'C2':2.8}
def lvl(t): return [l for l in LV if t>=floor[l]][-1]
def latch(t,prev):
    up=lvl(t-0.1)
    if LV.index(up)>LV.index(prev): return up
    dn=lvl(t+0.1)
    if LV.index(dn)<LV.index(prev): return dn
    return prev
sig=lambda x:1/(1+math.exp(-x))
def run(acc,days=30,caps=5,revs=30,start='A2',seed=1):
    rng=random.Random(seed); th=irt[start]; L=start; items=[]; hist=[]
    for d in range(days):
        for _ in range(caps): items.append(irt[L])
        for _ in range(revs):
            b=rng.choice(items)
            if rng.random()<acc:
                c=b+1.0
                if th<c: th=min(c,3,th+0.06*(1-sig(th-b)))
            else: th=max(-3,th-0.05*sig(th-b))
            L=latch(th,L)
        hist.append(L)
    return hist
for acc in [0.9,0.8,0.7]:
    h=run(acc); 
    firsts={l:h.index(l)+1 for l in LV if l in h}
    print('acc',acc,'first day at each level',firsts,'day30',h[-1])
# A2 learner on A2 Foundation okay items (b=-0.5) at 85%
