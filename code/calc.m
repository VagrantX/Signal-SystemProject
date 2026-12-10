function [r, v] = calc(x, P)
    r_res = P.c/(2*P.B);
    r_axis = (0:P.Nr/2-1) * r_res;
    v_res = P.c/(2*P.Nd*P.Tc*P.fc);
    v_axis = (-P.Nd/2 : P.Nd/2-1) * v_res;
    x_matrix = reshape(x, P.Nr, P.Nd);

    r_fft = fft(x_matrix, P.Nr, 1);
    r_fft = r_fft(1:P.Nr/2,:);
    r_abs = abs(r_fft(:, :));
    r_abs_mean = mean(r_abs, 2);
    [~, r_idx] = findpeaks(r_abs_mean, 'MinPeakProminence', 0.3 * max(r_abs_mean));
    if isempty(r_idx)
        r = []; v = [];
        return;
    end
    r = r_axis(r_idx);

    v = zeros(numel(r_idx), 1);
    for i = 1:numel(r_idx)
        idx = r_idx(i);
        d_fft = fft(r_fft(idx, :));
        d_fft = fftshift(d_fft, 2);
        d_abs = abs(d_fft);
        [~, d_idx] = max(d_abs);
        v(i) = v_axis(d_idx);
    end

end
