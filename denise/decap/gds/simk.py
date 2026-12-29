import os as _os; DECAP=_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))
import os,sys,shutil,subprocess,io,contextlib,re,concurrent.futures as cf
DEC=DECAP; sys.path.insert(0,DEC+'/sim'); import replay
S=os.path.dirname(os.path.abspath(__file__)); R=DEC+'/sim/regress'; W=sys.argv[1] if len(sys.argv)>1 else S+'/reg'; extra=sys.argv[2:]
replay.DEN_OFF=-6.0
b=os.environ.get('VOBJ') or R+'/_build'
ds=sorted(d for d in os.listdir(R) if os.path.exists(f'{R}/{d}/net.log'))
def one(d):
    o=f'{W}/{d}'; os.makedirs(o,exist_ok=True); r=f'{R}/{d}'; ns,nr=open(f'{r}/info.txt').read().split()
    for f in('cases.json',):
        if os.path.exists(f'{r}/{f}'): shutil.copy(f'{r}/{f}',o)
    with open(f'{o}/net.log','w') as f, open(f'{o}/err','w') as e: subprocess.run([S+'/replay',S+'/denise.txt',S+'/pins.txt',f'{r}/sched.hex',f'{r}/marks.hex',f'{r}/mouse.hex',ns]+extra,stdout=f,stderr=e)
with cf.ThreadPoolExecutor(8) as ex: list(ex.map(one,ds))
