clear; clc; close all;

xx = linspace(0, 2*pi, 200);
plot(xx, sin(xx), 'w--', 'LineWidth', 1.5); hold on; grid on;

for N = [4, 5, 8]
    x = linspace(0, 2*pi, N);
    a = lagrange(x, sin(x));
    yy = polyval(a, xx);

    fprintf('N = %d -> błąd = %.2e\n', N, max(abs(yy - sin(xx))));
    plot(xx, yy);
end

plot(x, sin(x), 'ro');
legend('sin(x)', 'N = 4', 'N = 5', 'N = 8', 'Węzły (dla N=8)');
title('Interpolacja sin(x)');