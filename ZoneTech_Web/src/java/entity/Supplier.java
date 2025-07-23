package entity;

public class Supplier {
    private int supplierID;
    private String supplierName;
    private int warehouseId;
    private String phone;
    private String email;
    
    public Supplier() {
    }
    
    public Supplier(int supplierID, String supplierName, int warehouseId, String phone, String email) {
        this.supplierID = supplierID;
        this.supplierName = supplierName;
        this.warehouseId = warehouseId;
        this.phone = phone;
        this.email = email;
    }
    
    public int getSupplierID() {
        return supplierID;
    }
    
    public void setSupplierID(int supplierID) {
        this.supplierID = supplierID;
    }
    
    public String getSupplierName() {
        return supplierName;
    }
    
    public void setSupplierName(String supplierName) {
        this.supplierName = supplierName;
    }
    
    public int getWarehouseId() {
        return warehouseId;
    }
    
    public void setWarehouseId(int warehouseId) {
        this.warehouseId = warehouseId;
    }
    
    public String getPhone() {
        return phone;
    }
    public void setPhone(String phone) {
        this.phone = phone;
    }
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }
    
    @Override
    public String toString() {
        return "Supplier{" + "supplierID=" + supplierID + ", supplierName=" + supplierName + ", warehouseId=" + warehouseId + ", phone=" + phone + ", email=" + email + '}';
    }
} 