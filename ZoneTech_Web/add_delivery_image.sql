-- Thêm trường ảnh xác nhận giao hàng vào bảng DeliveryOrder
ALTER TABLE DeliveryOrder 
ADD deliveryImage NVARCHAR(500);

-- Thêm comment để giải thích trường mới
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Đường dẫn ảnh xác nhận giao hàng thành công', 
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE', @level1name = N'DeliveryOrder', 
    @level2type = N'COLUMN', @level2name = N'deliveryImage';

-- Cập nhật entity DeliveryOrder.java (nếu cần)
-- Thêm field: private String deliveryImage;
-- Thêm getter/setter cho deliveryImage

-- Ví dụ sử dụng:
-- Khi shipper click "Hoàn thành" và upload ảnh:
-- UPDATE DeliveryOrder 
-- SET shippingStatus = 'Completed', 
--     deliveryImage = 'uploads/delivery/delivery_123_20241201.jpg'
-- WHERE deliveryOrder_id = 123; 