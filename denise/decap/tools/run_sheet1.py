import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from eagle import Sch
from netbuild import Netlist
from emit import Emitter, sanitize
from check import analyse
SCH = sys.argv[1]; OUT = sys.argv[2]
sch = Sch(SCH); nl = Netlist(sch, 0)
import fixups
nl.attach_labels(overrides=fixups.LABEL_AT)
for _n, _x, _y in fixups.EXTRA_LABELS: nl.add_label(_n, _x, _y)
from rects import find_rects, minimal_rects
from clone import Cloner
import clone_spec
M = minimal_rects(find_rects(nl.sh.l94))

import fixups
def build(local=()):
    nl.merge_names(local=local, bridges=fixups.BRIDGES, aliases=fixups.ALIASES)
    c = Cloner(nl); clone_spec.apply(nl, c, M)
    nl.virtual = c.virtual
    return c
pads = []
for t in nl.sh.texts:
    if t.get('layer') == '94' and t.text == 'PAD':
        x, y = float(t.get('x')), float(t.get('y'))
        best = None
        for t2 in nl.sh.texts:
            if t2.get('layer') != '91' or not t2.text: continue
            d = abs(float(t2.get('x')) - x) + abs(float(t2.get('y')) - y)
            if d < 16 and (best is None or d < best[0]): best = (d, t2.text.strip(), float(t2.get('x')), float(t2.get('y')))
        if best: pads.append(best[1:])
nl.merge_names(isolate={p for p in pads})
cloner = build()

def short_names():
    drv, load, sw, shorts, undriven = analyse(nl)
    names = set()
    for r in list(shorts) + list(nl.selfloop):
        for m in nl.groups()[r]:
            if m[0] == 'S': names |= nl.seglabels.get(m, set())
    return names, shorts
local = set()
for it in range(4):
    names, shorts = short_names()
    if not names - local: break
    shorts = dict(shorts)
    local |= names
    cloner = build(local)
print('local names', sorted(local))
from matrix import matrix_transistors
tr, badm = matrix_transistors(nl)
seg_of = {(n, x, y): k for n, x, y, k in nl.attach}
forced = {}
for n, x, y in pads:
    k = seg_of.get((n, x, y))
    if k is not None: forced[nl.uf.find(k)] = sanitize(n)
em = Emitter(nl, ports=[sanitize(p[0]) for p in pads], forced=forced)
em.pin_rename = dict(fixups.PIN_RENAME)
from muxes import find_muxes
muxl = find_muxes(nl, M)
for m in muxl:          # stacked muxes share the select lines of their neighbour
    if not m['sel']:
        nb = [o for o in muxl if o['sel'] and abs(o['rect'][0] - m['rect'][0]) < 0.1 and len(o['ins']) == len(m['ins'])]
        if nb: m['sel'] = min(nb, key=lambda o: abs(o['rect'][1] - m['rect'][1]))['sel']
mux_items = ['  // hand-drawn multiplexers (input 0 = top circle)']
for i, m in enumerate(muxl):
    r = m['rect']; n = len(m['ins'])
    sels = ['S2', 'S1', 'S0'] if n == 8 else ['S1', 'S0']
    ins = [em.net(k) if k else "1'bz" for k in m['ins']]
    perm = fixups.MUX_PERM.get(em.net(m['out']))
    if perm: ins = [ins[p] for p in perm]
    args = [em.net(m['out'])] + [em.net(m['sel'][s]) for s in sels] + ins
    em.extra_drv.add(args[0])
    mux_in = globals().setdefault('mux_in', [])
    mux_in += [(f'hm{i}', m['sel'][s]) for s in sels] + [(f'hm{i}', k) for k in m['ins'] if k]
    mux_items.append(f"  mux{n} hm{i}({', '.join(args)}); // @({(r[0]+r[2])/2:.2f},{(r[1]+r[3])/2:.2f})" + (' (inputs reordered, see fixups)' if perm else ''))
# ---- 9h colour output: replaced by the block drawn in full on detail sheet 78
import re, replace_spec as RS
nl78 = Netlist(sch, RS.SHEET_9H); nl78.attach_labels(); nl78.merge_names()
em78 = Emitter(nl78)
em78.spdt_swap = RS.SWAP_9H
em78.pin_rename = dict(RS.STREAM_SWAP_9H)
em78.big_nodes = {f'R{i}' for i in range(4)}    # 74125 pad driver inputs: hold through charge sharing
r = RS.REGION_9H
with open(os.path.join(os.path.dirname(OUT), 'blk_9h_gun.v'), 'w') as f:
    info78 = em78.emit('c9h_gun', f, select=lambda p, g, op, xy: r[0] < xy[0] < r[2] and r[1] < xy[1] < r[3], label_ports=True)
names = set(em.name.values())
gun_items = ['  // 9h colour output per gun (gen/blk_9h_gun.v, from detail sheet 78)']
for c, clk, (lo, tl, _tr) in RS.GUNS:
    def m(p):
        if p in RS.INTERNAL_9H: return ''
        mm = re.fullmatch(r'([NSM]?)R([0-3])', p)
        n = f'{mm.group(1)}{c}{mm.group(2)}' if mm else {'S_HRES1': 'S_HRES', 'n_9IQ1': clk, 'n_9NQ3': RS.HAM_SEL[c]}.get(p, p)
        if n not in names: raise SystemExit(f'9h port {p} -> {n}: no such net on the cheat sheet')
        return n
    gun_items.append(f"  c9h_gun u9h_{c}({', '.join(f'.{p}({m(p)})' for p in info78['ports'])}); // @(1600,{(lo + tl) / 2:.2f})")
    em.extra_drv |= {f'{c}{i}' for i in range(4)}
# ---- colour RAM banks (behavioural, lib/colour_ram.v): N = COLOR16-31, S and M = COLOR00-15
ram_items = ['  // colour RAM black boxes (lib/colour_ram.v)']
for bank, pfx, a, b0 in ((1, 'N', 'CNA', 'n_IC13268_G_1_D'), (0, 'S', 'CSA', 'n_IC13266_G_1_D'), (0, 'M', 'CMA', 'n_IC13267_G_1_D')):
    outs = [f'{pfx}B{i}' for i in (1, 2, 3)] + [f'{pfx}G{i}' for i in range(4)] + [f'{pfx}R{i}' for i in range(4)] + [f'{pfx}T2', f'{pfx}T1']
    for n in outs + [b0]:
        if n not in names: raise SystemExit(f'colour RAM net {n} missing')
    em.extra_drv |= set(outs) | {b0}
    ram_items.append(f"  colour_ram #({bank}) ram_{pfx}(.CK1(CK1), .C7M1(C7M1), .C7M2(C7M2), "
        + ', '.join(f'.RGA{k}(RGA{k}__1)' for k in range(8, 0, -1))
        + ", .D({" + ', '.join(f'D{k}in' for k in range(15, -1, -1)) + "}), "
        + ', '.join(f'.A{k}({a}{k})' for k in (3, 2, 1, 0)) + f", .b0_pre({b0}), "
        + ', '.join(f'.{o[1:]}({o})' for o in outs) + "); // @(1060,700)")
# ---- horizontal counter bits 2..7: binary increment patch (see replace_spec)
hc_items = ['  // PATCH horizontal counter carry chain (replace_spec.HCOUNT_*): not as drawn']
q = [em.pin('IC12560', 'C', 'I1'), em.pin('IC12560', 'C', 'I0'), em.pin('IC12562', 'B', 'I0')]   # H0 phase, bit0, bit1
for k in range(1, 7):
    qk = em.pin(f'IC12562__hcount_{k}', 'B', 'I0'); sk = em.pin(f'IC12562__hcount_{k}', 'B', 'O')
    hc_items.append(f"  assign #1 {sk} = {qk} ^ ({' & '.join(q)}); // @(-1214.12,{375.92 - 10 * k:.2f})")
    em.extra_drv.add(sk); q.append(qk)
# ---- HAM B6 control: add the C7M2 stage the B5 path has (fixups.HAM_B6_LATCH)
d6 = em.pin(fixups.HAM_B6_LATCH, 'G$1', 'D'); pre6 = 'n_HAM_B6_C7M2'
em.pin_rename[(fixups.HAM_B6_LATCH, d6)] = pre6
fx_items = ['  // PATCH HAM B6 control: C7M2 stage missing from the drawing (fixups.HAM_B6_LATCH)',
            f'  latch_d fx_ham_b6(.d({d6}), .c(C7M2), .q({pre6})); // @(975.36,-500.38)']
em.extra_drv.add(pre6); em.extra_wires.add(pre6)
em.pin_rename[(fixups.CNI_GATE, fixups.CNI_EN)] = 'n_CNI_EN'
fx_items += [f'  pullup({n}); // PATCH decoder column pull-up not drawn (fixups.MISSING_PULLUPS)' for n in fixups.MISSING_PULLUPS]
em.extra_drv |= set(fixups.MISSING_PULLUPS)
from emit import all_insts
fx_items.append('  // PATCH BPLCON2 latch outputs inverted (fixups.BPLCON2_INVERTED)')
for (p, g, op) in all_insts(nl):
    if sch.parts[op].get('deviceset') == '74*1G373' and em.pin(p, g, 'C') == fixups.BPLCON2_INVERTED:
        q = em.pin(p, g, 'Q'); qi = f'n_{q}_true'
        em.pin_rename[(p, q)] = qi
        fx_items.append(f'  not #1 fx_inv_{q}({q}, {qi});')
        em.extra_drv.add(q); em.extra_wires.add(qi)
fx_items.append('  // PATCH HIRES+SHRES: SHRES wins, HIRES is gated by ~SHRES at the latch (fixups.HRES_GATED)')
for (p, g, op) in all_insts(nl):
    if sch.parts[op].get('deviceset') == '74*1G373' and em.pin(p, g, 'C') == 'cBPLCON0' and em.pin(p, g, 'Q') == fixups.HRES_GATED:
        q = em.pin(p, g, 'Q'); qr = f'n_{q}_raw'
        em.pin_rename[(p, q)] = qr
        fx_items.append(f'  assign #1 {q} = {qr} & ~SHRES;')
        em.extra_drv.add(q); em.extra_wires.add(qr)
fx_items += ['  // PATCH lores N-bank playfield bits only when the playfield is in front (fixups.CNI_GATE)',
             f'  assign #1 n_CNI_EN = {fixups.CNI_EN} & {fixups.PF_FRONT}; // @(706.12,715)']
em.extra_drv.add('n_CNI_EN'); em.extra_wires.add('n_CNI_EN')
# ---- corrections from the 8373R4 layout
fx_items += ['  // PATCH clock generator: inverter missing in front of C7M1/C7M2/CK1/CK2 (fixups.C7M_INV)',
             f'  not #1 fx_c7m_inv({fixups.C7M_INV}, n_IC12723_F_I);',
             '  // PATCH SHRES priority: second pixel lanes only for p2/p3, PF2P for p0 (fixups.P23_LANES, P0_PF2P)']
em.extra_drv.add(fixups.C7M_INV); em.extra_wires.add(fixups.C7M_INV)
for _net, (_new, _expr) in fixups.P23_LANES.items():
    em.pin_rename[(fixups.P23_GATE, _net)] = _new
    fx_items.append(f'  assign #1 {_new} = ~({_expr});')
    em.extra_drv.add(_new); em.extra_wires.add(_new)
_op, _q = fixups.P0_PF2P
em.pin_rename[(_op, _q)] = f'{_q}_raw'
fx_items.append(f'  assign #1 {_q} = {_q}_raw | S_HRES;')
em.extra_drv.add(_q); em.extra_wires.add(f'{_q}_raw')
# ---- sprites: only sprite 0 (control 6a/6c, data 6d/6e) and sprite 4's data are
# drawn.  Sprite 0's blocks become modules (gen/blk_sprite.v) instantiated for
# the empty strips; the missing register clockogators are generated like R3334.
names = set(em.name.values())
ems = Emitter(nl, ports=[sanitize(p[0]) for p in pads], forced=forced)
ems.pin_rename = dict(fixups.PIN_RENAME)
em.latch_clk[fixups.SPR_MATCH_LATCH] = ems.latch_clk[fixups.SPR_MATCH_LATCH] = fixups.SPR_MATCH_CLOCK
spr_mods = {}
with open(os.path.join(os.path.dirname(OUT), 'blk_sprite.v'), 'w') as f:
    for mname, (x1, y1, x2, y2) in RS.SPRITE_BLOCKS.items():
        spr_mods[mname] = ems.emit(mname, f, select=lambda p, g, op, xy: x1 <= xy[0] <= x2 and y1 <= xy[1] <= y2,
                                   label_ports=True)['ports']
def spr_net(p, n, mname):
    if p in ('vcc', 'gnd'): return p
    if n >= 4 and p == 'S_HRES': return 'gnd'            # 8373: sprites 4-7 have no SHRES split
    if n >= 4 and p in ('S0_A14', 'S0_B14'): return ''
    q = p.replace('SPR0', f'SPR{n}').replace('S0_', f'S{n}_')
    if q == p and re.search(r'SPR0|S0_', p): raise SystemExit(p)
    if q not in names and q != p: em.extra_wires.add(q)
    elif q not in names: raise SystemExit(f'sprite port {p}: no such net')
    return q
spr_items = ['  // sprites 1-7 (gen/blk_sprite.v, copies of sprite 0; see replace_spec.SPRITE_BLOCKS)']
for n in range(1, 8):
    for mname, ports in spr_mods.items():
        if n == 4 and mname == 'spr_data': continue      # drawn (6i, no SHRES switch)
        conn = {p: spr_net(p, n, mname) for p in ports}
        spr_items.append(f"  {mname} u{mname}{n}({', '.join(f'.{p}({c})' for p, c in conn.items())});")
        em.extra_drv |= {conn[p] for p in ports if re.fullmatch(r'(is_?SPR0|S0_[AB]1[45])', p)} - {''}
spr_items.append('  // PATCH sprite register clockogators (only cSPR0DATA/B drawn: R3334/R3335)')
for n in range(8):
    for reg in ('POS', 'CTL', 'DATA', 'DATB'):
        if n == 0 and reg in ('DATA', 'DATB'): continue
        c, d, gt = f'cSPR{n}{reg}', f'SPR{n}{reg}', f'g_cSPR{n}{reg}'
        if d not in names: raise SystemExit(f'decoder output {d} missing')
        spr_items += [f'  tranif1 cg_{c}_ck(CK1, {c}, {gt});', f'  tranif1 cg_{c}_dis({c}, gnd, CK2);',
                      f'  bootstrap cg_{c}_bs(.d({d}), .clk(CK1), .q({gt}));', f'  keeper kcg_{c}({c});']
        em.extra_wires |= {c, gt}; em.extra_drv |= {c, gt}
# ---- joystick counters (replace_spec.JOY_*): upper bits of JOY1DAT, all of JOY0DAT
joy_mods = {}
with open(os.path.join(os.path.dirname(OUT), 'blk_joy.v'), 'w') as f:
    in_lo = lambda p, g, op, xy: p is not None and any(x1 <= xy[0] <= x2 and y1 <= xy[1] <= y2 for x1, y1, x2, y2 in RS.JOY_LO)
    joy_mods['joy_lo'] = ems.emit('joy_lo', f, select=in_lo, label_ports=True)['ports']
    for mname, cell in (('joy_cell_a', RS.JOY_CELL_A), ('joy_cell_b', RS.JOY_CELL_B)):
        joy_mods[mname] = ems.emit(mname, f, select=lambda p, g, op, xy, c=cell: p is not None and f'{p}.{g}' in c,
                                   label_ports=True)['ports']
print('joy module ports', {k: len(v) for k, v in joy_mods.items()})
JOY_SHARED = {'CAS1', 'CAS2', 'CASIN', 'JCW', 'vcc', 'gnd'}
joy_items = ['  // joystick counters (gen/blk_joy.v; see replace_spec.JOY_*)']
def joy_inst(mname, iname, conn):
    ports = joy_mods[mname]
    if set(conn) != set(ports): raise SystemExit(f'{iname}: ports {sorted(ports)} vs {sorted(conn)}')
    for c in conn.values():
        if c not in names: em.extra_wires.add(c)
    em.extra_drv |= set(conn.values()) - JOY_SHARED
    joy_items.append(f"  {mname} {iname}({', '.join(f'.{p}({c})' for p, c in sorted(conn.items()))});")
for j in (1, 0):
    dat = f'JOY{j}DAT'
    if j == 0:
        joy_inst('joy_lo', 'ujoy0_lo', {p: p if p in JOY_SHARED or re.fullmatch(r'D\d+(in|out)', p)
                                        else dat if p == 'JOY1DAT' else p.replace('M1', 'M0') if p.startswith('M1')
                                        else f'j0_{p}' for p in joy_mods['joy_lo']})
    pre = '' if j else 'j0_'
    for base, (ci_p, ci_m) in ((4, ('Cout3_p_n', 'Cout3_m_n')), (12, ('Cout3_p_n__1', 'Cout3_m_n__1'))):
        ci_p, ci_m = pre + ci_p, pre + ci_m
        for k in range(base, base + 4):
            a = (k - base) % 2 == 0
            co_p, co_m = f'{pre}Cout{k}_p' + ('' if a else '_n'), f'{pre}Cout{k}_m' + ('' if a else '_n')
            if a: conn = {'inc_n': ci_p, 'dec_n': ci_m, 'Cout2_p': co_p, 'Cout2_m': co_m, 'D2in': f'D{k}in', 'D2out': f'D{k}out'}
            else: conn = {'Cout2_p': ci_p, 'Cout2_m': ci_m, 'Cout3_p_n': co_p, 'Cout3_m_n': co_m, 'D3in': f'D{k}in', 'D3out': f'D{k}out'}
            conn.update({p: p for p in JOY_SHARED & set(joy_mods['joy_cell_a' if a else 'joy_cell_b'])}, JOY1DAT=dat)
            joy_inst('joy_cell_a' if a else 'joy_cell_b', f'ujoy{j}_b{k}', conn)
            ci_p, ci_m = co_p, co_m
# ---- CLXDAT rows 1-14 (replace_spec.CLX_*)
with open(os.path.join(os.path.dirname(OUT), 'blk_clx.v'), 'w') as f:
    clx_ports = ems.emit('clx_cell', f, select=lambda p, g, op, xy: p is not None and f'{p}.{g}' in RS.CLX_CELL,
                         label_ports=True)['ports']
if set(clx_ports) != {'MBPA', 'MBPB', 'CB2', 'CLX_CLR', 'CASIN', 'CLXDAT', 'D0out'}: raise SystemExit(f'clx_cell ports {clx_ports}')
clx_items = ['  // CLXDAT rows 1-14 (gen/blk_clx.v, copies of row 0; see replace_spec.CLX_ROWS)']
for k, (a, b) in RS.CLX_ROWS.items():
    clx_items.append(f'  clx_cell uclx{k}(.MBPA({a}), .MBPB({b}), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D{k}out));')
# ---- bitplane cell slave latches: C7M1 (fixups.BPL_SLAVE_CLOCK)
from emit import all_insts
vq = {}
for (p, g, op) in all_insts(nl):
    if sch.parts[op].get('deviceset') == '74*1G373' and em.pin(p, g, 'C') == 'vcc': vq[em.pin(p, g, 'Q')] = p
for (p, g, op) in all_insts(nl):
    if sch.parts[op].get('deviceset') != '74*1G373': continue
    if em.pin(p, g, 'C') == 'C7M2' and em.pin(p, g, 'D') in vq and em.loc(p, g, op)[1] < fixups.BPL_ROWS_Y:
        em.latch_clk[op] = fixups.BPL_SLAVE_CLOCK
print('bitplane slave latches retimed (template parts)', len(em.latch_clk))
def exclude(p, g, op, xy):
    if RS.replaced_9h(*xy): return True
    if op in RS.HCOUNT_GATES and '__hcount_' in p: return True
    return op == RS.HCOUNT_LOOKAHEAD
em.extra = ['  // decoder matrices (plain circles): column pulled low while row is high'] + \
    [f"  tranif1 mx{i}({em.net(v)}, gnd, {fixups.MATRIX_ROW.get((em.net(v), em.net(h)), em.net(h))}); // @({x},{y})"
     + (' (row relabelled, see fixups)' if (em.net(v), em.net(h)) in fixups.MATRIX_ROW else '') for i, (h, v, lay, x, y) in enumerate(tr)] + mux_items + gun_items + ram_items + hc_items + fx_items + spr_items + joy_items + clx_items
with open(OUT, 'w') as f:
    info = em.emit('denise8373_sheet1', f, exclude=exclude)
# ---- bitplane shift switches: wired-AND when two strobes overlap (fixups.BPL_SHIFT_GATES)
import re
text = open(OUT).read()
cells = {b for _, b in re.findall(r'tranif1 \w+\((\w+), (\w+), BPL[1-6]_LD\)', text)}
def one_way(m):
    inst, a, b, g = m.groups()
    if b not in cells: a, b = b, a
    assert b in cells, m.group(0)
    return f'bufif1 (strong0, pull1) {inst}({b}, {a}, {g})'
text, nhc = re.subn(r'(tranif1 %s\(\w+, )gnd(, %s\))' % fixups.HC_SET, r'\1vcc\2', text); assert nhc == 1
text = text.replace(' // IC12566.C @', ' // PATCH set, not clear (fixups.HC_SET) IC12566.C @', 1)
text, nsh = re.subn(r'tranif1 (\w+)\((?!BPL)(\w+), (\w+), (%s)\)' % fixups.BPL_SHIFT_GATES, one_way, text)
text, nzd = re.subn(r'bootstrap (%s)\(' % fixups.ZD_GATES, r'bootstrap_t \1(', text); assert nzd == 5
# The data-in bus runs across the whole chip, so give it more than a gate's delay.  With one unit the data latch
# reopens before HC_LD falls, and VHPOSW loads the H counter with the data of a write in the next slot.
text, ndin = re.subn(r'#1 (\w+\(D\d+in, )', r'#6 \1', text); assert ndin == 16
open(OUT, 'w').write(text)
print('bitplane shift switches made one-way', nsh)
# ---- collision set gates: sprite/playfield signals and CB2 switch in the same instant, and with unit delays that
#      leaves 1 ns pulses which start an endless oscillation in the NOR latch.  Two units of inertial delay drop them.
for p in (OUT, os.path.join(os.path.dirname(OUT), 'blk_clx.v')):
    text, n = re.subn(r'and #1 IC12683_A\(', 'and #2 IC12683_A(', open(p).read())
    assert n == 1, p
    open(p, 'w').write(text)
print('nets', info['nets'], 'keepers', info['keepers'], 'ports', len(info['ports']))
print('label conflicts', len(em.conflicts))
for c in em.conflicts[:60]: print('  ', c)
drv, load, sw, shorts, undriven = analyse(nl)
undriven = {r: l for r, l in undriven.items() if em.name[r] not in em.extra_drv}
print('SHORTS', len(shorts))
for r, d in list(shorts.items())[:40]: print('  ', em.name[r], d)
print('UNDRIVEN loads', len(undriven))
for tag, crect, n, probs in cloner.report:
    if probs: print('CLONE PROBLEM', tag, probs)
for c, r in cloner.unmatched: print('OVERLAY UNMATCHED', c, r)
print('CLONE JOINED', len(cloner.joined), 'stub pairs in empty copies')
print('clones', len(cloner.report), 'virtual parts', len(nl.virtual))

# ---------------------------------------------------------------- report
import collections
from clone import inside
REP = os.path.join(os.path.dirname(OUT), 'report.txt')
done_rects = [r[1] for r in cloner.report]
for name, t, ax in clone_spec.FAMILIES: done_rects.append(t)
for name, t, cps, ov in clone_spec.EXPLICIT: done_rects += [t] + cps
pinxy = {(round(x, 2), round(y, 2)) for (x, y) in nl.sh.pins.values()}
loose = []
for k, ws in nl.segwires.items():
    if nl.seglabels.get(k): continue
    ends = collections.Counter()
    for (x1, y1, x2, y2) in ws: ends[(x1, y1)] += 1; ends[(x2, y2)] += 1
    for (x, y), c in ends.items():
        if c == 1 and (round(x, 2), round(y, 2)) not in pinxy and not any(inside(r, x, y, 0.1) for r in done_rects):
            loose.append((x, y))
from netbuild import cluster
cl = cluster([(x, y, None) for x, y in loose], 25.0)
blocks = sorted(((min(p[0] for p in c), min(p[1] for p in c), max(p[0] for p in c), max(p[1] for p in c), len(c)) for c in cl), key=lambda b: (-b[3], b[0]))
with open(REP, 'w') as f:
    f.write("denise8373_sheet1 extraction report\n\n")
    f.write(f"nets {info['nets']}  keepers {info['keepers']}  ports {len(info['ports'])}  cloned cells {len(cloner.report)}  cloned parts {len(nl.virtual)}\n\n")
    f.write("== Shorts (more than one push-pull driver)\n")
    for r, d in shorts.items(): f.write(f"  {em.name[r]}: {d}\n")
    f.write("\n== Label conflicts (one physical net, several names)\n")
    for c in em.conflicts: f.write(f"  {' = '.join(c)}\n")
    f.write("\n== Names treated as local (reused in several blocks)\n  " + ' '.join(sorted(local)) + "\n")
    f.write("\n== Nets with loads but no driver\n")
    for r, l in sorted(undriven.items(), key=lambda kv: em.name[kv[0]]):
        if em.name[r] in em.ports: continue
        p, g, pn = l[0]; op = p.split('__')[0]
        i = nl.sh.insts.get((op, g)); xy = f"@({i.get('x')},{i.get('y')})" if i is not None else ''
        f.write(f"  {em.name[r]:24s} {len(l)} loads, e.g. {p}.{g}.{pn} {xy}\n")
    f.write("\n== Mux selects/inputs with no driver (muxes are not loads above)\n")
    for hm, k in mux_in:
        r = nl.uf.find(k); n = em.name[r]
        if r not in drv and r not in sw and n not in ('vcc', 'gnd') and n not in em.extra_drv and n not in em.ports:
            f.write(f"  {hm}: {n}\n")
    f.write("\n== Unlabelled dangling wire ends outside expanded cells (shorthand still to expand)\n")
    for b in blocks:
        if b[4] >= 3: f.write(f"  x {b[0]:8.2f}..{b[2]:8.2f}  y {b[1]:8.2f}..{b[3]:8.2f}  ends {b[4]}\n")
    f.write("\n== Unattached layer-91 texts (table/heading text, no wire)\n  ")
    f.write(' '.join(sorted({n for n, x, y in nl.unattached})) + "\n")
print('report ->', REP)
# testbench helper: tie the nets that still have no driver (unexpanded shorthand) to 0
with open(os.path.join(os.path.dirname(OUT), 'undriven_tie0.vh'), 'w') as f:
    f.write("// Generated: force nets without a driver (shorthand not yet expanded) to 0.\n"
            "// `define DUT to the instance path before including.\n")
    for r in sorted(undriven, key=lambda r: em.name[r]):
        if em.name[r] not in em.ports: f.write(f"force `DUT.{em.name[r]} = 1'b0;\n")

import blocks
for bname, (bx1, by1, bx2, by2) in blocks.BLOCKS.items():
    sel = lambda p, g, op, xy: bx1 <= xy[0] <= bx2 and by1 <= xy[1] <= by2
    bout = os.path.join(os.path.dirname(OUT), f'blk_{bname}.v')
    with open(bout, 'w') as f:
        binfo = em.emit(f'blk_{bname}', f, select=sel)
    print('block', bname, '->', bout, 'ports', len(binfo['ports']))
