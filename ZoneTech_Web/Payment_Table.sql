-- Bảng Payment đã tồn tại với cấu trúc:
-- CREATE TABLE Payment (
--     payment_id INT PRIMARY KEY IDENTITY(1,1),
--     user_id INT FOREIGN KEY REFERENCES Users(user_id),
--     order_id INT FOREIGN KEY REFERENCES Orders(order_id),
--     paymentDate DATE,
--     transaction_id NVARCHAR(100),
--     amount DECIMAL(10,2),
--     paymentMethod_id INT FOREIGN KEY REFERENCES PaymentMethod(paymentMethod_id),
--     paymentStatus NVARCHAR(50) CHECK (paymentStatus IN ('Pending', 'Success', 'Failed'))
-- );

-- Tạo index để tối ưu truy vấn (nếu chưa có)
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'idx_payment_transaction_id')
    CREATE INDEX idx_payment_transaction_id ON Payment(transaction_id);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'idx_payment_user_id')
    CREATE INDEX idx_payment_user_id ON Payment(user_id);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'idx_payment_status')
    CREATE INDEX idx_payment_status ON Payment(paymentStatus);

-- Thêm dữ liệu mẫu cho PaymentMethod (nếu chưa có)
IF NOT EXISTS (SELECT * FROM PaymentMethod WHERE paymentMethod_id = 1)
    INSERT INTO PaymentMethod (paymentMethod_id, name, type) VALUES (1, 'VNPay', 'Online');

IF NOT EXISTS (SELECT * FROM PaymentMethod WHERE paymentMethod_id = 2)
    INSERT INTO PaymentMethod (paymentMethod_id, name, type) VALUES (2, 'COD', 'Cash on Delivery'); 