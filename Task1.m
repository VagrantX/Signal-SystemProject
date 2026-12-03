load('fmcw_basic_a.mat');

c = 3e8;
fc = 77e9;
B = 150e6;
Tc = 8e-6;
K = B / Tc;
Nr = 1024;
Nd = 128;
Fs = Nr / Tc;

x_matrix = reshape(x1, Nr, Nd); %Nr行，Nd列
range_fft = fft(x_matrix, Nr, 1); %第一维度（列）做fft
range_spectrum = abs(range_fft(:, 1));
range_spectrum_half = range_spectrum(1:Nr/2); %正频率
plot(1:length(range_spectrum_half), range_spectrum_half)
[peak_amplitude, peak_index] = max(range_spectrum_half);
freq_res = Fs / Nr;
fm = (peak_index - 1) * freq_res;

R_target = c * fm / (2 * K);
fprintf('目标距离为: %.2f 米\n', R_target);