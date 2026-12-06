function [c, n] = chiadoi(fx, a, b, saiso)
% Phuong phap chia doi tim nghiem gan dung cua f(x) = 0 tren [a, b]
% Vao : fx - ham can tim nghiem, a, b - khoang phan ly, saiso - sai so cho phep
% Ra  : c - nghiem gan dung, n - so lan lap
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
