package entity;

import java.util.Date;

public class ImportBillDetail {
    private int id; // Mã chi tiết tự tăng
    private int billId; // Liên kết ImportBill
    private int productId; // Sản phẩm nhập kho
    private int quantity; // Số lượng nhập
    private double importPrice; // Giá nhập đơn vị
    private double totalPrice; // Thành tiền (quantity * import_price)
    private String batchCode; // Mã lô hàng (nếu có)
    private Date expiredDate; // Hạn sử dụng (nếu có)
    private String note; // Ghi chú từng dòng

    public ImportBillDetail() {}

    public ImportBillDetail(int billId, int productId, int quantity, double importPrice, double totalPrice, String batchCode, Date expiredDate, String note) {
        this.billId = billId;
        this.productId = productId;
        this.quantity = quantity;
        this.importPrice = importPrice;
        this.totalPrice = totalPrice;
        this.batchCode = batchCode;
        this.expiredDate = expiredDate;
        this.note = note;
    }

    @Override
    public String toString() {
        return "ImportBillDetail{" +
                "billId=" + billId +
                ", productId=" + productId +
                ", quantity=" + quantity +
                ", importPrice=" + importPrice +
                ", totalPrice=" + totalPrice +
                ", batchCode='" + batchCode + '\'' +
                ", expiredDate=" + expiredDate +
                ", note='" + note + '\'' +
                '}';
    }

    // Getter và Setter cho từng trường
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getBillId() { return billId; }
    public void setBillId(int billId) { this.billId = billId; }

    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getImportPrice() { return importPrice; }
    public void setImportPrice(double importPrice) { this.importPrice = importPrice; }

    public double getTotalPrice() { return totalPrice; }
    public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }

    public String getBatchCode() { return batchCode; }
    public void setBatchCode(String batchCode) { this.batchCode = batchCode; }

    public Date getExpiredDate() { return expiredDate; }
    public void setExpiredDate(Date expiredDate) { this.expiredDate = expiredDate; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }
} 