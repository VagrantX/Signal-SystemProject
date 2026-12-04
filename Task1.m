load('data\fmcw_basic_a.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
K = B / Tc;
Nr = 1024;
Nd = 128;
Fs = Nr / Tc;

x1_matrix = reshape(x1, Nr, Nd);
r_fft = fft(x1_matrix, Nr, 1);
r_spectrum = abs(r_fft(:, 1));
r_spectrum_half = r_spectrum(1:Nr/2);

[peak_amp, peak_idx] = max(r_spectrum_half);

r_res = c/(2*B);
r_axis = (0:Nr/2-1) * r_res; 
figure;
plot(r_axis, r_spectrum_half);
xlabel('Range (m)');
ylabel('Amplitude');
title('Range FFT Spectrum');
grid on; hold on;
r = r_axis(peak_idx);
plot(r, peak_amp, 'ro', 'MarkerSize', 6, 'LineWidth', 2);
legend('Range Spectrum', 'Peak');
fprintf('The distance of the object: %.2f m\n', r);

