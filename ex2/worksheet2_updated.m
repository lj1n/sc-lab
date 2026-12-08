
% main file 

%% a)
lmbd = -1;
t=linspace(0,5,100);

x= exp(lmbd *t);
figure;
plot(t,x);
xlabel("t");
ylabel("x");
title("analytical sol. to Dahlquist's test eq.");




%% b) see files

%% c) 

% specify arguments
f=@(t,y) lmbd*y;
y_0=1;
t_end = 5;
dts=[1, 0.5,0.25,0.125];
errors = struct();

% explicit euler
figure;
plot(t,x, DisplayName="analytical sol")
hold on;

for i=1:4
    dt=dts(i);
    y=expl_euler(y_0,dt, t_end,f);
    fprintf('\nExplicit Euler (dt = %g)\n%s\n', dt, mat2str(y, 6));
    t_num=0:dt:t_end;
    plot(t_num, y, '*-', DisplayName=sprintf("euler, dt = %.3f", dt));

    y_exact = exp(lmbd*t_num);
    errors.euler(i) = Util.rmse(y_exact, y, dt ,  t_end);
     
end
xlabel('t');
ylabel('y(t)');
title('explicit euler method');
legend;
hold off;
% ===============

% Heun 
figure;
plot(t,x, DisplayName="analytical sol")
hold on;

for i=1:4
    dt=dts(i);
    y=heun(y_0,dt, t_end,f);
    fprintf('\nHeun (dt = %g)\n%s\n', dt, mat2str(y, 6));
    t_num=0:dt:t_end;
    plot(t_num, y, '*-', DisplayName=sprintf("heun, dt = %.3f", dt));

    y_exact = exp(lmbd*t_num);
    errors.heun(i) = Util.rmse(y_exact, y, dt ,  t_end);

end
xlabel('t');
ylabel('y(t)');
title('heun method');
legend;
hold off;
% ===============

% RK4
figure;
plot(t,x, DisplayName="analytical sol")
hold on;

for i=1:4
    dt=dts(i);
    y=rk4(y_0,dt, t_end,f);
    fprintf('\nRK4 (dt = %g)\n%s\n', dt, mat2str(y, 6));
    t_num=0:dt:t_end;
    plot(t_num, y, '*-', DisplayName=sprintf("rk4, dt = %.3f", dt));

    y_exact = exp(lmbd*t_num);
    errors.rk4(i) = Util.rmse(y_exact, y, dt ,  t_end);

end
xlabel('t');
ylabel('y(t)');
title('rk4  method');
legend;
hold off;
% ===============

%approx err
red_euler=errors.euler(1:3)./errors.euler(2:4);
red_heun=errors.heun(1:3)./errors.heun(2:4);
red_rk4= errors.rk4(1:3)./errors.rk4(2:4);

tableEuler=table(dts',errors.euler', [NaN red_euler]', 'VariableNames', {'dt', 'Err', 'ErrRed'});
tableHeun=table(dts',errors.heun', [NaN red_heun]', 'VariableNames', {'dt', 'Err', 'ErrRed'});
tableRK4=table(dts', errors.rk4',[NaN red_rk4]','VariableNames',{'dt','Err', 'ErrRed'});

disp('expl euler');
disp(tableEuler);
disp('heun');
disp(tableHeun);
disp('rk');
disp(tableRK4);


%% d   see heun.m


%% e) Van der Pol oscillator
mu = 1;  % μ=1
dt_vdp = 0.1;
t_end_vdp = 20;
t_vdp = 0:dt_vdp:t_end_vdp;
vdp_rhs = @(t, z) [z(2); mu * (1 - z(1)^2) * z(2) - z(1)]; % z = [x; y]

vdp_solution = heun([1; 1], dt_vdp, t_end_vdp, vdp_rhs);
x_vdp = vdp_solution(1, :);
y_vdp = vdp_solution(2, :);

figure('Name', 'Van der Pol oscillator');
subplot(2, 2, 1);
plot(t_vdp, x_vdp);
xlabel('t');
ylabel('x(t)');
grid on;

subplot(2, 2, 3);
plot(t_vdp, y_vdp);
xlabel('t');
ylabel('y(t)');
grid on;

subplot(2, 2, [2 4]);
plot(x_vdp, y_vdp);
xlabel('x');
ylabel('y');
title('Phase trajectory');
axis equal;
grid on;




%% e) Optional phase-space vector field
[X, Y] = meshgrid(-3:0.3:3);
figure('Name', 'Van der Pol vector field');
quiver(X, Y, Y, mu * (1 - X.^2) .* Y - X);
xlabel('x');
ylabel('y');
title('Phase-space vector field');
axis equal;
grid on;
