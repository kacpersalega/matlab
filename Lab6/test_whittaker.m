clear; clc; close all;

xx = linspace(0, 2*pi, 200);
yy_prawdziwe = sin(xx);

figure;
plot(xx, yy_prawdziwe, 'w--', 'LineWidth', 2, 'DisplayName', 'Prawdziwy sin(x)');
hold on; grid on;

for N = [4, 6, 12]
    x = linspace(0, 2*pi, N);
    y = sin(x);

    yy_interp = whittaker(x, y, xx);

    blad = max(abs(yy_interp - yy_prawdziwe));
    fprintf('N = %d -> maksymalny błąd = %e\n', N, blad);

    plot(xx, yy_interp, 'LineWidth', 1.2, 'DisplayName', sprintf('Whittaker N = %d', N));
end

legend('show');
title('Interpolacja szeregiem kardynalnym Whittakera dla różnych N');