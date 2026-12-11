function delta = PeakInterp(a, b, c)
    delta = 0.5 * (a - c) / (a - 2 * b + c);
end