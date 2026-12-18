function [r, v] = calc(x_matrix, P)
    r_fft = fft(x_matrix, P.Nr, 1);
    r_fft = r_fft(1:floor(P.Nr/2),:);
    r_abs = abs(r_fft(:,1));
    [~, r_idx] = findpeaks(r_abs, 'MinPeakProminence', 0.3 * max(r_abs), 'MinPeakDistance', 1);
    r_res = P.c/(2*P.B);
    r_axis = (0:size(r_fft,1)-1) * r_res;
    r = r_axis(r_idx);
    figure;
    plot(r_axis, r_abs);
    xlabel('Distance (m)'); ylabel('Amplitude');
    title('Distance FFT Amplitude Spectrum');

    v = zeros(numel(r_idx), 1);
    v_res = P.c/(2*P.Nd*P.Tc*P.fc);
    v_axis = ((0:P.Nd-1) - floor(P.Nd/2)) * v_res;
    for i = 1:numel(r_idx)
        idx = r_idx(i);
        d_fft = fft(r_fft(idx, :));
        d_fft = fftshift(d_fft, 2);
        d_abs = abs(d_fft);
        [~, d_idx] = max(d_abs);
        v(i) = v_axis(d_idx);
        figure;
        plot(v_axis, d_abs);
        xlabel('Velocity (m/s)'); ylabel('Amplitude');
        title('Velocity FFT Amplitude Spectrum');
    end
end