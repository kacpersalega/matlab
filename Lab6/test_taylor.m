clear; clc; close all;

w = [2, -3, 1, 5];   % 2x^3 - 3x^2 + x + 5
x0 = 2;
a_wiel = taylor_wielomian(w, x0, 3);
fprintf('Różnica dla wielomianu (powinno być ~0): %e\n\n', max(abs(a_wiel - w)));

A = 2; B = 0.5; x0 = 1;
xx = linspace(x0 - 1.5, x0 + 1.5, 300);
yy_prawdziwe = sin(A*xx + B);

figure;
plot(xx, yy_prawdziwe, 'w--', 'LineWidth', 2, 'DisplayName', 'sin(2x + 0.5)');
hold on; grid on;

for N = [1, 3, 5, 9, 25]
    a = taylor_trig('sin', A, B, x0, N);
    yy_taylor = polyval(a, xx);

    eps_blad = max(abs(yy_taylor - yy_prawdziwe));
    fprintf('N = %d -> maksymalny błąd eps = %e\n', N, eps_blad);

    plot(xx, yy_taylor, 'LineWidth', 1.3, 'DisplayName', sprintf('Taylor N = %d', N));
end

plot(x0, sin(A*x0 + B), 'ro', 'MarkerFaceColor', 'r', 'DisplayName', 'Punkt x_0');
ylim([-2, 2]);
legend('show');
title('Aproksymacja szeregiem Taylora: wzrost N zmniejsza błąd \epsilon');