function P = params_advanced()
    P.c = 3e8;
    P.fc = 2.253e9;
    P.B = 178e6;
    P.Tc = 1/65;
    P.fs = 50e3;
    P.Nr = round(P.fs * P.Tc);%用round取整
    P.Nd = 256;
    P.Tc = P.Nr / P.fs;%保证一致再近似Tc???
    P.K = P.B / P.Tc;
end