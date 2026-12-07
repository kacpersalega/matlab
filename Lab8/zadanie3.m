clear; clc;

N = 2^16;              % liczba powtórzeń eksperymentu
M_tab = [1, 2, 5, 20]; % liczba sumowanych kostek

mu1 = 3.5;             % średnia dla 1 kostki
var1 = 35 / 12;        % wariancja dla 1 kostki

figure(1); clf;
for i = 1:4
    M = M_tab(i);

    % Losujemy N razy po M kostek (liczby całkowite 1..6) i sumujemy wierszami
    rzuty = randi(6, N, M);
    S = sum(rzuty, 2);

    % Teoretyczne parametry sumy z CTG
    mu_S = M * mu1;
    sig_S = sqrt(M * var1);

    % Teoretyczna krzywa Gaussa
    x_t = linspace(M, 6*M, 500);
    y_t = (1 / (sig_S * sqrt(2*pi))) * exp(-((x_t - mu_S).^2) / (2 * sig_S^2));

    % Wykres: 'BinMethod', 'integers' ustawia słupki dokładnie na liczbach całkowitych
    subplot(2, 2, i);
    histogram(S, 'Normalization', 'pdf', 'BinMethod', 'integers'); hold on; grid on;
    plot(x_t, y_t, 'r', 'LineWidth', 2);
    title(sprintf('Suma M = %d kostek', M));
    xlabel('Suma oczek'); ylabel('PDF');
end

% Skrajną sumę (np. same jedynki lub same szóstki na 20 kostkach) można wyrzucić tylko na jeden sposób,
% więc zdarza się ekstremalnie rzadko. 
% Wynik bliski średniej można uzyskać na miliony różnych kombinacji,
% dlatego słupek na środku rośnie najwyżej.