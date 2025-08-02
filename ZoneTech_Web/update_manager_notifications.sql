-- Cập nhật cấu trúc bảng ManagerNotifications để thêm trạng thái cancelled
-- Chạy script này để cập nhật database

-- Kiểm tra xem bảng đã tồn tại chưa
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ManagerNotifications' AND xtype='U')
BEGIN
    -- Tạo bảng mới nếu chưa tồn tại
    CREATE TABLE ManagerNotifications (
        id INT PRIMARY KEY IDENTITY(1,1),
        order_id INT,
        product_id INT,
        product_name VARCHAR(255),
        required_quantity INT,
        current_stock INT,
        notification_type VARCHAR(20) CHECK (notification_type IN ('out_of_stock', 'low_stock')),
        status VARCHAR(20) CHECK (status IN ('pending', 'acknowledged', 'resolved', 'cancelled')),
        created_at DATETIME DEFAULT GETDATE(),
        acknowledged_at DATETIME NULL,
        resolved_at DATETIME NULL,
        FOREIGN KEY (order_id) REFERENCES Orders(order_id),
        FOREIGN KEY (product_id) REFERENCES Product(product_id)
    );
    PRINT 'Bảng ManagerNotifications đã được tạo mới.';
END
ELSE
BEGIN
    -- Cập nhật CHECK constraint cho cột status nếu bảng đã tồn tại
    -- Xóa constraint cũ nếu có
    IF EXISTS (SELECT * FROM sys.check_constraints WHERE name LIKE '%ManagerNotifications%status%')
    BEGIN
        DECLARE @constraint_name NVARCHAR(128)
        SELECT @constraint_name = name FROM sys.check_constraints WHERE name LIKE '%ManagerNotifications%status%'
        EXEC('ALTER TABLE ManagerNotifications DROP CONSTRAINT ' + @constraint_name)
    END
    
    -- Thêm constraint mới với trạng thái cancelled
    ALTER TABLE ManagerNotifications 
    ADD CONSTRAINT CK_ManagerNotifications_status 
    CHECK (status IN ('pending', 'acknowledged', 'resolved', 'cancelled'));
    
    PRINT 'Đã cập nhật CHECK constraint cho cột status với trạng thái cancelled.';
END

-- Kiểm tra kết quả
SELECT 'Bảng ManagerNotifications đã được cập nhật thành công.' AS Status; 