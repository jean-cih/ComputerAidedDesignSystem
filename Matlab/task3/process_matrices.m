function process_matrices(A)

    B = zeros(3, 1);
    for i = 1:3
        B(i) = log(2*i + cos(i));
    end

    % 2. Формирование массива A1 из средних значений элементов строк матрицы A
    A1 = mean(A, 2); 

    % 3. Упорядочивание массивов
    A1_sorted = sort(A1, 'ascend');
    
    % B - по убыванию ('descend')
    B_sorted = sort(B, 'descend');

    % 4. Поэлементное умножение A1 и B
    Result = A1_sorted .* B_sorted;

    disp('Результат поэлементного умножения (A1 .* B):');
    disp(Result);
end