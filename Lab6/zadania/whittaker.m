function yy = whittaker(x, y, xx)

N = length(x);
d = x(2) - x(1); % stały odstęp
yy = zeros(size(xx));

for k = 1:N
    u = (xx - x(k)) / d;
    B_k = sin(pi * u) ./ (pi * u);
    B_k(u == 0) = 1; % zabezpieczenie przed 0/0

    yy = yy + B_k * y(k);
end

% Wykres
figure;
plot(xx, yy, 'y-'); 
hold on; 
grid on;
plot(x, y, 'rs');
legend('Szereg Whittakera', 'Węzły');
title(['Interpolacja Whittakera dla N = ' num2str(N)]);