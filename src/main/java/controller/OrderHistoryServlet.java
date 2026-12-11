package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.User;
import model.bo.OrderBO;

@WebServlet("/orders")
public class OrderHistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final OrderBO orderBO = new OrderBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("USER") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=orders");
            return;
        }

        request.setAttribute("ORDERS", orderBO.getUserOrders(user.getId()));
        request.getRequestDispatcher("/WEB-INF/views/client/orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("USER") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=orders");
            return;
        }

        if ("cancel".equals(request.getParameter("action"))) {
            int orderId = parseInt(request.getParameter("orderId"), -1);
            boolean ok = orderBO.cancelCustomerOrder(orderId, user.getId());
            session.setAttribute("ORDER_MSG", ok
                    ? "Đã hủy đơn hàng #" + orderId + " thành công."
                    : "Chỉ có thể hủy đơn hàng đang ở trạng thái Chờ xác nhận.");
            session.setAttribute("ORDER_MSG_TYPE", ok ? "success" : "error");
        }

        response.sendRedirect(request.getContextPath() + "/orders");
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
