function yy = whittaker(x,y,xx)

N = length(x);
d = x(2) - x(1); % stały odstęp
yy = zeros(size(xx));

for k = 1:N
    B_k = sinc((xx - x(k)) / d);
    yy = yy + B_k * y(k);
end

