function [g_ap, alfa] = aproksymuj_czeb(L, x)
% liczba wielomianow
K = L + 1;                                  
k = 1:K;
xk = cos(pi * (k - 0.5) / K);               
gk = g(xk);                                 

alfa = zeros(1, K);
alfa(1) = (1/K) * sum(gk);                  
for n = 1:L
    Ci_xk = polyval(czebyszew(n), xk);
    alfa(n+1) = (2/K) * sum(gk .* Ci_xk);
end

%złożenie aproksymacji
g_ap = zeros(size(x));
for n = 0:L
    g_ap = g_ap + alfa(n+1) * polyval(czebyszew(n), x);
end
end