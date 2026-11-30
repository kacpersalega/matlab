function a = wiel_Leg(L)
% Wyznacza wektor współczynników wielomianu Legendre'a stopnia L
% L - stopień wielomianu (liczba całkowita >= 0)
% a - wektor współczynników od najwyższej potęgi do wyrazu wolnego

if L == 0
    a = 1;
    return;
elseif L == 1
    a = [1, 0];
    return;
end

L_prev = 1;        % L_0(x) = 1
L_curr = [1, 0];   % L_1(x) = x

for n = 1:(L-1)
    L_next = ((2*n + 1) / (n + 1)) * [L_curr, 0] - (n / (n + 1)) * [0, 0, L_prev];
    L_prev = L_curr;
    L_curr = L_next;
end

a = L_curr;
end