"""summ.py <dirs>: rows with RGB / ZD differences and read differences, per directory and in total."""
import io, contextlib, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import replay
T = [0, 0, 0, 0, 0]
for d in sys.argv[1:]:
    with contextlib.redirect_stdout(io.StringIO()) as f:
        bad, res = replay.compare(d, quiet=True)
    out = f.getvalue()
    rg = [r for r, (ok, m, z, b) in res.items() if m]; zd = [r for r, (ok, m, z, b) in res.items() if z and not m]
    bs = [r for r, (ok, m, z, b) in res.items() if b]; T[4] += len(bs)
    rd = out.count('\nread ') + out.startswith('read ')
    T[0] += len(res); T[1] += len(rg); T[2] += len(zd); T[3] += rd
    if '-v' in os.environ.get('SUMM', ''): print(f'{os.path.basename(d)}: rgb rows {rg} zd-only rows {zd} reads bad {rd}' + (f' burst rows {bs}' if bs else ''))
print(f'{T[0]} rows: {T[1]} with RGB differences, {T[2]} with ZD only, {T[3]} read differences, {T[4]} burst differences')
