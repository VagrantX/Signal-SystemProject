load('data\fmcw_basic_b.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
K = B / Tc;
Nr = 1024;
Nd = 128;
lambda = c / fc;

X = reshape(x2, Nr, Nd);
r_fft = fft(X, Nr, 1);
r_fft_half = r_fft(1:Nr/2,:);
r_spectrum = abs(r_fft_half(:,1));
[r_peak, r_idx] = max(r_spectrum);

r_res = c / (2 * B);
r_axis = (0:Nr/2-1) * r_res;
r = r_axis(r_idx);

d_fft = fft(r_fft_half(r_idx, :), Nd, 2);
d_fft_shift = fftshift(d_fft, 2);
d_spectrum = abs(d_fft_shift);
[d_peak, d_idx] = max(d_spectrum);

v_res = lambda / (2 * Nd * Tc);
v_axis = (-Nd/2 : Nd/2-1) * v_res;
v = v_axis(d_peak_idx);

figure;
plot(r_axis, abs(r_fft_half(:, 1)));
hold on; grid on;
plot(r, r_peak, 'ro', 'MarkerSize', 6, 'LineWidth', 2);
xlabel('Range (m)'); ylabel('Amplitude');
title('Range FFT Spectrum (1st chirp)');
legend('Range Spectrum', 'Peak');

figure;
plot(v_axis, d_spectrum);
hold on; grid on;
plot(v, d_peak, 'ro', 'MarkerSize', 6, 'LineWidth', 2);
xlabel('Velocity (m/s)'); ylabel('Amplitude');
title('Doppler FFT Spectrum at Target Range Bin');
legend('Velocity Spectrum', 'Peak');

fprintf('The distance of the object: %.2f m\n', r);
fprintf('The velocity of the object: %.2f m/s\n', v);