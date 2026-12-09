P = params_basic();
load('data\fmcw_basic_b.mat');

[r, v] = calc(x2, P);
fprintf('The distance of the object: %.2f m\n', r);
fprintf('The velocity of the object: %.2f m/s\n', v);

%{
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
%}


