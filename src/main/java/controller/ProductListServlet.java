package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.CategoryBO;
import model.bo.ProductBO;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CategoryBO categoryBO = new CategoryBO();
    private final ProductBO productBO = new ProductBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer categoryId = parseIntOrNull(request.getParameter("category"));
        String keyword = request.getParameter("q");
        String material = request.getParameter("material");
        String sort = request.getParameter("sort");
        if (sort == null || sort.isEmpty()) {
            sort = "newest";
        }

        request.setAttribute("CATEGORIES", categoryBO.getAllCategories());
        request.setAttribute("MATERIALS", productBO.getMaterials());
        request.setAttribute("PRODUCTS", productBO.getProducts(categoryId, keyword, material, sort, true));
        request.setAttribute("SELECTED_CATEGORY", categoryId);
        request.setAttribute("KEYWORD", keyword != null ? keyword.trim() : "");
        request.setAttribute("SELECTED_MATERIAL", material != null ? material.trim() : "");
        request.setAttribute("SORT", sort);

        request.getRequestDispatcher("/WEB-INF/views/client/products.jsp").forward(request, response);
    }

    private Integer parseIntOrNull(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
