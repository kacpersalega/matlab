function B = gram_schmidt(V, x)
B = zeros(size(V));

for k = 1:size(V, 2)
    u = V(:, k);
    for m = 1:k-1
        u = u - trapz(x, B(:, m) .* u) * B(:, m);
    end
    B(:, k) = u / sqrt(trapz(x, u .* u));
end
end