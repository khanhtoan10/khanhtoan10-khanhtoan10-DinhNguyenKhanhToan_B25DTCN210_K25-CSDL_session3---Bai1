CREATE DATABASE b1;
use b1;

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18,2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4L', 'Food', 28000);

SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9 where `category` = 'electronics';

-- PHÂN TÍCH LOGIC
-- Lỗi nằm ở câu lệnh UPDATE thiếu điều kiện WHERE
-- Khi không có WHERE, hệ thống sẽ cập nhật toàn bộ bảng
-- Hậu quả: tất cả sản phẩm đều bị giảm 10%
-- Sai yêu cầu nghiệp vụ vì chỉ được giảm Electronics
