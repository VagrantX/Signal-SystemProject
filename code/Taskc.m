P = params_advanced();
[R, Vr] = getTargets(1);
[r, v] = calc(generateSig(R, Vr, P), P);
outputResults(r, v);
