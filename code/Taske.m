P = params_advanced();
[R, Vr, Vt, A] = getTargetsE(inputdlg('Number of Targets M:'));
[r, vt, vr, a] = calcE([R, Vr, Vt, A]);

 for i = 1:length(r)
        fprintf('The distance of the object%d: %.2f m\n', i, r(i));
        fprintf('The velocity of the object%d: %.2f m/s\n', i, vr(i));
        fprintf('The velocity of the object%d: %.2f m/s\n', i, vt(i));
        fprintf('The velocity of the object%d: %.2f m/s\n', i, a(i));
end