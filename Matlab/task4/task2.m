[X, Y] = meshgrid(linspace(-5, 5, 100));

% Вычисляем r
R = sqrt(X.^2 + Y.^2);

% Вычисляем функцию f4
f4 = (sin(R).^2) ./ (R + eps); 

% Строим поверхность
figure('Name', '3D Поверхность', 'NumberTitle', 'off');
surf(X, Y, f4);

title('f_4(r) = sin^2(r) / r, где r = sqrt(x^2 + y^2)');
xlabel('X'); ylabel('Y'); zlabel('f_4(r)');
colorbar;     