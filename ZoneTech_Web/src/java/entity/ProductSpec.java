package entity;

public class ProductSpec {
    private int spec_id;
    private int variant_id;
    private int spec_type_id;
    private String spec_value;
    private int display_order;

    public ProductSpec() {
    }

    public ProductSpec(int spec_id, int variant_id, int spec_type_id, String spec_value, int display_order) {
        this.spec_id = spec_id;
        this.variant_id = variant_id;
        this.spec_type_id = spec_type_id;
        this.spec_value = spec_value;
        this.display_order = display_order;
    }

    public int getSpec_id() {
        return spec_id;
    }

    public void setSpec_id(int spec_id) {
        this.spec_id = spec_id;
    }

    public int getVariant_id() {
        return variant_id;
    }

    public void setVariant_id(int variant_id) {
        this.variant_id = variant_id;
    }

    public int getSpec_type_id() {
        return spec_type_id;
    }

    public void setSpec_type_id(int spec_type_id) {
        this.spec_type_id = spec_type_id;
    }

    public String getSpec_value() {
        return spec_value;
    }

    public void setSpec_value(String spec_value) {
        this.spec_value = spec_value;
    }

    public int getDisplay_order() {
        return display_order;
    }

    public void setDisplay_order(int display_order) {
        this.display_order = display_order;
    }

    @Override
    public String toString() {
        return "ProductSpec{" + "spec_id=" + spec_id + ", variant_id=" + variant_id + ", spec_type_id=" + spec_type_id + ", spec_value=" + spec_value + ", display_order=" + display_order + '}';
    }
} 