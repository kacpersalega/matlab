function a = lagrange(x,y)
N = length(x);
a = zeros(1,N);

for k = 1:N
    x_inne = x([1:(k-1), (k+1):N]);
    P = poly(x_inne);
    c_k = prod(x(k) - x_inne);
    a = a + (P/c_k) * y(k);
end

% sprawdzenie

% TEST poprawności (brak średników celowy – wypisuje wynik w konsoli)
blad_wezly = max(abs(polyval(a, x) - y))
blad_polyfit = max(abs(a - polyfit(x, y, N - 1)))

% Wykres
figure;
xx = linspace(min(x), max(x), 200);
plot(xx, polyval(a, xx), 'g-'); 
hold on; 
grid on;
plot(x, y, 'rs', 'MarkerFaceColor', 'r');
legend('Wielomian Lagrange''a', 'Węzły');
title(['Interpolacja Lagrange''a dla N = ' num2str(N)]);