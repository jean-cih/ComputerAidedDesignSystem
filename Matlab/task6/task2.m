x = [0, 2, 4, 6, 10, 16, 20, 25];
y = [-22, -14, -2, 6, 15, 25, 35, 50];

% Выполним полиномиальную аппроксимацию
p = polyfit(x, y, 2); 

% Получаем значения аппроксимирующей функции
y_approx = polyval(p, x);

fprintf('=== Задание 2 ===\n');
fprintf('Коэффициенты полинома (степень 2):\n');
disp(p);

figure;
plot(x, y, 'ko', 'LineWidth', 1.5, 'DisplayName', 'Исходные точки'); hold on;
plot(x, y_approx, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Аппроксимация');
title('Аппроксимация');
xlabel('X'); ylabel('Y');
legend('Location', 'northwest');
grid on;