"""CMOS extraction of the 5719: extract.py in.gds out.txt"""
import sys,collections
import klayout.db as db
src,out=sys.argv[1:3]
ly=db.Layout(); ly.read(src); top=max(ly.top_cells(),key=lambda c:c.bbox().area())
ly.flatten(top.cell_index(),-1,True)
reg=lambda l:db.Region(top.begin_shapes_rec(ly.layer(l,0))).merged()
nw,poly,cont,metal,pp,np=[reg(i) for i in(1,6,9,10,12,13)]
pg=(pp&poly)&nw; ng=(np&poly)-nw
psd=pp-poly; nsd=np-poly
psd_w,ptap=psd&nw,psd-nw; nsd_s,ntap=nsd-nw,nsd&nw
l2n=db.LayoutToNetlist(top.name,ly.dbu)
L=dict(psd=psd_w,ptap=ptap,nsd=nsd_s,ntap=ntap,poly=poly,cont=cont,metal=metal,nwell=nw,pg=pg,ng=ng)
for n,r in L.items(): l2n.register(r,n)
l2n.extract_devices(db.DeviceExtractorMOS3Transistor('P'),{'SD':psd_w,'G':pg,'P':poly,'tS':psd_w,'tD':psd_w,'tG':poly})
l2n.extract_devices(db.DeviceExtractorMOS3Transistor('N'),{'SD':nsd_s,'G':ng,'P':poly,'tS':nsd_s,'tD':nsd_s,'tG':poly})
for r in(psd_w,ptap,nsd_s,ntap,poly,cont,metal,nw): l2n.connect(r)
for r in(psd_w,ptap,nsd_s,ntap,poly,metal): l2n.connect(cont,r)
l2n.connect(ntap,nw)
l2n.extract_netlist()
c=[x for x in l2n.netlist().each_circuit()][-1]
names=collections.defaultdict(set); miss=[]
for lay in(61,30):
    for sh in top.shapes(ly.layer(lay,0)).each():
        if not sh.is_text(): continue
        t=sh.text; s=t.string.strip().rstrip(':'); p=db.Point(t.x,t.y)
        for r in(metal,poly,nsd_s,psd_w):
            n=l2n.probe_net(r,p)
            if n: names[n.cluster_id].add(s); break
        else: miss.append((s,t.x//1000,t.y//1000,lay))
dev=collections.Counter(); 
with open(out,'w') as f:
    nets=list(c.each_net())
    for n in nets:
        bb=l2n.shapes_of_net(n,metal,True).bbox()+l2n.shapes_of_net(n,poly,True).bbox()
        ct=l2n.shapes_of_net(n,cont,True).count()
        f.write(f"N {n.cluster_id} {ct} {bb.left//1000},{bb.bottom//1000},{bb.right//1000},{bb.top//1000} {'|'.join(sorted(names.get(n.cluster_id,[]))) or '-'}\n")
    for d in c.each_device():
        t=[d.net_for_terminal(k) for k in('S','G','D')]; k=d.device_class().name; dev[k]+=1; x=d.trans.disp
        f.write(f"M {k} {' '.join(str(q.cluster_id if q else 0) for q in t)} {d.parameter('W'):g} {d.parameter('L'):g} {x.x:.0f} {x.y:.0f}\n")
print('nets',len(nets),dict(dev)); print('labels on nothing',miss)
print('several names',[sorted(v) for v in names.values() if len(v)>1])
rev=collections.Counter(s for v in names.values() for s in v); print('name on several nets',{s:n for s,n in rev.items() if n>1})
print('stray gates', ((pp&poly)-nw).count(), ((np&poly)&nw).count())
print('l11',[str(b.bbox()) for b in reg(11).each()][:61])
