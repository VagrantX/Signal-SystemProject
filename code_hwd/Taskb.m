clear; clc; close all;
load('../data/fmcw_basic_b.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
Nr = 1024;
Nd = 128;
K = B / Tc;
fs = Nr / Tc;
lambda = c / fc;

X = reshape(x2, Nr, Nd);

Y = fft(X, Nr, 1);

Y = Y(1:Nr/2, :);

Y_mean = mean(abs(Y), 2);

f = (0:Nr/2-1) * fs / Nr;
R = c * f / (2 * K);

[~, idx_r] = max(Y_mean);

R_est = R(idx_r);

fprintf('Target distance = %.2f m\n', R_est);

Z = Y(idx_r, :);

D = fft(Z, Nd);

D = fftshift(D);

D_abs = abs(D);

l = -Nd / 2 : Nd / 2 - 1;

V = l * lambda / (2 * Nd * Tc);

[~, idx_v] = max(D_abs);

v_est = V(idx_v);

fprintf('Velocity by Doppler FFT = %.4f m/s\n', v_est);

