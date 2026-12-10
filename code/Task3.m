P = params_advanced();
[r, v] = calc(generateSig(getTarget(1), P));
outputResults(r, v);
