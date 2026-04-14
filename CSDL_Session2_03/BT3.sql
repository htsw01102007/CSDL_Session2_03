-- Ràng buộc FOREIGN KEY (Khóa ngoại) ở cột CustomerID trong bảng ORDERS:
-- Nguyên nhân: Quy tắc nghiệp vụ bắt buộc một Đơn hàng phải thuộc về một Khách hàng 
-- có thật. Ràng buộc này sẽ chiếu đến cột CustomerID của bảng CUSTOMERS để chặn 
-- đứng việc tạo đơn hàng cho "khách hàng ma".
-- Bẫy dữ liệu: Để không bị lỗi khóa ngoại, quy tắc sống còn là phải tạo bảng độc lập 
-- (CUSTOMERS) trước, sau đó mới được tạo bảng phụ thuộc (ORDERS).

-- Ràng buộc DEFAULT (Mặc định) ở cột OrderDate:
-- Nguyên nhân: Theo yêu cầu, nếu không ai nhập "Ngày đặt", hệ thống phải tự động 
-- lấy ngày hiện tại. Ràng buộc DEFAULT CURRENT_DATE (hoặc CURRENT_TIMESTAMP) ở 
-- cấp độ CSDL sẽ tự động điền dữ liệu này thay cho tầng ứng dụng.

-- Ràng buộc NOT NULL và CHECK (Kiểm tra điều kiện) ở cột TotalAmount:
-- Nguyên nhân: Tổng tiền của một đơn hàng là dữ liệu tài chính quan trọng, 
-- tuyệt đối không được để trống (NOT NULL) và không được phép là số âm (CHECK >= 0). 
-- Kiểu dữ liệu sử dụng nên là DECIMAL thay vì FLOAT để tránh sai số.

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Age INT CHECK (Age >= 0)
);

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID),
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(18, 4) NOT NULL CHECK (TotalAmount >= 0)
);