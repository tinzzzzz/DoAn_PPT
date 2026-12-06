function I = tichphanHinhThang(mode, funcOrX, yData, a, b, N)
% Tính tích phân bằng phương pháp hình thang mở rộng

% Tham số đầu vào:
%     mode       : 'func' hoặc 'data'
%     funcOrX    : function_handle (vd: @(x) x.^2) nếu mode = 'func' hoặc vector X nếu mode = 'data'
%     yData      : vector Y nếu mode = 'data' (để trống [] nếu mode = 'func')
    
    if strcmp(mode, 'func')
        f = funcOrX;
        h = (b-a)/N;
        x = a:h:b;
        y = f(x);
        I = (h/2) * (y(1) + 2 * sum(y(2:end-1)) + y(end));
    elseif strcmp(mode, 'data')
        X = funcOrX;
        Y = yData;
        if length(X) ~= length(Y) || length(X) < 2
            error('Vector X và Y không hợp lệ !');
        end
        I = 0;
        for i = 1:(length(X) - 1)
            I = I + (X(i + 1) - X(i)) * (Y(i) + Y(i + 1)) / 2;
        end
    else
        error('Chế độ không hợp lệ !');
    end
end