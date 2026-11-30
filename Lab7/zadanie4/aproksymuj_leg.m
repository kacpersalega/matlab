function [g_ap, alfa] = aproksymuj_leg(L, x)

t = linspace(-1, 1, 50000);
gt = g(t);

alfa = zeros(1, L + 1);
for n = 0:L
    Ln_t = polyval(wiel_Leg(n), t);
    calka = trapz(t, gt .* Ln_t);
    alfa(n + 1) = ((2*n + 1) / 2) * calka;
end

g_ap = zeros(size(x));
for n = 0:L
    g_ap = g_ap + alfa(n + 1) * polyval(wiel_Leg(n), x);
end
end