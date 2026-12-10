clear; clc; close all;

c = 3e8;
fc = 2.253e9;
B = 178e6;
Tc = 1 / 65;
fs = 50e3;

K = B / Tc;
lambda = c / fc;

Nr = floor(fs * Tc);
Nd = 128;

R0 = 50;
v0 = 0.2;
A = 1;

t_fast = (1:Nr)' / fs;
t_slow = (0:Nd-1) * Tc;

t = t_fast + t_slow;

R_true = R0 + v0 * t;

tau = 2 * R_true / c;

phi_tx = 2 * pi * (fc * t_fast + K / 2 * t_fast.^2);

t_delay = t_fast - tau;

phi_rx = 2 * pi * (fc * t_delay + K / 2 * t_delay.^2);

X = A / 2 * cos(phi_tx - phi_rx);

Y = fft(X, Nr, 1);

Y = Y(1:floor(Nr / 2) + 1, :);

Y_mean = mean(abs(Y), 2);

f = (0:floor(Nr / 2)) * fs / Nr;

R = c * f / (2 * K);

[~, idx_r] = max(Y_mean);

R_est = R(idx_r);

Z = Y(idx_r, :);

D = fftshift(fft(Z, Nd));

D_abs = abs(D);

l = -Nd / 2 : Nd / 2 - 1;

V = l * lambda / (2 * Nd * Tc);

[~, idx_v] = max(D_abs);

v_est = V(idx_v);

fprintf('Initial distance = %.4f m\n', R0);
fprintf('Estimated distance = %.4f m\n', R_est);
fprintf('Distance error relative to R0 = %.4f m\n', abs(R_est - R0));

fprintf('True velocity = %.4f m/s\n', v0);
fprintf('Estimated velocity = %.4f m/s\n', v_est);
fprintf('Velocity error = %.4f m/s\n', abs(v_est - v0));

figure;

subplot(3, 1, 1);

plot(t_fast, X(:, 1));
xlabel('Time (s)');
ylabel('Amplitude');
title('Simulated IF Signal');
grid on;

subplot(3, 1, 2);

plot(R, Y_mean);
hold on;
plot(R_est, Y_mean(idx_r), 'ro');
xlabel('Range (m)');
ylabel('Magnitude');
title('Range FFT');
grid on;

subplot(3, 1, 3);

plot(V, D_abs);
hold on;
plot(v_est, D_abs(idx_v), 'ro');
xlabel('Velocity (m/s)');
ylabel('Magnitude');
title('Doppler FFT');
grid on;