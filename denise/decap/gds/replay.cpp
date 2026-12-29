#include <array>
#include "nsim.h"
// pads: net at the pad's position, from pins.txt ("NAME netid")
int main(int c,char**v){ // netlist pins sched marks mouse nslots [c7inv cdinv ckinv]
  Sim s; map<string,int> P,Q; {FILE*h=fopen(v[2],"r");char a[64];int i;while(fscanf(h,"%63s %d",a,&i)==2)Q[a]=i;fclose(h);} s.load(v[1],Q["VCC:P"],Q["VSS"]); {FILE*h=fopen(v[2],"r");char a[64];int i;while(fscanf(h,"%63s %d",a,&i)==2)P[a]=s.ix[i];fclose(h);}
  auto rd=[&](const char*f){vector<unsigned> r;FILE*h=fopen(f,"r");unsigned x;while(h&&fscanf(h,"%x",&x)==1)r.push_back(x);if(h)fclose(h);return r;};
  auto sch=rd(v[3]),mk=rd(v[4]),ms=rd(v[5]); int ns=atoi(v[6]); int i7=c>7?atoi(v[7]):0,ic=c>8?atoi(v[8]):0,ik=c>9?atoi(v[9]):0;
  sch.resize(ns+2,0x1fe0000);mk.resize(ns+2,0);ms.resize(ns+2,0);
  int D[16],RG[9],RD[4],GR[4],BL[4]; char b[16]; for(int i=0;i<16;i++){snprintf(b,16,"D%d",i);D[i]=P.at(b);} for(int i=1;i<9;i++){snprintf(b,16,"RGA%d",i);RG[i]=P.at(b);}
  for(int i=0;i<4;i++){snprintf(b,16,"R%d",i);RD[i]=P.at(b);snprintf(b,16,"G%d",i);GR[i]=P.at(b);snprintf(b,16,"B%d",i);BL[i]=P.at(b);}
  int C7=P.at("C7M"),CD=P.at("CDAC"),CK=P.at("CAS*"),CB=P.at("CBL*"),ZD=P.at("ZD"),BS=P.at("BURST*"),M[4]={P.at("M0H"),P.at("M0V"),P.at("M1H"),P.at("M1V")};
  unsigned lf=0x1234567; auto rnd=[&]{lf^=lf<<13;lf^=lf>>17;lf^=lf<<5;return lf&0xffff;};
  auto isrd=[](unsigned a){return a==0xa||a==0xc||a==0xe||a==0x7c;};
  auto db=[&](unsigned x){for(int i=0;i<16;i++)s.pin(D[i],x>>i&1);}; auto dz=[&]{for(int i=0;i<16;i++)s.release(D[i]);};
  auto dg=[&]{unsigned x=0;for(int i=0;i<16;i++)x|=s.st[D[i]]<<i;return x;}; auto ra=[&](unsigned a){for(int i=1;i<9;i++)s.pin(RG[i],a>>i&1);};
  unsigned mv=0; auto mouse=[&](int sel){for(int i=0;i<4;i++)s.pin(M[i],!(mv>>(2*i+(sel?0:1))&1));};
  vector<pair<string,int>> pr; int ps=0,pe=0; if(char*e=getenv("PROBE")){ps=atoi(getenv("PS"));pe=atoi(getenv("PE"));char*q=strdup(e);for(char*t=strtok(q,",");t;t=strtok(0,",")){string z=t;int f=0;if(isdigit(z[0])&&s.ix.count(atoi(t))){pr.push_back({z,s.ix[atoi(t)]});continue;}
    for(int i=0;i<s.n;i++){string m="|"+s.name[i]+"|";if(i!=s.vcc&&i!=s.gnd&&m.find("|"+z+"|")!=string::npos){pr.push_back({z+(f++?"'":""),i});}}}for(auto&p:pr)fprintf(stderr,"%s=%d ",p.first.c_str(),s.id[p.second]);fprintf(stderr,"\n");}
  int last=-1,cnt=0,lb=1; long t0=0; long bad=0;
  ra(0x1fe);db(0);mouse(0);s.pin(CB,1);s.pin(C7,1);s.pin(CD,1);s.pin(CK,1); s.settle(2000);
  unsigned cur=0x1fe0000,prv=cur; const int WU=40;
  for(int k=-WU;k<=ns;k++){ prv=cur; cur=k>=0?sch[k]:0x1fe0000; unsigned pa=prv>>16,ca=cur>>16; long T=(long)(k+WU)*282000;
    if(k>=0){ if(mk[k])printf("%8ld slot %4d  mark row %d\n",T,k,mk[k]-1); mv=ms[k]; }
    for(int t=0;t<16;t++){ long tt=T+t*17625;
      switch(t){ // CCK first, then C7M 7 ns later, mux after 15 ns
        case 0: s.pin(CK,0^ik); bad+=s.settle()<0; s.pin(C7,0^i7); bad+=s.settle()<0; ra(rnd()); if(isrd(pa))dz(); bad+=s.settle()<0; mouse(0); s.pin(CB,!(mv>>8&1)); break;
        case 1: if(!isrd(pa))db(pa!=0x1fe?prv&0xffff:rnd()); break;
        case 2: s.pin(CD,1^ic); break; case 4: s.pin(C7,1^i7); break; 
        case 6: s.pin(CD,0^ic); break;
        case 7: if(k>0&&isrd(pa)){s.settle();printf("%8ld slot %4d  RD %03x zzzz %04x\n",tt,k-1,pa,dg());} break;
        case 8: s.pin(CK,1^ik); bad+=s.settle()<0; s.pin(C7,0^i7); bad+=s.settle()<0; mouse(1); break;
        case 10: s.pin(CD,1^ic); ra(ca); break; case 12: s.pin(C7,1^i7); break; case 14: s.pin(CD,0^ic); break; }
      bad+=s.settle()<0;
      int o=0; for(int i=0;i<4;i++)o|=s.st[RD[i]]<<(8+i)|s.st[GR[i]]<<(4+i)|s.st[BL[i]]<<i; o|=s.st[ZD]<<12;
      if(k>=ps&&k<pe){fprintf(stderr,"%d.%02d ",k,t);for(auto&p:pr)fputc(s.st[p.second]?'1':'.',stderr);fputc('\n',stderr);}
      if(t==3&&getenv("SNAP")){string z=string(",")+getenv("SNAP")+",";if(z.find(","+to_string(k)+",")!=string::npos){fprintf(stderr,"SNAP %d ",k);for(int i=0;i<s.n;i++)fputc('0'+s.st[i],stderr);fputc('\n',stderr);}}
      if(k<0)continue; long ts=tt+14000; if(s.st[BS]!=lb){lb=s.st[BS];printf("%8ld slot %4d  BST %d\n",ts,k,lb);}
      if(o!=last){if(cnt)printf("%8ld slot %4d  rgb %03x %d x%d\n",t0,k,last&0xfff,last>>12,cnt);last=o;t0=ts;cnt=0;} cnt++; } }
  printf("%8ld end rgb %03x %d x%d\n",(long)(ns+WU+1)*282000,last&0xfff,last>>12,cnt);
  fprintf(stderr,"unsettled %ld, longest %ld waves\n",bad,s.maxw); }
