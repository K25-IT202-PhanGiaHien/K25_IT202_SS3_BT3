CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100),
    city  VARCHAR(50),
    email VARCHAR(100),
    lastpurchase_date DATE,
    status VARCHAR(20)
);

INSERT INTO customers (fullname, city, email, lastpurchase_date, status) VALUES
('Nguyễn Văn A', 'Hà Nội', 'vana@gmail.com', '2025-09-20', 'Active'),
('Trần Thị B', 'Hà Nội', NULL, '2025-08-15', 'Active'),
('Lê Văn C', 'Hồ Chí Minh', 'levanc@gmail.com', '2025-07-10', 'Active'),
('Phạm Văn D', 'Hà Nội', 'phamvand@gmail.com', '2026-02-01', 'Locked'),
('Hoàng Thị E', 'Hà Nội', 'hoangthie@gmail.com', '2025-01-01', 'Active');

SELECT fullname, email
FROM customers 
WHERE city = 'Hà Nội'
    AND lastpurchase_date <= '2025-10-01'
    AND email IS NOT NULL
    AND status <> 'Locked';