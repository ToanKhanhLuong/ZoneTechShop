-- Tạo bảng Wishlist
CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    name NVARCHAR(100) DEFAULT 'My Wishlist',
    created_at DATETIME DEFAULT GETDATE()
);

-- Tạo bảng Wishlist_Item
CREATE TABLE Wishlist_Item (
    wishlist_item_id INT PRIMARY KEY IDENTITY(1,1),
    wishlist_id INT FOREIGN KEY REFERENCES Wishlist(wishlist_id),
    variant_id INT FOREIGN KEY REFERENCES ProductVariant(variant_id),
    added_at DATETIME DEFAULT GETDATE(),
    note NVARCHAR(255),
    quantity INT DEFAULT 1
);

-- Tạo index để tối ưu hiệu suất
CREATE INDEX IX_Wishlist_UserID ON Wishlist(user_id);
CREATE INDEX IX_WishlistItem_WishlistID ON Wishlist_Item(wishlist_id);
CREATE INDEX IX_WishlistItem_VariantID ON Wishlist_Item(variant_id);

-- Thêm constraint để đảm bảo mỗi user chỉ có 1 wishlist
ALTER TABLE Wishlist ADD CONSTRAINT UQ_Wishlist_UserID UNIQUE (user_id);

-- Thêm constraint để đảm bảo không có duplicate variant trong cùng 1 wishlist
ALTER TABLE Wishlist_Item ADD CONSTRAINT UQ_WishlistItem_WishlistVariant UNIQUE (wishlist_id, variant_id); 