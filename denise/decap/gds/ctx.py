import os as _os; DECAP=_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))
import json,sys
sys.argv=[sys.argv[0]]+sys.argv[1:]; b,d,r,x0,x1=sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]),int(sys.argv[5])
sys.path.insert(0,(DECAP+'/sim')); import replay
o,n,e,_,_=replay.load(f'{b}/o/{d}'); f=lambda v:(v[0] or '???')+(v[1] or '?')
print('x  ',' '.join(f'{x:4d}' for x in range(x0,x1))); print('lay',' '.join(f(n[r][x]) for x in range(x0,x1))); print('rtl',' '.join(f(e[r][x-12]) for x in range(x0,x1)))
c=[c for c in json.load(open((DECAP+'/sim/regress/')+d+'/cases.json')) if c['row']==r][0]; print(c['mode'],c['planes'],'b0',c['b0'],'b1',c['b1'],'b2',c['b2'],'b3',c['b3'],'spr',c['spr']); print(c['pal'])
