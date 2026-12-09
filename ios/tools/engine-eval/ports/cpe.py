import math,random
Q=[(0.3173700966294523, 0.2408701155466404),(0.9534219229321093, 0.1614595128670001),(1.593480429816420, 0.07206936401717834),(2.240467851691752, 0.02112634440896754),(2.897728643223314, 0.00397660892918131),(3.569306764073561, 0.0004647187187793954),(4.260383605019905, 0.00003209500565274598),(4.978041374639121, 0.000001217659745442586),(5.732747175251201, 2.267461673480647e-8),(6.541675005098636, 1.718664927964853e-10),(7.437890666021663, 3.714974152762397e-13),(8.507803519195258, 9.390193689041912e-17)]
Q=[(s*v,w) for v,w in Q for s in(-1,1)]
def logsig(x): return min(0,x)-math.log1p(math.exp(-abs(x)))
def ll(th,b,g,c,a=1):
    x=a*(th-b)
    if c: ls=logsig(x); return ls if g==0 else math.log(g+(1-g)*math.exp(ls))
    return math.log1p(-g)+logsig(-x)
def post(m,se,b,g,c,w):
    nodes=[(se*v, math.log(wt)+w*ll(m+se*v,b,g,c)) for v,wt in Q]
    L=max(x for _,x in nodes); M=F=S=0
    for d,lm in nodes:
        r=math.exp(lm-L); M+=r; F+=r*d; S+=r*d*d
    sh=F/M; return sh, max(1e-9,S/M-sh*sh)
def psucc(m,se,b,g): return sum(wt*math.exp(ll(m+se*v,b,g,True)) for v,wt in Q)
Phi=lambda z: math.erfc(-z/math.sqrt(2))/2
cuts=[-1e9,-0.4,0.4,1.2,2.0,2.6]; LV=['A1','A2','B1','B2','C1','C2']
class G:
    def __init__(s):
        v=2.25; s.m=[-0.8,-0.8]; s.C=[[v,v*.6],[v*.6,v]]
    def obs(s,i,b,g,c,w):
        sh,var=post(s.m[i],math.sqrt(s.C[i][i]),b,g,c,w)
        v=s.C[i][i]; dv=var-v; sl=[s.C[i][j]/v for j in range(2)]
        for r in range(2):
            s.m[r]+=sl[r]*sh
            for k in range(2): s.C[r][k]+=sl[r]*sl[k]*dv
        s.C[i][i]=var
    def cons(s):
        best=0
        for k in range(6):
            if all(Phi((s.m[i]-cuts[k])/math.sqrt(s.C[i][i]))>=0.7 for i in range(2)): best=k
        return LV[best]
def sim(trueth, b=-0.8, g=0.25, w=0.5, n=60, seed=1):
    rng=random.Random(seed); G0=G(); out=[]
    for k in range(n):
        i=k%2; p=g+(1-g)/(1+math.exp(-(trueth-b)))
        G0.obs(i,b,g,rng.random()<p,w)
        if k+1 in (10,20,40,60): out.append((k+1,G0.cons(),round(G0.m[0],2),round(math.sqrt(G0.C[0][0]),2)))
    return out
print('psucc at prior on A1 item(b=-0.8,g=.25):',round(psucc(-0.8,1.5,-0.8,0.25),3),' no-guess:',round(psucc(-0.8,1.5,-0.8,0),3))
for name,th in [('beginner',-2.5),('A1',-0.8),('A2',0.0),('B1',0.8),('B2',1.6)]:
    print(name,'A1-only items:',sim(th))
for name,th in [('B1',0.8),('B2',1.6)]:
    print(name,'A2-only items (b=0):',sim(th,b=0.0))
import collections
def mc(th,b,n,reps=400,w=0.5):
    c=collections.Counter(); ms=0
    for s in range(reps):
        rng=random.Random(s*7+1); G0=G()
        for k in range(n):
            i=k%2; p=0.25+0.75/(1+math.exp(-(th-b)))
            G0.obs(i,b,0.25,rng.random()<p,w)
        c[G0.cons()]+=1; ms+=(G0.m[0]+G0.m[1])/2
    return {l:round(c[l]/reps*100) for l in LV[:4]}, round(ms/reps,2)
print('\nMonte Carlo conservative band (n=60 first-exposure MC items, weight .5)')
for name,th in [('A1',-0.8),('A2',0.0),('B1',0.8),('B2',1.6)]:
    print(name,'A1 items',mc(th,-0.8,60),' A2 items',mc(th,0.0,60),' B1 items',mc(th,0.8,60))
print('n=200 B1 learner on A1 items',mc(0.8,-0.8,200,reps=150))
