package entity;

public class Supplier {
    private int supplierID;
    private String supplierName;
    private int warehouse_id;
    
    public Supplier() {
    }
    
    public Supplier(int supplierID, String supplierName, int warehouse_id) {
        this.supplierID = supplierID;
        this.supplierName = supplierName;
        this.warehouse_id = warehouse_id;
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
    
    public int getWarehouse_id() {
        return warehouse_id;
    }
    
    public void setWarehouse_id(int warehouse_id) {
        this.warehouse_id = warehouse_id;
    }
    
    @Override
    public String toString() {
        return "Supplier{" + "supplierID=" + supplierID + ", supplierName=" + supplierName + ", warehouse_id=" + warehouse_id + '}';
    }
} 