function [s_tx, s_rx] = generateSig(R, Vr, P)
    time = (0 : P.Nd*P.Nr-1) / P.fs;
    s_tx = cos(2*pi*(P.fc*time+P.K/2*time.^2));
    s_rx = zeros(size(time));
    for k = 1:numel(R)
        tau_k = 2*(R(k)+Vr(k)*time)/P.c;
        s_rx = s_rx + cos(2*pi*(P.fc*(time - tau_k) + P.K/2*(time - tau_k).^2));
    end
end
