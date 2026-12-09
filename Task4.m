c = 3e8;
fc = 2.253e9;
B = 178e6;
Tc = 1/65;
Nr = 1024;
Nd = 128;
fs = 50e3;

dlgtitle = 'FMCW Simulation';
M = str2double(inputdlg('Number of Targets M:', dlgtitle, [1 30]));
prompt = cell(1, 2*M);
for i = 1:M
    prompt{2*i-1} = sprintf('Target%d Distance: (m)', i);
    prompt{2*i} = sprintf('Target%d Radial Velocity: (m/s)', i);
end
dims = [1 40];
answer = inputdlg(prompt, dlgtitle, dims);
R = str2double(answer(1:2:end));
vr = str2double(answer(2:2:end));
