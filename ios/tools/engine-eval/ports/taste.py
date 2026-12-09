# Mirror of FeedTaste.learn (taste v2) for one kind, two-level tree, no decay (same timestamp).
import math
W,NEU0,SKIP,LIKE,SAVE,SHARE,REW,NI=0.3,0.4,-0.1,0.3,0.25,0.5,0.3,-0.5
PS,GS,SCALE,SHRINK=0.5,0.25,3,2
class T:
    def __init__(s): s.node={}; s.kind=[0,0]; s.base=None
    def neutral(s):
        b=NEU0 if s.base is None else s.base
        return min(0.9,max(0.2,b))
    def mean(s): return s.kind[0]/s.kind[1] if s.kind[1]>1e-9 else 0
    def learn(s,sig,leaf,parent,val=None):
        neu=s.neutral()
        imp=0; topic=0
        if sig=='watch': f=val; topic=W*(f-neu); imp=1
        elif sig=='skip': f=0; topic=SKIP; imp=1
        elif sig=='like': topic=LIKE
        elif sig=='save': topic=SAVE
        elif sig=='share': topic=SHARE
        elif sig=='rew': topic=REW*val
        elif sig=='ni': topic=NI
        if imp:
            b=NEU0 if s.base is None else s.base
            s.base=b+0.1*(f-b)
        net=topic-imp*s.mean()
        for n,sh in ((leaf,1),(parent,PS)):
            e=s.node.setdefault(n,[0,0]); e[0]+=net*sh; e[1]+=imp*sh
        s.kind[0]+=topic; s.kind[1]+=imp
    def v(s,n):
        e=s.node.get(n,[0,0]); return max(-1,min(1,SCALE*e[0]/(e[1]+SHRINK)))
    def read(s,leaf,parent): return s.v(leaf)+PS*s.v(parent)
def show(t,label,nodes):
    print(label, {n: round(t.read(n,'D'),3) for n in nodes}, 'D=',round(t.v('D'),3))
# Scenario 1: like + completion on X, then skip on Y
t=T(); t.learn('like','X','D'); t.learn('watch','X','D',1.0); show(t,'after like+complete X',['X','Y'])
t.learn('skip','Y','D'); show(t,'then skip Y',['X','Y'])
# Scenario 2: stale mean: like+complete X then 10 neutral watches (0.4) on Y1..Y10 (each own node, same domain)
t=T(); t.learn('like','X','D'); t.learn('watch','X','D',1.0)
for i in range(10): t.learn('watch','Y%d'%i,'D',0.4)
show(t,'S2 like X then 10x watch0.4 Y',['X','Y0','Y4','Y9'])
# Scenario 2b reversed order: same events, X last
t=T()
for i in range(10): t.learn('watch','Y%d'%i,'D',0.4)
t.learn('like','X','D'); t.learn('watch','X','D',1.0)
show(t,'S2b same events X last',['X','Y0','Y4','Y9'])
# Scenario 3: uniform completer watches everything to 1.0: first-shown node bias
t=T()
for i in range(12): t.learn('watch','Z%d'%i,'D',1.0)
show(t,'S3 completer 12 nodes all 1.0',['Z0','Z1','Z5','Z11'])
# Scenario 4: rewatch passive loop: 15s window watched 35s vs 60s window watched 35s
t=T(); t.learn('watch','S','D',1.0); t.learn('rew','S','D',1); t.learn('watch','L','D',35/60); show(t,'S4 short looped vs long same 35s',['S','L'])
print('---')
t=T(); t.learn('watch','S','D',1.0); t.learn('rew','S','D',1); show(t,'S4a short 15s looped (35s watched)',['S'])
t=T(); t.learn('watch','L','D',35/60); show(t,'S4b long 60s (35s watched)',['L'])
t=T(); t.learn('like','X','D'); t.learn('watch','X','D',1.0); t.learn('skip','X','D'); show(t,'like+complete+skip same node X',['X','Y'])
# skip-heavy learner then one like
t=T()
for i in range(5): t.learn('skip','K%d'%i,'D')
t.learn('like','X','D'); t.learn('watch','X','D',1.0); show(t,'5 skips then like+complete X',['X','K0','K4'])
# NI on fresh node
t=T(); t.learn('ni','N','D'); show(t,'single NI',['N','Sib'])
print('---2')
t=T(); t.learn('watch','A','D',0.4); t.learn('skip','N','D2'); t.learn('ni','N','D2'); t.learn('watch','Y','D3',0.4); t.learn('watch','Z','D4',0.4)
print('NI then neutral', {n: round(t.read(n,p),3) for n,p in [('A','D'),('N','D2'),('Y','D3'),('Z','D4')]})
t=T(); t.learn('watch','A','D',0.4); t.learn('skip','N','D2'); t.learn('watch','Y','D3',0.4); t.learn('watch','Z','D4',0.4)
print('no NI control', {n: round(t.read(n,p),3) for n,p in [('A','D'),('N','D2'),('Y','D3'),('Z','D4')]})
