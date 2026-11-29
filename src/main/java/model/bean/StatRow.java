package model.bean;

public class StatRow {
    private int id;
    private String label;
    private String subLabel;
    private int quantity;
    private long revenue;

    public StatRow() {
    }

    public StatRow(int id, String label, String subLabel, int quantity, long revenue) {
        this.id = id;
        this.label = label;
        this.subLabel = subLabel;
        this.quantity = quantity;
        this.revenue = revenue;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getLabel() {
        return label;
    }

    public void setLabel(String label) {
        this.label = label;
    }

    public String getSubLabel() {
        return subLabel;
    }

    public void setSubLabel(String subLabel) {
        this.subLabel = subLabel;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public long getRevenue() {
        return revenue;
    }

    public void setRevenue(long revenue) {
        this.revenue = revenue;
    }
}
