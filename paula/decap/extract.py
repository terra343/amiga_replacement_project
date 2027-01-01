"""Flat NMOS extraction: python extract.py in.gds out.txt LABELLAYERS [flags]"""
import sys,collections
import klayout.db as db
src,out=sys.argv[1:3]; lab=[int(x) for x in sys.argv[3].split(',')]
ly=db.Layout(); ly.read(src); top=max(ly.top_cells(),key=lambda c:c.bbox().area())
print('tops',[c.name for c in ly.top_cells()],'using',top.name,top.bbox(),'dbu',ly.dbu)
ly.flatten(top.cell_index(),-1,True)
def reg(l):
    r=db.Region(top.begin_shapes_rec(ly.layer(l,0)))+db.Region(top.begin_shapes_rec(ly.layer(l,1))); r.merged_semantics=True; r.merge(); return r
diff,impl,bc,poly,cont,metal=[reg(i) for i in range(1,7)]
gate=(diff&poly)-bc; sd=diff-gate; bc=bc&poly&diff; bc.merge(); cont=cont&metal; dep=gate&impl; enh=gate-impl
l2n=db.LayoutToNetlist(top.name,ly.dbu)
for r,n in((sd,'sd'),(poly,'poly'),(bc,'bc'),(cont,'cont'),(metal,'metal'),(dep,'dep'),(enh,'enh')): l2n.register(r,n)
for nm,g in(('ENH',enh),('DEP',dep)):
    l2n.extract_devices(db.DeviceExtractorMOS3Transistor(nm),{'SD':sd,'G':g,'P':poly,'tS':sd,'tD':sd,'tG':poly})
for r in(sd,poly,bc,cont,metal): l2n.connect(r)
for a,b in((poly,bc),(sd,bc),(sd,cont),(poly,cont),(cont,metal)): l2n.connect(a,b)
l2n.extract_netlist()
nl=l2n.netlist(); c=[x for x in nl.each_circuit()][-1]
names=collections.defaultdict(set); miss=[]
for L in lab:
    for sh in top.shapes(ly.layer(L,0)).each():
        if not sh.is_text(): continue
        t=sh.text; s=t.string.strip().replace(' ','_'); p=db.Point(t.x,t.y); hit=None
        for r in(metal,poly,sd):
            n=l2n.probe_net(r,p)
            if n: hit=n; break
        if hit: names[hit.cluster_id].add(s)
        else: miss.append((s,t.x,t.y,L))
# A colon after a name: parts that are only connected outside of the layout, by the substrate or the package
join={}; byname=collections.defaultdict(list)
for k,v in names.items():
    for s in v:
        if s.endswith(':'): byname[s].append(k)
for v in byname.values(): join.update({k:min(v) for k in v})
names={k:{s.rstrip(':') for s in v} for k,v in names.items()}
num=lambda q:join.get(q.cluster_id,q.cluster_id) if q else 0
with open(out,'w') as f:
    nn=0
    for n in c.each_net():
        if num(n)!=n.cluster_id: continue
        a=sum(l2n.shapes_of_net(n,r,True).area() for r in(metal,poly,sd))
        bb=l2n.shapes_of_net(n,metal,True).bbox()+l2n.shapes_of_net(n,poly,True).bbox()+l2n.shapes_of_net(n,sd,True).bbox()
        f.write(f"N {n.cluster_id} {int(a*ly.dbu**2)} {bb.left},{bb.bottom},{bb.right},{bb.top} {'|'.join(sorted(names.get(n.cluster_id,[]))) or '-'}\n"); nn+=1
    cnt=collections.Counter()
    for d in c.each_device():
        t=[d.net_for_terminal(k) for k in('S','G','D')]; 
        w,l=d.parameter('W'),d.parameter('L'); k=d.device_class().name; cnt[k]+=1
        x=d.trans.disp
        f.write(f"M {k} {' '.join(str(num(q)) for q in t)} {w:g} {l:g} {x.x:g} {x.y:g}\n")
    for m in miss: f.write("L %s %d %d %d\n"%m)
print('nets',nn,'devices',dict(cnt),'named',len(names),'labels off any conductor',len(miss))
import json,os
if os.path.exists('pads.json') and len(sys.argv)>4:
    with open(sys.argv[4],'w') as f:
        for n,(g,d) in json.load(open('pads.json')).items():
            q=l2n.probe_net(metal,db.Point(int(g[0]),int(g[1]))); f.write(f"{n} {q.cluster_id if q else 0}\n")
multi=[(k,v) for k,v in names.items() if len(v)>1]
print('nets with several names',len(multi)); 
for k,v in sorted(multi,key=lambda x:-len(x[1]))[:60]: print('  ',k,sorted(v)[:24])
rev=collections.defaultdict(set)
for k,v in names.items():
    for s in v: rev[s].add(k)
print('names on several nets',{s:len(v) for s,v in rev.items() if len(v)>1})
