function fp = taohamlap(fx, a, b)
% Tao ham lap phi(x) = x - f(x)/m, voi m la gia tri f'(x) lon nhat (theo tri tuyet doi) tren [a, b]
% Vao : fx - ham can tim nghiem, a, b - khoang phan ly
% Ra  : fp - ham lap
t = linspace(a, b, 1000);
h = 1e-6;
d = arrayfun(@(s) (fx(s + h) - fx(s - h))/(2*h), t);
[~, k] = max(abs(d));
m = d(k);
if m == 0
    error('Khong tao duoc ham lap tren khoang da cho');
end
fp = @(x) x - fx(x)/m;
end
