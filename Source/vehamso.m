function vehamso(ax, fx, a, b, c)
% Ve do thi ham so f(x) tren [a, b] va danh dau nghiem c
% Vao : ax - truc ve, fx - ham so, a, b - khoang ve, c - nghiem
t = linspace(a, b, 500);
y = arrayfun(fx, t);
plot(ax, t, y, 'b-', 'LineWidth', 1.5);
hold(ax, 'on');
plot(ax, [a b], [0 0], 'k-');
plot(ax, c, fx(c), 'ro', 'MarkerFaceColor', 'r');
hold(ax, 'off');
grid(ax, 'on');
xlabel(ax, 'x');
ylabel(ax, 'f(x)');
title(ax, 'Do thi ham so f(x)');
legend(ax, 'f(x)', 'Truc x', 'Nghiem', 'Location', 'best');
end
