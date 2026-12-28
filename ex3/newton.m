function x = newton(x_0, G, dG)
%NEWTON Find a scalar root using an analytical derivative.
x = x_0;
tol = 1e-8;
max_iter = 100;

for k = 0:max_iter
    residual = G(x);
    if abs(residual) <= tol
        return;
    end
    if k == max_iter
        break;
    end

    derivative = dG(x);
    if derivative == 0
        error("newton:ZeroDerivative", "Newton solver encountered a zero derivative.");
    end
    x = x - residual / derivative;
end

error("newton:NoConvergence", "Newton solver did not converge after %d iterations.", max_iter);
end
