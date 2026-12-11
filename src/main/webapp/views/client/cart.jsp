<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.bean.CartItem" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Giỏ hàng | LEATHER SHOP");
    String ctx = request.getContextPath();
    String cartMsg = (String) session.getAttribute("CART_MSG");
    if (cartMsg != null) {
        session.removeAttribute("CART_MSG");
    }
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");
    long total = 0;
    if (cart != null) {
        for (CartItem ci : cart.values()) {
            total += ci.getSubtotal();
        }
    }
    long freeShipThreshold = 1000000L;
    long remainingForFreeShip = Math.max(0L, freeShipThreshold - total);
    int shipPct = (int) Math.min(100L, Math.round((total * 100.0) / freeShipThreshold));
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
    <a href="<%= ctx %>/products" class="section-link">&larr; Tiếp tục chọn đồ da</a>
</div>

<% if (cartMsg != null) { %>
    <div class="alert alert-success">
        <span><%= HtmlUtil.escape(cartMsg) %></span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)" aria-label="Đóng thông báo">&times;</button>
    </div>
<% } %>

<% if (cart == null || cart.isEmpty()) { %>
    <div class="card" style="text-align: center; padding: 56px 24px;">
        <h3 style="font-size: 1.15rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--brand-navy); margin-bottom: 8px;">Giỏ hàng của bạn đang trống</h3>
        <p style="margin-bottom: 22px; color: var(--ink-muted);">Khám phá các mẫu giày da, cặp công sở và ví khâu tay của Leather Shop ngay hôm nay.</p>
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
                    <% for (CartItem item : cart.values()) { %>
                        <tr>
                            <td>
                                <div style="display: flex; align-items: center; gap: 14px;">
                                    <img src="<%= ctx %>/<%= HtmlUtil.escape(item.getImageUrl()) %>" alt="<%= HtmlUtil.escape(item.getProductName()) %>"
                                         style="width: 72px; height: 54px; object-fit: cover; border: 1px solid var(--border); flex-shrink: 0;">
                                    <div>
                                        <a href="<%= ctx %>/product?id=<%= item.getProductId() %>" style="font-weight: 700; color: var(--brand-navy);">
                                            <%= HtmlUtil.escape(item.getProductName()) %>
                                        </a>
                                        <div style="font-size: 0.74rem; color: var(--ink-muted); margin-top: 2px;">Kho còn: <%= item.getMaxStock() %></div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="spec-chip" style="display: inline-block; margin-bottom: 4px;"><%= HtmlUtil.escape(item.getColor()) %></span><br>
                                <small style="color: var(--ink-muted);">Size: <strong><%= HtmlUtil.escape(item.getSize()) %></strong></small>
                            </td>
                            <td><%= HtmlUtil.formatVnd(item.getUnitPrice()) %></td>
                            <td>
                                <form action="<%= ctx %>/cart" method="post" style="display: inline-flex; align-items: center; gap: 6px;">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="variantId" value="<%= item.getVariantId() %>">
                                    <div class="qty-stepper">
                                        <button type="button" class="qty-btn" onclick="stepCartQty(this, -1)" aria-label="Giảm">&minus;</button>
                                        <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="<%= item.getMaxStock() %>" onchange="this.form.submit()">
                                        <button type="button" class="qty-btn" onclick="stepCartQty(this, 1)" aria-label="Tăng">+</button>
                                    </div>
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
            <div style="margin-top: 16px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px;">
                <form action="<%= ctx %>/cart" method="post">
                    <input type="hidden" name="action" value="clear">
                    <button type="submit" class="btn btn-outline btn-sm">Làm trống giỏ hàng</button>
                </form>
                <span style="font-size: 0.8rem; color: var(--ink-muted);">Số lượng tự động cập nhật khi bấm +/-</span>
            </div>
        </div>

        <aside class="card summary-sticky">
            <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--brand-navy); margin-bottom: 16px;">Tóm Tắt Đơn Hàng</h3>

            <div class="shipping-progress-box">
                <% if (remainingForFreeShip == 0) { %>
                    <strong style="color: var(--success);">&#10003; Đơn hàng được Miễn phí giao hàng toàn quốc</strong>
                <% } else { %>
                    <span>Mua thêm <strong><%= HtmlUtil.formatVnd(remainingForFreeShip) %></strong> để được <strong>Miễn phí giao hàng</strong></span>
                <% } %>
                <div class="shipping-track">
                    <div class="shipping-fill <%= remainingForFreeShip == 0 ? "free" : "" %>" style="width: <%= shipPct %>%;"></div>
                </div>
            </div>

            <div style="display: grid; gap: 10px; padding-bottom: 14px; border-bottom: 1px solid var(--border); font-size: 0.92rem;">
                <div style="display: flex; justify-content: space-between;">
                    <span style="color: var(--ink-muted);">Tạm tính:</span>
                    <strong><%= HtmlUtil.formatVnd(total) %></strong>
                </div>
                <div style="display: flex; justify-content: space-between;">
                    <span style="color: var(--ink-muted);">Phí vận chuyển:</span>
                    <strong style="color: var(--success);"><%= remainingForFreeShip == 0 ? "Miễn phí" : "Tính khi giao COD" %></strong>
                </div>
            </div>
            <div style="display: flex; justify-content: space-between; align-items: center; margin: 16px 0 20px;">
                <span style="font-weight: 700; text-transform: uppercase; font-size: 0.84rem; letter-spacing: 0.06em;">Tổng cộng:</span>
                <strong class="price" style="font-size: 1.35rem;"><%= HtmlUtil.formatVnd(total) %></strong>
            </div>
            <a href="<%= ctx %>/checkout" class="btn btn-primary btn-lg" style="width: 100%;">Tiến hành đặt hàng &rarr;</a>
            <p style="margin-top: 12px; font-size: 0.8rem; color: var(--ink-muted); text-align: center;">
                Hỗ trợ mở hộp kiểm tra hàng trước khi thanh toán COD.
            </p>
        </aside>
    </div>
<% } %>

<jsp:include page="/views/common/footer.jsp" />
