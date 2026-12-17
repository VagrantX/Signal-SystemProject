clear; clc; close all;
P = params_advanced();
M = str2double(inputdlg('Number of Targets M (>= 2):'));
if isempty(M) || ~isfinite(M) || M < 2 || M ~= fix(M)
    warndlg('Invalid Number Input');
    M = str2double(inputdlg('Number of Targets M (>= 2):'));
end
[R, Vr, Vt, A] = getTargetsE(M);
if isempty(R) || any(~isfinite([R; Vr; Vt; A])) || any(R <= 0) || any(abs(A) >= 90)
    return;
end

% 示例：每行依次为 R, Vr, Vt, A，可输入 [20, 0.5, 0.3, -20] 和 [20, -0.4, -0.2, 30]
P.Na = 16;  % 半波长间距的接收阵元数
t = (0 : 16 : P.Nd - 1) * P.Tc;
IF = generateSigE(R, Vr, Vt, A, t, P);
[r, vr, vt, a] = calcE(IF, t, M, P);

for i = 1:length(r)
    fprintf('Object%d: R = %.2f m, angle = %.2f deg\n', i, r(i), a(i));
    fprintf('Vr = %.3f m/s, Vt = %.3f m/s\n', vr(i), vt(i));
end
