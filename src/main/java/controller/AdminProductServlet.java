package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.Product;
import model.bo.CategoryBO;
import model.bo.ProductBO;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductBO productBO = new ProductBO();
    private final CategoryBO categoryBO = new CategoryBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("PRODUCTS", productBO.getProducts(null, null, null, "newest", false));
        request.setAttribute("CATEGORIES", categoryBO.getAllCategories());

        int editId = parseInt(request.getParameter("editId"), -1);
        if (editId > 0) {
            Product editProduct = productBO.getProductDetail(editId);
            request.setAttribute("EDIT_PRODUCT", editProduct);
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/products.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String msg;
        boolean isError = false;
        String extraQuery = "";

        if ("create".equals(action)) {
            int categoryId = parseInt(request.getParameter("categoryId"), 1);
            String name = request.getParameter("name");
            String material = request.getParameter("material");
            String description = request.getParameter("description");
            long price = parseLong(request.getParameter("price"), 0);
            String imageUrl = request.getParameter("imageUrl");
            String color = request.getParameter("color");
            String size = request.getParameter("size");
            int stock = parseInt(request.getParameter("stockQuantity"), 0);

            String err = productBO.createProduct(categoryId, name, material, description, price, imageUrl, color, size, stock);
            isError = (err != null);
            msg = !isError ? "Đã thêm sản phẩm mới thành công." : err;
        } else if ("update".equals(action)) {
            int id = parseInt(request.getParameter("id"), -1);
            int categoryId = parseInt(request.getParameter("categoryId"), 1);
            String name = request.getParameter("name");
            String material = request.getParameter("material");
            String description = request.getParameter("description");
            long price = parseLong(request.getParameter("price"), 0);
            String imageUrl = request.getParameter("imageUrl");

            String err = productBO.updateProduct(id, categoryId, name, material, description, price, imageUrl);
            isError = (err != null);
            msg = !isError ? "Đã cập nhật thông tin sản phẩm #" + id + "." : err;
            extraQuery = "?editId=" + id;
        } else if ("toggle".equals(action)) {
            int id = parseInt(request.getParameter("id"), -1);
            boolean ok = productBO.toggleStatus(id);
            isError = !ok;
            msg = ok ? "Đã đổi trạng thái hiển thị sản phẩm #" + id + "." : "Không thể đổi trạng thái sản phẩm #" + id + ".";
        } else if ("saveVariant".equals(action)) {
            int productId = parseInt(request.getParameter("productId"), -1);
            String color = request.getParameter("color");
            String size = request.getParameter("size");
            int stock = parseInt(request.getParameter("stockQuantity"), 0);
            String err = productBO.saveVariant(productId, color, size, stock);
            isError = (err != null);
            msg = !isError ? "Đã lưu biến thể màu/size thành công." : err;
            extraQuery = "?editId=" + productId;
        } else {
            isError = true;
            msg = "Thao tác không hợp lệ.";
        }

        HttpSession session = request.getSession();
        session.setAttribute("ADMIN_MSG", msg);
        session.setAttribute("ADMIN_MSG_TYPE", isError ? "error" : "success");
        response.sendRedirect(request.getContextPath() + "/admin/products" + extraQuery);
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

    private long parseLong(String raw, long fallback) {
        if (raw == null) {
            return fallback;
        }
        try {
            return Long.parseLong(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }
}
