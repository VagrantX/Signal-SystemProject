function P = params_advanced()
    P.c = 3e8;
    P.fc = 2.253e9;
    P.B = 178e6;
    P.Tc = 1/65;
    P.fs = 50e3;
    P.Nr = 1024;
    P.Nd = 128;
    P.r_res = c/(2*B);
    P.r_axis = (0:Nr/2-1) * r_res;
    P.v_res = c / (2 * Nd * Tc * fc);
    P.v_axis = (-Nd/2 : Nd/2-1) * v_res;
end