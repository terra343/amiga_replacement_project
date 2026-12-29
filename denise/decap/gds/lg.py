"""lg.py netlist depth net... : print each net as gates (NMOS): pulldown expr, pass devices, loads"""
import sys,collections
f,depth=sys.argv[1],int(sys.argv[2]); N={};nm={};bb={};M=[]
for l in open(f,errors='replace'):
    p=l.split()
    if not p: continue
    if p[0]=='N': nm[p[1]]=p[4]; bb[p[1]]=tuple(int(x)//1000 for x in p[3].split(','))
    elif p[0]=='M': M.append(p[1:])
cnt=collections.Counter()
ds=collections.defaultdict(list); gs=collections.defaultdict(list)
for i,(k,s,g,d,w,l,x,y) in enumerate(M):
    cnt[s]+=1;cnt[d]+=1; ds[s].append(i); ds[d].append(i); gs[g].append(i)
r=[a for a,_ in cnt.most_common(2)]
dep=collections.Counter(q for m in M if m[0]=='DEP' for q in(m[1],m[3])); VCC=max(r,key=lambda a:dep[a]); VSS=[a for a in r if a!=VCC][0]
lab=lambda n:'VCC' if n==VCC else 'GND' if n==VSS else (nm[n].split('|')[0]+'#'+n if nm.get(n,'-')!='-' else '#'+n)
load=set()
for m in M:
    if m[0]=='DEP' and VCC in(m[1],m[3]): load.add(m[3] if m[1]==VCC else m[1])
def oth(i,n): return M[i][3] if M[i][1]==n else M[i][1]
def isint(n): # series node: no load, no gate, small
    return n not in load and not gs[n] and n not in(VCC,VSS) and nm.get(n,'-')=='-'
def pd(n,seen=()):
    out=[]
    for i in ds[n]:
        if M[i][0]=='DEP' : continue
        o=oth(i,n)
        if o==n or o in seen: continue
        g=lab(M[i][2])
        if o==VSS: out.append(g)
        elif o==VCC: out.append('UP:'+g)
        elif isint(o):
            s=pd(o,seen+(n,)); 
            if s: out.append(g+'&('+'|'.join(s)+')')
        else: out.append(f'<{lab(o)} if {g}>')
    return sorted(set(out))
def show(n):
    e=pd(n); 
    dd=[f'DEP[g={lab(M[i][2])} to {lab(oth(i,n))}]' for i in ds[n] if M[i][0]=='DEP' and oth(i,n)!=VCC]
    return f"{lab(n)} {bb[n]} {'!' if n in load else '~'}( {' | '.join(e)} ) {' '.join(dd)}"
if __name__=='__main__':
    todo=[]
    for a in sys.argv[3:]:
        todo+= [a] if a in nm else [n for n in nm if a in nm[n].split('|')]
    seen=set(todo); lev=todo
    import re
    stop={n for n in nm if len(gs[n])>150}|{n for n in nm if nm[n].split('|')[0] in('PH1','PH2','PHI1','PHI2')}
    seen|=stop
    for d in range(depth+1):
        nx=[]
        for n in lev:
            s=show(n); print('  '*d+s[:700]); 
            print('  '*d+'   -> gates of',sorted({lab(M[i][1]) if M[i][1] not in(VCC,VSS) else lab(M[i][3]) for i in gs[n]})[:14])
            for q in re.findall(r'#(\d+)',s):
                if q not in seen: seen.add(q); nx.append(q)
        lev=nx
