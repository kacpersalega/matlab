clear; clc; close all;

% wspolczynniki
disp('Współczynniki wielomianów Legendre''a');
for L = 0:4
    a = wiel_Leg(L);
    fprintf('L_%d(x): %s\n', L, rats(a));
end

% wykresy
x = linspace(-1, 1, 500);

figure;
hold on; grid on;
for L = 0:5
    a = wiel_Leg(L);
    y = polyval(a, x);
    plot(x, y, 'LineWidth', 1.5, 'DisplayName', sprintf('L_%d(x)', L));
end
xlabel('x');
ylabel('L_n(x)');
title('Wielomiany Legendre''a');
legend('show', 'Location', 'best');
ylim([-1.1, 1.1]);
hold off;