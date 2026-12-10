import random
exec(open('mastery.py').read().split("random.seed(1)")[0])
def sim2(p,grammar,days=30,gaps=6,k=3,feed=True):
    c=C(grammar); cc=[0]*gaps; ever=False
    for d in range(days):
        if not c.state():
            fm=[gapfmt(x) for x in cc]
            for r in range(2):
                for g in range(gaps):
                    f=fm[g][r]; ok=random.random()<pc(f,p,k); c.answer(f,ok,d,False); cc[g]=cc[g]+1 if ok else 0
        elif c.nextci is not None and d>=c.nextci:
            g=random.randrange(gaps); f=gapfmt(cc[g])[0]
            if f=='tr': f='fill'
            ok=random.random()<pc(f,p,k); c.answer(f,ok,d,True); cc[g]=cc[g]+1 if ok else 0
            if c.state() and c.ci: c.ci=min(60,c.ci*1.5) if ok else max(1,c.ci/2); c.nextci=d+c.ci
        if feed and not c.mastered() and c.obs>0:
            # micro lesson: 2 tap (MC/TF by level) + 1 typed recall
            for i in range(3):
                g=random.randrange(gaps)
                f = 'fill' if i==2 else ('mc' if cc[g]==0 or cc[g]>=3 else 'tf')
                ok=random.random()<pc(f,p,k); c.answer(f,ok,d,False); cc[g]=cc[g]+1 if ok else 0
        if c.mastered(): ever=True
    return ever,c.mastered()
random.seed(2); N=3000
for days in (14,30,60):
  for p in (0.4,0.5,0.6,0.7,0.8,0.9):
    e=m=0
    for _ in range(N):
        a,b=sim2(p,True,days); e+=a; m+=b
    print(f"days={days} grammar p_know={p}: P(ever proven)={e/N:.3f} P(mastered at end)={m/N:.3f}")
