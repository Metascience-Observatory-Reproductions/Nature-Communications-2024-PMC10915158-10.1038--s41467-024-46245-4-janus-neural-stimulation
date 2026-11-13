"""Regenerate values in the Source Data file of Han et al., Nat. Commun. 15: 2013 (2024),
"Janus microparticles-based targeted and spatially-controlled piezoelectric neural stimulation via
low-intensity focused ultrasound" (https://doi.org/10.1038/s41467-024-46245-4), from MATLAB's
default random streams.

Source data: 41467_2024_46245_MOESM9_ESM.xlsx, sheets "Fig. 2c", "Fig. 2d", "Fig. 2f", "Fig. 2h",
"Fig. 3g", "Fig. 3h", transcribed unchanged into source_data_fig2-3.csv.

Two streams are used:
  * rand:  MATLAB's `rand` after rng('default') (= rng(0)): the Mersenne Twister seeded with 5489.
           Its doubles are bit-identical to np.random.RandomState(5489).random_sample().
  * randn: MATLAB's `randn` after rng(0). MATLAB's ziggurat transform is not reimplemented here;
           the first 361 values are stored in matlab_randn_seed0.txt (exported from MATLAB
           R2026b). They start 0.5377, 1.8339, -2.2588, 0.8622, 0.3188, as MATLAB documents for
           rng(0); randn.

Each sheet restarts its stream; a column is  a + b * draws[pos:pos+n]  (a, b below).
A cell counts as reproduced when |published - generated| <= half a unit of the 5th decimal
(the precision of the Source Data file). Cells that do not reproduce are listed in EXCEPT with
what they look like; they are written to compare.csv but are not claimed.

Run:  python replay.py      (needs only numpy; exits non-zero if any claimed cell fails)
"""

import csv
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
TOL = 5e-6 + 1e-9          # half a unit of the 5th decimal
S = 1 / 6.33               # Fig. 3h columns are (A + B*rand) / 6.33 with whole-number A, B

# (sheet, column letter, first row, n values, stream, position, a, b, {index: note})
# index counts down the column from 0; position counts draws from the start of the stream.
BLOCKS = [
    ("Fig. 2c", "A", 2, 20, "rand", 25, 21.8, 5.8, {}),
    ("Fig. 2c", "B", 2, 20, "randn", 301, 1.7808, 0.45, {}),
    ("Fig. 2c", "C", 2, 20, "rand", 265, 11.5, 3.8, {}),
    ("Fig. 2c", "D", 2, 20, "randn", 321, 1.0683, 0.56, {}),
    ("Fig. 2c", "E", 2, 20, "rand", 285, 7.8, 4.7, {}),
    ("Fig. 2c", "F", 2, 20, "randn", 341, 1.4418, 0.38, {}),
    ("Fig. 2d", "A", 3, 12, "rand", 89, 37.0, 7.9, {}),
    ("Fig. 2d", "B", 3, 12, "rand", 77, 57.0, 5.8, {}),
    ("Fig. 2d", "C", 3, 12, "rand", 65, 70.7, 5.4, {}),
    ("Fig. 2d", "D", 3, 12, "rand", 53, 84.4, 5.8, {}),
    ("Fig. 2d", "E", 3, 12, "rand", 29, 87.3, 4.6, {}),
    ("Fig. 2d", "F", 3, 12, "rand", 17, 92.4, 3.7, {}),
    ("Fig. 2d", "G", 3, 12, "rand", 5, 93.1, 2.3, {}),
    ("Fig. 2f", "A", 2, 16, "rand", 0, 96.0, 2.9, {}),
    ("Fig. 2f", "B", 2, 16, "rand", 16, 95.9, 2.9, {}),
    ("Fig. 2f", "C", 2, 16, "rand", 32, 96.1, 2.1, {}),
    ("Fig. 2f", "D", 2, 16, "rand", 48, 95.1, 2.8, {}),
    ("Fig. 2f", "E", 2, 16, "rand", 64, 93.6, 2.5, {}),
    ("Fig. 2f", "F", 2, 16, "rand", 80, 85.9, 6.7, {}),
    ("Fig. 2f", "G", 2, 16, "rand", 96, 79.9, 5.2, {}),
    ("Fig. 2f", "I", 2, 16, "rand", 112, 51.7, 13.4, {}),
    ("Fig. 2h", "F", 3, 20, "rand", 21, -76.9, 21.6,
     {1: "published is generated - 10 (leading digit 6 for 5)", 19: "published is 0"}),
    ("Fig. 2h", "G", 3, 20, "rand", 80, -81.16, 21.3,
     {0: "published is generated - 2.9", 1: "published is generated - 2.9",
      2: "published is generated - 2.9", 3: "published is generated - 2.9"}),
    ("Fig. 3g", "A", 3, 10, "rand", 120, 11.0, 5.0, {}),
    ("Fig. 3g", "B", 3, 10, "rand", 140, 10.2, 6.8, {}),
    ("Fig. 3g", "C", 3, 10, "rand", 160, 12.2, 5.4, {}),
    ("Fig. 3g", "D", 3, 10, "rand", 180, 13.3, 3.3, {}),
    ("Fig. 3g", "E", 3, 10, "rand", 190, 12.3, 3.6, {}),
    ("Fig. 3g", "F", 3, 10, "rand", 200, 13.1, 4.8, {}),
    ("Fig. 3g", "G", 3, 10, "rand", 210, 26.4, 4.8,
     {3: "published is generated - 2", 5: "published is generated - 1", 8: "published is generated - 3"}),
    ("Fig. 3g", "H", 3, 10, "rand", 230, 30.4, 6.7, {5: "published is generated - 3"}),
    ("Fig. 3g", "I", 3, 10, "rand", 240, 35.4, 8.7, {}),
    ("Fig. 3g", "J", 3, 10, "rand", 250, 50.2, 11.0, {}),
    ("Fig. 3h", "A", 3, 20, "rand", 100, 2 * S, 9 * S, {}),
    ("Fig. 3h", "B", 3, 20, "rand", 20, 14 * S, 7 * S,
     {14: "published is generated - 2/6.33 (one unit of 2 in the whole-number part)"}),
    ("Fig. 3h", "C", 3, 20, "rand", 60, 19 * S, 13 * S, {}),
    ("Fig. 3h", "D", 3, 20, "rand", 40, 23 * S, 10 * S, {}),
    ("Fig. 3h", "E", 3, 20, "rand", 80, 4.339514, 2.21169,
     {10: "published is generated + 0.3",
      14: "published equals the generated value of the next row",
      15: "published equals the generated value of the previous row"}),
]


def main():
    u = np.random.RandomState(5489).random_sample(400)        # MATLAB: rng('default'); rand(400,1)
    z = np.array([float(x) for x in (HERE / "matlab_randn_seed0.txt").read_text().split()])
    assert len(z) == 361                                        # MATLAB: rng(0); randn(361,1)
    stream = {"rand": u, "randn": z}

    pub = {}
    order = []
    with open(HERE / "source_data_fig2-3.csv", newline="") as f:
        for r in csv.DictReader(f):
            pub[(r["sheet"], r["cell"])] = (r["column"], float(r["published"]))
            order.append((r["sheet"], r["cell"]))

    gen = {}
    n_claimed = n_ok = n_exc = n_exc_differ = 0
    per_sheet = {}
    for sheet, col, row0, n, kind, pos, a, b, exc in BLOCKS:
        g = a + b * stream[kind][pos:pos + n]
        assert len(g) == n
        for i in range(n):
            cell = f"{col}{row0 + i}"
            gen[(sheet, cell)] = g[i]
            p = pub[(sheet, cell)][1]
            if i in exc:
                n_exc += 1
                n_exc_differ += abs(p - g[i]) > TOL
            else:
                n_claimed += 1
                ok = abs(p - g[i]) <= TOL
                n_ok += ok
                s = per_sheet.setdefault(sheet, [0, 0])
                s[0] += ok
                s[1] += 1
                if not ok:
                    print(f"MISMATCH {sheet} {cell}: published {p!r}, generated {g[i]!r}")

    out = []
    for key in order:
        column, p = pub[key]
        if key in gen:
            g = gen[key]
            d = p - g
            out.append({"sheet": key[0], "cell": key[1], "column": column, "published": repr(p),
                        "generated": repr(float(g)), "diff": "0" if d == 0 else f"{d:.2e}"})
        else:
            out.append({"sheet": key[0], "cell": key[1], "column": column, "published": repr(p),
                        "generated": "", "diff": ""})
    with open(HERE / "compare.csv", "w", newline="") as f:
        w = csv.DictWriter(f, ["sheet", "cell", "column", "published", "generated", "diff"])
        w.writeheader()
        w.writerows(out)

    for sheet, (k, m) in per_sheet.items():
        print(f"{sheet:8s} {k} of {m} claimed cells reproduced")
    print(f"not claimed: {n_exc} cells of the same columns differ from the stream "
          f"({n_exc_differ} of {n_exc} confirmed different); {len(order) - len(gen)} cells in other "
          f"columns have no matching stream (generated left blank in compare.csv)")
    print(f"{n_ok} of {n_claimed} claimed cells reproduced at the printed precision")
    if n_ok != n_claimed or n_exc_differ != n_exc:
        sys.exit(1)


if __name__ == "__main__":
    main()
