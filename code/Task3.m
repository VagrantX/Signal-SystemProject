P = params_advanced();

dlgtitle = 'FMCW Simulation';
prompt = {'Target Distance R0 (m):', 'Radial Velocity vr (m/s):'};
dims = [1 40];
answer = inputdlg(prompt, dlgtitle, dims);
R0 = str2double(answer{1});
vr = str2double(answer{2});
