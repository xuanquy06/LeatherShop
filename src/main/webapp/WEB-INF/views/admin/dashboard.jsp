<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Order" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Quản trị hệ thống | LEATHER SHOP");
    String ctx = request.getContextPath();
    Integer productCount = (Integer) request.getAttribute("PRODUCT_COUNT");
    Integer orderCount = (Integer) request.getAttribute("ORDER_COUNT");
    Long totalRevenue = (Long) request.getAttribute("TOTAL_REVENUE");
    @SuppressWarnings("unchecked")
    List<Order> recentOrders = (List<Order>) request.getAttribute("RECENT_ORDERS");
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="admin-hero">
    <div>
        <h2>Bảng Điều Khiển Quản Trị</h2>
        <p>Theo dõi tình hình kinh doanh, sản phẩm tồn kho và xử lý đơn hàng của Leather Shop</p>
    </div>
    <a href="<%= ctx %>/admin/stats" class="btn btn-gold btn-sm">Xem báo cáo thống kê →</a>
</div>

<div class="admin-nav">
    <a href="<%= ctx %>/admin" class="admin-tab active">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
        Tổng quan
    </a>
    <a href="<%= ctx %>/admin/products" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        Sản phẩm &amp; Kho
    </a>
    <a href="<%= ctx %>/admin/orders" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
        Đơn hàng
    </a>
    <a href="<%= ctx %>/admin/stats" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
        Thống kê
    </a>
</div>

<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        </div>
        <div>
            <div class="stat-label">Sản phẩm đang kinh doanh</div>
            <div class="stat-value"><%= productCount != null ? productCount : 0 %></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/></svg>
        </div>
        <div>
            <div class="stat-label">Tổng số đơn hàng</div>
            <div class="stat-value"><%= orderCount != null ? orderCount : 0 %></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
        </div>
        <div>
            <div class="stat-label">Doanh thu ước tính (trừ đơn hủy)</div>
            <div class="stat-value" style="color: var(--th-red);"><%= HtmlUtil.formatVnd(totalRevenue != null ? totalRevenue : 0L) %></div>
        </div>
    </div>
</div>

<div class="card table-wrap">
    <div class="section-header" style="margin-bottom: 14px;">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy);">Đơn Hàng Gần Nhất</h3>
        <a href="<%= ctx %>/admin/orders" class="section-link">Quản lý tất cả đơn hàng →</a>
    </div>
    <table>
        <thead>
            <tr>
                <th>Mã ĐH</th>
                <th>Ngày đặt</th>
                <th>Người nhận</th>
                <th>Số điện thoại</th>
                <th>Tổng tiền</th>
                <th>Trạng thái</th>
            </tr>
        </thead>
        <tbody>
            <% if (recentOrders == null || recentOrders.isEmpty()) { %>
                <tr><td colspan="6" style="text-align: center; color: var(--muted); padding: 28px;">Chưa có đơn hàng nào.</td></tr>
            <% } else {
                   for (Order o : recentOrders) { %>
                <tr>
                    <td><strong>#<%= o.getId() %></strong></td>
                    <td><small style="color: var(--muted);"><%= HtmlUtil.formatDateTime(o.getCreatedAt()) %></small></td>
                    <td><%= HtmlUtil.escape(o.getReceiverName()) %></td>
                    <td><%= HtmlUtil.escape(o.getPhone()) %></td>
                    <td class="price" style="font-size: 0.98rem;"><%= HtmlUtil.formatVnd(o.getTotalAmount()) %></td>
                    <td><span class="badge <%= HtmlUtil.statusBadgeClass(o.getStatus()) %>"><%= HtmlUtil.statusLabel(o.getStatus()) %></span></td>
                </tr>
            <%     }
               } %>
        </tbody>
    </table>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
