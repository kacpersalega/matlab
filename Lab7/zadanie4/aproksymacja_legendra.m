clear; clc; close all;

x = linspace(-1, 1, 1000);
gx = g(x);

L_wykres = 10;
[g_ap, beta] = aproksymuj_leg(L_wykres, x);
disp('Współczynniki aproksymacji:');
disp(beta);


figure;
plot(x, gx, 'b-');
hold on; grid on;
plot(x, g_ap, 'r--');
xlabel('x'); ylabel('Wartość');
title('Aproksymacja legendra dla L = 10')
legend('Oryginal', 'aproksymacja legendra');
hold off;

L_max = 18;
L_wek = 1:L_max;
Err = zeros(1, L_max);

for L = L_wek
    g_ap_L = aproksymuj_leg(L, x);
    Err(L) = max(abs(gx - g_ap_L));
end

figure;
semilogy(L_wek, Err, 'o-', 'LineWidth', 1.5);
grid on;
xlabel('Stopień wielomianu L');
ylabel('Błąd maksymalny Err');
title('Zależność błędu aproksymacji Legendre''a od stopnia L');