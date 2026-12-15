P = params_advanced();
M = str2double(inputdlg('Number of Targets M:'));
[R, Vr] = getTargets(M);  % 输入目标

IF = generateSig(R, Vr, P);  % 生成IF信号

wRange = 0.5 - 0.5 * cos(2 * pi * (0 : P.Nr - 1).' / P.Nr);
wDoppler = 0.5 - 0.5 * cos(2 * pi * (0 : P.Nd - 1) / P.Nd);
windows2D = wRange * wDoppler;
IFwin = IF .* windows2D;

RD = fft2(IFwin);
RD = fftshift(RD, 2);
RD = abs(RD(1:ceil(P.Nr / 2), :));
rAxis = (0 : size(RD, 1) - 1) * P.c / (2 * P.B);
fc_eff = P.fc + P.B / 2;
vAxis = ((0 : P.Nd - 1) - floor(P.Nd / 2)) * P.c / (2 * fc_eff * P.Nd * P.Tc);  % 由于Hann窗的存在，取中间频率作为有效频率进行载波频率补偿

% 二维峰值检测
threshold = 0.3 * max(RD(:));
isPeak = false(size(RD));

for i = 2 : size(RD, 1) - 1
    for j = 2 : size(RD, 2) - 1
        center = RD(i, j);
        if center > threshold && center > RD(i - 1, j) && center > RD(i + 1, j) && center > RD(i, j - 1) && center > RD(i, j + 1) && center > RD(i - 1, j - 1) && center > RD(i - 1, j + 1) && center > RD(i + 1, j - 1) && center > RD(i + 1, j + 1)
            isPeak(i, j) = true;
        end
    end
end

for j = 2 : size(RD, 2) - 1
    center = RD(1, j);
    if center > threshold && center > RD(2, j) && center > RD(1, j - 1) && center > RD(1, j + 1) && center > RD(2, j - 1) && center > RD(2, j + 1)
        isPeak(1, j) = true;
    end
    center = RD(end, j);
    if center > threshold && center > RD(end - 1, j) && center > RD(end, j - 1) && center > RD(end, j + 1) && center > RD(end - 1, j - 1) && center > RD(end - 1, j + 1)
        isPeak(end, j) = true;
    end
end

for i = 2 : size(RD, 1) - 1
    center = RD(i, 1);
    if center > threshold && center > RD(i - 1, 1) && center > RD(i + 1, 1) && center > RD(i, 2) && center > RD(i - 1, 2) && center > RD(i + 1, 2)
        isPeak(i, 1) = true;
    end
    center = RD(i, end);
    if center > threshold && center > RD(i - 1, end) && center > RD(i + 1, end) && center > RD(i, end - 1) && center > RD(i - 1, end - 1) && center > RD(i + 1, end - 1)
        isPeak(i, end) = true;
    end
end

if RD(1, 1) > threshold && RD(1, 1) > RD(1, 2) && RD(1, 1) > RD(2, 1) && RD(1, 1) > RD(2, 2)
    isPeak(1, 1) = true;
end

if RD(1, end) > threshold && RD(1, end) > RD(1, end - 1) && RD(1, end) > RD(2, end) && RD(1, end) > RD(2, end - 1)
    isPeak(1, end) = true;
end

if RD(end, 1) > threshold && RD(end, 1) > RD(end - 1, 1) && RD(end, 1) > RD(end, 2) && RD(end, 1) > RD(end - 1, 2)
    isPeak(end, 1) = true;
end

if RD(end, end) > threshold && RD(end, end) > RD(end - 1, end) && RD(end, end) > RD(end, end - 1) && RD(end, end) > RD(end - 1, end - 1)
    isPeak(end, end) = true;
end

% 其实可以直接使用内置的峰值检测函数
% threshold = 0.15 * max(RD(:));
% isPeak = islocalmax2(RD) & (RD > threshold);


[rIdx, vIdx] = find(isPeak);
% 做插值修正结果
dr = rAxis(2) - rAxis(1);
dv = vAxis(2) - vAxis(1);
rCenter = zeros(size(rIdx));
v = zeros(size(vIdx));
for k = 1 : numel(rIdx)
    i = rIdx(k);
    j = vIdx(k);

    deltaR = 0;
    deltaV = 0;

    if i > 1 && i < size(RD, 1)
        deltaR = PeakInterp(RD(i - 1, j), RD(i, j), RD(i + 1, j));
    end

    if j > 1 && j < size(RD, 2)
        deltaV = PeakInterp(RD(i, j - 1), RD(i, j), RD(i, j + 1));
    end

    rCenter(k) = rAxis(i) + deltaR * dr;
    v(k) = vAxis(j) + deltaV * dv;
end

tSlow = (0 : P.Nd - 1) * P.Tc;
tCenter = sum(tSlow .* wDoppler) / sum(wDoppler);
r = rCenter - v * tCenter - v * fc_eff / P.K;  % 按匀速模型将距离回推到第一条 chirp并进行多普勒频移补偿
outputResults(r, v);

% 绘图
figure;

imagesc(vAxis, rAxis, 20 * log10(RD / max(RD(:)) + eps));

axis xy;
colorbar;
clim([-60, 0]);

hold on;

plot(vAxis(vIdx), rAxis(rIdx), 'ro');

xlabel('Velocity (m/s)');
ylabel('Range (m)');

ylim([0, 5]);