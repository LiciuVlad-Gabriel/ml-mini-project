function coef = spline_c2(x, y)
    % număr de intervale
    n = length(x) - 1;
    m = 4 * n;

    A = sparse(m, m);
    b = sparse(m, 1);

    for i = 1:n
      interval(i) = x(i+1) - x(i);
    end

    rand = 1;

    % 1. s_i(x_i) = y_i pentru i = 0:n-1
    for i = 1:n
        col = 4*(i-1);          % coeficienții pentru polinomul i
        A(rand, col+1) = 1;
        b(rand) = y(i);
        rand = rand + 1;
    end

    % 2. s_i(x_{i+1}) = y_{i+1} pentru i = 0:n-1
    for i = 1:n
        col = 4*(i-1);
        A(rand, col+1) = 1;
        A(rand, col+2) = interval(i);
        A(rand, col+3) = interval(i)^2;
        A(rand, col+4) = interval(i)^3;
        b(rand) = y(i+1);
        rand = rand + 1;
    end

    % 3. s_i(x_{i+1}) = s_{i+1}(x_{i+1}) pentru i = 0:n-2
    for i = 1:n-1
        col1 = 4*(i-1);
        col2 = 4*i;
        A(rand, col1+1) = 1;
        A(rand, col1+2) = interval(i);
        A(rand, col1+3) = interval(i)^2;
        A(rand, col1+4) = interval(i)^3;
        A(rand, col2+1) = -1;
        b(rand) = 0;
        rand = rand + 1;
    end

    % 4. s_i'(x_{i+1}) = s_{i+1}'(x_{i+1}) pentru i = 0:n-2
    for i = 1:n-1
        col1 = 4*(i-1);
        col2 = 4*i;
        A(rand, col1+2) = 1;
        A(rand, col1+3) = 2*interval(i);
        A(rand, col1+4) = 3*interval(i)^2;
        A(rand, col2+2) = -1;
        b(rand) = 0;
        rand = rand + 1;
    end

    % 5. s_i''(x_{i+1}) = s_{i+1}''(x_{i+1}) pentru i = 0:n-2
    for i = 1:n-1
        col1 = 4*(i-1);
        col2 = 4*i;
        A(rand, col1+3) = 2;
        A(rand, col1+4) = 6*interval(i);
        A(rand, col2+3) = -2;
        b(rand) = 0;
        rand = rand + 1;
    end

    % 6. s_0''(x_0) = 0
    A(rand, 3) = 2;
    b(rand) = 0;
    rand = rand + 1;

    % 7. s_{n-1}''(x_n) = 0
    interval(i) = interval(n);
    col = 4*(n-1);
    A(rand, col+3) = 2;
    A(rand, col+4) = 6*interval(i);
    b(rand) = 0;

    % Rezolvă sistemul A * coef = b
    coef = A \ b;
end

