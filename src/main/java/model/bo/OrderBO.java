package model.bo;

import java.sql.SQLException;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import model.bean.CartItem;
import model.bean.Order;
import model.bean.User;
import model.dao.OrderDAO;

public class OrderBO {
    private static final Set<String> VALID_STATUSES = new HashSet<>(
            Arrays.asList("PENDING", "CONFIRMED", "SHIPPING", "COMPLETED", "CANCELLED"));

    private final OrderDAO orderDAO = new OrderDAO();

    /**
     * Đặt hàng mới. Nếu thành công trả về orderId (> 0), ngược lại ném IllegalArgumentException.
     */
    public int placeOrder(User user, String receiverName, String phone, String shippingAddress,
                          String note, Collection<CartItem> cartItems) {
        if (user == null) {
            throw new IllegalArgumentException("Vui lòng đăng nhập để đặt hàng.");
        }
        if (cartItems == null || cartItems.isEmpty()) {
            throw new IllegalArgumentException("Giỏ hàng của bạn đang trống.");
        }
        if (receiverName == null || receiverName.trim().isEmpty()) {
            throw new IllegalArgumentException("Vui lòng nhập tên người nhận.");
        }
        if (phone == null || phone.trim().length() < 8) {
            throw new IllegalArgumentException("Vui lòng nhập số điện thoại hợp lệ.");
        }
        if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
            throw new IllegalArgumentException("Vui lòng nhập địa chỉ giao hàng.");
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setReceiverName(receiverName.trim());
        order.setPhone(phone.trim());
        order.setShippingAddress(shippingAddress.trim());
        order.setNote(note != null ? note.trim() : "");

        try {
            return orderDAO.createOrder(order, cartItems);
        } catch (SQLException e) {
            throw new IllegalArgumentException(e.getMessage(), e);
        }
    }

    public List<Order> getUserOrders(int userId) {
        return orderDAO.findByUserId(userId);
    }

    public List<Order> getAllOrders() {
        return orderDAO.findAll();
    }

    public List<Order> getRecentOrders(int limit) {
        return orderDAO.findRecent(limit);
    }

    public boolean updateOrderStatus(int orderId, String status) {
        if (!VALID_STATUSES.contains(status)) {
            return false;
        }
        return orderDAO.updateStatus(orderId, status);
    }

    public boolean cancelCustomerOrder(int orderId, int userId) {
        if (orderId <= 0 || userId <= 0) {
            return false;
        }
        return orderDAO.cancelOrderByCustomer(orderId, userId);
    }

    public int countOrders() {
        return orderDAO.countOrders();
    }

    public long getTotalRevenue() {
        return orderDAO.sumCompletedRevenue();
    }
}
