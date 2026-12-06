function [x1, n] = tieptuyen(fx, a, b, saiso)
% Phuong phap tiep tuyen (Newton): x_n = x_{n-1} - f(x_{n-1})/f'(x_{n-1})
% Chon x0 sao cho f(x0)*f''(x0) > 0
% Vao : fx - ham can tim nghiem, a, b - khoang phan ly, saiso - sai so cho phep
% Ra  : x1 - nghiem gan dung, n - so lan lap
h1 = 1e-6;
h2 = 1e-4;
f1 = @(x) (fx(x + h1) - fx(x - h1))/(2*h1);
f2 = @(x) (fx(x + h2) - 2*fx(x) + fx(x - h2))/h2^2;
if fx(a)*f2(a) > 0
    x0 = a;
elseif fx(b)*f2(b) > 0
    x0 = b;
else
    x0 = (a + b)/2;
end
x1 = x0 - fx(x0)/f1(x0);
n = 1;
while abs(x1 - x0) >= saiso
    x0 = x1;
    x1 = x0 - fx(x0)/f1(x0);
    n = n + 1;
    if n >= 1000 || ~isfinite(x1)
        error('Phuong phap tiep tuyen khong hoi tu');
    end
end
end
