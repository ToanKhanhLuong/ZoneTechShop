package entity;

public class ProductSpec {
    private int specId;
    private int specTypeId;
    private String displayName;
    private String groupName;
    private String specValue;
    private String unit;
    private int displayOrder;
    private int variantId;

    public ProductSpec() {
    }

    public ProductSpec(int specId, int specTypeId, String displayName, String groupName, String specValue, String unit, int displayOrder) {
        this.specId = specId;
        this.specTypeId = specTypeId;
        this.displayName = displayName;
        this.groupName = groupName;
        this.specValue = specValue;
        this.unit = unit;
        this.displayOrder = displayOrder;
    }

    public int getSpecId() {
        return specId;
    }

    public void setSpecId(int specId) {
        this.specId = specId;
    }

    public int getSpecTypeId() {
        return specTypeId;
    }

    public void setSpecTypeId(int specTypeId) {
        this.specTypeId = specTypeId;
    }

    public String getDisplayName() {
        return displayName;
    }

    public void setDisplayName(String displayName) {
        this.displayName = displayName;
    }

    public String getGroupName() {
        return groupName;
    }

    public void setGroupName(String groupName) {
        this.groupName = groupName;
    }

    public String getSpecValue() {
        return specValue;
    }

    public void setSpecValue(String specValue) {
        this.specValue = specValue;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public int getDisplayOrder() {
        return displayOrder;
    }

    public void setDisplayOrder(int displayOrder) {
        this.displayOrder = displayOrder;
    }

    public int getVariantId() {
        return variantId;
    }

    public void setVariantId(int variantId) {
        this.variantId = variantId;
    }
} 