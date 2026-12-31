"""den.py netdir build : rerun only denise.sv against stored layout net.logs, fast compare at -12"""
import os as _os; DECAP=_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))
import os,sys,subprocess,concurrent.futures as cf,collections,re,json
D=(DECAP+'/sim'); sys.path.insert(0,D); import replay
W,b=map(os.path.abspath,sys.argv[1:3]); R=D+'/regress'; T=b+'/o'; S0=12
def one(d):
    o=f'{T}/{d}'; r=f'{R}/{d}'; os.makedirs(o,exist_ok=True); nr=open(f'{r}/info.txt').read().split()[1]
    if not os.path.exists(o+'/net.log'): os.symlink(f'{W}/{d}/net.log',o+'/net.log')
    with open(f'{o}/den.log','w') as f: subprocess.run([f'{b}/vobj/Vreplay_tb',f'+trace={r}/denise.tsv',f'+height={nr}',f'+out={o}/denise.ppm',f'+zdout={o}/denise.zd',f'+bstout={o}/denise.bst','+x2'],stdout=f,stderr=subprocess.STDOUT)
    order,net,den,nrd,drd=replay.load(o); nb,db=replay.load.bst
    if os.path.exists(f'{r}/cases.json'):
        bare={c['row'] for c in json.load(open(f'{r}/cases.json')) if any(w.startswith('00:03e') for w in c.get('writes',[]))}; order=[q for q in order if q not in bare]
    out=[]
    for q in order:
        n,e=net[q],den[q]; X=range(S0,len(n))
        out.append((d,q,[x for x in X if n[x][0] is not None and n[x][0]!=e[x-S0][0]],[x for x in X if n[x][1] is not None and e[x-S0][1] is not None and n[x][1]!=e[x-S0][1]],
          [x for x in X if nb.get(q) and nb[q][x] is not None and nb[q][x]!=db[q][x-S0]]))
    rd=[(d,i,hex(a[0]),a[1],c[1]) for i,(a,c) in enumerate(zip(nrd,drd)) if a[0]!=c[0] or any(x!=y and x not in 'xz' for x,y in zip(a[1],c[1]))]
    return out,rd,len(nrd)
if __name__=='__main__':
    ds=sorted(d for d in os.listdir(R) if os.path.exists(f'{R}/{d}/net.log')); 
    if os.environ.get('ONLY'): ds=os.environ['ONLY'].split(',')
    with cf.ProcessPoolExecutor(8) as ex: res=list(ex.map(one,ds))
    rows=[r for o,_,_ in res for r in o]; rd=[x for _,q,_ in res for x in q]
    w=collections.defaultdict(lambda:[0]*8)
    for d,q,m,z,bm in rows:
        k=re.sub(r'_?s?\d+(_\d+)?$','',d)
        for a in(k,'ALL'):
            for i,v in enumerate([1,bool(m),len(m),bool(z),len(z),bool(bm),len(bm)]): w[a][i]+=v
    for x in rd: w['ALL'][7]+=1; w[re.sub(r'_?s?\d+(_\d+)?$','',x[0])][7]+=1
    print('family rows rgbrows px zdrows px bstrows px reads'); [print(f'{k:9s}',*v) for k,v in sorted(w.items())]; print('reads total',sum(n for *_,n in res))
    json.dump([rows,rd],open(b+'/res.json','w'))
