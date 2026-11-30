clear; clc; close all;

% współczynniki
for L = 0:6
    a = czebyszew(L);
    fprintf('C_%d(x): ', L);
    disp(a);
end

% wykresy
x = linspace(-1, 1, 500);

figure;
hold on; grid on;
for L = 0:4
    a = czebyszew(L);
    y = polyval(a, x);
    plot(x, y);
end
xlabel('x');
ylabel('C_L(x)');
title('Wielomiany Czebyszewa');
legend('C0', 'C1', 'C2', 'C3', 'C4');
ylim([-1.1, 1.1]);
hold off;

% Dodatkowe sprawdzenie numeryczne dla L = 6 (porównanie z cos(L*acos(x)))
L_test = 6;
y_poly = polyval(czebyszew(L_test), x);
y_trig = cos(L_test * acos(x));
fprintf('Maksymalny błąd dla C_%d(x): %.2e\n', L_test, max(abs(y_poly - y_trig)));