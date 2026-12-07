% Функция системы
odefun = @(x, y) [y(2); x^2 * y(1) + 1/(1+x)];

% Интервал интегрирования
xspan = [1, 3];

% Начальные условия: y(1)=0, y'(1)=0
y0 = [0; 0];

% Решаем с помощью ode45
[x_sol, y_sol] = ode45(odefun, xspan, y0);

figure;
plot(x_sol, y_sol(:,1), 'b-', 'LineWidth', 2);
title('Решение ДУ y'''' = x^2*y + 1/(1+x) (Вариант 6)');
xlabel('x'); ylabel('y(x)');
grid on;