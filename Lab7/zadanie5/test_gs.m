clear; clc; close all;

% --- WYBIERZ ZESTAW (odkomentuj jeden z trzech) ---

% 1. Jednomiany na [0, 1]
%x = linspace(0, 1, 5000)';
%V = [x.^0, x.^1, x.^2, x.^3];

% 2. Jednomiany na [-2, 7]
% x = linspace(-2, 7, 5000)';
% V = [x.^0, x.^1, x.^2, x.^3];

% 3. Impulsy prostokątne na [0, 1] (baza Haara)
 x = linspace(0, 1, 5000)';
 V = [ones(size(x)), x <= 0.5, x <= 0.25, (x >= 0.5 & x <= 0.75)];

% --- OBLICZENIA, WYKRES I SPRAWDZENIE ---
B = gram_schmidt(V, x);

figure;
for k = 1:size(B, 2)
    subplot(size(B, 2), 1, k);
    plot(x, B(:, k), 'LineWidth', 1.5);
    grid on;
    ylabel(sprintf('b_%d(x)', k));
end
xlabel('x');

% Sprawdzenie ortonormalności w 1 linijce (powinna wyjść macierz jednostkowa)
dx = x(2) - x(1);
disp(round(B' * B * dx, 2));