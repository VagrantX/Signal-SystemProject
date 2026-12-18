clear; clc; close all;
P = params_advanced();
[R, Vr] = getTargets(1);
IF = generateSig(R, Vr, P);
t_fast = (0:P.Nr-1).' / P.fs;

figure;
plot(t_fast * 1e3, IF(:, 1));
xlabel('Fast time (ms)');
ylabel('Amplitude');
title('Simulated IF Signal — First Chirp');
grid on;

[r, v] = calc(IF, P);
outputResults(r, v);


