clear; clc;

% 1. Диалоговый ввод данных
a = input('Введите длину стороны квадрата (a): ');
r = input('Введите длину радиуса круга (r): ');

% 2. Вычисление площадей
S_square = a^2;     
S_circle = pi * r^2; 

% 3. Сравнение с использованием условных операторов
if S_square > S_circle
    ratio = S_square / S_circle;
    fprintf('Площадь квадрата больше\n');
    fprintf('Она больше площади круга в %.4f раз\n', ratio);
    fprintf('Площадь квадрата: %.4f, Площадь круга: %.4f\n', S_square, S_circle);
elseif S_circle > S_square
    ratio = S_circle / S_square;
    fprintf('Площадь круга больше\n');
    fprintf('Она больше площади квадрата в %.4f раз\n', ratio);
    fprintf('Площадь квадрата: %.4f, Площадь круга: %.4f\n', S_square, S_circle);
else
    fprintf('Площади фигур равны друг другу и составляют %.4f\n', S_square);
end

process_matrices([1 2 3; 3 4 5; 6 5 4])