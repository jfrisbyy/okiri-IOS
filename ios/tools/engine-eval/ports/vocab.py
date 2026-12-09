import math
edges=[500,1000,2000,3000,5000,8000,12000]
tg={'A1':1000,'A2':2000,'B1':3000,'B2':5000,'C1':8000,'C2':12000}
def curve(r,m): return 1/(1+math.exp(-2.5*(math.log(max(1,m))-math.log(max(1,r)))))
def ranges():
    out=[];lo=0
    for e in edges: out.append((lo,e)); lo=e
    out.append((edges[-1],edges[-1]+edges[-1]-edges[-2])); return out
def avg(lo,hi,m,tok):
    n=16
    if not tok: return sum(curve(lo+(i+.5)*(hi-lo)/n,m) for i in range(n))/n
    a=math.log(max(1,lo)); b=math.log(max(lo+1,hi)); s=1.0; S=W=0
    for i in range(n):
        lr=a+(i+.5)*(b-a)/n; w=math.exp((1-s)*lr); S+=w*curve(math.exp(lr),m); W+=w
    return S/W
for L in [None,'A1','A2','B1','B2']:
    m=100 if L is None else tg[L]*0.5
    ty=[round(avg(lo,hi,m,False),2) for lo,hi in ranges()]
    tx=[round(avg(lo,hi,m,True),2) for lo,hi in ranges()]
    print(L,'type',ty); print(L,'text',tx)
