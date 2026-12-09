import random,collections,sys
sys.path.insert(0,'.')
from placement import *
for know in [0.9,0.8]:
    rng=random.Random(3); c=collections.Counter(); N=10000; never=0; low=0; stops=collections.Counter()
    for _ in range(N):
        e=Engine(BANK,rng); f=learner('B1',know=know)
        while True:
            q=e.next()
            if q is None: break
            e.record(q, rng.random()<f(q))
        lvl,_,_,_=e.result()
        if lvl in('A1','A2'):
            low+=1
            if not any(q['band']>=3 for q in e.asked): never+=1
            stops[len(e.asked)]+=1
    print('know',know,'B1 placed <=A2:',round(low/N*100,1),'%; of those never asked a band-3 item:',round(never/max(1,low)*100,1),'%; items asked',sorted(stops.items()))
