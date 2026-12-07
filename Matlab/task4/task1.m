x = linspace(-3, 3, 1000);

% Вычисляем значения функций
f1 = x .* exp(x);        
f2 = sin(x) + x.^2;      
f3 = sin(x) + x;

% Создаем новое окно для графиков
figure('Name', 'Графики функций', 'NumberTitle', 'off');

subplot(3, 1, 1);
plot(x, f1, 'r-', 'LineWidth', 1.5);
title('f_1(x) = x * e^x');
xlabel('x'); ylabel('f_1(x)');
grid on;

subplot(3, 1, 2);
plot(x, f2, 'b-', 'LineWidth', 1.5);
title('f_2(x) = sin(x) + x^2');
xlabel('x'); ylabel('f_2(x)');
grid on;

subplot(3, 1, 3);
plot(x, f3, 'g-', 'LineWidth', 1.5);
title('f_3(x) = sin(x) + x');
xlabel('x'); ylabel('f_3(x)');
grid on;