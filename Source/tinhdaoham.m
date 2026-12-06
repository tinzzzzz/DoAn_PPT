function dy = tinhdaoham(mode, funcOrX, yData, x_val, h, method, errorOrder)
% Tính đạo hàm xấp xỉ bằng phương pháp sai phân hữu hạn

% Tham số đầu vào:
%     mode       : 'func' hoặc 'data'
%     funcOrX    : function_handle (vd: @(x) x.^2) nếu mode = 'func' hoặc vector X nếu mode = 'data'
%     yData      : vector Y nếu mode = 'data' (để trống [] nếu mode = 'func')
%     x_val      : Giá trị x cần tính đạo hàm
%     h          : Bước nhảy h (nếu mode = 'data', hàm sẽ tự tính h từ X nên để trống)
%     method     : 'tien', 'lui' hoặc 'trung_tam'
%     errorOrder : 'O(h)' hoac 'O(h^2)'

    if strcmp(mode, 'func') 
        f = funcOrX;
        switch method
            case 'tien'
                if strcmp(errorOrder, 'O(h)')
                    dy = (f(x_val + h) - f(x_val)) / h;
                elseif strcmp(errorOrder, 'O(h^2)')
                    dy = (-f(x_val + 2*h) + 4*f(x_val + h) - 3*f(x_val))/(2*h);
                else
                    error('Bậc sai số không hợp lệ cho xấp xỉ tiến !');
                end

            case 'lui'
                if strcmp(errorOrder, 'O(h)')
                    dy = (f(x_val) - f(x_val - h)) / h;
                elseif strcmp(errorOrder, 'O(h^2)')
                    dy = (3*f(x_val) - 4*f(x_val - h) + f(x_val - 2*h))/(2*h);
                else 
                    error('Bậc sai số không hợp lệ cho xấp xỉ lùi !');
                end

            case 'trung_tam'
                if strcmp(errorOrder, 'O(h^2)')
                    dy = (f(x_val + h) - f(x_val - h)) / (2*h);
                elseif strcmp(errorOrder, 'O(h^4)') || strcmp(errorOrder, 'O(h)')
                    % Xấp xỉ trung tâm đã đạt O(h^2)
                    % Nếu giao diện chọn O(h) cho trung tâm, trả về công
                    % thức trung tâm chuẩn.
                    dy = (f(x_val + h) - f(x_val - h)) / (2*h);
                else
                    error('Bậc sai số không hợp lệ cho xấp xỉ trung tâm !');
                end
            otherwise
                error('Phương pháp đạo hàm không hợp lệ !');
        end
    elseif strcmp(mode, 'data')
        X = funcOrX;
        Y = yData;
        if length(X) ~= length(Y) || length(X) < 2
            error('Dữ liệu X và Y phải có cùng độ dài và ít nhất 2 phần tử !');
        end

        idx = find(abs(X - x_val) < 1e-9, 1);
        if isempty(idx)
            error('Giá trị cần tính đạo hàm không nằm trong tập dữ liệu X !');
        end
        
        h_data = X(2) - X(1);
        n = length(X);
        switch method
            case 'tien'
                if strcmp(errorOrder,'O(h)')
                    if idx + 1 > n, error('Không đủ điểm phía sau để tính tiến O(h)') 
                    end
                    dy = (Y(idx + 1) - Y(idx)) / h_data;
                elseif strcmp(errorOrder, 'O(h^2)')
                    if idx + 2 > n, error('Không đủ điểm phía sau để tính tiến O(h^2)') 
                    end
                    dy = (-Y(idx + 2) + 4*Y(idx + 1) - 3*Y(idx)) / (2*h_data);
                end
            case 'lui'
                if strcmp(errorOrder, 'O(h)')
                    if idx - 1 < 1, error('Không đủ điểm phía trước để tính lùi O(h)'); end
                    dy = (Y(idx) - Y(idx - 1)) / h_data;
                elseif strcmp(errorOrder, 'O(h^2)')
                    if idx - 2 < 1, error('Không đủ điểm phía trước để tính lùi O(h^2)'); end
                    dy = (3*Y(idx) - 4*Y(idx - 1) + Y(idx - 2)) / (2*h_data);
                end
            case 'trung_tam'
                if idx - 1 < 1 || idx + 1 > n 
                    error('Không đủ điểm hai bên để tính đạo hàm trung tâm');
                end
                dy = (Y(idx + 1) - Y(idx - 1)) / (2 * h_data);
        end
    else 
        error('Chế độ không hợp lệ !')
    end
end