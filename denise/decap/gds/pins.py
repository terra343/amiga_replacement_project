import klayout.db as db,sys,subprocess
# pad name -> net, by the bond pad next to each pad text
T=[l.split()[3:6] for l in open('padtxt.txt') if l.startswith('T PADTEXT')]; G=[tuple(map(float,l.split()[1:5])) for l in open('padtxt.txt') if l.startswith('G ')]
G=[g for g in G if g[2]>100000]; N={}
for l in open('denise.txt'):
    f=l.split()
    if f[0]=='N': N[int(f[1])]=(f[3],f[4])
import collections
dx,dy=356500+2707000,6634500-2715000
used=set(); out={}
for n,x,y in T:
    x=float(x)+dx;y=float(y)+dy; d,g=min(((x-a[0])**2+(y-a[1])**2,a) for a in G); out[n]=(g,d**.5)
import json; json.dump(out,open('pads.json','w'))
bad=[(n,v) for n,v in out.items() if v[1]>120000]; print(len(out),len({v[0] for v in out.values()}),'far',bad)
