clear; clc; close all;
load('../data/fmcw_basic_a.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
Nr = 1024;
Nd = 128;
K = B / Tc;
fs = Nr / Tc;

X_matrix = reshape(x1, Nr, Nd); 
Y = fft(X_matrix, Nr, 1);
Y_abs = abs(Y(1 : Nr / 2, :));
Y_abs_mean = mean(Y_abs, 2);

f = (0 : Nr / 2 - 1) * fs / Nr;
R = c * f / (2 * K);

[~ , idx] = max(Y_abs_mean);
R_est = R(idx);
fprintf('目标距离为: %.2f 米\n', R_est);

figure;

subplot(2, 1, 1);

t = (0:Nr-1) / fs;

plot(t, X_matrix(:, 1));
xlabel('Time (s)');
ylabel('Amplitude');
title('Mixed Signal of First Chirp');
grid on;

subplot(2, 1, 2);

plot(R, Y_abs_mean);
hold on;
plot(R_est, Y_mean(idx), 'ro');
xlabel('Range (m)');
ylabel('Magnitude');
title('Range FFT');
grid on;
