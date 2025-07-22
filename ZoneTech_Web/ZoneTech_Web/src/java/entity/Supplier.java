package entity;

public class Supplier {
    private int supplierID;
    private String supplierName;
    private int warehouseId;
    
    public Supplier() {
    }
    
    public Supplier(int supplierID, String supplierName, int warehouseId) {
        this.supplierID = supplierID;
        this.supplierName = supplierName;
        this.warehouseId = warehouseId;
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
    
    @Override
    public String toString() {
        return "Supplier{" + "supplierID=" + supplierID + ", supplierName=" + supplierName + ", warehouseId=" + warehouseId + '}';
    }
} 