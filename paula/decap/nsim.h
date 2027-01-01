// Switch-level NMOS simulator. Ground beats VCC/pull-up; an undriven group keeps the charge majority.
// Every change takes the RC time of its node: area (gates counted 8x) over the drive of the devices on the way to a rail.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <string>
#include <vector>
#include <map>
#include <queue>
#include <functional>
#include <algorithm>
using namespace std;
struct T{int g,a,b;float s;};
struct Sim{
  int n=0; vector<string> name; vector<int> id; vector<double> cap; map<int,int> ix;
  vector<T> tr; vector<vector<int>> gates; struct C{int t,o;}; vector<vector<C>> chan;
  vector<char> st,force,on,pv; vector<float> pu; vector<int> driver; vector<unsigned> ps; vector<long> pt; int vcc,gnd; vector<int> cur,nxt,seen; int stamp=0; long maxw=0; vector<char> inq;
  double RATIO=getenv("RATIO")?atof(getenv("RATIO")):0.3; double K=0.002; struct Ev{long t;int i;unsigned s;char v;bool operator<(const Ev&o)const{return t>o.t;}}; priority_queue<Ev> q; long now=0;
  void load(const char*f,int V,int G){
    if(getenv("KD"))K=atof(getenv("KD"));
    FILE*h=fopen(f,"r"); static char l[65536],nm[60000]; vector<array<double,5>> ms; vector<char> dep;
    while(fgets(l,sizeof l,h)){
      if(l[0]=='N'){int i;double a;sscanf(l,"N %d %lf %*s %s",&i,&a,nm);ix[i]=n++;id.push_back(i);cap.push_back(a);name.push_back(nm);}
      else if(l[0]=='M'){char k[8];int s,g,d;double w,L;sscanf(l,"M %s %d %d %d %lf %lf",k,&s,&g,&d,&w,&L);ms.push_back({(double)s,(double)g,(double)d,w,L});dep.push_back(k[0]=='D');}}
    fclose(h); vcc=ix[V];gnd=ix[G]; gates.resize(n);chan.resize(n);pu.assign(n,0);driver.assign(n,-1);
    for(size_t i=0;i<ms.size();i++){int s=ix[(int)ms[i][0]],g=ix[(int)ms[i][1]],d=ix[(int)ms[i][2]]; float wl=ms[i][3]/ms[i][4];
      cap[g]+=ms[i][3]*ms[i][4]*8; if(s==d)continue;
      if(dep[i]){ if(s==vcc){pu[d]+=wl;if(g!=d)driver[d]=g;continue;} if(d==vcc){pu[s]+=wl;if(g!=s)driver[s]=g;continue;} g=vcc; if(s==gnd||d==gnd)continue; }
      if(g==gnd)continue;
      int t=tr.size();tr.push_back({g,s,d,wl});gates[g].push_back(t);chan[s].push_back({t,d});chan[d].push_back({t,s});}
    st.assign(n,0);pv.assign(n,0);ps.assign(n,0);pt.assign(n,0);force.assign(n,0);on.assign(tr.size(),0);seen.assign(n,0);inq.assign(n,0);
    st[vcc]=1;force[vcc]=force[gnd]=1; for(int t:gates[vcc])on[t]=1; for(int i=0;i<n;i++)touch(i);
  }
  void touch(int i){if(!inq[i]&&!force[i]){inq[i]=1;nxt.push_back(i);}}
  void pin(int i,int v){ if(!force[i]||st[i]!=v){force[i]=1;ps[i]++; if(st[i]!=v)setn(i,v); for(auto&c:chan[i])if(on[c.t])touch(c.o);} }
  void release(int i){ if(force[i]){force[i]=0;touch(i);} }
  void setn(int i,char v){st[i]=v;pv[i]=v;for(int t:gates[i]){on[t]=v;touch(tr[t].a);touch(tr[t].b);}}
  vector<int> grp;
  void eval(){ cur.swap(nxt);nxt.clear();for(int i:cur)inq[i]=0; stamp++;
    for(int s:cur){ if(seen[s]==stamp||force[s])continue; grp.clear();grp.push_back(s);seen[s]=stamp; double g=0,u=0,c=0,hi=0;
      for(size_t k=0;k<grp.size();k++){int x=grp[k]; c+=cap[x]; if(st[x])hi+=cap[x]; u+=pu[x]*0.5;
        for(auto&e:chan[x])if(on[e.t]){int o=e.o; if(force[o]){(st[o]?u:g)+=tr[e.t].s*(st[o]?0.5:1);continue;} if(seen[o]!=stamp){seen[o]=stamp;grp.push_back(o);}}}
      char v; bool drv=true; if(g>0)v=0;else if(u>0)v=1;else{v=hi*2>c;drv=false;} const char v0=v;
      // A long way to ground against the node's own pull-up does not get it below the threshold
      auto weak=[&](int x){return pu[x]>0&&(driver[x]<0||st[driver[x]])&&R[x]*pu[x]>RATIO;};
      bool some_weak=false;
      if(drv){ // resistance from the winning rail to each node, through the pass devices
        dq.clear(); if(R.empty())R.assign(n,0); for(int x:grp){double y=0; if(v)y=pu[x]*0.5; for(auto&e:chan[x])if(on[e.t]&&force[e.o]&&st[e.o]==v)y+=tr[e.t].s*(v?0.5:1); R[x]=y>0?1/y:1e30; if(y>0)dq.push_back({R[x],x});}
        make_heap(dq.begin(),dq.end(),greater<>()); while(!dq.empty()){pop_heap(dq.begin(),dq.end(),greater<>());auto p=dq.back();dq.pop_back(); if(p.first>R[p.second])continue;
          if(!v&&weak(p.second)){some_weak=true;continue;}   // and nothing behind it sees the ground
          for(auto&e:chan[p.second])if(on[e.t]&&!force[e.o]){double r=p.first+1/tr[e.t].s; if(r<R[e.o]){R[e.o]=r;dq.push_back({r,e.o});push_heap(dq.begin(),dq.end(),greater<>());}}} }
      // Elmore: each node that changes counts with the part of the way it shares
      auto delay=[&](int x){ double t=0; for(int y:grp)if(st[y]!=v)t+=cap[y]*min(R[x],R[y]); return K*t; };
      for(int x:grp){ char v=!v0&&some_weak&&(R[x]>=1e30||weak(x))?1:v0; if(st[x]==v){ if(pv[x]!=st[x]){ps[x]++;pv[x]=st[x];} } else{long t=now+1+(long)(drv&&R[x]<1e30?delay(x):K*50); if(pv[x]!=v||!pend(x)||t<pt[x]){ps[x]++;pv[x]=v;pt[x]=t;q.push({t,x,ps[x],v});}} } } }
  vector<double> R; vector<pair<double,int>> dq;
  bool pend(int x){return pv[x]!=st[x];}
  int settle(long lim=200000){ long t0=now; eval(); while(!q.empty()){ now=q.top().t; while(!q.empty()&&q.top().t==now){Ev e=q.top();q.pop(); if(e.s!=ps[e.i]||force[e.i]||st[e.i]==e.v)continue; setn(e.i,e.v);} eval();
      if(now-t0>lim){fprintf(stderr,"no settle e.g. %d %s\n",id[q.empty()?0:q.top().i],q.empty()?"":name[q.top().i].substr(0,60).c_str());while(!q.empty())q.pop();for(int i=0;i<n;i++)pv[i]=st[i];return -1;} }
    if(now-t0>maxw)maxw=now-t0; return now-t0;}
};
