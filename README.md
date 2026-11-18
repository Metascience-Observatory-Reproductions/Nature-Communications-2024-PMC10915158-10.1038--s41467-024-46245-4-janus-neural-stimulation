# Reproducing data in "Janus microparticles-based targeted and spatially-controlled piezoelectric neural stimulation via low-intensity focused ultrasound" with a random number generator

**Summary**

- 558 cells in the Source Data of this paper (six sheets: Fig. 2c, 2d, 2f, 2h, 3g, 3h) equal the output of MATLAB's default random streams at the printed 5-decimal precision: 38 columns, each `a + b * draws` for a block of consecutive draws. Latency, success-rate, membrane-potential, calcium-signal and frequency-ratio columns are included.
- 35 of those columns are uniform draws (`rand` after `rng('default')`, the Mersenne Twister seeded 5489); three "Jitter" columns are normal draws (`randn` after `rng(0)`) whose mean constant equals the SD of the neighbouring Latency column.
- 14 further cells in the same columns do not reproduce: 10 differ from the stream by a round constant (-10, -2.9, -1, -2, -3, +0.3), one by 2/6.33, two are a swapped pair, one is 0. They are listed, not claimed.
- The paper presents these values as measurements from recorded neurons (Fig. 2 and 3 captions). Its only "simulation" is COMSOL finite-element modelling; the text never says these values were simulated.
- 176 cells in other columns of the same sheets (for example the 200 mW.cm-2 latency and jitter, and the 100 Hz success rate) match no stream.

## Paper

Han, M., Yildiz, E., Bozuyuk, U., Aydin, A., Yu, Y., Bhargava, A., Karaz, S., Sitti, M. "Janus microparticles-based targeted and spatially-controlled piezoelectric neural stimulation via low-intensity focused ultrasound". *Nature Communications* 15, 2013 (2024). [doi:10.1038/s41467-024-46245-4](https://doi.org/10.1038/s41467-024-46245-4) · [Europe PMC PMC10915158](https://europepmc.org/article/PMC/PMC10915158)

## Important

Findings discussed in this README file are presented for informational purposes only. Nothing shown or expressed is intended to be an accusation of misconduct against any party, nor should be used in place of an independent investigation by responsible authorities. We believe the material included here is accurate; however, this material has not been independently verified, audited, or tested. We cannot and do not guarantee that it is error-free. Everything here is based on publicly available information, which may be incomplete or in error. Additional information, such as raw data or clarification by the authors, could affect the information presented and any concerns expressed. So far as we know, none of the authors involved in the production of this material have any financial conflicts of interest with the research or researchers discussed.

## Dataset

The Source Data workbook `41467_2024_46245_MOESM9_ESM.xlsx` (Supplementary information, "Source data"). `source_data_fig2-3.csv` transcribes every numeric cell of the six sheets with the sheet's own column headers. The captions describe them as electrophysiology and calcium-imaging results from primary hippocampal neurons:

- Fig. 2c (latency, jitter): "For each neuron latency and jitter were calculated by 20 independent FUS pulses." (Fig. 2 caption)
- Fig. 2d, 2f (stimulation success): "The connected dots represent a single neuron data for at least three trials ( n = 12)." (Fig. 2 caption, panel d)
- Fig. 2h: resting membrane potentials, "n = 20 different neurons"; Fig. 3g, 3h: calcium signal and frequency increase, "Each dot in ( g ) and ( h ) represents a single cell and its response to changing FUS parameters." (Fig. 3 caption)
- Data availability: "All data supporting the findings of this study are available within the article and its supplementary files." Source data "are provided with this paper."

No sentence in the Methods, captions or data statement describes random or simulated values for these panels.

## Finding

Each sheet restarts the stream. Below, `u` is `rng('default'); u = rand(400,1)` and `z` is `rng(0); z = randn(361,1)` (1-based indices, the cell range is the column block).

```matlab
% Fig. 2c
A2_A21 = 21.8 + 5.8*u(26:45);
B2_B21 = 1.7808 + 0.45*z(302:321);
C2_C21 = 11.5 + 3.8*u(266:285);
D2_D21 = 1.0683 + 0.56*z(322:341);
E2_E21 = 7.8 + 4.7*u(286:305);
F2_F21 = 1.4418 + 0.38*z(342:361);
% Fig. 2d
A3_A14 = 37 + 7.9*u(90:101);
B3_B14 = 57 + 5.8*u(78:89);
C3_C14 = 70.7 + 5.4*u(66:77);
D3_D14 = 84.4 + 5.8*u(54:65);
E3_E14 = 87.3 + 4.6*u(30:41);
F3_F14 = 92.4 + 3.7*u(18:29);
G3_G14 = 93.1 + 2.3*u(6:17);
% Fig. 2f
A2_A17 = 96 + 2.9*u(1:16);
B2_B17 = 95.9 + 2.9*u(17:32);
C2_C17 = 96.1 + 2.1*u(33:48);
D2_D17 = 95.1 + 2.8*u(49:64);
E2_E17 = 93.6 + 2.5*u(65:80);
F2_F17 = 85.9 + 6.7*u(81:96);
G2_G17 = 79.9 + 5.2*u(97:112);
I2_I17 = 51.7 + 13.4*u(113:128);
% Fig. 2h
F3_F22 = -76.9 + 21.6*u(22:41);
G3_G22 = -81.16 + 21.3*u(81:100);
% Fig. 3g
A3_A12 = 11 + 5*u(121:130);
B3_B12 = 10.2 + 6.8*u(141:150);
C3_C12 = 12.2 + 5.4*u(161:170);
D3_D12 = 13.3 + 3.3*u(181:190);
E3_E12 = 12.3 + 3.6*u(191:200);
F3_F12 = 13.1 + 4.8*u(201:210);
G3_G12 = 26.4 + 4.8*u(211:220);
H3_H12 = 30.4 + 6.7*u(231:240);
I3_I12 = 35.4 + 8.7*u(241:250);
J3_J12 = 50.2 + 11*u(251:260);
% Fig. 3h
A3_A22 = 2/6.33 + 9/6.33*u(101:120);
B3_B22 = 14/6.33 + 7/6.33*u(21:40);
C3_C22 = 19/6.33 + 13/6.33*u(61:80);
D3_D22 = 23/6.33 + 10/6.33*u(41:60);
E3_E22 = 4.339514 + 2.21169*u(81:100);
```

- Ranges are uniform: for example Fig. 2c latency at 10 mW.cm-2 is `21.8 + 5.8*u`, that is 21.8 to 27.6; Fig. 3g columns are `a + b*u` with a, b to at most one decimal.
- Positions are consecutive within a sheet but not complete: layouts and gaps are in `checks.py` (check 8). Fig. 2f uses draws 1-128 with no gap, in column order, except that the 100 column is missing.
- Derived constants: each Jitter column's `a` (1.7808, 1.0683, 1.4418) equals the sample SD of the Latency column to its left rounded to 4 decimals (check 4); the Fig. 3h columns are `(A + B*u)/6.33` with whole numbers A, B (check 10).
- The paper does not state that any of these values were generated.

`python replay.py` prints, per sheet, `N of N claimed cells reproduced`, and ends with:

`558 of 558 claimed cells reproduced at the printed precision`

## Published vs generated values

Fig. 2c, first three rows and last row (all 20 rows are in `compare.csv`; generated values rounded to 5 decimals):

<table>
<tr><th rowspan="2">row</th><th colspan="2">Latency (10mW.cm-2)</th><th colspan="2">Jitter</th><th colspan="2">Latency (20mW.cm-2)</th><th colspan="2">Jitter</th><th colspan="2">Latency (50mW.cm-2)</th><th colspan="2">Jitter</th></tr>
<tr><th>published</th><th>generated</th><th>published</th><th>generated</th><th>published</th><th>generated</th><th>published</th><th>generated</th><th>published</th><th>generated</th><th>published</th><th>generated</th></tr>
<tr><td>2</td><td>26.19489</td><td>26.19489</td><td>1.35398</td><td>1.35398</td><td>12.49511</td><td>12.49511</td><td>0.8045</td><td>0.8045</td><td>10.66637</td><td>10.66637</td><td>1.34488</td><td>1.34488</td></tr>
<tr><td>3</td><td>26.11017</td><td>26.11017</td><td>1.96597</td><td>1.96597</td><td>12.77436</td><td>12.77436</td><td>1.14503</td><td>1.14503</td><td>10.70303</td><td>10.70303</td><td>1.50427</td><td>1.50427</td></tr>
<tr><td>4</td><td>24.07492</td><td>24.07492</td><td>2.08544</td><td>2.08544</td><td>14.08297</td><td>14.08297</td><td>0.90486</td><td>0.90486</td><td>11.83938</td><td>11.83938</td><td>1.72594</td><td>1.72594</td></tr>
<tr><td>21</td><td>22.88386</td><td>22.88386</td><td>1.32408</td><td>1.32408</td><td>14.93794</td><td>14.93794</td><td>0.28534</td><td>0.28534</td><td>10.25175</td><td>10.25175</td><td>1.26407</td><td>1.26407</td></tr>
</table>

## Supporting observations (`python checks.py`)

1. Fig. 3g has 10 values per column; its caption says "n = 20". The other five sheets match their captions.
2. The text says "latency for generating neural activation decreased from ~24.2 ms to ~10.6 ms" (10 to 50 mW.cm-2, section "In vitro piezoelectric neural stimulation"); the Source Data means are 24.49 and 10.03. The text gives "~89%" for 50 mW.cm-2; the Fig. 2d column means are 87.30 (50) and 89.06 (100). The 100 and 200 Hz values (~69%, ~59%) match the sheet means (68.85, 58.56); the 68.85 column is one no stream explains.
3. Fig. 2c "Jitter" is described as a standard deviation but contains two negative values (D9 = -0.12567, D19 = -0.32996).
4. The three Jitter constants equal the SD of the Latency column; the 200 mW.cm-2 pair does not follow (SD 0.733, Jitter mean 1.361).
5. Fig. 2h has one zero among 748 values; it sits where a draw of -67.42 would be.
6. Ten of the 14 cells that do not reproduce have the generated digits shifted by a round constant (check 9).

## Cells of matched columns that do not reproduce

| sheet, cell | published | generated | published − generated |
|---|---|---|---|
| Fig. 2h G3 | -76.56965 | -73.66965 | -2.9 |
| Fig. 2h F4 | -68.55881 | -58.55881 | -10 |
| Fig. 2h G4 | -66.36335 | -63.46335 | -2.9 |
| Fig. 2h G5 | -71.59387 | -68.69387 | -2.9 |
| Fig. 2h G6 | -72.35089 | -69.45089 | -2.9 |
| Fig. 2h F22 | 0 | -67.42312 | +67.423 |
| Fig. 3g G6 | 25.50634 | 27.50634 | -2 |
| Fig. 3g G8 | 26.33487 | 27.33487 | -1 |
| Fig. 3g H8 | 28.1867 | 31.1867 | -3 |
| Fig. 3g G11 | 24.49279 | 27.49279 | -3 |
| Fig. 3h E13 | 4.80728 | 4.50728 | +0.3 |
| Fig. 3h B17 | 2.00315 | 2.3191 | -0.31595 |
| Fig. 3h E17 | 4.62683 | 6.40526 | -1.7784 |
| Fig. 3h E18 | 6.40526 | 4.62683 | +1.7784 |

In Fig. 3h column E, rows 17 and 18 hold each other's generated values (swapped). Fig. 3h B17 differs by 2/6.33.

## Not explained

- Fig. 2c columns G (Latency 200 mW.cm-2) and H (Jitter): `rngdetect screen --deep` on these columns, with Fig. 2f column H (100 Hz) and Fig. 2h columns A-E and H, reports no hit against any indexed generator and seed (`screen/`).
- The 14 cells above. Possible explanations include later manual edits or values from a different run; the files cannot say which.
- Stream gaps (draws 0-4 and 41-52 in Fig. 2d, 0-19 in Fig. 3h, 0-20 and 41-79 in Fig. 2h, and the 130-139, 150-159, 170-179, 220-229 draws between Fig. 3g columns) and the choice of start positions.
- Why every sheet starts from the beginning of the same stream.

## Open checks

- The `randn` values for the Jitter columns come from MATLAB (R2026b) through the detector's export and are stored in `matlab_randn_seed0.txt`. They were not recomputed here (no MATLAB); a MATLAB user can run `replay.m` to check.
- No earlier version (preprint, thesis) was found with one search; none compared.
- Whether the plotted panels use these values, and the raw recordings, are unchecked.

## Technical notes

- MATLAB `rng('default')` and `rng(0)` are the Mersenne Twister with seed 5489. `rand` doubles are NumPy `RandomState(5489).random_sample()`. `randn` uses a ziggurat that consumes a variable number of 32-bit words, so its positions (301-360) count `randn` values, not `rand` draws.
- Fig. 3h column 50 uses a = 4.339514, b = 2.21169 (fitted; a*6.33 is not whole).
- `replay.m` runs in GNU Octave by loading `mt19937_seed5489_state.txt` and the stored `randn` values.

## Status

- Found with `rngdetect` version 0.1.0 (PMC Open Access supplementary-spreadsheet screen, 2026-11-13).
- Reviewer verdict: *pending*.
- The authors and the journal have not been contacted.

The repository documents a reproducible numerical match and does not establish how or why the values entered the paper.

## About this reproduction

> This repository documents one paper. A short script reproduces values that the paper
> presents as data or results exactly from a standard random-number generator with a
> well-known seed. The scripts are self-contained (NumPy, and MATLAB/GNU Octave or R where the
> authors probably used that language), so you do not need to trust any detection tool: run
> them and compare the output with the published values.
>
> The match was replayed independently and reviewed against the paper's text. The scripts and
> this write-up were prepared with AI assistance (Claude Sonnet 5.5); `replay.py` fails unless every
> cell it reports as reproduced equals the published value, and any published cell that does
> not reproduce is listed under "Not explained".
>
> **Reading it.** A reproduced column shows that the published numbers equal a generator's
> output. It does not show how they got there. There can be innocent explanations, such as a
> placeholder table left in by mistake, a disclosed simulation we missed, or undisclosed
> anonymisation. The sections above state what the paper says about the values and what is
> still unexplained.

<!-- rngdetect-kit:start -->
## Generator details

Every block the `rngdetect` screen matched in this paper, with the call that regenerates it.
`rngdetect_replay_kit/` replays each block in a fresh session and checks it cell by cell against the
published values (`published_values.csv` gives each value's sheet and cell). The kit is
written automatically from the screen's fits and covers only those blocks; the sections above
cover the rest of the reproduction.

| block | where | Python (NumPy) | MATLAB / R | stream positions | values reproduced |
|---|---|---|---|---|---|
| F1B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2c], column 'Jitter' | `matlab:normal`, seed 0: not replayed by the kit (matlab streams need matlab itself) | — | 301–320 | — of 20 |
| F1B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2c], column 'Jitter' | `matlab:normal`, seed 0: not replayed by the kit (matlab streams need matlab itself) | — | 321–340 | — of 20 |
| F1B3 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2c], column 'Jitter' | `matlab:normal`, seed 0: not replayed by the kit (matlab streams need matlab itself) | — | 341–360 | — of 20 |
| F2B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2c], column 'Latency (10mW.cm-2)' | `np.random.seed(5489)`, then `21.8 + 5.8 * np.random.random_sample(45)` | `rng('default')`, then `21.8 + 5.8 * rand(45, 1)` | 25–44 | 20 of 20 |
| F2B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2c], column 'Latency (20mW.cm-2)' | `np.random.seed(5489)`, then `11.5 + 3.8 * np.random.random_sample(285)` | `rng('default')`, then `11.5 + 3.8 * rand(285, 1)` | 265–284 | 20 of 20 |
| F2B3 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2c], column 'Latency (50mW.cm-2)' | `np.random.seed(5489)`, then `7.8 + 4.7 * np.random.random_sample(305)` | `rng('default')`, then `7.8 + 4.7 * rand(305, 1)` | 285–304 | 20 of 20 |
| F3B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '10.0' | `np.random.seed(5489)`, then `37 + 7.9 * np.random.random_sample(101)` | `rng('default')`, then `37 + 7.9 * rand(101, 1)` | 89–100 | 12 of 12 |
| F3B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '20.0' | `np.random.seed(5489)`, then `57 + 5.8 * np.random.random_sample(89)` | `rng('default')`, then `57 + 5.8 * rand(89, 1)` | 77–88 | 12 of 12 |
| F3B3 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '30.0' | `np.random.seed(5489)`, then `70.7 + 5.4 * np.random.random_sample(77)` | `rng('default')`, then `70.7 + 5.4 * rand(77, 1)` | 65–76 | 12 of 12 |
| F3B4 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '50.0' | `np.random.seed(5489)`, then `84.4 + 5.8 * np.random.random_sample(65)` | `rng('default')`, then `84.4 + 5.8 * rand(65, 1)` | 53–64 | 12 of 12 |
| F3B5 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '100.0' | `np.random.seed(5489)`, then `87.3 + 4.6 * np.random.random_sample(41)` | `rng('default')`, then `87.3 + 4.6 * rand(41, 1)` | 29–40 | 12 of 12 |
| F3B6 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '500 mW.cm-2' | `np.random.seed(5489)`, then `93.1 + 2.3 * np.random.random_sample(17)` | `rng('default')`, then `93.1 + 2.3 * rand(17, 1)` | 5–16 | 12 of 12 |
| F3B7 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2d], column '200.0' | `np.random.seed(5489)`, then `92.4 + 3.7 * np.random.random_sample(29)` | `rng('default')`, then `92.4 + 3.7 * rand(29, 1)` | 17–28 | 12 of 12 |
| F4B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '0.5' | `np.random.seed(5489)`, then `96 + 2.9 * np.random.random_sample(16)` | `rng('default')`, then `96 + 2.9 * rand(16, 1)` | 0–15 | 16 of 16 |
| F4B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '1.0' | `np.random.seed(5489)`, then `95.9 + 2.9 * np.random.random_sample(32)` | `rng('default')`, then `95.9 + 2.9 * rand(32, 1)` | 16–31 | 16 of 16 |
| F4B3 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '2.0' | `np.random.seed(5489)`, then `96.1 + 2.1 * np.random.random_sample(48)` | `rng('default')`, then `96.1 + 2.1 * rand(48, 1)` | 32–47 | 16 of 16 |
| F4B4 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '5.0' | `np.random.seed(5489)`, then `95.1 + 2.8 * np.random.random_sample(64)` | `rng('default')`, then `95.1 + 2.8 * rand(64, 1)` | 48–63 | 16 of 16 |
| F4B5 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '10.0' | `np.random.seed(5489)`, then `93.6 + 2.5 * np.random.random_sample(80)` | `rng('default')`, then `93.6 + 2.5 * rand(80, 1)` | 64–79 | 16 of 16 |
| F4B6 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '20.0' | `np.random.seed(5489)`, then `85.9 + 6.7 * np.random.random_sample(96)` | `rng('default')`, then `85.9 + 6.7 * rand(96, 1)` | 80–95 | 16 of 16 |
| F4B7 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '50.0' | `np.random.seed(5489)`, then `79.9 + 5.2 * np.random.random_sample(112)` | `rng('default')`, then `79.9 + 5.2 * rand(112, 1)` | 96–111 | 16 of 16 |
| F4B8 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2f], column '200 Hz' | `np.random.seed(5489)`, then `51.7 + 13.4 * np.random.random_sample(128)` | `rng('default')`, then `51.7 + 13.4 * rand(128, 1)` | 112–127 | 16 of 16 |
| F5B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2h], column '5.0' | `np.random.seed(5489)`, then `-76.9 + 21.6 * np.random.random_sample(40)` | `rng('default')`, then `-76.9 + 21.6 * rand(40, 1)` | 23–39 | 17 of 17 |
| F5B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 2h], column '10.0' | `np.random.seed(5489)`, then `-81.16 + 21.3 * np.random.random_sample(100)` | `rng('default')`, then `-81.16 + 21.3 * rand(100, 1)` | 84–99 | 16 of 16 |
| F6B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '1 mW.cm-2' | `np.random.seed(5489)`, then `11 + 5 * np.random.random_sample(130)` | `rng('default')`, then `11 + 5 * rand(130, 1)` | 120–129 | 10 of 10 |
| F6B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '5.0' | `np.random.seed(5489)`, then `10.2 + 6.8 * np.random.random_sample(150)` | `rng('default')`, then `10.2 + 6.8 * rand(150, 1)` | 140–149 | 10 of 10 |
| F6B3 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '10.0' | `np.random.seed(5489)`, then `12.2 + 5.4 * np.random.random_sample(170)` | `rng('default')`, then `12.2 + 5.4 * rand(170, 1)` | 160–169 | 10 of 10 |
| F6B4 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '20.0' | `np.random.seed(5489)`, then `13.3 + 3.3 * np.random.random_sample(190)` | `rng('default')`, then `13.3 + 3.3 * rand(190, 1)` | 180–189 | 10 of 10 |
| F6B5 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '30.0' | `np.random.seed(5489)`, then `12.3 + 3.6 * np.random.random_sample(200)` | `rng('default')`, then `12.3 + 3.6 * rand(200, 1)` | 190–199 | 10 of 10 |
| F6B6 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '40.0' | `np.random.seed(5489)`, then `13.1 + 4.8 * np.random.random_sample(210)` | `rng('default')`, then `13.1 + 4.8 * rand(210, 1)` | 200–209 | 10 of 10 |
| F6B7 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '70.0' | `np.random.seed(5489)`, then `35.4 + 8.7 * np.random.random_sample(250)` | `rng('default')`, then `35.4 + 8.7 * rand(250, 1)` | 240–249 | 10 of 10 |
| F6B8 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '100.0' | `np.random.seed(5489)`, then `50.2 + 11 * np.random.random_sample(260)` | `rng('default')`, then `50.2 + 11 * rand(260, 1)` | 250–259 | 10 of 10 |
| F6B9 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3g], column '60.0' | `np.random.seed(5489)`, then `30.4 + 6.7 * np.random.random_sample(240)` | `rng('default')`, then `30.4 + 6.7 * rand(240, 1)` | 230–239 | 9 of 9 |
| F7B1 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3h], column '1 Hz' | `np.random.seed(5489)`, then `0.315956 + 1.421799 * np.random.random_sample(120)` | `rng('default')`, then `0.315956 + 1.421799 * rand(120, 1)` | 100–119 | 20 of 20 |
| F7B2 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3h], column '10.0' | `np.random.seed(5489)`, then `3.001579 + 2.053715 * np.random.random_sample(80)` | `rng('default')`, then `3.001579 + 2.053715 * rand(80, 1)` | 60–79 | 20 of 20 |
| F7B3 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3h], column '20.0' | `np.random.seed(5489)`, then `3.633492 + 1.579777 * np.random.random_sample(60)` | `rng('default')`, then `3.633492 + 1.579777 * rand(60, 1)` | 40–59 | 20 of 20 |
| F7B4 | 41467_2024_46245_MOESM9_ESM.xlsx [Fig. 3h], column '5.0' | `np.random.seed(5489)`, then `2.211689 + 1.105848 * np.random.random_sample(40)` | `rng('default')`, then `2.211689 + 1.105848 * rand(40, 1)` | 20–39 | 19 of 19 |

- **Stream positions** are 0-based draws after seeding. A block starting at position *k* takes
  the values that follow the first *k* draws; the code draws through the block's last position
  and keeps the block's slice (see `replay.py`).
- **Consecutive blocks.** Blocks under one seed whose positions follow on from each other are
  consistent with one run of the generator drawing them in order.
- **Normal draws** count standard-normal values (NumPy's legacy polar method, generated in pairs).
- **MATLAB.** `rng(seed); rand` gives the same stream as NumPy's `RandomState(seed).random_sample`;
  `rng('default')` is seed 5489. `replay.m` runs in MATLAB and in GNU Octave (Octave loads the
  MT19937 state file).
<!-- rngdetect-kit:end -->

## Files

| file | contents |
|---|---|
| `source_data_fig2-3.csv` | the six sheets transcribed (sheet, cell, column header, value) |
| `replay.py` | NumPy replay; writes `compare.csv`; exits non-zero on any mismatch |
| `replay.m`, `mt19937_seed5489_state.txt`, `matlab_randn_seed0.txt` | MATLAB / Octave replay and its stored states |
| `checks.py` | consistency checks that need no generator (and the non-reproducing cells) |
| `compare.csv` | published, generated, diff for every numeric cell of the six sheets |
| `screen/` | `rngdetect screen` of the unexplained columns (no hits) |
| `requirements.txt` | `numpy` |
| `rngdetect_replay_kit/` | the `rngdetect` replay kit: `published_values.csv` (each matched value with its sheet and cell), `replay.py`, `replay.m` (MATLAB/Octave), and the `compare.csv` they write |

## Run

```
pip install -r requirements.txt
python replay.py
python checks.py
octave --no-gui --quiet replay.m
cd rngdetect_replay_kit && python replay.py && octave --no-gui --quiet replay.m
```

**Funding stated** (Acknowledgements). "This work was funded by the Max Planck Society and German Research Foundation (Deutsche Forschungsgemeinschaft; DFG) within the Priority Program 2311, grant number 465186293. E.Y. received funding from the European Union’s Horizon 2020 research and innovation program under the Marie Skłodowska-Curie grant agreement number: 101059593."
