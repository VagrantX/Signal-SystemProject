c = 3e8;
fc = 2.253e9;
B = 178e6;
Tc = 1/65;
Nr = 1024;
Nd = 128;
fs = 50e3;

dlgtitle = 'FMCW Simulation';
prompt = {'Target Distance R0 (m):', 'Radial Velocity vr (m/s):'};
dims = [1 40];
answer = inputdlg(prompt, dlgtitle, dims);
R0 = str2double(answer{1});
vr = str2double(answer{2});

