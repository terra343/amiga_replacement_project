import os as _os; DECAP=_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))
import json,collections,sys
R=(DECAP+'/sim/regress/')
rows,rd=json.load(open(sys.argv[1]+'/res.json'))
bad={(q[0],q[1]):q for q in rows if q[2] or q[4]}
t=collections.Counter()
for d in sorted({q[0] for q in rows}):
    try: cs=json.load(open(R+d+'/cases.json'))
    except Exception: continue
    cur=0
    for c in sorted(cs,key=lambda c:c['row']):
        ws=[(w[:2],int(w[7:],16)) for w in c['writes'] if w[3:6] in('100','500')]
        vals=[cur]+[v for _,v in ws]
        if ws: cur=ws[-1][1]
        both=any(v&0x8040==0x8040 for v in vals)
        q=bad.get((d,c['row'])); m=q[2] if q else []
        t['both' if both else 'not', bool(m)]+=1
        if q and not both: print(d,c['row'],len(m),m[:3],m[-1:],'bst',len(q[4]),c['mode'],'in',hex(vals[0]),ws[:8])
print(t)
