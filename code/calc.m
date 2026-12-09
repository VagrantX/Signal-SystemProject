function [r, v] = calc(x, P)
    x_matrix = reshape(x, P.Nr, P.Nd);

    r_fft = fft(x_matrix, P.Nr, 1);
    r_fft = r_fft(1:P.Nr/2,:);
    r_abs = abs(r_fft(:, 1));
    [r_peak, r_idx] = max(r_abs);
    r = P.r_axis(r_idx);

    d_fft = fft(r_fft(r_idx, :));
    d_fft = fftshift(d_fft, 2);
    d_abs = abs(d_fft);
    [d_peak, d_idx] = max(d_fft);
    v = P.v_axis(d_idx);
end