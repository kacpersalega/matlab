function yy = sklej0(x,y,xx)
N = length(x);
d = x(2) - x(1);
yy = zeros(size(xx));

for k = 1:N
    u = abs((xx - x(k)) / d);
    B_k = zeros(size(xx));
    B_k(u < 0.5) = 1;
    B_k(u == 0.5) = 0.5;
    yy = yy + B_k * y(k);
end
