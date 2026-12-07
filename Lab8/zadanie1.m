clear; clc;

N = 2^14; 
K = 50;
mu = [3, 3, -2];
sig = [3, 1/3, 2];
x_t = linspace(-12, 16, 500);

figure(1); clf;
for i = 1:3
    x = randn(N, 1) * sig(i) + mu(i);
    y = (1 / (sig(i) * sqrt(2*pi))) * exp(-((x_t - mu(i)).^2) / (2 * sig(i)^2)); %rozklad gaussa zmiennej losowej

    subplot(3, 1, i);
    histogram(x, K, 'Normalization', 'pdf'); 
    hold on; 
    grid on;
    plot(x_t, y, 'r', 'LineWidth', 2);
    xlim([-12, 16]);
    title(sprintf('\\mu = %g, \\sigma = %.2g', mu(i), sig(i)));
    ylabel('PDF');
end
xlabel('x');

% mnozenie przez sigma -> zwezanie lub poszerzanie wykresu
% dodawanie mu -> przesuwanie wykresy po OX