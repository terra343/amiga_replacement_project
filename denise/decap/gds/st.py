import os as _os; DECAP=_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))
import json,collections
R=(DECAP+'/sim/regress/')
rows,rd=json.load(open('b_new/res.json')); C={}
t=collections.Counter(); 
def case(d,r):
    if d not in C:
        try:C[d]={c['row']:c for c in json.load(open(R+d+'/cases.json'))}
        except Exception:C[d]={}
    return C[d].get(r)
tot=collections.Counter(); bad=collections.Counter()
for d,r,m,z,b in rows:
    c=case(d,r)
    if not c or d.startswith('wild') or d.startswith('sw2') : continue
    m=[x for x in m if x>=60]; b0=int(c['b0'],16); b2=int(c['b2'],16);b3=int(c['b3'],16);
    f=dict(mode=c['mode'],spr=len(c['spr'])>0,ham=b0>>11&1,dpf=b0>>10&1,ecsena=b0&1,brdr=b3>>5&1,killehb=b2>>9&1,zdct=b2>>10&1)
    if f['mode']!='sh': continue
    n0=sum(1 for w in c['writes'] if w[3:6]=='100')
    for k,v in list(f.items())+[('planes',c['planes']),('n100',n0),('pf2pri',b2>>6&1),('b3lo',b3&31),('sprs',len(c['spr'])),('PF2P',b2>>3&7),('res',b3>>6&3)]: tot[k,v]+=1; bad[k,v]+=bool(m)
for k in sorted(tot,key=str): print(k,bad[k],'/',tot[k])
