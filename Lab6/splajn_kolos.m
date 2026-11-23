function [b, f_b] = splajn_kolos(x, przedzial)
% x         - liczba równoodległych, losowych punktów (parametr wejściowy)
% przedzial - przedział [b_min, b_max], np. [-3, 8] (parametr wejściowy)

% Deklaracja parametru O (liczba punktów numerycznych)
O = 300;

% 1. Generowanie x równoodległych węzłów i losowych wartości
b_k = linspace(przedzial(1), przedzial(2), x);
y_k = rand(1, x);          % losowe wartości z zakresu [0, 1] (można też użyć randn)
d = b_k(2) - b_k(1);       % stały odstęp między węzłami

% 2. Siatka O punktów numerycznych b w zadanym przedziale
b = linspace(przedzial(1), przedzial(2), O);
f_b = zeros(1, O);

% 3. Interpolacja funkcjami sklejanymi 1. stopnia (najprostsza wersja - Lambda)
for k = 1:x
    u = (b - b_k(k)) / d;
    Lambda = max(0, 1 - abs(u));   % 1 - |u| dla u z [-1, 1], inaczej 0
    f_b = f_b + Lambda * y_k(k);
end

% 4. Wykres (punkty + interpolacja)
figure;
plot(b, f_b, 'b-', 'LineWidth', 1.5); hold on; grid on;
plot(b_k, y_k, 'ro', 'MarkerFaceColor', 'r');
xlabel('b');
ylabel('f(b)');
legend('Interpolacja f(b)', 'Losowe punkty');
title(sprintf('Funkcje sklejane 1. st. dla x = %d punktów na [%.1f, %.1f]', x, przedzial(1), przedzial(2)));
end