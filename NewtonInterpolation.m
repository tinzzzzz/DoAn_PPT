function result = NewtonInterpolation(xa, ya, x)
% Noi suy Newton: ket hop DividedDifference va NewtonForm
% Vao : xa, ya - mang du lieu, x - gia tri can noi suy
% Ra  : result - ket qua noi suy
da = DividedDifference(xa, ya);
result = NewtonForm(xa, da, x);
end
