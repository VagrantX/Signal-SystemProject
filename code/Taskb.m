clear; clc; close all;
P = params_basic();
load('data\fmcw_basic_b.mat');
[r, v] = calc(reshape(x2, P.Nr, P.Nd), P);
outputResults(r, v);
