clear; clc; close all;
P = params_advanced();
M = str2double(inputdlg('Number of Targets M:'));
[R, Vr] = getTargets(M);
[r, v] = calc(generateSig(R, Vr, P), P);
outputResults(r, v);
