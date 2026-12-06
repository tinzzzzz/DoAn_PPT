function [a, b, r2] = HoiQuyMuE(x, y)
if any(y <= 0)
    error('Hồi quy mũ e y = a*e^(bx) cần y > 0.');
end
Y = log(y);
[A1, A0, r2] = HoiQuyTuyenTinh(x, Y);
a = exp(A0);
b = A1;
end