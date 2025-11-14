function y_interp = P_spline(coef, x, x_interp)
    n = length(x) - 1;              % număr de intervale
    m=length(x_interp);
    y_interp = zeros(m,1);  % inițializează vectorul rezultat

    for i = 1:m

        % Găsește intervalul [x_k, x_{k+1}] în care se află xi
        k=-1;
        for j=1:length(x)-1
          if x_interp(i)>=x(j) && x_interp(i)<x(j+1)
            k=j;
            break;
          end
        end
        if x_interp(i)==x(end) %ultimul interval
          k=n;
        end
        % Extrage coeficienții a_k, b_k, c_k, d_k
        idx = 4 * (k - 1);
        a = coef(idx + 1);
        b = coef(idx + 2);
        c = coef(idx + 3);
        d = coef(idx + 4);
        dx = x_interp(i) - x(k);
        y_interp(i) = a + b*dx + c*dx^2 + d*dx^3;
    end
end

