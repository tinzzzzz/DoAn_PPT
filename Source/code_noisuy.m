clc; clear; close all;

xa = [0.1 0.2 0.3 0.4];
ya = [0.09983 0.19867 0.29552 0.38942];
x1 = 0.14;
x2 = 0.46;

L1 = Lagrange(xa, ya, x1);
L2 = Lagrange(xa, ya, x2);
N1 = NewtonInterpolation(xa, ya, x1);
N2 = NewtonInterpolation(xa, ya, x2);

fprintf('Lagrange: P(%.2f) = %.6f, sai so so voi sin = %.2e\n', x1, L1, abs(L1 - sin(x1)));
fprintf('Lagrange: P(%.2f) = %.6f, sai so so voi sin = %.2e\n', x2, L2, abs(L2 - sin(x2)));
fprintf('Newton  : P(%.2f) = %.6f, sai so so voi sin = %.2e\n', x1, N1, abs(N1 - sin(x1)));
fprintf('Newton  : P(%.2f) = %.6f, sai so so voi sin = %.2e\n', x2, N2, abs(N2 - sin(x2)));

syms x
PL = expand(Lagrange(sym(xa, 'f'), sym(ya, 'f'), x));
PN = expand(NewtonInterpolation(sym(xa, 'f'), sym(ya, 'f'), x));
disp('Da thuc noi suy Lagrange:');
disp(vpa(PL, 6));
disp('Da thuc noi suy Newton:');
disp(vpa(PN, 6));

figure;
vedothinoisuy(gca, xa, ya, @(t) Lagrange(xa, ya, t), x1, L1);

function result = Lagrange(xa, ya, x)
if length(xa) ~= length(ya) || length(unique(double(xa))) ~= length(xa)
    error('Du lieu x, y khong hop le');
end
n = length(xa);
tong = 0;
for i = 1:n
    tich = ya(i);
    for j = 1:n
        if i ~= j
            tich = tich .* (x - xa(j)) ./ (xa(i) - xa(j));
        end
    end
    tong = tong + tich;
end
result = tong;
end

function d = DividedDifference(xa, ya)
if length(xa) ~= length(ya) || length(unique(double(xa))) ~= length(xa)
    error('Du lieu x, y khong hop le');
end
n = length(xa);
d = ya;
for i = 1:n
    for j = 1:i-1
        d(i) = (d(j) - d(i))/(xa(j) - xa(i));
    end
end
end

function result = NewtonForm(xa, da, x)
n = length(da);
result = da(n);
for i = n-1:-1:1
    result = result .* (x - xa(i)) + da(i);
end
end

function result = NewtonInterpolation(xa, ya, x)
da = DividedDifference(xa, ya);
result = NewtonForm(xa, da, x);
end

function vedothinoisuy(ax, xa, ya, fn, x0, y0)
t = linspace(min([xa(:); x0]), max([xa(:); x0]), 300);
plot(ax, t, fn(t), 'b-', xa, ya, 'ko', x0, y0, 'r*', 'LineWidth', 1.2);
grid(ax, 'on');
xlabel(ax, 'x');
ylabel(ax, 'y');
title(ax, 'Do thi ham so noi suy va du lieu thuc');
legend(ax, 'Da thuc noi suy', 'Du lieu thuc', 'Gia tri noi suy', 'Location', 'best');
end
