package controller;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.CartItem;
import model.bo.ProductBO;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductBO productBO = new ProductBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/client/cart.jsp").forward(request, response);
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");
        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("CART", cart);
        }

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            int variantId = parseInt(request.getParameter("variantId"), -1);
            int quantity = Math.max(1, parseInt(request.getParameter("quantity"), 1));
            CartItem fresh = productBO.buildCartItem(variantId, quantity);
            if (fresh == null) {
                session.setAttribute("CART_MSG", "Biến thể bạn chọn hiện đã hết hàng.");
            } else if (cart.containsKey(variantId)) {
                CartItem existing = cart.get(variantId);
                int mergedQty = Math.min(fresh.getMaxStock(), existing.getQuantity() + quantity);
                existing.setQuantity(mergedQty);
                existing.setMaxStock(fresh.getMaxStock());
                existing.setUnitPrice(fresh.getUnitPrice());
                session.setAttribute("CART_MSG", "Đã cập nhật số lượng \"" + existing.getProductName() + "\" trong giỏ hàng.");
            } else {
                cart.put(variantId, fresh);
                session.setAttribute("CART_MSG", "Đã thêm \"" + fresh.getProductName() + "\" vào giỏ hàng.");
            }
        } else if ("update".equals(action)) {
            int variantId = parseInt(request.getParameter("variantId"), -1);
            int quantity = parseInt(request.getParameter("quantity"), 1);
            if (cart.containsKey(variantId)) {
                if (quantity <= 0) {
                    cart.remove(variantId);
                    session.setAttribute("CART_MSG", "Đã xóa sản phẩm khỏi giỏ hàng.");
                } else {
                    CartItem latest = productBO.buildCartItem(variantId, quantity);
                    if (latest != null) {
                        cart.put(variantId, latest);
                        session.setAttribute("CART_MSG", "Đã cập nhật giỏ hàng.");
                    } else {
                        cart.remove(variantId);
                    }
                }
            }
        } else if ("remove".equals(action)) {
            int variantId = parseInt(request.getParameter("variantId"), -1);
            cart.remove(variantId);
            session.setAttribute("CART_MSG", "Đã xóa sản phẩm khỏi giỏ hàng.");
        } else if ("clear".equals(action)) {
            cart.clear();
            session.setAttribute("CART_MSG", "Đã làm trống giỏ hàng.");
        }

        response.sendRedirect(request.getContextPath() + "/cart");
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
