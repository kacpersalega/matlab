clear; clc; close all;

%% 1. Test na wielomianie
p = [2, -3, 1, -5];   % 2x^3 - 3x^2 + x - 5
x0 = 1.5;
N = length(p) - 1;

q = p;
for k = 0:N
    a(k + 1) = polyval(q, x0) / factorial(k);
    q = polyder(q);
end

xx = linspace(x0 - 2, x0 + 2, 200);
blad_wielomian = max(abs(polyval(fliplr(a), xx - x0) - polyval(p, xx)))

%% 2. Rozwinięcie sin(alfa*x + beta)
alfa = 2; beta = 0.5; x0 = 0.5;
xx = linspace(x0 - 1.5, x0 + 1.5, 300);
yy_prawda = sin(alfa * xx + beta);

plot(xx, yy_prawda, 'w--', 'LineWidth', 1.5); hold on; grid on;

for N = [1, 3, 5, 9]
    k = 0:N;
    a = (alfa.^k) .* sin(alfa * x0 + beta + k * pi/2) ./ factorial(k);
    yy = polyval(fliplr(a), xx - x0);

    blad = max(abs(yy - yy_prawda))
    plot(xx, yy);
end

ylim([-2, 2]);
legend('sin(\alpha x + \beta)', 'N = 1', 'N = 3', 'N = 5', 'N = 9');
title(['Szereg Taylora wokół x_0 = ' num2str(x0)]);