package entity;

import java.util.Date;

public class ImportBill {
    private int id; // Mã bill tự tăng
    private String code; // Mã phiếu nhập
    private int supplierId; // Nhà cung cấp
    private int warehouseId; // Kho nhập hàng
    private int createdBy; // Người tạo phiếu
    private Date createdAt; // Ngày tạo phiếu
    private Date updatedAt; // Ngày cập nhật cuối
    private Integer approvedBy; // Người duyệt phiếu
    private Date approvedAt; // Thời gian duyệt
    private double totalAmount; // Tổng tiền bill
    private String note; // Ghi chú
    private String status; // Trạng thái
    private String paymentStatus; // Trạng thái thanh toán
    private String attachment; // File đính kèm

    public ImportBill() {}

    public ImportBill(int id, String code, int supplierId, int warehouseId, int createdBy, Date createdAt, Date updatedAt, Integer approvedBy, Date approvedAt, double totalAmount, String note, String status, String paymentStatus, String attachment) {
        this.id = id;
        this.code = code;
        this.supplierId = supplierId;
        this.warehouseId = warehouseId;
        this.createdBy = createdBy;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.approvedBy = approvedBy;
        this.approvedAt = approvedAt;
        this.totalAmount = totalAmount;
        this.note = note;
        this.status = status;
        this.paymentStatus = paymentStatus;
        this.attachment = attachment;
    }

    // Getter và Setter cho từng trường
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public int getSupplierId() { return supplierId; }
    public void setSupplierId(int supplierId) { this.supplierId = supplierId; }

    public int getWarehouseId() { return warehouseId; }
    public void setWarehouseId(int warehouseId) { this.warehouseId = warehouseId; }

    public int getCreatedBy() { return createdBy; }
    public void setCreatedBy(int createdBy) { this.createdBy = createdBy; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }

    public Date getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Date updatedAt) { this.updatedAt = updatedAt; }

    public Integer getApprovedBy() { return approvedBy; }
    public void setApprovedBy(Integer approvedBy) { this.approvedBy = approvedBy; }

    public Date getApprovedAt() { return approvedAt; }
    public void setApprovedAt(Date approvedAt) { this.approvedAt = approvedAt; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public String getAttachment() { return attachment; }
    public void setAttachment(String attachment) { this.attachment = attachment; }
} 