P = params_advanced();
M = str2double(inputdlg('Number of Targets M:'));
outputResults(calc(generateSig(getTarget(M), P), P));
