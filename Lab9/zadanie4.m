clear; clc; close all;
load('RnLW_01_dane.mat');

x = x(:); 
y = y(:);

p0 = [mean(y), (max(y)-min(y))/2, 1/365, 100];
% To wstępne przybliżenia parametrów sinusoidy oszacowane z danych —
% średnia jako przesunięcie w pionie, połowa rozpiętości 
% jako amplituda i 1/365 jako częstotliwość roczna z poprzedniego zadania

p = fminsearch(@kryterium, p0, [], x, y); % [] oznacza domyslne ustawienia

% TEST: parametry, średni błąd i wykres
y_mod = p(1) + p(2)*sin(2*pi*p(3)*(x - p(4)));
fprintf('A=%.3f, B=%.3f, C=%.5f, D=%.2f | Błąd śr.=%.3f\n', p, mean(abs(y - y_mod)));

xx = linspace(min(x), max(x), 500)';
yy = p(1) + p(2)*sin(2*pi*p(3)*(xx - p(4)));
plot(x, y, 'bx', xx, yy, 'r-', 'LineWidth', 2); grid on;
legend('Dane', 'Model');
xlabel('x'); ylabel('y'); title('Zadanie 4: Regresja nieliniowa (fminsearch)');

function Q = kryterium(p, x, y_ref)
    Q = sum((p(1) + p(2)*sin(2*pi*p(3)*(x - p(4))) - y_ref).^2); % kryterium najmniejszych kwadratów.
end