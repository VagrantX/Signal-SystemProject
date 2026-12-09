function P = params_basic()
    P.c = 3e8;
    P.fc = 77e9;
    P.B = 150e6;
    P.Tc = 8e-6;
    P.Nr = 1024;
    P.Nd = 128;
    P.r_res = P.c/(2*P.B);
    P.r_axis = (0:P.Nr/2-1) * P.r_res;
    P.v_res = P.c / (2 * P.Nd * P.Tc * P.fc);
    P.v_axis = (-P.Nd/2 : P.Nd/2-1) * P.v_res;
end
