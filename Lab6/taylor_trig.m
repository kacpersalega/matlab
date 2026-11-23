function a = taylor_trig(typ, A, B, x0, N)
% typ - 'sin' lub 'cos'
% A, B - parametry funkcji sin(A*x + B) / cos(A*x + B)
% x0   - punkt rozwinięcia
% N    - stopień wielomianu Taylora

a = zeros(1, N + 1);
p = 1;

for k = 0:N
    if strcmp(typ, 'sin')
        wart_poch = (A^k) * sin(A*x0 + B + k*pi/2);
    else
        wart_poch = (A^k) * cos(A*x0 + B + k*pi/2);
    end

    c_k = wart_poch / factorial(k);
    a(end - k : end) = a(end - k : end) + c_k * p;

    p = conv(p, [1, -x0]);
end
end