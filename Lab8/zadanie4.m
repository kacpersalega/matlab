clear; clc;

N = 2^16;         % liczba próbek
y = rand(N, 1);   % losowanie wartości na osi pionowej dystrybuanty [0, 1]
x = zeros(N, 1);  % pusty wektor na wynikowe liczby

% Przeliczenie wartości funkcją odwrotną F^-1(y)
for k = 1:N
    if y(k) < 0.1
        x(k) = 10 * y(k) - 2; % fcja odwrotna do y = 0.1x + 0.2
    elseif y(k) < 0.9
        x(k) = 2.5 * y(k) - 1.25; %fcja odwrotna do y = 0.4x + 0.5
    else
        x(k) = 10 * y(k) - 8; %fcja odwrotna do y = 0.1x + 0.8
    end
end

% Punkty do narysowania teoretycznego kształtu PDF z rysunku
xp = [-2, -2, -1, -1, 1, 1, 2, 2];
yp = [ 0, 0.1, 0.1, 0.4, 0.4, 0.1, 0.1, 0];

% Wykres: histogram znormalizowany do PDF + teoretyczny kształt
figure(1); clf;
histogram(x, 40, 'Normalization', 'pdf'); hold on; grid on;
plot(xp, yp, 'r', 'LineWidth', 2.5);
xlim([-2.5, 2.5]); ylim([0, 0.5]);
xlabel('x'); ylabel('PDF');
title('Wygenerowany rozkład vs teoretyczny PDF');