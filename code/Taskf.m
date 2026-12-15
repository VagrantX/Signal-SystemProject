P = params_advanced();
folder = fileparts(mfilename('fullpath'));
data = readmatrix(fullfile(folder, '..', 'data', 'fmcw_bonus_f.csv'));
IF = data(:, 1);
sync = data(:, 2) > (min(data(:, 2)) + max(data(:, 2))) / 2;

% 同步方波的两个半周期分别对应两种扫频方向
rise = find(diff(sync) == 1) + 1;
fall = find(diff(sync) == -1) + 1;
Tt = mean(diff(rise)) / P.fs;
K = 2 * P.B / Tt;
N = min(diff(sort([rise; fall])));
offset = 0 : N - 1;
high = IF(rise(1:end-1) + offset);
low = IF(fall(1:end-1) + offset);

% 分别减去同步背景和每段的直流分量
high = high - mean(high, 1);
low = low - mean(low, 1);
high = high - mean(high, 2);
low = low - mean(low, 2);
w = 0.5 - 0.5 * cos(2 * pi * offset / (N - 1));
NFFT = 1024;
power = abs(fft(high .* w, NFFT, 2)).^2 + abs(fft(low .* w, NFFT, 2)).^2;
rAxis = (0 : NFFT / 2) * P.fs * P.c / (2 * K * NFFT);

% 每 16 个三角波平均一次功率，保留末尾不足一组的完整周期
frames = 1 : 16 : size(power, 1);
t = zeros(length(frames), 1);
profile = zeros(length(frames), length(rAxis));
for i = 1:length(frames)
    first = frames(i);
    last = min(first + 15, size(power, 1));
    t(i) = ((rise(first) + rise(last + 1)) / 2 - 1) / P.fs;
    profile(i, :) = mean(power(first:last, 1:length(rAxis)), 1);
end
score = log(1 + profile ./ (median(profile, 1) + median(profile(:))));

% 动态规划：每帧最多移动 3 个距离格，对大幅跳变扣分
best = score(1, :);
next = zeros(size(best));
previous = zeros(size(score));
for i = 2:length(t)
    for j = 1:length(rAxis)
        nearby = max(1, j - 3) : min(length(rAxis), j + 3);
        [value, idx] = max(best(nearby) - 0.25 * (nearby - j).^2);
        previous(i, j) = nearby(idx);
        next(j) = score(i, j) + value;
    end
    best = next;
end
[~, pathIdx] = max(best);
track = zeros(size(t));
for i = length(t) : -1 : 1
    track(i) = rAxis(pathIdx);
    pathIdx = previous(i, pathIdx);
end

% 由平滑距离的斜率估计径向速度，正值表示远离
r = movmean(track, 5);
v = gradient(r, t);
v(abs(v) < 1e-10) = 0;
fprintf('Triangle period = %.6f s, complete cycles = %d\n', Tt, length(rise) - 1);
fprintf('Range: %.2f to %.2f m\n', min(r), max(r));
fprintf('Radial velocity: %.2f to %.2f m/s\n', min(v), max(v));

figure;
subplot(2, 1, 1);
imagesc(t, rAxis, score.');
axis xy;
hold on;
plot(t, r, 'w', 'LineWidth', 1.5);
ylabel('Range (m)');
title('Background-normalized spectrum and estimated track');
subplot(2, 1, 2);
plot(t, v);
grid on;
xlabel('Time (s)');
ylabel('Radial velocity (m/s)');
