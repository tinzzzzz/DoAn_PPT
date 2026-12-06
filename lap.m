function [x1, n] = lap(fx, fp, a, b, saiso)
% Phuong phap lap don: x_n = phi(x_{n-1}), dung khi |x_n - x_{n-1}| < saiso
% Vao : fx - ham can tim nghiem, fp - ham lap, a, b - khoang phan ly, saiso - sai so cho phep
% Ra  : x1 - nghiem gan dung, n - so lan lap
x0 = (a + b)/2;
x1 = fp(x0);
n = 1;
while abs(x1 - x0) >= saiso
    x0 = x1;
    x1 = fp(x0);
    n = n + 1;
    if n >= 1000 || ~isfinite(x1)
        error('Phuong phap lap khong hoi tu');
    end
end
end
