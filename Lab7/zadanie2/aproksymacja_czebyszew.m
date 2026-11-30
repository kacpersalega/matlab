clear; clc; close all;

x = linspace(-1, 1, 1000);
gx = g(x);

L_wykres = 8;
[g_ap, beta] = aproksymuj_czeb(L_wykres, x);
disp('Współczynniki aproksymacji:');
disp(beta);

figure;
plot(x, gx);
hold on; grid on;
plot(x, g_ap, '--');
xlabel('x'); 
ylabel('Wartość');
title('Aproksymacja wielomianami czebyszewa');
legend('oryginal', 'aproksymacja Czebyszewa');
hold off;

% wykres zaleznosci bledu od L

L_max = 35;
L_wek = 1:L_max;
Err = zeros(1, L_max);

for L = L_wek
    g_ap_L = aproksymuj_czeb(L, x);
    Err(L) = max(abs(gx - g_ap_L));
end

figure;
semilogy(L_wek, Err, 'o-', 'LineWidth', 1.5);
grid on;
xlabel('Stopień wielomianu L');
ylabel('Błąd maksymalny Err');
title('Zależność błędu aproksymacji od stopnia L');


