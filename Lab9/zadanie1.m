clear; clc; close all;

a_true = 2;
b_true = 5; % z tego wychodzi ze y = 2x + 5 np

N_lista = [10, 50, 500, 5000];

for i = 1:4
    N = N_lista(i);
    
    % Losujemy punkty z szumem
    % a + (b-a)*rand(...) dla przedzialu [a,b]
    x = 10 * rand(N, 1);
    y = a_true * x + b_true + 3 * randn(N, 1);
    
    % Regresja ze wzoru z wykładu: a = (X'*X)^(-1) * X' * y (slajd 4)
    X = [x, ones(N, 1)];
    p = inv(X' * X) * X' * y;
    a = p(1);
    b = p(2);
    
    % Rysujemy wykres (do prostej wystarczą 2 punkty: dla x=0 i x=10)
    subplot(2, 2, i); 
    hold on; 
    grid on;
    plot(x, y, 'b.'); 
    plot([0 10], [b_true, a_true*10 + b_true], 'k--'); % dla x = 0 mamy b(5) a dla x = 10 mamy 10*a + b = 25
    plot([0 10], [b, a*10 + b], 'r-');
    title(sprintf('N = %d | a = %.2f, b = %.2f', N, a, b));
    
    % Wypisujemy błędy w konsoli
    fprintf('N = %4d | a = %.3f (błąd: %.3f) | b = %.3f (błąd: %.3f)\n', ...
            N, a, abs(a - a_true), b, abs(b - b_true));
end
legend('Dane', 'Prawdziwa prosta', 'Regresja');
% Os x - losowe punkty z przedzialu [0,10]
% os y - wartość funkcji y = f(x)