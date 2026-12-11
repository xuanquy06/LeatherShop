<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.bean.CartItem" %>
<%@ page import="model.bean.User" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Thanh toán đơn hàng | LEATHER SHOP");
    String ctx = request.getContextPath();
    User user = (User) session.getAttribute("USER");
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");
    String error = (String) request.getAttribute("ERROR");
    String receiverName = (String) request.getAttribute("RECEIVER_NAME");
    String phone = (String) request.getAttribute("PHONE");
    String shippingAddress = (String) request.getAttribute("SHIPPING_ADDRESS");
    String note = (String) request.getAttribute("NOTE");

    if (receiverName == null && user != null) receiverName = user.getFullName();
    if (phone == null && user != null) phone = user.getPhone();
    if (shippingAddress == null && user != null) shippingAddress = user.getAddress();
    long total = 0;
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="checkout-steps">
    <span class="step-item done">✓ 1. Giỏ hàng</span>
    <span class="step-line"></span>
    <span class="step-item active">2. Thông tin giao hàng</span>
    <span class="step-line"></span>
    <span class="step-item">3. Hoàn tất đơn hàng</span>
</div>

<div class="section-header">
    <div>
        <span class="section-eyebrow">Thanh Toán Khi Nhận Hàng (COD)</span>
        <h2>Xác Nhận Đặt Hàng</h2>
    </div>
    <a href="<%= ctx %>/cart" class="section-link">← Quay lại giỏ hàng</a>
</div>

<% if (error != null) { %>
    <div class="alert alert-error">
        <span><%= HtmlUtil.escape(error) %></span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
    </div>
<% } %>

<div class="checkout-grid">
    <form class="card form-stack" action="<%= ctx %>/checkout" method="post">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy);">Thông Tin Người Nhận</h3>
        <div class="form-group">
            <label for="receiverName">Họ và tên người nhận *</label>
            <input type="text" id="receiverName" name="receiverName" required value="<%= HtmlUtil.escape(receiverName) %>">
        </div>
        <div class="form-group">
            <label for="phone">Số điện thoại liên hệ *</label>
            <input type="text" id="phone" name="phone" required value="<%= HtmlUtil.escape(phone) %>">
        </div>
        <div class="form-group">
            <label for="shippingAddress">Địa chỉ giao hàng chi tiết *</label>
            <textarea id="shippingAddress" name="shippingAddress" rows="3" required><%= HtmlUtil.escape(shippingAddress) %></textarea>
        </div>
        <div class="form-group">
            <label for="note">Ghi chú cho đơn vị vận chuyển (tùy chọn)</label>
            <input type="text" id="note" name="note" value="<%= HtmlUtil.escape(note) %>" placeholder="Ví dụ: Giao giờ hành chính, gọi trước khi giao">
        </div>
        <div style="background: var(--th-gray-50); border: 1px solid var(--border); border-left: 3px solid var(--th-navy); padding: 12px 14px; font-size: 0.86rem;">
            <strong>Phương thức thanh toán:</strong> Thanh toán tiền mặt khi nhận hàng (COD) - được kiểm tra hàng trước khi trả tiền.
        </div>
        <button type="submit" class="btn btn-primary btn-lg">Hoàn tất đặt hàng</button>
    </form>

    <aside class="card summary-sticky">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 14px;">Chi Tiết Đơn Hàng</h3>
        <% if (cart != null) {
               for (CartItem item : cart.values()) {
                   total += item.getSubtotal(); %>
            <div style="display: flex; justify-content: space-between; align-items: center; padding: 11px 0; border-bottom: 1px solid var(--border); gap: 12px;">
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="<%= ctx %>/<%= HtmlUtil.escape(item.getImageUrl()) %>" alt="" style="width: 52px; height: 40px; object-fit: cover; border: 1px solid var(--border);">
                    <div>
                        <strong style="font-size: 0.92rem;"><%= HtmlUtil.escape(item.getProductName()) %></strong><br>
                        <small style="color: var(--muted);">
                            <%= HtmlUtil.escape(item.getColor()) %> · Size <%= HtmlUtil.escape(item.getSize()) %> × <%= item.getQuantity() %>
                        </small>
                    </div>
                </div>
                <span style="font-weight: 700; white-space: nowrap;"><%= HtmlUtil.formatVnd(item.getSubtotal()) %></span>
            </div>
        <%     }
           } %>
        <div style="display: grid; gap: 10px; padding: 14px 0; border-bottom: 1px solid var(--border); font-size: 0.92rem;">
            <div style="display: flex; justify-content: space-between;">
                <span style="color: var(--ink-muted);">Tạm tính:</span>
                <strong><%= HtmlUtil.formatVnd(total) %></strong>
            </div>
            <div style="display: flex; justify-content: space-between;">
                <span style="color: var(--ink-muted);">Phí vận chuyển:</span>
                <strong style="color: var(--success);">Thanh toán khi giao (COD)</strong>
            </div>
        </div>
        <div style="display: flex; justify-content: space-between; margin-top: 16px; font-size: 1.15rem;">
            <strong>Tổng thanh toán:</strong>
            <strong class="price" style="font-size: 1.3rem;"><%= HtmlUtil.formatVnd(total) %></strong>
        </div>
    </aside>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
