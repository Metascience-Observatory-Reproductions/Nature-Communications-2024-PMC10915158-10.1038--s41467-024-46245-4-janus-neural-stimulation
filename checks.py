"""Consistency checks on the published Source Data (source_data_fig2-3.csv) and on the cells that do
not reproduce (compare.csv, written by replay.py). The numbered checks are cited in the README.

No random-number generator is needed except for check 9, which reads compare.csv.
Run:  python checks.py
"""

import csv
from collections import defaultdict
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
pub = defaultdict(dict)        # sheet -> column letter -> {row: value}
hdr = {}
for r in csv.DictReader(open(HERE / "source_data_fig2-3.csv", newline="")):
    col = "".join(ch for ch in r["cell"] if ch.isalpha())
    row = int("".join(ch for ch in r["cell"] if ch.isdigit()))
    pub[r["sheet"]].setdefault(col, {})[row] = float(r["published"])
    hdr[(r["sheet"], col)] = r["column"]
    # decimals as printed in the file
dec = {}
for r in csv.DictReader(open(HERE / "source_data_fig2-3.csv", newline="")):
    t = r["published"]
    dec[(r["sheet"], r["cell"])] = len(t.split(".")[1]) if "." in t else 0


def col(sheet, c):
    return np.array([v for _, v in sorted(pub[sheet][c].items())])


print("1. Sample sizes: values per column in the sheet vs n stated in the figure caption")
for sheet, stated, cols in (("Fig. 2c", 20, "ACE"), ("Fig. 2d", 12, "ABCDEFG"), ("Fig. 2f", 16, "ABCDEFGHI"),
                            ("Fig. 2h", 20, "ABCDEFGH"), ("Fig. 3g", 20, "ABCDEFGHIJ"), ("Fig. 3h", 20, "ABCDE")):
    ns = sorted({len(pub[sheet][c]) for c in cols})
    print(f"   {sheet}: caption n = {stated}; values per column = {ns}{'   <-- differs' if ns != [stated] else ''}")

print("2. Numbers in the text vs column means recomputed from the Source Data")
m = lambda s, c: col(s, c).mean()
print(f"   text 'latency decreased from ~24.2 ms to ~10.6 ms' (10 to 50 mW.cm-2): "
      f"column means {m('Fig. 2c', 'A'):.2f} and {m('Fig. 2c', 'E'):.2f}")
print(f"   text 'success rate ~89% for 50 mW.cm-2': Fig. 2d column 50 mean {m('Fig. 2d', 'D'):.2f}, "
      f"column 100 mean {m('Fig. 2d', 'E'):.2f}")
print(f"   text '~69% and ~59% for 100 and 200 Hz': Fig. 2f column 100 mean {m('Fig. 2f', 'H'):.2f}, "
      f"column 200 Hz mean {m('Fig. 2f', 'I'):.2f}")
print(f"   text 'increased the spiking frequency up to 5 times' (50 Hz): Fig. 3h column 50 mean {m('Fig. 3h', 'E'):.2f}")

print("3. Fig. 2c 'Jitter' is defined in the caption as a standard deviation; negative values:")
neg = [(c, k, v) for c in "BDFH" for k, v in sorted(pub["Fig. 2c"][c].items()) if v < 0]
print(f"   {len(neg)} negative values: " + ", ".join(f"{c}{k} = {v}" for c, k, v in neg))

print("4. Fig. 2c: the stream constant 'a' of each Jitter column vs the sample SD of its Latency column")
for lat, jit, a in (("A", "B", 1.7808), ("C", "D", 1.0683), ("E", "F", 1.4418), ("G", "H", None)):
    sd = col("Fig. 2c", lat).std(ddof=1)
    jm = col("Fig. 2c", jit).mean()
    print(f"   {hdr[('Fig. 2c', lat)]}: SD = {sd:.5f}, rounded to 4 decimals {round(sd, 4)}"
          f"; stream constant a = {a}; Jitter column mean = {jm:.4f}")

print("5. Decimals printed (all six sheets)")
from collections import Counter
cnt = Counter(dec.values())
print("   decimals: count = " + ", ".join(f"{k}: {cnt[k]}" for k in sorted(cnt)))
ints = [k for k, v in dec.items() if v == 0]
print(f"   values printed without decimals: {len(ints)} ({', '.join(a + ' ' + b for a, b in ints[:6])})")

print("6. Fig. 2d and 2f are success rates (percent): largest value in any column "
      f"{max(max(col('Fig. 2d', c)) for c in 'ABCDEFG'):.5f} (2d), {max(max(col('Fig. 2f', c)) for c in 'ABCDEFGHI'):.5f} (2f)")

print("7. Fig. 2h 'resting membrane potential' (mV): the one zero")
f = col("Fig. 2h", "F")
print(f"   F22 = {pub['Fig. 2h']['F'][22]}; other F values range {f[f != 0].min():.5f} to {f[f != 0].max():.5f} "
      f"(zeros in the six sheets: {sum(1 for sh in pub for c in pub[sh] for v in pub[sh][c].values() if v == 0)})")

print("8. Stream layout per sheet (draw positions, 0-based; gaps are draws no column uses)")
import replay
for sheet in ("Fig. 2c", "Fig. 2d", "Fig. 2f", "Fig. 2h", "Fig. 3g", "Fig. 3h"):
    for kind in ("rand", "randn"):
        bl = sorted((b[5], b[5] + b[3] - 1, b[1]) for b in replay.BLOCKS if b[0] == sheet and b[4] == kind)
        if not bl:
            continue
        s = f"   {sheet} {kind}: " + ", ".join(f"{c}:{a}-{z}" for a, z, c in bl)
        gaps, prev = [], -1
        for a, z, c in bl:
            if a > prev + 1:
                gaps.append(f"{prev + 1}-{a - 1}")
            prev = z
        print(s + ("   gaps " + ", ".join(gaps) if gaps else "   no gaps"))

print("9. The non-claimed cells of the matched columns (compare.csv): published - generated")
rows = list(csv.DictReader(open(HERE / "compare.csv", newline="")))
unc = [r for r in rows if r["generated"] and abs(float(r["published"]) - float(r["generated"])) > 5e-6 + 1e-9]
for r in unc:
    d = float(r["published"]) - float(r["generated"])
    print(f"   {r['sheet']} {r['cell']}: published {r['published']}, generated {float(r['generated']):.5f}, diff {d:+.5f}")
print(f"   {len(unc)} cells")
print("   differences by sheet and column: " + "; ".join(
    f"{s} {c}: " + ", ".join(sorted({f'{float(r['published']) - float(r['generated']):+.5f}' for r in unc if r['sheet'] == s and r['cell'].startswith(c) and r['cell'][len(c)].isdigit()}))
    for s, c in sorted({(r['sheet'], ''.join(ch for ch in r['cell'] if ch.isalpha())) for r in unc})))

print("10. Fig. 3h: the recipe constants times 6.33 (columns 1, 5, 10, 20 Hz; the 50 Hz column is fitted)")
for b in replay.BLOCKS:
    if b[0] == "Fig. 3h":
        print(f"   {hdr[('Fig. 3h', b[1])]}: a * 6.33 = {b[6] * 6.33:.4f}, b * 6.33 = {b[7] * 6.33:.4f}")
