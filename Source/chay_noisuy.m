% Chuong trinh chinh: noi suy Lagrange va Newton
% Can de cung thu muc voi: Lagrange.m, DividedDifference.m, NewtonForm.m,
% NewtonInterpolation.m, vedothinoisuy.m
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
