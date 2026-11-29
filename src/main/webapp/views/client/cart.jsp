<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.bean.CartItem" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Giỏ hàng - Atelier Da");
    String ctx = request.getContextPath();
    String cartMsg = (String) session.getAttribute("CART_MSG");
    if (cartMsg != null) {
        session.removeAttribute("CART_MSG");
    }
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");
    long total = 0;
%>
<jsp:include page="/views/common/header.jsp" />

<div class="checkout-steps">
    <span class="step-item active">1. Giỏ hàng</span>
    <span class="step-line"></span>
    <span class="step-item">2. Thông tin giao hàng</span>
    <span class="step-line"></span>
    <span class="step-item">3. Hoàn tất đơn hàng</span>
</div>

<div class="section-header">
    <div>
        <span class="section-eyebrow">Kiểm Tra Đơn Hàng</span>
        <h2>Giỏ Hàng Của Bạn</h2>
    </div>
    <a href="<%= ctx %>/products" class="section-link">← Tiếp tục chọn đồ da</a>
</div>

<% if (cartMsg != null) { %>
    <div class="alert alert-success">
        <span><%= HtmlUtil.escape(cartMsg) %></span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
    </div>
<% } %>

<% if (cart == null || cart.isEmpty()) { %>
    <div class="card" style="text-align: center; padding: 54px 24px;">
        <h3 style="font-family: var(--font-serif); margin-bottom: 8px;">Giỏ hàng của bạn đang trống</h3>
        <p style="margin-bottom: 20px; color: var(--muted);">Khám phá các mẫu giày da, cặp công sở và ví khâu tay của Atelier Da ngay hôm nay.</p>
        <a href="<%= ctx %>/products" class="btn btn-primary btn-lg">Mua sắm ngay</a>
    </div>
<% } else { %>
    <div class="cart-layout">
        <div class="card table-wrap" style="margin-bottom: 0;">
            <table>
                <thead>
                    <tr>
                        <th>Sản phẩm</th>
                        <th>Phân loại</th>
                        <th>Đơn giá</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                    <% for (CartItem item : cart.values()) {
                           total += item.getSubtotal(); %>
                        <tr>
                            <td>
                                <div style="display: flex; align-items: center; gap: 14px;">
                                    <img src="<%= ctx %>/<%= HtmlUtil.escape(item.getImageUrl()) %>" alt=""
                                         style="width: 68px; height: 54px; object-fit: cover; border-radius: 8px; border: 1px solid var(--border); flex-shrink: 0;">
                                    <a href="<%= ctx %>/product?id=<%= item.getProductId() %>" style="font-weight: 700; color: var(--espresso);">
                                        <%= HtmlUtil.escape(item.getProductName()) %>
                                    </a>
                                </div>
                            </td>
                            <td>
                                <span class="spec-chip" style="display: inline-block; margin-bottom: 3px;"><%= HtmlUtil.escape(item.getColor()) %></span><br>
                                <small style="color: var(--muted);">Size: <strong><%= HtmlUtil.escape(item.getSize()) %></strong></small>
                            </td>
                            <td><%= HtmlUtil.formatVnd(item.getUnitPrice()) %></td>
                            <td>
                                <form action="<%= ctx %>/cart" method="post" style="display: flex; gap: 6px; align-items: center;">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="variantId" value="<%= item.getVariantId() %>">
                                    <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="<%= item.getMaxStock() %>" style="width: 70px;">
                                    <button type="submit" class="btn btn-outline btn-sm">Lưu</button>
                                </form>
                            </td>
                            <td class="price"><%= HtmlUtil.formatVnd(item.getSubtotal()) %></td>
                            <td>
                                <form action="<%= ctx %>/cart" method="post">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="variantId" value="<%= item.getVariantId() %>">
                                    <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            <div style="margin-top: 16px;">
                <form action="<%= ctx %>/cart" method="post">
                    <input type="hidden" name="action" value="clear">
                    <button type="submit" class="btn btn-outline btn-sm">Làm trống giỏ hàng</button>
                </form>
            </div>
        </div>

        <aside class="card summary-sticky">
            <h3 style="font-family: var(--font-serif); font-size: 1.3rem; margin-bottom: 16px;">Tóm Tắt Thanh Toán</h3>
            <div style="display: grid; gap: 10px; padding-bottom: 14px; border-bottom: 1px solid var(--border); font-size: 0.93rem;">
                <div style="display: flex; justify-content: space-between;">
                    <span style="color: var(--muted);">Tạm tính:</span>
                    <strong><%= HtmlUtil.formatVnd(total) %></strong>
                </div>
                <div style="display: flex; justify-content: space-between;">
                    <span style="color: var(--muted);">Phí vận chuyển:</span>
                    <strong style="color: var(--success);"><%= total >= 1000000 ? "Miễn phí" : "Thanh toán COD" %></strong>
                </div>
            </div>
            <div style="display: flex; justify-content: space-between; align-items: center; margin: 16px 0 20px;">
                <span style="font-weight: 700;">Tổng cộng:</span>
                <strong class="price" style="font-size: 1.35rem;"><%= HtmlUtil.formatVnd(total) %></strong>
            </div>
            <a href="<%= ctx %>/checkout" class="btn btn-primary btn-lg" style="width: 100%;">Tiến hành đặt hàng →</a>
            <p style="margin-top: 12px; font-size: 0.82rem; color: var(--muted); text-align: center;">
                Hỗ trợ kiểm tra hàng trước khi thanh toán COD.
            </p>
        </aside>
    </div>
<% } %>

<jsp:include page="/views/common/footer.jsp" />
