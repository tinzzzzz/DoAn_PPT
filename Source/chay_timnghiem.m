% Chuong trinh chinh: tim nghiem gan dung x - sin(x) = 0.25
% Can de cung thu muc voi: chiadoi.m, taohamlap.m, lap.m, tieptuyen.m, vehamso.m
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
