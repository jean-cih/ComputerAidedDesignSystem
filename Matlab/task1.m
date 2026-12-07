a = 3.5;
b = 0.35;
x = 1.523;
k = -2;

y = 10^4 * (a * x) / (b^2) - abs((a - b) / (k * x)) + log(3) / nthroot(a * x^2 + b^2, 3) - exp(-k * x);

fprintf("Task 1 - Result: %.2f\n", y);
