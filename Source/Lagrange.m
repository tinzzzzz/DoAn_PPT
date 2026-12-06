function result = Lagrange(xa, ya, x)
% Noi suy Lagrange
% Vao : xa, ya - mang du lieu, x - gia tri can noi suy (so, vector hoac bien symbol)
% Ra  : result - ket qua noi suy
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
