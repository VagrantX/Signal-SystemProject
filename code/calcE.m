function [r, vr, vt, a] = calcE(IF, t, M, P)
    NrFFT = 2048;
    NaFFT = 128;
    wRange = 0.5 - 0.5 * cos(2 * pi * (0 : P.Nr - 1).' / P.Nr);
    wAngle = 0.5 - 0.5 * cos(2 * pi * (0 : P.Na - 1) / P.Na);
    rStep = P.fs * P.c / (2 * P.K * NrFFT);
    position = zeros(M, length(t));

    for i = 1:length(t)
        RA = fft2(IF(:, :, i) .* (wRange * wAngle), NrFFT, NaFFT);
        RA = abs(fftshift(RA(1 : NrFFT / 2, :), 2));
        isPeak = islocalmax2(RA) & (RA > 0.15 * max(RA(:)));
        [rIdx, aIdx] = find(isPeak);
        if numel(rIdx) < M
            error('Frame %d: fewer than M separated range-angle peaks.', i);
        end
        [~, order] = sort(RA(isPeak), 'descend');
        points = zeros(1, M);
        for k = 1:M
            u = rIdx(order(k));
            v = aIdx(order(k));
            dr = 0;
            da = 0;
            if u > 1 && u < size(RA, 1)
                dr = PeakInterp(RA(u - 1, v), RA(u, v), RA(u + 1, v));
            end
            if v > 1 && v < NaFFT
                da = PeakInterp(RA(u, v - 1), RA(u, v), RA(u, v + 1));
            end
            distance = (u - 1 + dr) * rStep;
            theta = asin((v - 1 + da - NaFFT / 2) * 2 / NaFFT);
            points(k) = distance * exp(1j * theta);
        end

        % 按相邻帧最近距离一一配对，实部和虚部分别存 x 和 y
        if i == 1
            position(:, i) = points.';
        else
            gap = abs(position(:, i - 1) - points);
            for k = 1:M
                [~, idx] = min(gap(:));
                [row, col] = ind2sub(size(gap), idx);
                position(row, i) = points(col);
                gap(row, :) = Inf;
                gap(:, col) = Inf;
            end
        end
    end

    % 用所有帧拟合初始位置和恒定速度，再投影到初始径向和切向
    fitXY = position / [ones(size(t)); t];
    r = abs(fitXY(:, 1));
    a = atan2d(imag(fitXY(:, 1)), real(fitXY(:, 1)));
    velocity = fitXY(:, 2) .* exp(-1j * deg2rad(a));
    vr = real(velocity);
    vt = imag(velocity);

    figure;
    plot(real(position.'), imag(position.'), '.-');
    axis equal;
    grid on;
    xlabel('Forward x (m)');
    ylabel('Lateral y (m)');
    title('Estimated SIMO trajectories');
end
