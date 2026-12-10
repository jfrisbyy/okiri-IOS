import random,collections,sys
sys.path.insert(0,'.')
from placement import *
for top in [0,1,2,3,4]:
    c=collections.Counter(); rng=random.Random(5)
    for _ in range(3000):
        (lvl,b,v,g),k=run(lambda q:1.0 if q['band']<=top else 0.0,rng); c[(lvl,v,g)]+=1
    print('deterministic knows band<=',top,c.most_common(5))
for top in [0,1,2,3,4]:
    c=collections.Counter(); rng=random.Random(5)
    for _ in range(5000):
        (lvl,b,v,g),k=run(lambda q:0.9 if q['band']<=top else 0.25,rng); c[lvl]+=1
    print('test-style 0.9/0.25 knows<=',top,{l:round(c[l]/50,1) for l in LV[:4]})
