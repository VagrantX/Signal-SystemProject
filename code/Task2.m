P = params_basic();
load('data\fmcw_basic_b.mat');
[r, v] = calc(x2, P);
outputResults(r, v);
