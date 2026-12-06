function vedothinoisuy(ax, xa, ya, fn, x0, y0)
% Ve do thi da thuc noi suy, du lieu thuc va diem noi suy
% Vao : ax - truc ve, xa, ya - du lieu, fn - ham noi suy, (x0, y0) - diem noi suy
t = linspace(min([xa(:); x0]), max([xa(:); x0]), 300);
plot(ax, t, fn(t), 'b-', xa, ya, 'ko', x0, y0, 'r*', 'LineWidth', 1.2);
grid(ax, 'on');
xlabel(ax, 'x');
ylabel(ax, 'y');
title(ax, 'Do thi ham so noi suy va du lieu thuc');
legend(ax, 'Da thuc noi suy', 'Du lieu thuc', 'Gia tri noi suy', 'Location', 'best');
end
