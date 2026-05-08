CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15) UNIQUE,
    Address VARCHAR(255)
);

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Order_Detail (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

INSERT INTO Customer (FullName, Email, Phone, Address)
VALUES
('Nguyen Van A', 'a@gmail.com', '0901111111', 'Ha Noi'),
('Tran Thi B', 'b@gmail.com', '0902222222', 'Da Nang'),
('Le Van C', 'c@gmail.com', '0903333333', 'TP HCM'),
('Pham Thi D', 'd@gmail.com', '0904444444', 'Can Tho'),
('Hoang Van E', 'e@gmail.com', '0905555555', 'Hai Phong');

INSERT INTO Category (CategoryName)
VALUES
('Laptop'),
('Phone'),
('Tablet'),
('Accessory'),
('Monitor');

INSERT INTO Product (ProductName, Price, Stock, CategoryID)
VALUES
('Dell Inspiron', 15000000, 10, 1),
('iPhone 15', 25000000, 15, 2),
('iPad Air', 18000000, 8, 3),
('Wireless Mouse', 500000, 30, 4),
('LG Monitor 24"', 3500000, 12, 5);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount)
VALUES
(1, '2026-05-01', 15500000),
(2, '2026-05-02', 25000000),
(3, '2026-05-03', 18500000),
(4, '2026-05-04', 500000),
(5, '2026-05-05', 3500000);

INSERT INTO Order_Detail (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 15000000),
(1, 4, 1, 500000),
(2, 2, 1, 25000000),
(3, 3, 1, 18000000),
(5, 5, 1, 3500000);

INSERT INTO Product (ProductName, Price, Stock, CategoryID)
VALUES
('Asus Vivobook', 17000000, 7, 1),
('HP Pavilion', 19000000, 5, 1),
('Samsung Galaxy S25', 22000000, 10, 2),
('Xiaomi 15', 16000000, 12, 2),
('Mechanical Keyboard', 1200000, 20, 4),
('Bluetooth Headset', 900000, 15, 4);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount)
VALUES
(1, '2026-05-06', 42000000),
(2, '2026-05-06', 18000000),
(3, '2026-05-07', 25000000),
(4, '2026-05-07', 8000000),
(5, '2026-05-08', 30000000);

INSERT INTO Order_Detail (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(6, 1, 2, 15000000),
(6, 2, 1, 12000000),

(7, 3, 1, 18000000),

(8, 2, 1, 25000000),

(9, 4, 4, 2000000),

(10, 1, 1, 15000000),
(10, 5, 3, 5000000);

UPDATE Product
SET Price = 27000000
WHERE ProductID = 2;

UPDATE Customer
SET Email = 'newemail@gmail.com'
WHERE CustomerID = 1;

DELETE FROM Order_Detail
WHERE OrderDetailID = 2;

DELETE FROM Orders
WHERE OrderID = 4;

SELECT * 
FROM customer

SELECT * 
FROM Category

SELECT * 
FROM Product

SELECT * 
FROM Orders

SELECT * 
FROM Order_Detail

--  Câu 1
SELECT FullName, Email,
CASE 
    WHEN CustomerID IN (1,3,5) THEN 'Nam'
    WHEN CustomerID IN (2,4) THEN 'Nữ'
END AS 'Câu 1'
FROM customer;

ALTER TABLE Customer
ADD BirthDate DATE;

-- THÊM DỮ LIỆU NGÀY SINH CHO KHÁCH HÀNG

UPDATE Customer
SET BirthDate = '2002-05-10'
WHERE CustomerID = 1;

UPDATE Customer
SET BirthDate = '1998-08-21'
WHERE CustomerID = 2;

UPDATE Customer
SET BirthDate = '2005-01-15'
WHERE CustomerID = 3;

UPDATE Customer
SET BirthDate = '2001-11-30'
WHERE CustomerID = 4;

UPDATE Customer
SET BirthDate = '1995-07-18'
WHERE CustomerID = 5;

-- Câu 2: Lấy ra thông tin 3 khách hàng trẻ tuổi nhất
-- B1: lẩy ra tuổi từng khách hàng
SELECT CustomerID, FullName, BirthDate, YEAR(NOW()) - YEAR(BirthDate) AS Age
FROM customer
-- B2: Xác định tuổi 3 khách trẻ nhất(Le Van C, Nguyen Van A, Pham Thi D)
-- Sắp xếp tuổi theo tứ tự tăng dần
ORDER BY Age ASC
LIMIT 3;

-- Câu 3: Hiển thị danh sách tất cả các đơn hàng kèm theo tên khách hàng tương ứng
-- Điểm chung của 2 bản order và customer là customer_id
SELECT Orders.OrderID, Orders.OrderDate, Orders.TotalAmount, customer.FullName
FROM orders
JOIN customer
ON orders.CustomerID = customer.CustomerID

-- Câu 4: Đếm số lượng sản phẩm theo từng danh mục. 
-- Sử dụng GROUP BY và HAVING để chỉ hiển thị các danh mục có từ 2 sản phẩm trở lên.
-- B1: Xác định được dữ liệu cần lấy (sản phẩm)
SELECT category.CategoryName, category.CategoryID, COUNT(category.CategoryID) total_amount_2p
FROM product
JOIN category                                                                                                                                                                                   
ON product.CategoryID = category.CategoryID
-- B2: Hiển thị danh mục có 2 sản phẩm trở lên.
GROUP BY category.CategoryID
HAVING COUNT(category.CategoryID) >= 2

-- Câu 5: (Scalar Subquery) Lấy danh sách các sản phẩm có giá lớn hơn giá trị trung bình (AVG) 
-- của tất cả các sản phẩm trong cửa hàng.
-- B1: lấy ra danh sách các sản phẩm
-- B2: Tìm giá trị trung bình của tất cả các sản phẩm (12736363.636364)

SELECT ProductID, ProductName, Price, Stock
FROM product
WHERE Price > (SELECT AVG(Price)
FROM product);

-- Câu 6 (Column Subquery) Lấy danh sách thông tin các khách hàng chưa từng đặt bất kỳ đơn hàng nào 
-- (Sử dụng toán tử NOT IN kết hợp truy vấn lồng).
-- B1: Xác định ai ko đặt hàng. (Pham Thi D)
SELECT FullName, Email, Phone, Address
FROM customer
WHERE CustomerID NOT IN (SELECT CustomerID FROM orders);

-- Câu 7: (Subquery với hàm tổng hợp) Tìm các phòng ban/danh mục có 
-- tổng doanh thu lớn hơn 120% doanh thu trung bình của toàn bộ cửa hàng.
-- B1: Xác định 120% doanh thu của cửa hàng là bao nhiêu (184200000.0.0)
SELECT SUM(UnitPrice) * 1.2 total_price
FROM order_detail
-- B2: In ra các danh mục và doanh thu của từng danh mục
-- Tìm các danh mục có tổng doanh thu lớn hơn
-- 120% doanh thu trung bình của toàn bộ cửa hàng

SELECT 
    category.CategoryName,
    SUM(order_detail.UnitPrice * order_detail.Quantity) AS TotalRevenue
FROM category
JOIN product
ON category.CategoryID = product.CategoryID

JOIN order_detail
ON product.ProductID = order_detail.ProductID

GROUP BY category.CategoryName

HAVING SUM(order_detail.UnitPrice * order_detail.Quantity) > (

    SELECT 
        AVG(TotalRevenue) * 1.2
    FROM (
        SELECT 
            SUM(order_detail.UnitPrice * order_detail.Quantity) AS TotalRevenue
        FROM category
        JOIN product
        ON category.CategoryID = product.CategoryID

        JOIN order_detail
        ON product.ProductID = order_detail.ProductID

        GROUP BY category.CategoryID
    ) AS RevenueTable
);

-- 1. Correlated Subquery
-- Lấy sản phẩm có giá cao nhất trong từng danh mục

SELECT 
    p.ProductID,
    p.ProductName,
    p.Price,
    c.CategoryName
FROM product p
JOIN category c
ON p.CategoryID = c.CategoryID
WHERE p.Price = (
    SELECT MAX(p2.Price)
    FROM product p2
    WHERE p2.CategoryID = p.CategoryID
);

-- 2. Truy vấn lồng nhiều cấp
-- Tìm khách hàng VIP đã từng mua sản phẩm thuộc danh mục 'Điện tử'

SELECT FullName
FROM customer
WHERE CustomerID IN (

    SELECT CustomerID
    FROM orders
    WHERE OrderID IN (

        SELECT OrderID
        FROM order_detail
        WHERE ProductID IN (

            SELECT ProductID
            FROM product
            WHERE CategoryID IN (

                SELECT CategoryID
                FROM category
                WHERE CategoryName = 'Điện tử'
            )
        )
    )
);
