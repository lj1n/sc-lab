
function y = heun(y_0, dt, t_end, f)
    n=round(t_end/dt);
    y= zeros(numel(y_0),n+1);
    y_0=y_0(:);
    y(:,1) = y_0;
    for i=1:n 
        t=(i-1)*dt;
        current=y(:,i);

        k1=f(t,current);
        predicted=current+dt*k1;
        k2 = f(t + dt, predicted);
        y(:,i+1) = current + (dt/2)*(k1 + k2);
    end
end
