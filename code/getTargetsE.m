function [R, Vr, Vt, A] = getTargetsE(M)
    dlgtitle = 'FMCW Simulation';
    prompt = cell(1, 4*M);
    for i = 1:M
        prompt{4*i-3} = sprintf('Target%d Distance: (m)', i);
        prompt{4*i-2} = sprintf('Target%d Radial Velocity: (m/s)', i);
        prompt{4*i-1} = sprintf('Target%d Tangent Velocity: (m/s)', i);
        prompt{4*i} = sprintf('Target%d Angle: (degree)', i);
    end
    dims = [1 40];
    answer = inputdlg(prompt, dlgtitle, dims);
    R = str2double(answer(1:4:end));
    Vr = str2double(answer(2:4:end));
    Vt = str2double(answer(3:4:end));
    A = str2double(answer(4:4:end));
end