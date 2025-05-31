-- Xóa tất cả dữ liệu trong bảng Users
DELETE FROM Users;

-- Reset identity column (nếu có)
DBCC CHECKIDENT ('Users', RESEED, 0); 