package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.Product;
import model.bo.CategoryBO;
import model.bo.ProductBO;

@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductBO productBO = new ProductBO();
    private final CategoryBO categoryBO = new CategoryBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = parseId(request.getParameter("id"));
        Product product = (id > 0) ? productBO.getProductDetail(id) : null;

        if (product == null || !product.isStatus()) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        request.setAttribute("PRODUCT", product);
        request.setAttribute("CATEGORIES", categoryBO.getAllCategories());
        request.getRequestDispatcher("/views/client/product-detail.jsp").forward(request, response);
    }

    private int parseId(String raw) {
        if (raw == null) {
            return -1;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return -1;
        }
    }
}
