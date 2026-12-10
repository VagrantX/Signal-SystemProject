P = params_advanced();
M = str2double(inputdlg('Number of Targets M:'));
[r, v] = calc(generateSig(getTarget(M), P), P);
outputResults(r, v);
