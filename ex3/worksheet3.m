%% a) Explicit Euler for the Dahlquist test equation
lambda = -7;
x_0 = 1;
t_end = 5;
dts = [1/2, 1/4, 1/8, 1/16, 1/32];
f = @(t, x) lambda * x;

t_exact = linspace(0, t_end, 1001);
x_exact = x_0 * exp(lambda * t_exact);
figure;
plot(t_exact, x_exact, 'k--', DisplayName="Exact solution");
hold on;

x_explicit = cell(size(dts));
for k = 1:numel(dts)
    dt = dts(k);
    x_explicit{k} = expl_euler(x_0, dt, t_end, f);
    t_num = 0:dt:t_end;
    plot(t_num, x_explicit{k}, DisplayName=sprintf("Euler, h = %g", dt));
end

xlabel("t");
ylabel("x(t)");
title("Explicit Euler for the Dahlquist test equation");
xlim([0, t_end]);
ylim([-1, 1]);
legend;
grid on;
hold off;

%% b) Newton root test
G = @(x) x^3 - 3;
dG = @(x) 3*x^2;
root = newton(1, G, dG);
fprintf("b) Newton root = %.10f, residual = %.2e\n", root, abs(G(root)));

%% c) Implicit Euler implementation
% See impl_euler.m.

%% d) Implicit Euler for the Dahlquist test equation
f_impl = @(x) lambda * x;
df_impl = @(x) lambda;

figure;
plot(t_exact, x_exact, 'k--', DisplayName="Exact solution");
hold on;

x_implicit = cell(size(dts));
for k = 1:numel(dts)
    dt = dts(k);
    x_implicit{k} = impl_euler(x_0, dt, t_end, f_impl, df_impl);
    t_num = 0:dt:t_end;
    plot(t_num, x_implicit{k}, DisplayName=sprintf("Euler, h = %g", dt));
end

xlabel("t");
ylabel("x(t)");
title("Implicit Euler for the Dahlquist test equation");
xlim([0, t_end]);
ylim([-1, 1]);
legend;
grid on;
hold off;

%% e) Approximation errors and reduction factors
err_explicit = zeros(size(dts));
err_implicit = zeros(size(dts));

for k = 1:numel(dts)
    dt = dts(k);
    t_num = 0:dt:t_end;
    x_ref = x_0 * exp(lambda * t_num);
    err_explicit(k) = sqrt(dt/t_end * sum((x_explicit{k} - x_ref).^2));
    err_implicit(k) = sqrt(dt/t_end * sum((x_implicit{k} - x_ref).^2));
end

red_explicit = [NaN, err_explicit(1:end-1) ./ err_explicit(2:end)];
red_implicit = [NaN, err_implicit(1:end-1) ./ err_implicit(2:end)];
columns = ["StepSize", "Error", "ReductionFactor"];

fprintf("\ne) Approximation errors and reduction factors\n");
disp("Explicit Euler");
explicit_errors = table(dts(:), err_explicit(:), red_explicit(:), VariableNames=columns);
disp(explicit_errors);

disp("Implicit Euler");
implicit_errors = table(dts(:), err_implicit(:), red_implicit(:), VariableNames=columns);
disp(implicit_errors);

%% f) Stability of the Euler methods
r_explicit = 1 + lambda*dts(:);
r_implicit = 1 ./ (1 - lambda*dts(:));
stable_explicit = r_explicit >= 0 & r_explicit < 1;
stable_implicit = r_implicit >= 0 & r_implicit < 1;

fprintf("\nf) Stability of the Euler methods\n");
disp("Explicit Euler uses R = 1 + lambda*h. Implicit Euler uses R = 1/(1 - lambda*h).");
disp("Stable when 0 <= R < 1 (decay without sign changes).");
stability = table(dts(:), r_explicit, stable_explicit, r_implicit, stable_implicit, ...
    VariableNames=["StepSize", "ExplicitR", "ExplicitStable", "ImplicitR", "ImplicitStable"]);
disp(stability);
