p1 = [1, -5, 4, 40]; 

roots_f1 = roots(p1);

% Если нужно оставить только действительные корни
%tol = 1e-10;
%real_roots = roots_f1(abs(imag(roots_f1)) < tol);
%real_roots = real(real_roots); 

disp('Корни уравнения f1(x) = 0:');
disp(roots_f1);

f2 = @(x) 60 .* exp(0.1 .* x) - 100;

root_f2 = fzero(f2, 5); 
fprintf('Корень уравнения f2(x) = 0: x = %.4f\n\n', root_f2);

x_plot = linspace(-5, 8, 500);

figure('Name', 'Графики функций f1 и f2', 'NumberTitle', 'off');

% График f1
subplot(2, 1, 1);
y1 = polyval(p1, x_plot);
plot(x_plot, y1, 'b-', 'LineWidth', 2); hold on;
yline(0, 'k--');
plot(roots_f1, zeros(size(roots_f1)), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r')
title('f_1(x) = x^3 - 5x^2 + 4x + 40');
xlabel('x'); ylabel('f_1(x)'); grid on;
legend('f_1(x)', 'y=0', 'Корни');

% График f2
subplot(2, 1, 2);
y2 = f2(x_plot);
plot(x_plot, y2, 'm-', 'LineWidth', 2); hold on;
yline(0, 'k--');
plot(root_f2, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r')
title('f_2(x) = 60 * e^|0.1x| - 100');
xlabel('x'); ylabel('f_2(x)'); grid on;
legend('f_2(x)', 'y=0', 'Корень');