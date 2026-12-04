load('fmcw_basic_a.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
K = B / Tc;
Nr = 1024;
Nd = 128;
Fs = Nr / Tc;

x1_matrix = reshape(x1, Nr, Nd); %Nr行，Nd列
range_fft = fft(x1_matrix, Nr, 1); %第一维度（列）做fft
range_spectrum = abs(range_fft(:, 1));
range_spectrum_half = range_spectrum(1:Nr/2); %正频率

[peak_amp, peak_idx] = max(range_spectrum_half);

range_res = c/(2*B);
range_axis = (0:Nr/2-1) * range_res; 
figure;
plot(range_axis, range_spectrum_half);
xlabel('Range (m)');
ylabel('Amplitude');
title('Range FFT Spectrum');
grid on; hold on;
R_target = range_axis(peak_idx);
plot(R_target, peak_amp, 'ro', 'MarkerSize', 6, 'LineWidth', 2);
legend('Range Spectrum', 'Peak');
fprintf('The distance of the object: %.2f m\n', R_target);

