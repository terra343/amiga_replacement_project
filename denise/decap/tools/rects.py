"""Find closed axis-aligned rectangles drawn with plain layer-94 wires."""
import collections

def merge_lines(l94, tol=0.01):
    H = collections.defaultdict(list); V = collections.defaultdict(list)
    for x1, y1, x2, y2, w in l94:
        if abs(y1 - y2) < tol and abs(x1 - x2) > tol:
            H[round(y1, 2)].append((min(x1, x2), max(x1, x2)))
        elif abs(x1 - x2) < tol and abs(y1 - y2) > tol:
            V[round(x1, 2)].append((min(y1, y2), max(y1, y2)))
    def merge(d):
        out = {}
        for k, iv in d.items():
            iv.sort(); m = []
            for a, b in iv:
                if m and a <= m[-1][1] + tol: m[-1][1] = max(m[-1][1], b)
                else: m.append([a, b])
            out[k] = m
        return out
    return merge(H), merge(V)

def covered(lines, k, a, b, tol=0.05):
    for lo, hi in lines.get(k, ()):
        if lo - tol <= a and hi + tol >= b: return True
    return False

def find_rects(l94, minsize=2.0):
    H, V = merge_lines(l94)
    ys = sorted(H); rects = set()
    vlist = [(x, lo, hi) for x, ivs in V.items() for lo, hi in ivs]
    for yt in ys:
        for (l, r) in H[yt]:
            vs = sorted({x for x, lo, hi in vlist if l - 0.05 <= x <= r + 0.05 and lo - 0.05 <= yt <= hi + 0.05})
            for i in range(len(vs)):
                for j in range(i + 1, len(vs)):
                    xa, xb = vs[i], vs[j]
                    if xb - xa < minsize: continue
                    for yb in ys:
                        if yb >= yt - minsize: continue
                        if covered(H, yb, xa, xb) and covered(V, xa, yb, yt) and covered(V, xb, yb, yt):
                            rects.add((xa, yb, xb, yt))
    return rects

def minimal_rects(R, e=0.05):
    R = sorted(R)
    out = []
    for r in R:
        inner = False
        for q in R:
            if q != r and q[0] >= r[0]-e and q[1] >= r[1]-e and q[2] <= r[2]+e and q[3] <= r[3]+e:
                inner = True; break
        if not inner: out.append(r)
    return out

def chain(M, t, axis, e=0.05):
    """Minimal rects that continue template rect t along `axis` ('v' = same
    column stacked, 'h' = same row side by side), touching edge to edge."""
    out = []
    if axis == 'v':
        col = [r for r in M if abs(r[0]-t[0]) < e and abs(r[2]-t[2]) < e and r != t]
        for direction in (-1, 1):
            edge = t[1] if direction < 0 else t[3]
            while True:
                nxt = [r for r in col if (abs(r[3]-edge) < e if direction < 0 else abs(r[1]-edge) < e)]
                if not nxt: break
                r = nxt[0]; out.append(r); edge = r[1] if direction < 0 else r[3]
    else:
        row = [r for r in M if abs(r[1]-t[1]) < e and abs(r[3]-t[3]) < e and r != t]
        for direction in (-1, 1):
            edge = t[0] if direction < 0 else t[2]
            while True:
                nxt = [r for r in row if (abs(r[2]-edge) < e if direction < 0 else abs(r[0]-edge) < e)]
                if not nxt: break
                r = nxt[0]; out.append(r); edge = r[0] if direction < 0 else r[2]
    return out

def column_copies(R, t, has_parts, e=0.05, direction=-1):
    """Rects with exactly t's x-span lying below (direction -1) or above t,
    without parts; nested/union duplicates removed (keep innermost)."""
    c = [r for r in R if abs(r[0]-t[0]) < e and abs(r[2]-t[2]) < e and r != t
         and (r[3] <= t[1] + e if direction < 0 else r[1] >= t[3] - e) and not has_parts(r)]
    out = []
    for r in c:
        if any(q != r and q[1] >= r[1]-e and q[3] <= r[3]+e for q in c): continue
        out.append(r)
    return sorted(out, key=lambda r: -r[3] * direction)
