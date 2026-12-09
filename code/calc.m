function [r, v] = calc(x, P)
    c = 3e8;
    P.r_res = c/(2*P.B);
    P.r_axis = (0:P.Nr/2-1) * P.r_res;
    P.v_res = c/(2*P.Nd*P.Tc*P.fc);
    P.v_axis = (-Nd/2 : Nd/2-1) * v_res;
    x_matrix = reshape(x, P.Nr, P.Nd);

    r_fft = fft(x_matrix, P.Nr, 1);
    r_fft = r_fft(1:P.Nr/2,:);
    r_abs = abs(r_fft(:, 1));
    [~, r_idx] = max(r_abs);
    r = P.r_axis(r_idx);

    d_fft = fft(r_fft(r_idx, :));
    d_fft = fftshift(d_fft, 2);
    d_abs = abs(d_fft);
    [~, d_idx] = max(d_abs);
    v = P.v_axis(d_idx);
end