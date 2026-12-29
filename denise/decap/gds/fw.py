import sys
A=sys.argv[1:];sys.argv=['x','denise.txt','0']
exec(open('lg.py').read().split("if __name__")[0])
stop={n for n in nm if len(gs[n])>150}
lev=A[1:];seen=set(lev)
for d in range(int(A[0])):
    nx=[]
    for n in lev:
        print(d,show(n)[:330])
        for m in gs[n]:
            for o in(M[m][1],M[m][3]):
                if o not in(VCC,VSS) and o not in seen and o not in stop: seen.add(o);nx.append(o)
        for m in ds[n]:
            o=oth(m,n)
            if M[m][2] in stop and o not in seen and o not in stop and o not in(VCC,VSS): seen.add(o);nx.append(o)
    lev=nx[:60]
