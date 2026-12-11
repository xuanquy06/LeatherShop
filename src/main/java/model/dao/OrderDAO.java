package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import model.bean.CartItem;
import model.bean.Order;
import model.bean.OrderItem;

public class OrderDAO {

    /**
     * Tạo đơn hàng và trừ tồn kho biến thể trong cùng 1 JDBC Transaction.
     */
    public int createOrder(Order order, Collection<CartItem> items) throws SQLException {
        String lockSql = "SELECT pv.stock_quantity, p.price, p.status, p.name "
                       + "FROM product_variants pv "
                       + "JOIN products p ON pv.product_id = p.id "
                       + "WHERE pv.id = ? FOR UPDATE";
        String insertOrderSql = "INSERT INTO orders (user_id, receiver_name, phone, shipping_address, note, total_amount, status) "
                              + "VALUES (?, ?, ?, ?, ?, ?, 'PENDING')";
        String insertItemSql = "INSERT INTO order_items (order_id, variant_id, quantity, unit_price) VALUES (?, ?, ?, ?)";
        String updateStockSql = "UPDATE product_variants SET stock_quantity = stock_quantity - ? WHERE id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                long verifiedTotal = 0;
                List<CartItem> verifiedItems = new ArrayList<>();
                List<CartItem> sortedItems = new ArrayList<>(items);
                sortedItems.sort(Comparator.comparingInt(CartItem::getVariantId));

                for (CartItem item : sortedItems) {
                    try (PreparedStatement psLock = conn.prepareStatement(lockSql)) {
                        psLock.setInt(1, item.getVariantId());
                        try (ResultSet rs = psLock.executeQuery()) {
                            if (!rs.next()) {
                                throw new SQLException("Biến thể sản phẩm không tồn tại.");
                            }
                            int stock = rs.getInt("stock_quantity");
                            int active = rs.getInt("status");
                            long dbPrice = rs.getLong("price");
                            String prodName = rs.getString("name");

                            if (active != 1) {
                                throw new SQLException("Sản phẩm \"" + prodName + "\" hiện đã ngừng bán.");
                            }
                            if (item.getQuantity() <= 0 || stock < item.getQuantity()) {
                                throw new SQLException("Sản phẩm \"" + prodName + "\" (" + item.getColor()
                                        + " - " + item.getSize() + ") chỉ còn " + stock + " sản phẩm trong kho.");
                            }

                            CartItem verified = new CartItem();
                            verified.setVariantId(item.getVariantId());
                            verified.setQuantity(item.getQuantity());
                            verified.setUnitPrice(dbPrice);
                            verifiedItems.add(verified);
                            verifiedTotal += dbPrice * item.getQuantity();
                        }
                    }
                }

                int orderId;
                try (PreparedStatement psOrder = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                    psOrder.setInt(1, order.getUserId());
                    psOrder.setString(2, order.getReceiverName());
                    psOrder.setString(3, order.getPhone());
                    psOrder.setString(4, order.getShippingAddress());
                    psOrder.setString(5, order.getNote());
                    psOrder.setLong(6, verifiedTotal);
                    psOrder.executeUpdate();
                    try (ResultSet keys = psOrder.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new SQLException("Không tạo được mã đơn hàng.");
                        }
                        orderId = keys.getInt(1);
                    }
                }

                try (PreparedStatement psItem = conn.prepareStatement(insertItemSql);
                     PreparedStatement psStock = conn.prepareStatement(updateStockSql)) {
                    for (CartItem vi : verifiedItems) {
                        psItem.setInt(1, orderId);
                        psItem.setInt(2, vi.getVariantId());
                        psItem.setInt(3, vi.getQuantity());
                        psItem.setLong(4, vi.getUnitPrice());
                        psItem.addBatch();

                        psStock.setInt(1, vi.getQuantity());
                        psStock.setInt(2, vi.getVariantId());
                        psStock.addBatch();
                    }
                    psItem.executeBatch();
                    psStock.executeBatch();
                }

                conn.commit();
                return orderId;
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public List<Order> findByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.id, o.user_id, u.email AS customer_email, o.receiver_name, o.phone, "
                   + "o.shipping_address, o.note, o.total_amount, o.status, o.created_at "
                   + "FROM orders o JOIN users u ON o.user_id = u.id "
                   + "WHERE o.user_id = ? ORDER BY o.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapOrder(rs));
                }
            }
            attachOrderItems(conn, orders);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<Order> findAll() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.id, o.user_id, u.email AS customer_email, o.receiver_name, o.phone, "
                   + "o.shipping_address, o.note, o.total_amount, o.status, o.created_at "
                   + "FROM orders o JOIN users u ON o.user_id = u.id "
                   + "ORDER BY o.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                orders.add(mapOrder(rs));
            }
            attachOrderItems(conn, orders);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    /** Lấy nhanh N đơn hàng gần nhất cho trang Dashboard (không cần tải chi tiết items). */
    public List<Order> findRecent(int limit) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.id, o.user_id, u.email AS customer_email, o.receiver_name, o.phone, "
                   + "o.shipping_address, o.note, o.total_amount, o.status, o.created_at "
                   + "FROM orders o JOIN users u ON o.user_id = u.id "
                   + "ORDER BY o.id DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapOrder(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<OrderItem> findItemsByOrderId(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT oi.id, oi.order_id, oi.variant_id, p.name AS product_name, "
                   + "pv.color, pv.size, oi.quantity, oi.unit_price "
                   + "FROM order_items oi "
                   + "JOIN product_variants pv ON oi.variant_id = pv.id "
                   + "JOIN products p ON pv.product_id = p.id "
                   + "WHERE oi.order_id = ? ORDER BY oi.id ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapOrderItem(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    /**
     * Tải toàn bộ chi tiết sản phẩm của danh sách đơn hàng chỉ bằng 1 câu truy vấn batch IN (...),
     * loại bỏ hoàn toàn bài toán N+1 query.
     */
    private void attachOrderItems(Connection conn, List<Order> orders) throws SQLException {
        if (orders == null || orders.isEmpty()) {
            return;
        }
        Map<Integer, Order> orderMap = new LinkedHashMap<>();
        StringBuilder placeholders = new StringBuilder();
        for (int i = 0; i < orders.size(); i++) {
            Order o = orders.get(i);
            o.setItems(new ArrayList<>());
            orderMap.put(o.getId(), o);
            if (i > 0) {
                placeholders.append(',');
            }
            placeholders.append('?');
        }

        String sql = "SELECT oi.id, oi.order_id, oi.variant_id, p.name AS product_name, "
                   + "pv.color, pv.size, oi.quantity, oi.unit_price "
                   + "FROM order_items oi "
                   + "JOIN product_variants pv ON oi.variant_id = pv.id "
                   + "JOIN products p ON pv.product_id = p.id "
                   + "WHERE oi.order_id IN (" + placeholders + ") "
                   + "ORDER BY oi.id ASC";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            int idx = 1;
            for (Order o : orders) {
                ps.setInt(idx++, o.getId());
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = mapOrderItem(rs);
                    Order parent = orderMap.get(item.getOrderId());
                    if (parent != null) {
                        parent.getItems().add(item);
                    }
                }
            }
        }
    }

    /**
     * Cập nhật trạng thái đơn hàng an toàn trong Transaction:
     * - Nếu chuyển sang CANCELLED: hoàn lại tồn kho cho từng biến thể.
     * - Nếu khôi phục từ CANCELLED sang trạng thái khác: kiểm tra và trừ lại tồn kho.
     */
    public boolean updateStatus(int orderId, String newStatus) {
        String lockOrderSql = "SELECT status FROM orders WHERE id = ? FOR UPDATE";
        String restoreStockSql = "UPDATE product_variants pv "
                               + "JOIN order_items oi ON oi.variant_id = pv.id "
                               + "SET pv.stock_quantity = pv.stock_quantity + oi.quantity "
                               + "WHERE oi.order_id = ?";
        String lockItemsSql = "SELECT oi.variant_id, oi.quantity, pv.stock_quantity "
                            + "FROM order_items oi "
                            + "JOIN product_variants pv ON oi.variant_id = pv.id "
                            + "WHERE oi.order_id = ? FOR UPDATE";
        String deductStockSql = "UPDATE product_variants SET stock_quantity = stock_quantity - ? WHERE id = ?";
        String updateOrderSql = "UPDATE orders SET status = ? WHERE id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                String oldStatus;
                try (PreparedStatement psLock = conn.prepareStatement(lockOrderSql)) {
                    psLock.setInt(1, orderId);
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return false;
                        }
                        oldStatus = rs.getString("status");
                    }
                }

                if (newStatus.equals(oldStatus)) {
                    conn.commit();
                    return true;
                }

                boolean wasCancelled = "CANCELLED".equals(oldStatus);
                boolean willCancel = "CANCELLED".equals(newStatus);

                if (!wasCancelled && willCancel) {
                    try (PreparedStatement psRestore = conn.prepareStatement(restoreStockSql)) {
                        psRestore.setInt(1, orderId);
                        psRestore.executeUpdate();
                    }
                } else if (wasCancelled && !willCancel) {
                    List<int[]> deductions = new ArrayList<>();
                    try (PreparedStatement psItems = conn.prepareStatement(lockItemsSql)) {
                        psItems.setInt(1, orderId);
                        try (ResultSet rs = psItems.executeQuery()) {
                            while (rs.next()) {
                                int variantId = rs.getInt("variant_id");
                                int qty = rs.getInt("quantity");
                                int stock = rs.getInt("stock_quantity");
                                if (stock < qty) {
                                    conn.rollback();
                                    return false;
                                }
                                deductions.add(new int[]{variantId, qty});
                            }
                        }
                    }
                    try (PreparedStatement psDeduct = conn.prepareStatement(deductStockSql)) {
                        for (int[] d : deductions) {
                            psDeduct.setInt(1, d[1]);
                            psDeduct.setInt(2, d[0]);
                            psDeduct.addBatch();
                        }
                        psDeduct.executeBatch();
                    }
                }

                boolean updated;
                try (PreparedStatement psUpdate = conn.prepareStatement(updateOrderSql)) {
                    psUpdate.setString(1, newStatus);
                    psUpdate.setInt(2, orderId);
                    updated = psUpdate.executeUpdate() > 0;
                }
                conn.commit();
                return updated;
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Khách hàng tự hủy đơn khi đơn vẫn ở trạng thái PENDING và hoàn lại tồn kho trong cùng Transaction.
     */
    public boolean cancelOrderByCustomer(int orderId, int userId) {
        String lockOrderSql = "SELECT status FROM orders WHERE id = ? AND user_id = ? FOR UPDATE";
        String restoreStockSql = "UPDATE product_variants pv "
                               + "JOIN order_items oi ON oi.variant_id = pv.id "
                               + "SET pv.stock_quantity = pv.stock_quantity + oi.quantity "
                               + "WHERE oi.order_id = ?";
        String cancelOrderSql = "UPDATE orders SET status = 'CANCELLED' WHERE id = ? AND user_id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement psLock = conn.prepareStatement(lockOrderSql)) {
                    psLock.setInt(1, orderId);
                    psLock.setInt(2, userId);
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next() || !"PENDING".equals(rs.getString("status"))) {
                            conn.rollback();
                            return false;
                        }
                    }
                }
                try (PreparedStatement psRestore = conn.prepareStatement(restoreStockSql)) {
                    psRestore.setInt(1, orderId);
                    psRestore.executeUpdate();
                }
                boolean updated;
                try (PreparedStatement psCancel = conn.prepareStatement(cancelOrderSql)) {
                    psCancel.setInt(1, orderId);
                    psCancel.setInt(2, userId);
                    updated = psCancel.executeUpdate() > 0;
                }
                conn.commit();
                return updated;
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int countOrders() {
        String sql = "SELECT COUNT(*) FROM orders";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public long sumCompletedRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status <> 'CANCELLED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getLong(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setUserId(rs.getInt("user_id"));
        o.setCustomerEmail(rs.getString("customer_email"));
        o.setReceiverName(rs.getString("receiver_name"));
        o.setPhone(rs.getString("phone"));
        o.setShippingAddress(rs.getString("shipping_address"));
        o.setNote(rs.getString("note"));
        o.setTotalAmount(rs.getLong("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setCreatedAt(rs.getTimestamp("created_at"));
        return o;
    }

    private OrderItem mapOrderItem(ResultSet rs) throws SQLException {
        OrderItem item = new OrderItem();
        item.setId(rs.getInt("id"));
        item.setOrderId(rs.getInt("order_id"));
        item.setVariantId(rs.getInt("variant_id"));
        item.setProductName(rs.getString("product_name"));
        item.setColor(rs.getString("color"));
        item.setSize(rs.getString("size"));
        item.setQuantity(rs.getInt("quantity"));
        item.setUnitPrice(rs.getLong("unit_price"));
        return item;
    }
}
