function IF = generateSigE(R, Vr, Vt, A, t, P)
    % 正前方为 x 轴，角度从 x 轴向 y 轴为正，目标做平面匀速运动
    x = R .* cosd(A) + (Vr .* cosd(A) - Vt .* sind(A)) * t;
    y = R .* sind(A) + (Vr .* sind(A) + Vt .* cosd(A)) * t;
    if any(x(:) <= 0)
        error('Keep all targets in front of the array during observation.');
    end

    tFast = (0 : P.Nr - 1).' / P.fs;
    antenna = 0 : P.Na - 1;
    IF = zeros(P.Nr, P.Na, length(t));
    for i = 1:length(t)
        distance = hypot(x(:, i), y(:, i));
        tau = 2 * distance.' / P.c;
        phase = 2 * pi * (P.fc * tau + P.K * tFast * tau - P.K / 2 * tau.^2);
        % 窄带阵列模型：相邻接收阵元相位差为 pi * sin(A)
        spatialPhase = pi * (y(:, i) ./ distance) * antenna;
        IF(:, :, i) = exp(1j * phase) * exp(1j * spatialPhase);
    end
end
