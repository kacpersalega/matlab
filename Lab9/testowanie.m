N = 65;                      % liczba punktów
a1 = 2;                      % założony współczynnik kierunkowy
a2 = -2;                     % założony wyraz wolny

x = 20 + 10 * rand(N, 1);    % losowe x z przedziału [20, 30]
szum = 4 * randn(N, 1);      % losowy szum (rozkład normalny, sigma = 4)
y = a1 * x + a2 + szum;      % wyznaczenie zaszumionych wartości y

plot(x, y, 'bo');            % narysowanie niebieskich kółek
grid on;                     % włączenie siatki