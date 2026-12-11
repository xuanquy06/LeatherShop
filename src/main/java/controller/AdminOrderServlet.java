package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bo.OrderBO;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final OrderBO orderBO = new OrderBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("ORDERS", orderBO.getAllOrders());
        request.getRequestDispatcher("/WEB-INF/views/admin/orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int orderId = parseInt(request.getParameter("orderId"), -1);
        String status = request.getParameter("status");

        boolean ok = orderBO.updateOrderStatus(orderId, status);
        String msg = ok
                ? "Đã cập nhật trạng thái đơn hàng #" + orderId + "."
                : "Không thể cập nhật trạng thái đơn hàng.";

        HttpSession session = request.getSession();
        session.setAttribute("ADMIN_MSG", msg);
        session.setAttribute("ADMIN_MSG_TYPE", ok ? "success" : "error");
        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }

    private int parseInt(String raw, int fallback) {
        if (raw == null) {
            return fallback;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }
}
