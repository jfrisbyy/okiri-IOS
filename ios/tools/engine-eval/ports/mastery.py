import random, sys
LAM=0.93; EARN=0.85; SLIP=0.6; SLIPN=4; MINOBS=4; THR=0.75
W={'mc':0.8,'tf':0.5,'fill':1.0,'tr':1.2,'arr':1.2,'match':0.6}
KIND={'mc':{'rec'},'tf':{'rec'},'match':{'rec'},'fill':{'recall','prod'},'tr':{'recall','prod'},'arr':{'recall'}}
def pc(fmt,p,k=4):
    if fmt=='mc': return p+(1-p)/k
    if fmt=='tf': return p+(1-p)/2
    if fmt=='match': return p+(1-p)/3
    return p
class C:
    def __init__(s,grammar):
        s.a=1;s.b=1;s.obs=0;s.proof={'rec':set(),'recall':set(),'prod':set()};s.hold=False;s.since=0;s.grammar=grammar
        s.nextci=None;s.ci=None
    def m(s): return s.a/(s.a+s.b)
    def state(s): return s.m()>=THR and s.obs>=MINOBS
    def earn(s): return s.m()>=EARN and s.obs>=MINOBS
    def proven(s):
        P=s.proof
        if not P['rec'] or not P['recall']: return False
        if s.grammar and not P['prod']: return False
        return len(P['rec']|P['recall']|P['prod'])>=2
    def mastered(s): return (s.earn() or s.hold) and s.proven()
    def answer(s,fmt,ok,day,checkin):
        was=s.mastered(); wasstate=s.state()
        s.a=1+(s.a-1)*LAM; s.b=1+(s.b-1)*LAM
        w=W[fmt]
        if ok: s.a+=w
        else: s.b+= w*(2 if checkin else 1)
        s.obs+=w
        if ok:
            for k in KIND[fmt]: s.proof[k].add(day)
        if s.earn():
            s.hold=s.proven(); s.since=0
        elif was or s.hold:
            n=s.since+1
            sl= s.m()<SLIP and n>=SLIPN
            s.hold=not sl; s.since=0 if sl else n
        else: s.hold=False; s.since=0
        if not wasstate and s.state(): s.ci=7; s.nextci=day+7
        elif wasstate and not s.state(): s.ci=None; s.nextci=None
def gapfmt(cc):
    if cc==0: return ['mc','mc']
    if cc>=3: return ['tr','arr']
    return ['fill','tf']
def sim(p,grammar,days=30,gaps=5):
    c=C(grammar); cc=[0]*gaps; ever=False; first=None
    for d in range(days):
        if not c.state():
            # one lesson on the concept: each gap two rounds
            fm=[gapfmt(x) for x in cc]
            for r in range(2):
                for g in range(gaps):
                    f=fm[g][r]; ok=random.random()<pc(f,p)
                    c.answer(f,ok,d,False)
                    cc[g]= cc[g]+1 if ok else 0
        else:
            if c.nextci is not None and d>=c.nextci:
                g=random.randrange(gaps); f=gapfmt(cc[g])[0]
                if f=='tr': f='fill'
                ok=random.random()<pc(f,p); c.answer(f,ok,d,True); cc[g]=cc[g]+1 if ok else 0
                if c.state() and c.ci:
                    c.ci = min(60,c.ci*1.5) if ok else max(1,c.ci/2); c.nextci=d+c.ci
        if c.mastered() and not ever: ever=True; first=d
    return ever, c.mastered(), first
random.seed(1)
N=4000
for grammar in (False,True):
  for p in (0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9):
    e=m=0
    for _ in range(N):
        a,b,_f=sim(p,grammar); e+=a; m+=b
    print(f"grammar={grammar} p={p}: P(ever mastered in 30d)={e/N:.3f}  P(mastered at day 30)={m/N:.3f}")
