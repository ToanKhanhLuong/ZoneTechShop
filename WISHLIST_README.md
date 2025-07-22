# Chức năng Wishlist - Hướng dẫn sử dụng

## Tổng quan
Chức năng Wishlist cho phép người dùng lưu trữ các sản phẩm yêu thích để xem lại sau này. Người dùng có thể thêm, xem, cập nhật và xóa sản phẩm trong wishlist.

## Cấu trúc Database

### Bảng Wishlist
```sql
CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    name NVARCHAR(100) DEFAULT 'My Wishlist',
    created_at DATETIME DEFAULT GETDATE()
);
```

### Bảng Wishlist_Item
```sql
CREATE TABLE Wishlist_Item (
    wishlist_item_id INT PRIMARY KEY IDENTITY(1,1),
    wishlist_id INT FOREIGN KEY REFERENCES Wishlist(wishlist_id),
    variant_id INT FOREIGN KEY REFERENCES ProductVariant(variant_id),
    added_at DATETIME DEFAULT GETDATE(),
    note NVARCHAR(255),
    quantity INT DEFAULT 1
);
```

## Các file đã tạo/cập nhật

### 1. Entity Classes
- `ZoneTech_Web/src/java/entity/Wishlist.java` - Entity cho bảng Wishlist
- `ZoneTech_Web/src/java/entity/WishlistItem.java` - Entity cho bảng Wishlist_Item

### 2. DAO Layer
- `ZoneTech_Web/src/java/dao/WishlistDAO.java` - Data Access Object với các method CRUD

### 3. Controller
- `ZoneTech_Web/src/java/control/WishlistControl.java` - Servlet xử lý các request wishlist

### 4. View
- `ZoneTech_Web/web/Wishlist.jsp` - Trang hiển thị wishlist
- `ZoneTech_Web/web/css/wishlist.css` - CSS styling cho wishlist
- `ZoneTech_Web/web/DetailProduct.jsp` - Cập nhật với button "Add to Wishlist"
- `ZoneTech_Web/web/HomePage.jsp` - Cập nhật với SweetAlert2
- Các file JSP con trong `HomePage/` - Thêm data-variant-id cho buttons

## Các chức năng chính

### 1. Thêm sản phẩm vào Wishlist
- **URL**: `WishlistControl?action=add`
- **Method**: POST
- **Parameters**:
  - `variant_id`: ID của product variant
  - `quantity`: Số lượng (mặc định: 1)
  - `note`: Ghi chú (tùy chọn)

### 2. Xem Wishlist
- **URL**: `WishlistControl` hoặc `WishlistControl?action=view`
- **Method**: GET
- **Kết quả**: Hiển thị trang Wishlist.jsp với danh sách sản phẩm

### 3. Cập nhật Wishlist Item
- **URL**: `WishlistControl?action=update`
- **Method**: POST
- **Parameters**:
  - `wishlist_item_id`: ID của item trong wishlist
  - `quantity`: Số lượng mới
  - `note`: Ghi chú mới

### 4. Xóa Wishlist Item
- **URL**: `WishlistControl?action=delete`
- **Method**: POST
- **Parameters**:
  - `wishlist_item_id`: ID của item cần xóa

## Cách sử dụng

### 1. Thêm sản phẩm vào Wishlist
1. Vào trang chi tiết sản phẩm
2. Click button "Thêm vào wishlist"
3. Sản phẩm sẽ được thêm vào wishlist của user

### 2. Xem Wishlist
1. Truy cập `/Wishlist.jsp` hoặc click link "Wishlist" trong menu
2. Xem danh sách các sản phẩm đã thêm
3. Nếu wishlist trống, sẽ hiển thị thông báo "Your wishlist is empty"

### 3. Quản lý Wishlist
- **Cập nhật số lượng**: Thay đổi giá trị trong ô quantity
- **Thêm ghi chú**: Nhập ghi chú vào ô note
- **Thêm vào giỏ hàng**: Click button "Add" để chuyển sản phẩm vào giỏ hàng
- **Xóa sản phẩm**: Click button "Remove" để xóa khỏi wishlist

## Tính năng bảo mật
- Chỉ user đã đăng nhập mới có thể sử dụng wishlist
- Mỗi user chỉ có thể thấy wishlist của mình
- Kiểm tra trùng lặp sản phẩm trong wishlist

## SweetAlert2 Integration
Đã tích hợp SweetAlert2 để tạo giao diện đẹp hơn cho các thông báo:

### Các loại thông báo:
1. **Success**: Thông báo thành công (tự động đóng sau 2 giây)
2. **Error**: Thông báo lỗi (cần click để đóng)
3. **Warning**: Thông báo cảnh báo (ví dụ: cần đăng nhập)
4. **Confirmation**: Xác nhận xóa sản phẩm

### Ví dụ sử dụng:
```javascript
// Thông báo thành công
Swal.fire({
    title: "Thành công!",
    text: "Sản phẩm đã được thêm vào wishlist!",
    icon: "success",
    timer: 2000,
    showConfirmButton: false
});

// Xác nhận xóa
Swal.fire({
    title: "Bạn có chắc chắn?",
    text: "Sản phẩm sẽ bị xóa khỏi wishlist và không thể hoàn tác!",
    icon: "warning",
    showCancelButton: true,
    confirmButtonColor: "#d33",
    cancelButtonColor: "#3085d6",
    confirmButtonText: "Có, xóa nó!",
    cancelButtonText: "Hủy"
});
```

## Responsive Design
- Giao diện responsive cho mobile và desktop
- CSS animations cho trải nghiệm người dùng tốt hơn
- SweetAlert2 tự động responsive

## Lưu ý
- Cần đảm bảo database đã có các bảng Wishlist và Wishlist_Item
- User phải đăng nhập để sử dụng chức năng
- Sản phẩm được lưu theo variant_id, không phải product_id
- Có thể cần điều chỉnh variant_id trong DetailProduct.jsp tùy theo cấu trúc dữ liệu thực tế
- SweetAlert2 được load từ CDN, cần internet để hoạt động 