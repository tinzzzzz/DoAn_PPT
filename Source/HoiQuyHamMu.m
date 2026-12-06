function [a, b, r2] = HoiQuyHamMu(x, y)
if any(x <= 0) || any(y <= 0)
    error('Hồi quy hàm mũ y = a*x^b cần x > 0 và y > 0.');
end
X = log10(x);
Y = log10(y);
[A1, A0, r2] = HoiQuyTuyenTinh(X, Y);
a = 10^A0;
b = A1;
end