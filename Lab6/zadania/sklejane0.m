function yy = sklejane0(x, y, xx)
N = length(x);
d = x(2) - x(1);
yy = zeros(size(xx));

for k = 1:N
    u = (xx - x(k)) / d;
    B_k = zeros(size(xx));
    B_k(abs(u) < 0.5) = 1;
    B_k(abs(abs(u) - 0.5) < 1e-12) = 0.5; % wartość 1/2 na brzegach +/- 1/2
    yy = yy + B_k * y(k);
end
end