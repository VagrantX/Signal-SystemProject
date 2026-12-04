load('fmcw_basic_b.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
K = B / Tc;
Nr = 1024;
Nd = 128;
lambda = c/fc;

x2_matrix = reshape(x2, Nr, Nd);
range_fft = fft(x2_matrix, Nr, 1);
range_spectrum = abs(range_fft(:, 1));
range_spectrum_half = range_spectrum(1: Nr/2);

[range_peak_amplitude, range_peak_index] = max(range_spectrum_half);
range_res = c/(2*B);
range_axis = (0:Nr/2-1) * range_res; 
figure;
plot(range_axis, range_spectrum_half);
xlabel('Range (m)');
ylabel('Amplitude');
title('Range FFT Spectrum');
grid on; hold on;
R_target = range_axis(range_peak_index);
plot(R_target, range_peak_amplitude, 'ro', 'MarkerSize', 6, 'LineWidth', 2);
legend('Range Spectrum', 'Peak');
fprintf('The distance of the object: %.2f m\n', R_target);

doppler_fft = fft(x2_matrix, Nd, 2);
doppler_fft_shifted = fftshift(doppler_fft, 2);
rd_map = abs(doppler_fft_shifted);
figure;
imagesc(rd_map);
colorbar; title('Range-Doppler Map (Single Moving Target)');
xlabel('Doppler Bin'); ylabel('Range Bin');