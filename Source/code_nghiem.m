clc; clear; close all;

fx = @(x) x - sin(x) - 0.25;
a = -1;
b = 2;
saiso = 0.005;

[c1, n1] = chiadoi(fx, a, b, saiso);
fp = taohamlap(fx, a, b);
[c2, n2] = lap(fx, fp, a, b, saiso);
[c3, n3] = tieptuyen(fx, a, b, saiso);

fprintf('Chia doi   : nghiem = %.6f, so lan lap = %d\n', c1, n1);
fprintf('Lap        : nghiem = %.6f, so lan lap = %d\n', c2, n2);
fprintf('Tiep tuyen : nghiem = %.6f, so lan lap = %d\n', c3, n3);

figure;
vehamso(gca, fx, a, b, c1);

function [c, n] = chiadoi(fx, a, b, saiso)
if fx(a) == 0
    c = a;
    n = 0;
    return
end
if fx(b) == 0
    c = b;
    n = 0;
    return
end
if fx(a)*fx(b) > 0
    error('f(a) va f(b) phai trai dau, khoang phan ly khong hop le');
end
n = 0;
e = b - a;
while e >= saiso
    c = (a + b)/2;
    if fx(c) == 0
        n = n + 1;
        return
    end
    if fx(c)*fx(a) < 0
        b = c;
    else
        a = c;
    end
    e = b - a;
    n = n + 1;
end
c = a;
end

function fp = taohamlap(fx, a, b)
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

function [x1, n] = lap(fx, fp, a, b, saiso)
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

function [x1, n] = tieptuyen(fx, a, b, saiso)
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

function vehamso(ax, fx, a, b, c)
t = linspace(a, b, 500);
y = arrayfun(fx, t);
plot(ax, t, y, 'b-', 'LineWidth', 1.5);
hold(ax, 'on');
plot(ax, [a b], [0 0], 'k-');
plot(ax, c, fx(c), 'ro', 'MarkerFaceColor', 'r');
hold(ax, 'off');
grid(ax, 'on');
xlabel(ax, 'x');
ylabel(ax, 'f(x)');
title(ax, 'Do thi ham so f(x)');
legend(ax, 'f(x)', 'Truc x', 'Nghiem', 'Location', 'best');
end
