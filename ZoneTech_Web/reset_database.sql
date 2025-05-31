-- Tắt kiểm tra khóa ngoại tạm thời
SET FOREIGN_KEY_CHECKS = 0;

-- Xóa dữ liệu từ các bảng con trước
DELETE FROM Admin;
DELETE FROM Cart;
DELETE FROM OrderDetail;
DELETE FROM Orders;
-- Thêm các bảng con khác nếu có

-- Sau đó xóa dữ liệu từ bảng Users
DELETE FROM Users;

-- Reset identity columns
DBCC CHECKIDENT ('Users', RESEED, 0);
DBCC CHECKIDENT ('Admin', RESEED, 0);
DBCC CHECKIDENT ('Cart', RESEED, 0);
DBCC CHECKIDENT ('Orders', RESEED, 0);
DBCC CHECKIDENT ('OrderDetail', RESEED, 0);

-- Bật lại kiểm tra khóa ngoại
SET FOREIGN_KEY_CHECKS = 1; 