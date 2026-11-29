package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.bean.StatRow;
import model.bean.StatsSummary;

public class StatsDAO {

    public StatsSummary getSummary(String fromDate, String toDate) {
        StatsSummary summary = new StatsSummary();
        List<Object> params = new ArrayList<>();
        String dateCond = buildDateCondition("o", fromDate, toDate, params);

        String orderSql = "SELECT COUNT(*) AS total_orders, "
                        + "COALESCE(SUM(CASE WHEN o.status = 'COMPLETED' THEN 1 ELSE 0 END), 0) AS completed_orders, "
                        + "COALESCE(SUM(CASE WHEN o.status = 'CANCELLED' THEN 1 ELSE 0 END), 0) AS cancelled_orders, "
                        + "COALESCE(SUM(CASE WHEN o.status <> 'CANCELLED' THEN o.total_amount ELSE 0 END), 0) AS total_revenue, "
                        + "COALESCE(SUM(CASE WHEN o.status = 'COMPLETED' THEN o.total_amount ELSE 0 END), 0) AS completed_revenue "
                        + "FROM orders o WHERE 1=1 " + dateCond;

        String itemsSql = "SELECT COALESCE(SUM(oi.quantity), 0) AS items_sold "
                        + "FROM order_items oi JOIN orders o ON oi.order_id = o.id "
                        + "WHERE o.status <> 'CANCELLED' " + dateCond;

        String customerSql = "SELECT COUNT(*) AS customer_count FROM users WHERE role = 'CUSTOMER'";

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(orderSql)) {
                setParams(ps, params);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        summary.setTotalOrders(rs.getInt("total_orders"));
                        summary.setCompletedOrders(rs.getInt("completed_orders"));
                        summary.setCancelledOrders(rs.getInt("cancelled_orders"));
                        summary.setTotalRevenue(rs.getLong("total_revenue"));
                        summary.setCompletedRevenue(rs.getLong("completed_revenue"));
                    }
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(itemsSql)) {
                setParams(ps, params);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        summary.setTotalItemsSold(rs.getInt("items_sold"));
                    }
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(customerSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    summary.setTotalCustomers(rs.getInt("customer_count"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return summary;
    }

    public List<StatRow> getOrdersByStatus(String fromDate, String toDate) {
        List<StatRow> list = new ArrayList<>();
        List<Object> params = new ArrayList<>();
        String dateCond = buildDateCondition("o", fromDate, toDate, params);

        String sql = "SELECT o.status, COUNT(*) AS order_count, COALESCE(SUM(o.total_amount), 0) AS revenue "
                   + "FROM orders o WHERE 1=1 " + dateCond
                   + "GROUP BY o.status ORDER BY order_count DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            setParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new StatRow(
                            0,
                            rs.getString("status"),
                            "",
                            rs.getInt("order_count"),
                            rs.getLong("revenue")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<StatRow> getRevenueByCategory(String fromDate, String toDate) {
        List<StatRow> list = new ArrayList<>();
        List<Object> params = new ArrayList<>();
        String dateCond = buildDateCondition("o", fromDate, toDate, params);

        String sql = "SELECT c.id, c.name, "
                   + "COALESCE(SUM(sales.qty), 0) AS items_sold, "
                   + "COALESCE(SUM(sales.rev), 0) AS total_revenue "
                   + "FROM categories c "
                   + "LEFT JOIN products p ON p.category_id = c.id "
                   + "LEFT JOIN product_variants pv ON pv.product_id = p.id "
                   + "LEFT JOIN ("
                   + "    SELECT oi.variant_id, oi.quantity AS qty, (oi.quantity * oi.unit_price) AS rev "
                   + "    FROM order_items oi JOIN orders o ON oi.order_id = o.id "
                   + "    WHERE o.status <> 'CANCELLED' " + dateCond
                   + ") sales ON sales.variant_id = pv.id "
                   + "GROUP BY c.id, c.name "
                   + "ORDER BY total_revenue DESC, c.id ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            setParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new StatRow(
                            rs.getInt("id"),
                            rs.getString("name"),
                            "",
                            rs.getInt("items_sold"),
                            rs.getLong("total_revenue")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<StatRow> getTopSellingProducts(String fromDate, String toDate, int limit) {
        List<StatRow> list = new ArrayList<>();
        List<Object> params = new ArrayList<>();
        String dateCond = buildDateCondition("o", fromDate, toDate, params);
        params.add(limit);

        String sql = "SELECT p.id, p.name, c.name AS category_name, "
                   + "COALESCE(SUM(oi.quantity), 0) AS total_sold, "
                   + "COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue "
                   + "FROM order_items oi "
                   + "JOIN orders o ON oi.order_id = o.id "
                   + "JOIN product_variants pv ON oi.variant_id = pv.id "
                   + "JOIN products p ON pv.product_id = p.id "
                   + "JOIN categories c ON p.category_id = c.id "
                   + "WHERE o.status <> 'CANCELLED' " + dateCond
                   + "GROUP BY p.id, p.name, c.name "
                   + "ORDER BY total_sold DESC, total_revenue DESC "
                   + "LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            setParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new StatRow(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getString("category_name"),
                            rs.getInt("total_sold"),
                            rs.getLong("total_revenue")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<StatRow> getRevenueByDate(String fromDate, String toDate, int limit) {
        List<StatRow> list = new ArrayList<>();
        List<Object> params = new ArrayList<>();
        String dateCond = buildDateCondition("o", fromDate, toDate, params);
        params.add(limit);

        String sql = "SELECT DATE(o.created_at) AS order_day, "
                   + "DATE_FORMAT(DATE(o.created_at), '%d/%m/%Y') AS day_label, "
                   + "COUNT(*) AS order_count, "
                   + "COALESCE(SUM(o.total_amount), 0) AS daily_revenue "
                   + "FROM orders o "
                   + "WHERE o.status <> 'CANCELLED' " + dateCond
                   + "GROUP BY DATE(o.created_at), DATE_FORMAT(DATE(o.created_at), '%d/%m/%Y') "
                   + "ORDER BY order_day DESC "
                   + "LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            setParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new StatRow(
                            0,
                            rs.getString("day_label"),
                            "",
                            rs.getInt("order_count"),
                            rs.getLong("daily_revenue")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<StatRow> getLowStockVariants(int threshold) {
        List<StatRow> list = new ArrayList<>();
        String sql = "SELECT p.id, p.name, pv.color, pv.size, pv.stock_quantity "
                   + "FROM product_variants pv "
                   + "JOIN products p ON pv.product_id = p.id "
                   + "WHERE p.status = 1 AND pv.stock_quantity <= ? "
                   + "ORDER BY pv.stock_quantity ASC, p.id ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, threshold);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String variantLabel = rs.getString("color") + " / Size " + rs.getString("size");
                    list.add(new StatRow(
                            rs.getInt("id"),
                            rs.getString("name"),
                            variantLabel,
                            rs.getInt("stock_quantity"),
                            0L));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private String buildDateCondition(String alias, String fromDate, String toDate, List<Object> params) {
        StringBuilder sb = new StringBuilder();
        if (fromDate != null && !fromDate.isEmpty()) {
            sb.append("AND ").append(alias).append(".created_at >= ? ");
            params.add(fromDate + " 00:00:00");
        }
        if (toDate != null && !toDate.isEmpty()) {
            sb.append("AND ").append(alias).append(".created_at < DATE_ADD(?, INTERVAL 1 DAY) ");
            params.add(toDate);
        }
        return sb.toString();
    }

    private void setParams(PreparedStatement ps, List<Object> params) throws SQLException {
        for (int i = 0; i < params.size(); i++) {
            ps.setObject(i + 1, params.get(i));
        }
    }
}
