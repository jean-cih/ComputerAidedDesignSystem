function y = piecewise_func(x)
    y = zeros(size(x));

    idx1 = (x <= 0);
    y(idx1) = sqrt(1 + 2 .* x(idx1).^2 + (sin(x(idx1))).^2);

    idx2 = (x > 0);

    y(idx2) = (2 + x(idx2)) ./ ((2 + exp(-0.5 .* x(idx2))).^(1/3));
end