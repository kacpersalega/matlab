clear; clc;

N = 2^18; % im więcej próbek, tym wynik numeryczny bliższy teorii

% 1. Generowanie zmiennych H(mu, sigma)
H1 = randn(N, 1) * 3 - 1;
H2 = randn(N, 1) * 2 + 4;
H3 = randn(N, 1) * 1 - 2;
H4 = randn(N, 1) * 2 - 5;

% 2. Wyznaczenie zmiennej O
O = H1 - H2 + H3 - H4;

% 3. Metoda numeryczna
mu_num  = mean(O);
sig_num = std(O);

% 4. Metoda teoretyczna
mu_teo  = -1 - 4 + (-2) - (-5);
sig_teo = sqrt(3^2 + 2^2 + 1^2 + 2^2);

% 5. Porównanie wyników w oknie poleceń
fprintf('mu_O:    teoretycznie = %.4f, numerycznie = %.4f\n', mu_teo, mu_num);
fprintf('sigma_O: teoretycznie = %.4f, numerycznie = %.4f\n', sig_teo, sig_num);

% 6. Wykres: histogram zmiennej O i teoretyczna krzywa Gaussa
x_t = linspace(mu_teo - 4*sig_teo, mu_teo + 4*sig_teo, 500);
y_t = (1 / (sig_teo * sqrt(2*pi))) * exp(-((x_t - mu_teo).^2) / (2 * sig_teo^2));

figure(1); clf;
histogram(O, 50, 'Normalization', 'pdf'); hold on; grid on;
plot(x_t, y_t, 'r', 'LineWidth', 2);
title(sprintf('Zmienna O: \\mu_O = %.2f, \\sigma_O = %.2f', mu_num, sig_num));
xlabel('O'); ylabel('PDF');