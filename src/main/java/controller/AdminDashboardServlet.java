package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.OrderBO;
import model.bo.ProductBO;

@WebServlet("/admin")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductBO productBO = new ProductBO();
    private final OrderBO orderBO = new OrderBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("PRODUCT_COUNT", productBO.countActiveProducts());
        request.setAttribute("ORDER_COUNT", orderBO.countOrders());
        request.setAttribute("TOTAL_REVENUE", orderBO.getTotalRevenue());
        request.setAttribute("RECENT_ORDERS", orderBO.getRecentOrders(5));
        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}
