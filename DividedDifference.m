function d = DividedDifference(xa, ya)
% Tinh ty hieu cac cap cho noi suy Newton
% Vao : xa, ya - mang du lieu
% Ra  : d - mang chua cac ty hieu (he so cua da thuc Newton)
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
