CREATE DATABASE IF NOT EXISTS MarketingCampaign;
USE MarketingCampaign;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City NVARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES 
(N'Nguyễn Văn A', 'nva@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'ttb@gmail.com', N'Hà Nội', '2026-02-15', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-10', 'Active'),
(N'Phạm Minh D', 'pmd@gmail.com', N'Hồ Chí Minh', '2025-03-01', 'Active'),
(N'Hoàng An E', 'hae@gmail.com', N'Hà Nội', '2024-12-12', 'Locked'),
(N'Đỗ Hùng F', 'dhf@gmail.com', N'Hà Nội', '2025-08-15', 'Active');

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = N'Hà Nội'
  AND LastPurchaseDate <= '2025-10-01'
  AND Email IS NOT NULL
  AND Status = 'Active';