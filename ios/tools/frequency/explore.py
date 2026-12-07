import csv, sys, collections
path=sys.argv[1]
rows=[]
with open(path,encoding='utf-8') as f:
    r=csv.reader(f,delimiter='\t',quoting=csv.QUOTE_NONE)
    hdr=next(r)
    for row in r: rows.append(row)
print(len(rows), hdr[:13])
H={h.split('_',1)[1]:i for i,h in enumerate(hdr)}
cg=collections.Counter(); cgf=collections.Counter()
tot=0.0
for row in rows:
    fm=float(row[H['FreqMot']] or 0); tot+=fm
    cg[row[H['Cgram']]]+=1; cgf[row[H['Cgram']]]+=fm
print('sum FreqMot per million:',tot)
for k,v in cgf.most_common(): print(k,cg[k],round(v,1))
lem=collections.Counter()
for row in rows: lem[row[H['Lemme']]]+=float(row[H['FreqMot']] or 0)
print('lemmas',len(lem))
print([ (w,round(f)) for w,f in lem.most_common(120)])
sp=[row[H['Mot']] for row in rows if ' ' in row[H['Mot']]]
print('multiword forms',len(sp), sp[:40])
