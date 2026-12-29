import sys; sys.argv=[sys.argv[0],sys.argv[1],'0']+sys.argv[2:]
b=[int(x) for x in sys.argv[3:7]]; sys.argv=sys.argv[:3]
exec(open('lg.py').read().split("if __name__")[0])
# nets with a load or a pass-source whose pulldown devices lie in the box
s=set()
for i,m in enumerate(M):
    x,y=float(m[6]),float(m[7])
    if b[0]<=x<=b[2] and b[1]<=y<=b[3]:
        for q in(m[1],m[3]):
            if q not in(VCC,VSS) and not isint(q): s.add(q)
for n in sorted(s,key=lambda n:bb[n][0]):
    print(show(n)[:420]); print('      ->',' '.join(sorted({lab(M[i][1]) if M[i][1] not in(VCC,VSS) else lab(M[i][3]) for i in gs[n]}-{lab(n)})[:10]))
