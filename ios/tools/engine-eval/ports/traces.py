import random,collections,sys
sys.path.insert(0,'.')
from placement import *
def find(true,target,know=0.9,by='band',seed=1,maxn=20000):
    rng=random.Random(seed)
    for i in range(maxn):
        st=rng.getstate()
        (lvl,b,v,g),k=run(learner(true,know=know,by=by),rng)
        if lvl==target:
            r2=random.Random(); r2.setstate(st)
            print(f'--- true {true} placed {target} (vocab {v} grammar {g})')
            run(learner(true,know=know,by=by),r2,trace=True); return
find('beginner','A2')
find('B1','A1',know=0.8)
find('A1','A2')
# perfect learner
for by in ['band']:
  c=collections.Counter()
  rng=random.Random(3)
  for _ in range(2000):
    (lvl,b,v,g),k=run(lambda q:1.0,rng); c[(lvl,v,g,k)]+=1
  print('perfect',c.most_common(6))
