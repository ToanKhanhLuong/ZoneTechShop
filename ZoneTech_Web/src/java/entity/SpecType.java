package entity;

public class SpecType {
    private int spec_type_id;
    private String name;
    private String display_name;
    private String group_name;
    private String unit;

    public SpecType() {
    }

    public SpecType(int spec_type_id, String name, String display_name, String group_name, String unit) {
        this.spec_type_id = spec_type_id;
        this.name = name;
        this.display_name = display_name;
        this.group_name = group_name;
        this.unit = unit;
    }

    public int getSpec_type_id() {
        return spec_type_id;
    }

    public void setSpec_type_id(int spec_type_id) {
        this.spec_type_id = spec_type_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDisplay_name() {
        return display_name;
    }

    public void setDisplay_name(String display_name) {
        this.display_name = display_name;
    }

    public String getGroup_name() {
        return group_name;
    }

    public void setGroup_name(String group_name) {
        this.group_name = group_name;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    @Override
    public String toString() {
        return "SpecType{" + "spec_type_id=" + spec_type_id + ", name=" + name + ", display_name=" + display_name + ", group_name=" + group_name + ", unit=" + unit + '}';
    }
} 