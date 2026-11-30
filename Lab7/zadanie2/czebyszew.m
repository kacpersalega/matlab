function a = czebyszew(L)

if L == 0
    a = 1;
    return;
elseif L == 1
    a = [1, 0];
    return;
end

C_prev = 1;        % C_0(x) = 1
C_curr = [1, 0];   % C_1(x) = x

for k = 2:L
    C_next = [2*C_curr, 0] - [0, 0, C_prev];
    C_prev = C_curr;
    C_curr = C_next;
end

a = C_curr;
end
