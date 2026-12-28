function y = impl_euler(y_0, dt, t_end, f, df)
%IMPL_EULER Solve a scalar autonomous ODE by implicit Euler.
t = 0:dt:t_end;
if t(end) < t_end
    t(end+1) = t_end;
end
y = zeros(size(t));
y(1) = y_0;

for k = 1:numel(t)-1
    h = t(k+1) - t(k);
    y_n = y(k);
    G = @(z) z - y_n - h*f(z);
    dG = @(z) 1 - h*df(z);

    y(k+1) = newton(y_n, G, dG);
end
end
