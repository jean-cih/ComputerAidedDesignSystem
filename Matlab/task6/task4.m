sys_ode = @(t, y) [y(2); 
                   2*y(3) + y(1) + t; 
                   y(4); 
                   4*y(3)];

% Интервал времени
tspan = [0, 5];

% Начальные условия: u(0)=0.5, u'(0)=2, v(0)=1, v'(0)=2
y0_sys = [0.5; 2; 1; 2];

% Решение
[t_sol, y_sol] = ode45(sys_ode, tspan, y0_sys);

figure;
subplot(2,1,1);
plot(t_sol, y_sol(:,1), 'b-', 'LineWidth', 2);
title('График u(t)');
xlabel('t'); ylabel('u');
grid on;

subplot(2,1,2);
plot(t_sol, y_sol(:,3), 'r-', 'LineWidth', 2);
title('График v(t)');
xlabel('t'); ylabel('v');
grid on;