function result = NewtonForm(xa, da, x)
% Tinh gia tri da thuc Newton (dang Horner) tai x
% Vao : xa - mang nut noi suy, da - he so ty hieu, x - gia tri can noi suy
% Ra  : result - ket qua noi suy
n = length(da);
result = da(n);
for i = n-1:-1:1
    result = result .* (x - xa(i)) + da(i);
end
end
