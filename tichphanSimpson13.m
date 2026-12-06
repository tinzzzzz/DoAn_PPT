function I = tichphanSimpson13(mode, funcOrX, yData, a, b, N)

% Tính tích phân bằng quy tắc Simpson 1/3
% Lưu ý: Số khoảng chia N bắt buộc phải là số chẵn

    if strcmp(mode, 'func')
        if mod(N, 2) ~= 0 || N <= 0
            error('Phương pháp Simpson 1/3 yêu cầu số khoảng chia phải là số chẵn không âm !');
        end
        f = funcOrX;
        h = (b - a) / N;
        x = a:h:b;
        y = f(x);
    elseif strcmp(mode, 'data')
        X = funcOrX;
        y = yData;
        N_data = length(X) - 1;
        if mod(N_data, 2) ~= 0 || N_data <= 0
            error('Dữ liệu cho Simpson 1/3 phải có số khoảng chia (số điểm - 1) là số chẵn không âm !')
        end
        h = X(2) - X(1);
    else
        error('Chế độ không hợp lệ !');
    end
    % Công thức Simpson 1/3: (h/3) * [y0 + 4*(y1 + y3 + ...) + 2*(y2 + y4 + ...) + yn]
    sum_odd = sum(y(2:2:end-1));   % Các chỉ số lẻ (index 2, 4, 6 trong MATLAB)
    sum_even = sum(y(3:2:end-2));  % Các chỉ số chẵn (index 3, 5, 7 trong MATLAB)
    I = (h / 3) * (y(1) + 4 * sum_odd + 2 * sum_even + y(end));
end 