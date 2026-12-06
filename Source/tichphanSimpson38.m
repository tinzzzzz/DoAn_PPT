function I = tichphanSimpson38(mode, funcOrX, yData, a, b, N)
% Tính tích phân bằng quy tắc Simpson 3/8
% Lưu ý: Số khoảng chia N bắt buộc phải chia hết cho 3

if strcmp(mode, 'func')
    if mod(N, 3) ~= 0 || N <= 0
        error('Phương pháp Simpson 3/8 yêu cầu số khoảng chia phải là số không âm chia hết cho 3 !');
    end
    f = funcOrX;
    h = (b - a) / N;
    x = a:h:b;
    y = f(x);
elseif strcmp(mode, 'data')
    X = funcOrX;
    y = yData;
    N_data = length(X) - 1;
    if mod(N_data, 3) ~= 0 || N_data <= 0
        error('Dữ liệu cho Simpson 1/3 phải có số khoảng chia (số điểm - 1) là số không âm chia hết cho 3 !')
    end
    h = X(2) - X(1);
else
    error('Chế độ không hợp lệ !');
end

n_pts = length(y);
sum_3 = 0;
sum_other = 0;

for i = 2:(n_pts - 1)
    math_idx = i - 1;
    if mod(math_idx, 3) == 0
        sum_3 = sum_3 + y(i);
    else 
        sum_other = sum_other + y(i);
    end
end 
I = (3 * h/8) * (y(1) + 3*sum_other + 2*sum_3 + y(end));
end