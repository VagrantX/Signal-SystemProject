function outputResults(r, v)
    for i = 1:length(r)
        r_i = r(i);
        v_i = v(i);
        fprintf('The distance of the object%d: %.2f m\n', i, r_i);
        fprintf('The velocity of the object&d: %.2f m/s\n', i, v_i);
    end
end
