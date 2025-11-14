function coef = vandermonde(x, y)
    % x = [x0; x1; ...; xn]
    % y = [y0; y1; ...; yn]
    % coef = [a0; a1; ...; an] (pentru P(x) = a0 + a1*x + ... + an*x^n)

    n = length(x);
    A = zeros(n, n);
    for i=1:n
        for j=1:n
            A(i,j)=x(i)^(j-1);
        end
    end
    coef=A\y;
end

