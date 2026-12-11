package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.StatsBO;

@WebServlet("/admin/stats")
public class AdminStatsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final StatsBO statsBO = new StatsBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fromDate = statsBO.normalizeDate(request.getParameter("fromDate"));
        String toDate = statsBO.normalizeDate(request.getParameter("toDate"));

        request.setAttribute("FROM_DATE", fromDate != null ? fromDate : "");
        request.setAttribute("TO_DATE", toDate != null ? toDate : "");
        request.setAttribute("SUMMARY", statsBO.getSummary(fromDate, toDate));
        request.setAttribute("STATUS_STATS", statsBO.getOrdersByStatus(fromDate, toDate));
        request.setAttribute("CATEGORY_STATS", statsBO.getRevenueByCategory(fromDate, toDate));
        request.setAttribute("TOP_PRODUCTS", statsBO.getTopSellingProducts(fromDate, toDate, 5));
        request.setAttribute("DAILY_STATS", statsBO.getRevenueByDate(fromDate, toDate, 14));
        request.setAttribute("LOW_STOCK", statsBO.getLowStockVariants(5));

        request.getRequestDispatcher("/WEB-INF/views/admin/stats.jsp").forward(request, response);
    }
}
