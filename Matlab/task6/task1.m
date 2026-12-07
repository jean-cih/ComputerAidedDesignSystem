x = [0, 2, 4, 6, 10, 16, 20, 25];
y = [-22, -14, -2, 6, 15, 25, 35, 50];

% Точка для интерполяции (выбрана произвольно внутри диапазона)
x_target = 2.5; 

% Выполняем интерполяцию
% Используем кубический сплайн для гладкости
y_interp = interp1(x, y, x_target, 'spline');

fprintf('=== Задание 1 ===\n');
fprintf('Значение функции в точке x = %.2f: y = %.4f\n\n', x_target, y_interp);

figure;
plot(x, y, 'ko', 'MarkerFaceColor', 'k'); hold on;
xx = linspace(min(x), max(x), 100);
yy = interp1(x, y, xx, 'spline');
plot(xx, yy, 'b-', 'LineWidth', 1.5);
plot(x_target, y_interp, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
title('Интерполяция');
xlabel('X'); ylabel('Y');
legend('Исходные данные', 'Интерполяция', 'Искомая точка');
grid on;