# Tính năng Hủy Đơn Hàng - Manager Notification Dashboard

## Tổng quan
Tính năng này cho phép Manager hủy đơn hàng trực tiếp từ trang thông báo hết hàng, với việc phân biệt rõ ràng giữa đơn hàng đã xử lý và đơn hàng đã hủy.

## Các thay đổi chính

### 1. Cấu trúc Database
- Thêm trạng thái `cancelled` vào bảng `ManagerNotifications`
- Cập nhật CHECK constraint: `status IN ('pending', 'acknowledged', 'resolved', 'cancelled')`

### 2. Backend Changes
- **ManagerNotificationDAO.java**: Thêm method `cancelNotification()`
- **ManagerNotificationServlet.java**: 
  - Thêm action `cancel-order`
  - Thêm method `cancelOrder()`
  - Cập nhật `showDashboard()` để lấy thông báo đã hủy

### 3. Frontend Changes
- **ManagerNotificationDashboard.jsp**:
  - Thêm nút "Huỷ đơn" (màu đỏ) cạnh nút "Đã xử lý"
  - Thêm section hiển thị thông báo đã hủy
  - Thêm CSS cho trạng thái cancelled
  - Cập nhật thống kê với 4 loại: Chờ xử lý, Đã xem, Đã xử lý, Đã hủy

## Cách sử dụng

### 1. Cập nhật Database
Chạy file SQL: `update_manager_notifications.sql`

### 2. Luồng hoạt động
1. Manager vào trang thông báo: `http://localhost:9999/ZoneTech_Web/manager-notification?action=dashboard`
2. Thấy thông báo hết hàng với 3 nút:
   - **Đã xem**: Đánh dấu đã xem thông báo
   - **Đã xử lý**: Đánh dấu đã xử lý (tạm chờ)
   - **Huỷ đơn**: Hủy đơn hàng
3. Khi click "Huỷ đơn":
   - Hiện dialog xác nhận
   - Cập nhật trạng thái đơn hàng thành "Cancelled"
   - Cập nhật trạng thái thông báo thành "cancelled"
   - Thông báo chuyển sang section "Đã hủy"

### 3. Phân biệt trạng thái
- **Đã xử lý (resolved)**: Manager đã xử lý thông báo, đơn hàng vẫn còn hiệu lực
- **Đã hủy (cancelled)**: Manager đã hủy đơn hàng, đơn hàng không còn hiệu lực

## Files đã thay đổi

### Backend
- `src/java/dao/ManagerNotificationDAO.java`
- `src/java/control/ManagerNotificationServlet.java`

### Frontend
- `web/Manager/ManagerNotificationDashboard.jsp`

### Database
- `update_manager_notifications.sql`

## Lưu ý
- Tính năng này chỉ dành cho Manager
- Đơn hàng bị hủy sẽ có trạng thái "Cancelled" trong bảng Orders
- Thông báo bị hủy sẽ có trạng thái "cancelled" trong bảng ManagerNotifications
- Có thể xem lịch sử đơn hàng đã hủy trong section "Đã hủy"

## Testing
1. Tạo đơn hàng với sản phẩm hết hàng
2. Vào trang Manager Notification Dashboard
3. Click nút "Huỷ đơn"
4. Xác nhận hủy đơn
5. Kiểm tra đơn hàng đã chuyển sang section "Đã hủy"
6. Kiểm tra trạng thái đơn hàng trong database 