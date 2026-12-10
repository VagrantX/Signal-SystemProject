function P = params_advanced()
    P.c = 3e8;
    P.fc = 2.253e9;
    P.B = 178e6;
    P.Tc = 1/65;
    P.fs = 50e3;
    P.Nr = floor(P.fs * P.Tc);
    P.Nd = 128;
    P.K = P.B/P.Tc;
end
