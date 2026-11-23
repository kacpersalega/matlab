clear; clc; close all;

% Dane testowe
N = 8;
x = linspace(0, 2*pi, N);
y = sin(x);
xx = linspace(0, 2*pi, 400);
yy_prawda = sin(xx);

% Obliczenia wszystkimi metodami
a_lag = lagrange(x, y);
yy_lag = polyval(a_lag, xx);
yy_whit = whittaker(x, y, xx);
yy_s1 = sklejane1(x, y, xx);
yy_s0 = sklejane0(x, y, xx);

close all; % zamyka pomocnicze okna z lagrange.m i whittaker.m

% Porównanie błędów w konsoli
blad_lagrange  = max(abs(yy_lag  - yy_prawda))
blad_whittaker = max(abs(yy_whit - yy_prawda))
blad_sklejane1 = max(abs(yy_s1   - yy_prawda))
blad_sklejane0 = max(abs(yy_s0   - yy_prawda))

% Wspólny wykres
figure;
plot(xx, yy_prawda, 'k--', 'LineWidth', 1.8); 
hold on; 
grid on;
plot(xx, yy_lag,  'm-', 'LineWidth', 1.3);
plot(xx, yy_whit, 'b-', 'LineWidth', 1.3);
plot(xx, yy_s1,   'g-', 'LineWidth', 1.3);
plot(xx, yy_s0,   'c-', 'LineWidth', 1.3);
plot(x, y, 'rs', 'MarkerFaceColor', 'r');

legend('Prawdziwy sin(x)', 'Lagrange', 'Whittaker', 'Sklejane 1. st.', 'Sklejane 0. st.', 'Węzły');
title(['Porównanie metod interpolacji (N = ' num2str(N) ')']);