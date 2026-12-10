function outputResults(r, v)
    for i = 1:length(r)
        fprintf('The distance of the object%d: %.2f m\n', i, r(i));
        fprintf('The velocity of the object%d: %.2f m/s\n', i, v(i));
    end
end