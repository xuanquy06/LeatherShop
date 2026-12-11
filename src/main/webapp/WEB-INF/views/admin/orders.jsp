<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Order" %>
<%@ page import="model.bean.OrderItem" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Quản lý đơn hàng | LEATHER SHOP");
    String ctx = request.getContextPath();
    String msg = (String) session.getAttribute("ADMIN_MSG");
    String msgType = (String) session.getAttribute("ADMIN_MSG_TYPE");
    if (msg != null) {
        session.removeAttribute("ADMIN_MSG");
        session.removeAttribute("ADMIN_MSG_TYPE");
    }
    @SuppressWarnings("unchecked")
    List<Order> orders = (List<Order>) request.getAttribute("ORDERS");
    String[] statuses = {"PENDING", "CONFIRMED", "SHIPPING", "COMPLETED", "CANCELLED"};
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="admin-hero">
    <div>
        <h2>Quản Lý Đơn Hàng</h2>
        <p>Xem chi tiết sản phẩm trong từng đơn và cập nhật tiến độ giao hàng</p>
    </div>
    <span class="badge badge-pending" style="font-size: 0.85rem; padding: 6px 14px;">
        Tổng: <%= orders != null ? orders.size() : 0 %> đơn hàng
    </span>
</div>

<div class="admin-nav">
    <a href="<%= ctx %>/admin" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
        Tổng quan
    </a>
    <a href="<%= ctx %>/admin/products" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        Sản phẩm &amp; Kho
    </a>
    <a href="<%= ctx %>/admin/orders" class="admin-tab active">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
        Đơn hàng
    </a>
    <a href="<%= ctx %>/admin/stats" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
        Thống kê
    </a>
</div>

<% if (msg != null && !msg.isEmpty()) { %>
    <div class="alert <%= "error".equals(msgType) ? "alert-error" : "alert-success" %>">
        <span><%= HtmlUtil.escape(msg) %></span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
    </div>
<% } %>

<% if (orders == null || orders.isEmpty()) { %>
    <div class="card" style="text-align: center; padding: 48px 24px;">Chưa có đơn hàng nào trong hệ thống.</div>
<% } else { %>
    <div class="card table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Đơn hàng</th>
                    <th>Khách hàng &amp; Địa chỉ</th>
                    <th>Chi tiết sản phẩm</th>
                    <th>Tổng tiền</th>
                    <th>Trạng thái &amp; Cập nhật</th>
                </tr>
            </thead>
            <tbody>
                <% for (Order o : orders) { %>
                    <tr>
                        <td>
                            <strong>#<%= o.getId() %></strong><br>
                            <small style="color: var(--muted);"><%= HtmlUtil.formatDateTime(o.getCreatedAt()) %></small>
                        </td>
                        <td>
                            <strong><%= HtmlUtil.escape(o.getReceiverName()) %></strong><br>
                            <small><%= HtmlUtil.escape(o.getPhone()) %> · <%= HtmlUtil.escape(o.getCustomerEmail()) %></small><br>
                            <small style="color: var(--muted);"><%= HtmlUtil.escape(o.getShippingAddress()) %></small>
                            <% if (o.getNote() != null && !o.getNote().isEmpty()) { %>
                                <br><small style="color: var(--xmas-leather);"><strong>Ghi chú:</strong> <%= HtmlUtil.escape(o.getNote()) %></small>
                            <% } %>
                        </td>
                        <td>
                            <% for (OrderItem it : o.getItems()) { %>
                                <div style="font-size: 0.86rem; margin-bottom: 4px;">
                                    • <strong><%= HtmlUtil.escape(it.getProductName()) %></strong>
                                    (<%= HtmlUtil.escape(it.getColor()) %> / <%= HtmlUtil.escape(it.getSize()) %>)
                                    × <strong><%= it.getQuantity() %></strong>
                                </div>
                            <% } %>
                        </td>
                        <td class="price" style="font-size: 0.98rem; white-space: nowrap;"><%= HtmlUtil.formatVnd(o.getTotalAmount()) %></td>
                        <td>
                            <div style="margin-bottom: 8px;">
                                <span class="badge <%= HtmlUtil.statusBadgeClass(o.getStatus()) %>">
                                    <%= HtmlUtil.statusLabel(o.getStatus()) %>
                                </span>
                            </div>
                            <form action="<%= ctx %>/admin/orders" method="post" style="display: flex; gap: 6px; align-items: center;">
                                <input type="hidden" name="orderId" value="<%= o.getId() %>">
                                <select name="status" style="width: auto; padding: 6px 10px; font-size: 0.84rem;">
                                    <% for (String st : statuses) { %>
                                        <option value="<%= st %>" <%= st.equals(o.getStatus()) ? "selected" : "" %>>
                                            <%= HtmlUtil.statusLabel(st) %>
                                        </option>
                                    <% } %>
                                </select>
                                <button type="submit" class="btn btn-primary btn-sm">Lưu</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
<% } %>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
