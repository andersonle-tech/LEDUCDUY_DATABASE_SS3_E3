#PHAN TICH 
/*
INPUT: Qúet dữ liệu từ bảng CUSTOMERS 
OUTPUT: Trả về 2 cột là FullName + Email
---> Việc lọc tất cả SELECT * sẽ khiến đến việc dư thừa dữ liệu ko cần thiết, làm giảm tốc độ xử lý data
---> Sử dụng SELECT có điều kiện lọc WHERE để có thể chỉ lấy Status ='Active' và Email (bỏ đi phần Email Null)
*/
CREATE database session3_db;
use session3_db;
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY DEFAULT (uuid()), -- Em dùng UUID là 1 hàm gán giá trị dèault cho ID nếu ko thì đoạn mã sẽ ko chạy đc  
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE,
`Status` VARCHAR(20),
Gender VARCHAR(10),
DateOfBirth DATE, 
Points INT,
Address VARCHAR(255)
);
-- Bẫy dữ liệu 
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active'); -- Lỗi: Sai thành phố
SELECT Fullname, Email FROM CUSTOMERS 
WHERE
	City  = N'Hà Nội'
    AND LastPurchaseDate <= '2025-10-01'
    AND Email IS NOT NULL AND Email <> ''
    AND `Status` = 'Active';
    