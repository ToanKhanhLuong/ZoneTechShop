# Hệ thống Quản lý Đơn hàng - ZoneTech

## Tổng quan
Hệ thống quản lý đơn hàng cho phép người dùng xem danh sách đơn hàng của mình, chi tiết từng đơn hàng và theo dõi trạng thái thanh toán.

## Các tính năng chính

### 1. Xem danh sách đơn hàng
- **URL**: `/orderView`
- **Mô tả**: Hiển thị tất cả đơn hàng của user đã đăng nhập
- **Tính năng**:
  - Lọc đơn hàng theo trạng thái (Tất cả, Chờ xác nhận, Đã xác nhận, Đang giao, Hoàn thành, Đã hủy)
  - Hiển thị thông tin cơ bản: Mã đơn, Ngày đặt, Tổng tiền, Trạng thái
  - Hiển thị danh sách sản phẩm trong mỗi đơn hàng
  - Nút "Xem chi tiết" và "Mua lại"

### 2. Xem chi tiết đơn hàng
- **URL**: `/orderDetail?orderId={id}`
- **Mô tả**: Hiển thị chi tiết đầy đủ của một đơn hàng
- **Tính năng**:
  - Thông tin đơn hàng: Mã đơn, Ngày đặt, Trạng thái, Tổng tiền
  - Danh sách sản phẩm với hình ảnh, tên, số lượng, đơn giá
  - Tổng kết chi tiết: Tổng tiền hàng, Phí vận chuyển, Tổng cộng

### 3. Tích hợp với hệ thống thanh toán
- Sau khi thanh toán thành công qua VNPay, user sẽ được redirect về trang danh sách đơn hàng
- Đơn hàng mới sẽ hiển thị với trạng thái "Pending" (Chờ xác nhận)

## Cấu trúc Database

### Bảng Orders
```sql
- order_id (PK)
- user_id (FK)
- order_date
- total_price
- status
- promotion_id (FK, nullable)
```

### Bảng Order_Item
```sql
- order_item_id (PK)
- order_id (FK)
- product_id (FK)
- quantity
- price
```

## Các file chính

### Servlets
- `OrderViewServlet.java`: Xử lý hiển thị danh sách đơn hàng
- `OrderDetailServlet.java`: Xử lý hiển thị chi tiết đơn hàng

### DAOs
- `OrderDao.java`: Quản lý thao tác với bảng Orders
- `OrderItemDao.java`: Quản lý thao tác với bảng Order_Item

### JSPs
- `OrderView.jsp`: Giao diện danh sách đơn hàng
- `OrderDetail.jsp`: Giao diện chi tiết đơn hàng

### Entities
- `Order.java`: Entity cho bảng Orders
- `OrderItem.java`: Entity cho bảng Order_Item

## Cách sử dụng

### 1. Truy cập danh sách đơn hàng
1. Đăng nhập vào hệ thống
2. Click vào "Đơn hàng của bạn" trong header
3. Hoặc truy cập trực tiếp: `http://localhost:8080/ZoneTech_Web/orderView`

### 2. Xem chi tiết đơn hàng
1. Từ danh sách đơn hàng, click "Xem chi tiết"
2. Hoặc truy cập trực tiếp: `http://localhost:8080/ZoneTech_Web/orderDetail?orderId={id}`

### 3. Lọc đơn hàng
- Click vào các tab: Tất cả, Chờ xác nhận, Đã xác nhận, Đang giao, Hoàn thành, Đã hủy
- Hệ thống sẽ lọc và hiển thị đơn hàng theo trạng thái tương ứng

## Trạng thái đơn hàng

| Trạng thái DB | Hiển thị | Mô tả |
|---------------|----------|-------|
| Pending | Chờ xác nhận | Đơn hàng mới được tạo, chờ admin xác nhận |
| Confirmed | Đã xác nhận | Admin đã xác nhận đơn hàng |
| Shipping | Đang giao | Đơn hàng đang được giao |
| Completed | Hoàn thành | Đơn hàng đã giao thành công |
| Cancelled | Đã hủy | Đơn hàng đã bị hủy |

## Lưu ý kỹ thuật

### Bảo mật
- Chỉ user đã đăng nhập mới có thể xem đơn hàng
- User chỉ có thể xem đơn hàng của chính mình
- Kiểm tra quyền truy cập trong mỗi servlet

### Performance
- Sử dụng PreparedStatement để tránh SQL injection
- Lazy loading cho danh sách sản phẩm trong đơn hàng
- Caching thông tin user session

### Error Handling
- Xử lý lỗi database gracefully
- Hiển thị thông báo lỗi thân thiện với user
- Log lỗi để debug

## Tích hợp với hệ thống hiện tại

### Thanh toán VNPay
- Sau khi thanh toán thành công, `VnpayReturn.java` sẽ redirect về `orderView`
- Đơn hàng mới sẽ được hiển thị trong danh sách

### Giỏ hàng
- Sau khi thanh toán thành công, giỏ hàng sẽ được xóa tự động
- Thông tin sản phẩm được lưu vào `Order_Item`

### User Management
- Tích hợp với hệ thống user hiện tại
- Sử dụng `sessionScope.acc` để lấy thông tin user

## Troubleshooting

### Lỗi thường gặp
1. **Không hiển thị đơn hàng**: Kiểm tra user đã đăng nhập chưa
2. **Lỗi database**: Kiểm tra kết nối database và quyền truy cập
3. **Lỗi hiển thị sản phẩm**: Kiểm tra bảng Product có dữ liệu không

### Debug
- Kiểm tra console log của server
- Kiểm tra database connection
- Verify session user information 