P = params_basic();
load('data\fmcw_basic_a.mat');
[r, ~] = calc(x1, P);
fprintf('The distance of the object: %.2f m\n', r);
