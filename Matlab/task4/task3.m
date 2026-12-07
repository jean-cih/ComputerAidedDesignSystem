x = linspace(-5, 5, 1000);

y = piecewise_func(x);

figure('Name', 'Кусочно-заданная функция', 'NumberTitle', 'off');
plot(x, y, 'm-', 'LineWidth', 2);

title('График кусочно-заданной функции');
xlabel('x'); ylabel('y');

xline(0, 'k--', 'LineWidth', 1.5, 'Label', 'x = 0');