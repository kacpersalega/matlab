function a = taylor_wielomian(w, x0, N)

a = zeros(1, N+1);
p = 1;
poch = w;

for k = 0:N
    c_k = polyval(poch, x0) / factorial(k);
    a(end - k: end) = a(end - k : end) + c_k *p;

    poch = polyder(poch);
    p = conv(p, [1, -x0]);
end
end
