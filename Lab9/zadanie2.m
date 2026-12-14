clear; clc; close all;
load('RLW_01_dane.mat');

% Zamiana na wektory kolumnowe
x1 = x1(:);
x2 = x2(:);
x3 = x3(:);
y  = y(:);
N  = length(y);

% Regresja liniowa wielowymiarowa (slajd 6): a = (X'*X)^(-1) * X' * y
X = [ones(N, 1), x1(:), x2(:), x3(:)];
a = inv(X' * X) * X' * y;

% Wypisanie wyznaczonych współczynników
fprintf('Wyznaczone współczynniki:\n');
fprintf('a0 = %.4f\na1 = %.4f\na2 = %.4f\na3 = %.4f\n', a(1), a(2), a(3), a(4));

% sprawdzamy, jak dobrze model odtwarza dane y
y_model = X * a;          % to samo co: a(1) + a(2)*x1 + a(3)*x2 + a(4)*x3
bledy   = y - y_model;    % różnica między prawdą a modelem (wektor e)

fprintf('\nTEST modelu:\n');
fprintf('Średni błąd bezwzględny: %.4f\n', mean(abs(bledy))); % średni błąd (o ile przeciętnie myli się model),
fprintf('Maksymalny błąd:         %.4f\n', max(abs(bledy))); % maksymalny błąd (największa pojedyncza pomyłka modelu).

% Prawdziwe y vs obliczone przez model
figure; hold on; grid on;
%plot([1:N; 1:N], [y'; y_model'], 'k-'); % pionowe kreski błędu
plot(y, 'bo');
plot(y_model, 'r*');
xlabel('Numer próbki');
ylabel('Wartość y');
title('TEST: Porównanie prawdziwych danych z modelem');
legend('Prawdziwe Y', 'Model');
% na OX - kolejne numery probek
% na Oy - niebieskie kolka to wartosci true a czerwone krzyzyki to wartosci
% wyliczone przez model

