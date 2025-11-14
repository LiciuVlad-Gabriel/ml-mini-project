function y_interp = P_vandermonde (coef, x_interp)
    % P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
    % coef = [a0, a1, a2, ..., an]'

    coef = coef(:);  % asigură coloană
    n = length(x_interp);
    m = length(coef);
    y_interp = zeros(n, 1);

    for i = 1:n
        for j = 1:m
            y_interp(i) = y_interp(i) + coef(j) * x_interp(i)^(j-1);
        end
    end
end

