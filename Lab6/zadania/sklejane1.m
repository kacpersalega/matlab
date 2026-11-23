function yy = sklejane1(x, y, xx)

N = length(x);
d = x(2) - x(1);
yy = zeros(size(xx));

for k = 1:N
    u = (xx - x(k)) / d;
    B_k = max(0, 1 - abs(u));
    yy = yy + B_k * y(k);
end
