clear; clc; close all;
load('RnLW_01_dane.mat');

x = x(:);
y = y(:);
N = length(y);

% 2. Zbudowanie macierzy X z funkcji nieliniowych (slajd 8)
g1 = cos(2 * pi * (1/365) * x);
g2 = sin(2 * pi * (1/365) * x);

X = [ones(N, 1), g1, g2]; 
a = inv(X' * X) * X' * y;

fprintf('Wyznaczone współczynniki:\n');
fprintf('a0 = %.4f\na1 = %.4f\na2 = %.4f\n', a(1), a(2), a(3));

% 4. TEST / Weryfikacja modelu
y_model = X * a;
bledy   = y - y_model;

fprintf('\nTEST modelu:\n');
fprintf('Średni błąd bezwzględny: %.4f\n', mean(abs(bledy)));
fprintf('Maksymalny błąd:         %.4f\n', max(abs(bledy))); % maksymalny błąd (największa pojedyncza pomyłka modelu).

% 5. Wykres dopasowania (jak na slajdzie 9)
xx = linspace(min(x), max(x), 1000)';
yy = a(1) + a(2)*cos(2*pi*(1/365)*xx) + a(3)*sin(2*pi*(1/365)*xx);

figure; hold on; grid on;
plot(x, y, 'bx');
plot(xx, yy, 'r-');
xlabel('x (dzień roku)');
ylabel('wartosc y');
title('Regresja nieliniowa wielowymiarowa – dopasowanie');
legend('Dane z pliku', 'Model regresji');