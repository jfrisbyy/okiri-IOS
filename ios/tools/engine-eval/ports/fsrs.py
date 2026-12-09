import math
F=19/81; DEC=-0.5
init={1:0.4,2:1.2,3:2.6,4:5.8}
def R(S,t): return (1+F*t/max(0.1,S))**DEC
def interval(S): return max(0.4,(S/F)*(0.9**(1/DEC)-1))
def nd(d,g):
    d=d-0.1*(g-3)
    if g==3: d+=(4.0-d)*0.1
    return min(10,max(1,d))
def review(st,g,t):
    S,D,reps,last=st
    r=R(S,t-last) if last is not None else 1.0
    D=nd(D,g)
    if reps==0: S2=init[g]
    elif g==1:
        ratio=min(0.7,0.5*(0.95**(D-5))*(1+0.3*(1-min(1,max(0,r)))))
        S2=max(0.1,min(S*ratio,3))
    else:
        hp=0.8 if g==2 else 1; eb=1.3 if g==4 else 1
        growth=math.exp(0.4*(11-D))*(1+(1-r)*2)
        S2=S*(1+growth*0.1*hp*eb)
    return (S2,D,reps+1,t),r
def unseen(t=0): return (0.4,7.0,0,t)
def run(seq,label):
    st=unseen(); t=0; print(label)
    for g,when in seq:
        t = t+ (interval(st[0]) if when=='due' else when)
        st,r=review(st,g,t)
        print(f"  t={t:7.2f}d g={g} R_before={r:.3f} S={st[0]:8.3f} D={st[1]:.3f} next={interval(st[0]):8.2f}d")
run([(3,0),(3,'due'),(1,'due'),(3,'due'),(3,'due')],"MC Good,Good,Again,Good,Good on due dates")
run([(4,0)]+[(4,'due')]*6,"Typed easy chain on due dates")
run([(3,0)]+[(3,'due')]*8,"MC good chain on due dates")
run([(2,0)]+[(2,'due')]*8,"TF/match (hard) chain on due dates")
run([(3,0)]+[(3,0.0007)]*5,"same session: 6 x MC good within a minute")
run([(4,0)]+[(4,0.0007)]*5,"same session: 6 x typed easy within a minute")
run([(1,0),(2,0.001),(3,0.01)],"miss, retry (hard), later good same session")
print("--- lesson: new gap MC good, match hard, reversed MC good (seconds apart) ---")
st=unseen(); t=0
for g,dt in [(3,0),(2,0.002),(3,0.004)]:
    t+=dt; st,r=review(st,g,t); print(f"  g={g} R={r:.4f} S={st[0]:.3f} D={st[1]:.3f} next={interval(st[0]):.2f}d")
print("--- + feed micro lesson MC good + typed recall easy same evening (t+0.3d) ---")
for g,dt in [(3,0.3),(4,0.001)]:
    t+=dt; st,r=review(st,g,t); print(f"  g={g} R={r:.4f} S={st[0]:.3f} next={interval(st[0]):.2f}d")
