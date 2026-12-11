<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Order" %>
<%@ page import="model.bean.OrderItem" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Đơn hàng của tôi | LEATHER SHOP");
    String ctx = request.getContextPath();
    String placed = request.getParameter("placed");
    @SuppressWarnings("unchecked")
    List<Order> orders = (List<Order>) request.getAttribute("ORDERS");
%>
<jsp:include page="/views/common/header.jsp" />

<% if (placed != null && !placed.isEmpty()) { %>
    <div class="checkout-steps">
        <span class="step-item done">✓ 1. Giỏ hàng</span>
        <span class="step-line"></span>
        <span class="step-item done">✓ 2. Thông tin giao hàng</span>
        <span class="step-line"></span>
        <span class="step-item active">✓ 3. Đặt hàng thành công</span>
    </div>
    <div class="alert alert-success">
        <span>Đặt hàng thành công! Mã đơn hàng của bạn là <strong>#<%= HtmlUtil.escape(placed) %></strong>. Leather Shop sẽ sớm xác nhận và giao hàng.</span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
    </div>
<% } %>

<div class="section-header">
    <div>
        <span class="section-eyebrow">Theo Dõi Trạng Thái</span>
        <h2>Lịch Sử Đơn Hàng</h2>
    </div>
    <a href="<%= ctx %>/products" class="section-link">Tiếp tục mua sắm →</a>
</div>

<% if (orders == null || orders.isEmpty()) { %>
    <div class="card" style="text-align: center; padding: 50px 24px;">
        <h3 style="font-size: 1.15rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--th-navy); margin-bottom: 8px;">Bạn chưa có đơn hàng nào</h3>
        <p style="margin-bottom: 18px; color: var(--muted);">Hãy chọn cho mình một đôi giày da hoặc phụ kiện ưng ý nhé.</p>
        <a href="<%= ctx %>/products" class="btn btn-primary">Khám phá bộ sưu tập</a>
    </div>
<% } else { %>
    <% for (Order o : orders) { %>
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; padding-bottom: 14px; border-bottom: 1px solid var(--border); margin-bottom: 14px;">
                <div>
                    <strong style="font-size: 1.05rem; color: var(--brand-navy);">Đơn hàng #<%= o.getId() %></strong>
                    <span style="color: var(--muted); font-size: 0.85rem; margin-left: 10px;"><%= HtmlUtil.formatDateTime(o.getCreatedAt()) %></span>
                </div>
                <span class="badge <%= HtmlUtil.statusBadgeClass(o.getStatus()) %>">
                    <%= HtmlUtil.statusLabel(o.getStatus()) %>
                </span>
            </div>
            <p style="font-size: 0.9rem; margin-bottom: 14px; color: var(--text-soft);">
                <strong>Người nhận:</strong> <%= HtmlUtil.escape(o.getReceiverName()) %> (<%= HtmlUtil.escape(o.getPhone()) %>) &middot;
                <strong>Địa chỉ:</strong> <%= HtmlUtil.escape(o.getShippingAddress()) %>
                <% if (o.getNote() != null && !o.getNote().isEmpty()) { %>
                    &middot; <strong>Ghi chú:</strong> <%= HtmlUtil.escape(o.getNote()) %>
                <% } %>
            </p>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Sản phẩm</th>
                            <th>Phân loại</th>
                            <th>Số lượng</th>
                            <th>Đơn giá</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (OrderItem item : o.getItems()) { %>
                            <tr>
                                <td><strong><%= HtmlUtil.escape(item.getProductName()) %></strong></td>
                                <td><%= HtmlUtil.escape(item.getColor()) %> / Size <%= HtmlUtil.escape(item.getSize()) %></td>
                                <td><%= item.getQuantity() %></td>
                                <td><%= HtmlUtil.formatVnd(item.getUnitPrice()) %></td>
                                <td style="font-weight: 600;"><%= HtmlUtil.formatVnd(item.getSubtotal()) %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <div style="text-align: right; margin-top: 14px; font-size: 1.08rem;">
                Tổng thanh toán: <strong class="price"><%= HtmlUtil.formatVnd(o.getTotalAmount()) %></strong>
            </div>
        </div>
    <% } %>
<% } %>

<jsp:include page="/views/common/footer.jsp" />
