import json,re,random,sys,collections
import os; ROOT=os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../../Okiri/')
src=open(ROOT+'Models/ConceptTaxonomy.swift').read()
tax={}; order=[]
for m in re.finditer(r'c\("([^"]+)",\s*"[^"]*",\s*\.(\w+),\s*\.(\w+)',src):
    tax[m.group(1)]=(m.group(2),m.group(3)); order.append(m.group(1))
LV=['A1','A2','B1','B2','C1','C2']
def bandFor(l): return LV.index(l)+1
d=json.load(open(ROOT+'Resources/FoundationContent.json'))
probes={s['id']:s.get('probes',[]) for s in d['skills']}
asrc=open(ROOT+'Services/AssessmentService.swift').read()
asrc=asrc[asrc.index('static let bank'):]
hand=[]
for m in re.finditer(r'q\((\d), \.(\w+), "((?:[^"\\]|\\.)*)",(.*?)"([a-z0-9-]+)"\)',asrc,re.S):
    hand.append(dict(band=int(m.group(1)),cat=m.group(2),cid=m.group(5),probe=False,nopt=4))
assert len(hand)==26,len(hand)
content=[]
for cid in order:
    cat,lvl=tax[cid]
    if cat not in('grammar','vocabulary'): continue
    b=bandFor(lvl)
    if b>4: continue
    for p in probes.get(cid,[]):
        if p.get('fr') and p.get('en') and p.get('options'):
            n=len(p['options'])+(0 if p['en'] in p['options'] else 1)
            content.append(dict(band=b,cat=cat,cid=cid,probe=True,nopt=n))
cc={q['cid'] for q in content}; cb={(q['cat'],q['band']) for q in content}
fallback=[q for q in hand if q['cid'] not in cc or (q['cat'],q['band']) not in cb]
BANK=content+fallback
for i,q in enumerate(BANK): q['id']=i

class Engine:
    def __init__(s,bank,rng):
        s.bank=bank; s.asked=[]; s.missed=set(); s.band=2; s.low={}; s.rng=rng
    def ac(s,cid): return sum(1 for q in s.asked if q['cid']==cid)
    def unasked(s,cid):
        ids={q['id'] for q in s.asked}; return sum(1 for q in s.bank if q['cid']==cid and q['id'] not in ids)
    def missedC(s): return {s.bank[i]['cid'] for i in s.missed}
    def bottomed(s): return {c for c,v in s.low.items() if v>=2}
    def hasBottomed(s):
        cats={q['cat'] for q in s.bank}; return cats<=s.bottomed()
    def fully(s):
        cnt=collections.Counter(q['cid'] for q in s.asked); m=s.missedC()
        return {c for c,v in cnt.items() if v>=3 and c not in m}
    def midprobe(s):
        if not s.asked: return False
        l=s.asked[-1]
        if l['id'] in s.missed: return False
        return s.ac(l['cid'])<3 and s.unasked(l['cid'])>0
    def unread(s):
        ids={q['id'] for q in s.asked}; bo=s.bottomed()
        ask={q['cat'] for q in s.bank if q['id'] not in ids and q['cat'] not in bo}
        return any(s.cleared(c)==0 for c in ask)
    def stab(s):
        seen=set(); bands=[]
        for q in reversed(s.asked):
            if q['cid'] in seen: continue
            seen.add(q['cid']); bands.append(q['band'])
            if len(bands)==4: break
        return len(bands)>=4 and max(bands)-min(bands)<=1
    def next(s):
        if len(s.asked)>=12: return None
        if s.hasBottomed(): return None
        if len(s.asked)>=6 and s.stab() and not s.midprobe() and not s.unread(): return None
        ids={q['id'] for q in s.asked}; bo=s.bottomed()
        pool=[q for q in s.bank if q['id'] not in ids and q['cat'] not in bo]
        if not pool: return None
        if s.asked:
            l=s.asked[-1]
            if l['id'] not in s.missed and s.ac(l['cid'])<3:
                more=[q for q in pool if q['cid']==l['cid']]
                if more:
                    top=max(q['band'] for q in more)
                    return s.rng.choice([q for q in more if q['band']==top])
        mc=s.missedC()
        op=[q for q in pool if q['cid'] not in mc and s.ac(q['cid'])<3]
        cand=op if op else pool
        va=sum(1 for q in s.asked if q['cat']=='vocabulary'); ga=sum(1 for q in s.asked if q['cat']=='grammar')
        pref='vocabulary' if va<=ga else 'grammar'
        def pick(b):
            at=[q for q in cand if q['band']==b]
            m=[q for q in at if q['cat']==pref]
            if m: return s.rng.choice(m)
            return s.rng.choice(at) if at else None
        for dlt in range(0,5):
            m=pick(s.band+dlt)
            if m: return m
            if dlt>0:
                m=pick(s.band-dlt)
                if m: return m
        return s.rng.choice(cand)
    def record(s,q,ok):
        first=q['cid'] not in s.missedC()
        s.asked.append(q)
        if ok: s.low[q['cat']]=0
        else:
            s.missed.add(q['id'])
            if q['band']<=1: s.low[q['cat']]=s.low.get(q['cat'],0)+1
            else: s.low[q['cat']]=0
        if not ok:
            if first: s.band=max(1,s.band-1)
        elif s.ac(q['cid'])>=3 or s.unasked(q['cid'])==0:
            s.band=min(4,s.band+1)
    def supply(s,c,b): return sum(1 for q in s.bank if q['cat']==c and q['band']==b)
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
                continue
            if hit/len(pool)>=0.5 or b<=v: cl=b
            else: break
        return cl
    def result(s):
        v=s.cleared('vocabulary'); g=s.cleared('grammar'); t=max(v,g)
        return (LV[t-1] if t>0 else 'A1'), t==0, v, g

def run(pcorrect,rng,trace=False):
    e=Engine(BANK,rng)
    while True:
        q=e.next()
        if q is None: break
        p=pcorrect(q)
        ok=rng.random()<p
        if trace: print(q['band'],q['cat'][:4],q['cid'],tax[q['cid']][1],'OK' if ok else 'x', 'band->',end=' ')
        e.record(q,ok)
        if trace: print(e.band)
    return e.result(),len(e.asked)

def learner(true, know=0.9, above1=0.15, above2=0.03, by='band'):
    tb=bandFor(true) if true!='beginner' else 0
    def f(q):
        b = q['band'] if by=='band' else bandFor(tax[q['cid']][1])
        if b<=tb: k=know
        elif b==tb+1: k=above1
        else: k=above2
        g=1/q['nopt']
        return k+(1-k)*g
    return f

if __name__=='__main__':
    print('bank size',len(BANK), collections.Counter((q['cat'][:4],q['band']) for q in BANK))
    print('fallback', [(q['band'],q['cat'],q['cid']) for q in fallback])
    print('nopt',collections.Counter(q['nopt'] for q in BANK))
    N=4000
    for by in ['band','concept']:
      for know in [0.9,0.8]:
        print(f'\n=== difficulty by {by}, know={know}')
        for true in ['beginner','A1','A2','B1','B2']:
            rng=random.Random(7)
            c=collections.Counter(); n=0; beg=0
            for _ in range(N):
                (lvl,b,v,g),k=run(learner(true,know=know,by=by),rng); c[lvl]+=1; n+=k; beg+=b
            print(true.ljust(8),{l:round(c[l]/N*100,1) for l in LV[:4]},'trueBeginnerFlag%',round(beg/N*100,1),'avg items',round(n/N,1))
