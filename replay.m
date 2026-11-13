% Regenerate the values in the Source Data of Han et al., Nat. Commun. 15: 2013 (2024) from
% MATLAB's default random streams. Runs in MATLAB and in GNU Octave.
%   rand:  rng('default') (= rng(0)); Octave loads the same Mersenne Twister state from
%          mt19937_seed5489_state.txt.
%   randn: rng(0); randn. MATLAB's ziggurat is not available in Octave, so Octave reads the 361
%          values stored in matlab_randn_seed0.txt (exported from MATLAB); MATLAB computes them.
% A column is  a + b * draws(pos+1 : pos+n)  (pos counts draws from the start of the stream).
% Cells listed in 'skip' are not claimed (see README, "Not explained").

if exist('OCTAVE_VERSION', 'builtin')
  rand('state', load('mt19937_seed5489_state.txt'));
  zz = load('matlab_randn_seed0.txt');
else
  rng('default');
  uu = rand(400, 1);
  rng(0);
  zz = randn(361, 1);
end
if exist('OCTAVE_VERSION', 'builtin')
  uu = rand(400, 1);
end
tol = 5e-6 + 1e-9;
ok = 0; n = 0; nx = 0;
S = 1 / 6.33;

% --- Fig. 2c column A: 20 values, rand draws 26-45 (1-based)
g = 21.8 + 5.8 * uu(26:45);
pub = [26.19489, 26.11017, 24.07492, 25.60177, 22.79288, 25.89507, 21.98463, 23.40615, 22.06779, 22.36336, 26.57606, 25.83001, 23.63918, 27.31129, 21.99979, 24.34472, 24.01304, 26.24, 26.41216, 22.88386]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2c', 'A', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2c column B: 20 values, randn draws 302-321 (1-based)
g = 1.7808 + 0.45 * zz(302:321);
pub = [1.35398, 1.96597, 2.08544, 2.16678, 1.46978, 1.98302, 1.82609, 2.15253, 2.02207, 2.18485, 1.72143, 1.71456, 2.2343, 0.82516, 1.55374, 1.20903, 1.60864, 2.07271, 2.15238, 1.32408]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2c', 'B', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2c column C: 20 values, rand draws 266-285 (1-based)
g = 11.5 + 3.8 * uu(266:285);
pub = [12.49511, 12.77436, 14.08297, 12.0189, 14.24066, 11.9057, 13.98428, 13.37786, 14.4604, 14.21714, 14.93414, 14.88551, 12.76982, 14.15523, 12.25168, 11.61606, 14.32748, 13.40009, 13.3237, 14.93794]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2c', 'C', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2c column D: 20 values, randn draws 322-341 (1-based)
g = 1.0683 + 0.56 * zz(322:341);
pub = [0.8045, 1.14503, 0.90486, 1.23732, 1.29226, 0.54752, 0.96928, -0.12567, 1.7097, 0.71601, 0.39414, 0.92609, 0.26826, 1.05662, 0.75433, 2.28786, 1.70584, -0.32996, 1.31544, 0.28534]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2c', 'D', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2c column E: 20 values, rand draws 286-305 (1-based)
g = 7.8 + 4.7 * uu(286:305);
pub = [10.66637, 10.70303, 11.83938, 11.5858, 10.51059, 8.65974, 8.92768, 11.96661, 7.93477, 10.10254, 8.58926, 12.3998, 11.14966, 10.15222, 10.01412, 8.08021, 11.00527, 7.99943, 8.13579, 10.25175]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2c', 'E', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2c column F: 20 values, randn draws 342-361 (1-based)
g = 1.4418 + 0.38 * zz(342:361);
pub = [1.34488, 1.50427, 1.72594, 1.33804, 2.04079, 1.25904, 1.56625, 1.6944, 1.47417, 1.77656, 1.56462, 1.14382, 0.75576, 2.14807, 1.21208, 1.48108, 1.6558, 1.48497, 1.098, 1.26407]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2c', 'F', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column A: 12 values, rand draws 90-101 (1-based)
g = 37.0 + 7.9 * uu(90:101);
pub = [41.48579, 37.59925, 37.42621, 41.1933, 43.15542, 44.37868, 38.02626, 41.49371, 40.70819, 37.09403, 39.66327, 38.28124]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'A', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column B: 12 values, rand draws 78-89 (1-based)
g = 57.0 + 5.8 * uu(78:89);
pub = [58.45629, 60.57306, 59.74508, 59.03963, 61.81881, 60.39453, 60.1884, 62.31972, 58.65787, 61.39176, 61.37163, 59.20659]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'B', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column C: 12 values, rand draws 66-77 (1-based)
g = 70.7 + 5.4 * uu(66:77);
pub = [75.88017, 73.65496, 71.44857, 71.50619, 72.09054, 75.23987, 72.07312, 75.09714, 72.01503, 75.71802, 72.58991, 71.76161]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'C', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column D: 12 values, rand draws 54-65 (1-based)
g = 84.4 + 5.8 * uu(54:65);
pub = [85.34315, 85.09019, 87.29051, 89.96651, 86.37424, 87.79455, 85.69811, 88.75735, 85.87955, 87.33455, 88.45464, 89.56724]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'D', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column E: 12 values, rand draws 30-41 (1-based)
g = 87.3 + 4.6 * uu(30:41);
pub = [88.08746, 90.54781, 87.44643, 88.57385, 87.51239, 87.74681, 91.08791, 90.49621, 88.75866, 91.67102, 87.45845, 89.31822]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'E', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column F: 12 values, rand draws 18-29 (1-based)
g = 92.4 + 3.7 * uu(18:29);
pub = [95.78822, 95.33117, 95.95012, 94.82624, 92.53213, 95.54178, 95.85578, 94.91132, 95.20364, 95.14959, 93.85124, 94.82527]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'F', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2d column G: 12 values, rand draws 6-17 (1-based)
g = 93.1 + 2.3 * uu(6:17);
pub = [93.32434, 93.74055, 94.35783, 95.30227, 95.31924, 93.46251, 95.33236, 95.30148, 94.21636, 94.94065, 93.42634, 94.07005]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2d', 'G', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column A: 16 values, rand draws 1-16 (1-based)
g = 96.0 + 2.9 * uu(1:16);
pub = [98.3627, 98.6268, 96.36826, 98.64879, 97.83384, 96.28287, 96.80764, 97.58596, 98.77677, 98.79818, 96.45708, 98.81472, 98.77578, 97.40759, 98.32081, 96.41147]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'A', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column B: 16 values, rand draws 17-32 (1-based)
g = 95.9 + 2.9 * uu(17:32);
pub = [97.12311, 98.55563, 98.1974, 98.68253, 97.80165, 96.00356, 98.36247, 98.60858, 97.86833, 98.09745, 98.05508, 97.03746, 97.80089, 96.39644, 97.94753, 95.99232]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'B', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column C: 16 values, rand draws 33-48 (1-based)
g = 96.1 + 2.1 * uu(33:48);
pub = [96.68154, 96.19696, 96.30398, 97.82926, 97.55914, 96.76591, 98.09547, 96.17234, 97.02136, 96.90127, 97.70759, 97.76992, 96.49243, 97.12851, 97.03573, 97.45726]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'C', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column D: 16 values, rand draws 49-64 (1-based)
g = 95.1 + 2.8 * uu(49:64);
pub = [97.08622, 97.21312, 95.87287, 97.00317, 96.93427, 95.55531, 95.43319, 96.49542, 97.78728, 96.05308, 96.73875, 95.72667, 97.20355, 95.81427, 96.51668, 97.05741]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'D', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column E: 16 values, rand draws 65-80 (1-based)
g = 93.6 + 2.5 * uu(65:80);
pub = [95.82726, 95.99823, 94.96804, 93.94656, 93.97324, 94.24377, 95.70179, 94.23571, 95.63571, 94.20881, 95.92316, 94.47496, 94.09149, 94.22771, 95.14011, 94.78322]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'E', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column F: 16 values, rand draws 81-96 (1-based)
g = 85.9 + 6.7 * uu(81:96);
pub = [88.25612, 91.46655, 89.82127, 89.58315, 92.0452, 87.81512, 90.97324, 90.94998, 88.44899, 89.7044, 86.40822, 86.26147, 89.45634, 91.12042, 92.15787, 86.77037]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'F', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column G: 16 values, rand draws 97-112 (1-based)
g = 79.9 + 5.2 * uu(97:112);
pub = [82.85788, 82.34083, 79.96189, 81.65304, 80.74335, 84.03028, 81.51832, 82.64837, 80.76137, 83.03031, 81.26745, 83.30121, 83.48392, 83.79039, 82.24282, 80.33587]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'G', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2f column I: 16 values, rand draws 113-128 (1-based)
g = 51.7 + 13.4 * uu(113:128);
pub = [54.76829, 63.93872, 53.74187, 62.76595, 58.91379, 65.04821, 52.74755, 57.63189, 53.12915, 64.58943, 51.7621, 62.0838, 62.65186, 63.34051, 52.83144, 57.05709]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2f', 'I', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2h column F: 20 values, rand draws 22-41 (1-based)
g = -76.9 + 21.6 * uu(22:41);
pub = [-76.12863, -68.55881, -56.72575, -62.23932, -60.53281, -60.84834, -68.4279, -62.74168, -73.20237, -61.6494, -76.21241, -70.91846, -75.9027, -74.80195, -59.11331, -61.8917, -70.05065, -56.3752, -76.15596, 0]';
skip = [2, 20];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2h', 'F', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 2h column G: 20 values, rand draws 81-100 (1-based)
g = -81.16 + 21.3 * uu(81:100);
pub = [-76.56965, -66.36335, -71.59387, -72.35089, -61.62377, -75.07163, -65.03164, -65.10557, -73.0565, -69.0654, -79.5443, -80.01086, -69.85401, -64.56374, -61.26557, -78.393, -69.04406, -71.16198, -80.90649, -73.97929]';
skip = [1, 2, 3, 4];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 2h', 'G', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column A: 10 values, rand draws 121-130 (1-based)
g = 11.0 + 5.0 * uu(121:130);
pub = [11.53326, 15.80949, 11.02317, 14.87455, 15.08652, 15.34347, 11.42218, 12.99891, 12.29935, 15.00034]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'A', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column B: 10 values, rand draws 141-150 (1-based)
g = 10.2 + 6.8 * uu(141:150);
pub = [16.00061, 14.42997, 12.58648, 13.6901, 12.93229, 10.71657, 11.83143, 11.03857, 11.45057, 11.83168]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'B', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column C: 10 values, rand draws 161-170 (1-based)
g = 12.2 + 5.4 * uu(161:170);
pub = [16.41336, 14.30459, 13.50513, 14.38113, 12.72085, 12.91266, 17.28707, 17.36313, 15.30613, 12.52281]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'C', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column D: 10 values, rand draws 181-190 (1-based)
g = 13.3 + 3.3 * uu(181:190);
pub = [15.10513, 14.27786, 15.75749, 13.92355, 15.56636, 13.90559, 14.516, 15.36454, 15.87475, 13.56772]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'D', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column E: 10 values, rand draws 191-200 (1-based)
g = 12.3 + 3.6 * uu(191:200);
pub = [15.64579, 15.09257, 14.05245, 13.86909, 13.90842, 13.40286, 14.13063, 14.13878, 15.24346, 15.16139]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'E', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column F: 10 values, rand draws 201-210 (1-based)
g = 13.1 + 4.8 * uu(201:210);
pub = [16.19273, 14.91733, 16.99559, 15.65756, 14.78349, 17.60721, 17.30453, 15.74075, 16.08788, 15.91781]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'F', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column G: 10 values, rand draws 211-220 (1-based)
g = 26.4 + 4.8 * uu(211:220);
pub = [27.39716, 27.84598, 28.66043, 25.50634, 30.45268, 26.33487, 27.48442, 27.2194, 24.49279, 28.49135]';
skip = [4, 6, 9];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'G', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column H: 10 values, rand draws 231-240 (1-based)
g = 30.4 + 6.7 * uu(231:240);
pub = [34.3858, 32.15682, 34.43905, 35.16515, 31.8857, 28.1867, 32.38773, 32.53581, 33.24192, 33.80265]';
skip = [6];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'H', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column I: 10 values, rand draws 241-250 (1-based)
g = 35.4 + 8.7 * uu(241:250);
pub = [36.14399, 37.6836, 42.36883, 35.65422, 43.48103, 41.75388, 39.6509, 40.43317, 37.46437, 39.39198]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'I', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3g column J: 10 values, rand draws 251-260 (1-based)
g = 50.2 + 11.0 * uu(251:260);
pub = [60.79397, 56.21486, 55.93249, 52.74754, 55.57788, 57.06466, 57.67049, 54.55067, 54.2418, 61.0678]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3g', 'J', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3h column A: 20 values, rand draws 101-120 (1-based)
g = 2 * S + 9 * S * uu(101:120);
pub = [0.54655, 1.44527, 0.75844, 1.06742, 0.55148, 1.17185, 0.68985, 1.24593, 1.29588, 1.37968, 0.95654, 0.43513, 0.64152, 1.61454, 0.53261, 1.4901, 1.08137, 1.73226, 0.42711, 0.94536]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3h', 'A', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3h column B: 20 values, rand draws 21-40 (1-based)
g = 14 * S + 7 * S * uu(21:40);
pub = [2.93684, 2.25118, 3.1507, 3.24454, 2.96227, 3.04963, 3.03348, 2.64543, 2.93655, 2.401, 2.99247, 2.24689, 2.51792, 2.26275, 2.00315, 3.12231, 2.98006, 2.56235, 3.26249, 2.24978]';
skip = [15];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3h', 'B', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3h column C: 20 values, rand draws 61-80 (1-based)
g = 19 * S + 13 * S * uu(61:80);
pub = [4.54447, 3.52547, 4.04067, 4.43728, 4.83124, 4.97169, 4.1254, 3.28627, 3.30819, 3.53043, 4.72817, 3.5238, 4.67389, 3.50171, 4.91002, 3.72035, 3.40533, 3.51723, 4.26676, 3.97358]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3h', 'C', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3h column D: 20 values, rand draws 41-60 (1-based)
g = 23 * S + 10 * S * uu(41:60);
pub = [4.32661, 4.23627, 4.84284, 4.88973, 3.92871, 4.40721, 4.33742, 4.65452, 4.75413, 4.82573, 4.06955, 4.70727, 4.6684, 3.89038, 3.82148, 4.4208, 5.14967, 4.17123, 4.55808, 3.98706]';
skip = [];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3h', 'D', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

% --- Fig. 3h column E: 20 values, rand draws 81-100 (1-based)
g = 4.339514 + 2.21169 * uu(81:100);
pub = [5.11728, 6.17705, 5.63394, 5.55533, 6.36806, 4.9717, 6.01421, 6.00653, 5.18094, 5.59536, 4.80728, 4.45883, 5.51347, 6.06279, 4.62683, 6.40526, 5.59758, 5.37766, 4.36584, 5.08512]';
skip = [11, 15, 16];
k = abs(pub - g) <= tol; c = true(size(k)); c(skip) = false;
fprintf('%s %s: %d of %d claimed cells reproduced\n', 'Fig. 3h', 'E', nnz(k & c), nnz(c));
ok = ok + nnz(k & c); n = n + nnz(c); nx = nx + nnz(abs(pub(skip) - g(skip)) > tol);

fprintf('%d of %d claimed cells reproduced at the printed precision (%d non-claimed cells confirmed different)\n', ok, n, nx);
if ok ~= n, exit(1); end
