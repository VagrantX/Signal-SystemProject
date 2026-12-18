clear; clc; close all;
P = params_basic();
load('data\fmcw_basic_a.mat');
[r, ~] = calc(reshape(x1, P.Nr, P.Nd), P);
fprintf('The distance of the object: %.2f m\n', r);
