function IF = generateSig(R, Vr, P)
    t_fast = (0:P.Nr-1).' / P.fs;%快时间慢时间分块？？
    t_slow = (0:P.Nd-1) * P.Tc;  
    t = t_fast + t_slow;
    phi_tx = 2*pi*(P.fc*t_fast + P.K/2*t_fast.^2);
    IF = zeros(P.Nr, P.Nd);
    for k = 1:numel(R)
        tau = 2*(R(k) + Vr(k)*t) / P.c;
        phi_rx = 2*pi*(P.fc*(t_fast - tau) + P.K/2*(t_fast - tau).^2);
        IF = IF + cos(phi_tx - phi_rx);
    end
end