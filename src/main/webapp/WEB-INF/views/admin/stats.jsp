<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.StatRow" %>
<%@ page import="model.bean.StatsSummary" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Thống kê doanh thu | LEATHER SHOP");
    String ctx = request.getContextPath();
    String fromDate = (String) request.getAttribute("FROM_DATE");
    String toDate = (String) request.getAttribute("TO_DATE");
    boolean hasDateFilter = (fromDate != null && !fromDate.isEmpty()) || (toDate != null && !toDate.isEmpty());
    StatsSummary summary = (StatsSummary) request.getAttribute("SUMMARY");
    if (summary == null) {
        summary = new StatsSummary();
    }
    @SuppressWarnings("unchecked")
    List<StatRow> statusStats = (List<StatRow>) request.getAttribute("STATUS_STATS");
    @SuppressWarnings("unchecked")
    List<StatRow> categoryStats = (List<StatRow>) request.getAttribute("CATEGORY_STATS");
    @SuppressWarnings("unchecked")
    List<StatRow> topProducts = (List<StatRow>) request.getAttribute("TOP_PRODUCTS");
    @SuppressWarnings("unchecked")
    List<StatRow> dailyStats = (List<StatRow>) request.getAttribute("DAILY_STATS");
    @SuppressWarnings("unchecked")
    List<StatRow> lowStock = (List<StatRow>) request.getAttribute("LOW_STOCK");

    long maxCategoryRev = 1L;
    if (categoryStats != null) {
        for (StatRow r : categoryStats) {
            if (r.getRevenue() > maxCategoryRev) maxCategoryRev = r.getRevenue();
        }
    }
    int maxStatusCount = 1;
    if (statusStats != null) {
        for (StatRow r : statusStats) {
            if (r.getQuantity() > maxStatusCount) maxStatusCount = r.getQuantity();
        }
    }
    long maxDailyRev = 1L;
    if (dailyStats != null) {
        for (StatRow r : dailyStats) {
            if (r.getRevenue() > maxDailyRev) maxDailyRev = r.getRevenue();
        }
    }
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="admin-hero">
    <div>
        <h2>Thống Kê Doanh Thu &amp; Bán Hàng</h2>
        <p>Phân tích doanh thu theo danh mục, hiệu suất bán hàng theo ngày và cảnh báo tồn kho</p>
    </div>
    <a href="<%= ctx %>/admin/orders" class="btn btn-gold btn-sm">Xem danh sách đơn hàng →</a>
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
    <a href="<%= ctx %>/admin/orders" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
        Đơn hàng
    </a>
    <a href="<%= ctx %>/admin/stats" class="admin-tab active">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
        Thống kê
    </a>
</div>

<form class="card" action="<%= ctx %>/admin/stats" method="get" style="display: flex; gap: 14px; align-items: end; flex-wrap: wrap;">
    <div class="form-group" style="min-width: 190px;">
        <label for="fromDate">Từ ngày</label>
        <input type="date" id="fromDate" name="fromDate" value="<%= HtmlUtil.escape(fromDate) %>">
    </div>
    <div class="form-group" style="min-width: 190px;">
        <label for="toDate">Đến ngày</label>
        <input type="date" id="toDate" name="toDate" value="<%= HtmlUtil.escape(toDate) %>">
    </div>
    <div style="display: flex; gap: 8px;">
        <button type="submit" class="btn btn-primary">Xem thống kê</button>
        <a href="<%= ctx %>/admin/stats" class="btn btn-outline">Toàn thời gian</a>
    </div>
</form>

<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
        </div>
        <div>
            <div class="stat-label">Doanh thu ước tính (trừ đơn hủy)</div>
            <div class="stat-value" style="color: var(--th-red);"><%= HtmlUtil.formatVnd(summary.getTotalRevenue()) %></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon" style="color: var(--success);">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
        </div>
        <div>
            <div class="stat-label">Doanh thu đã hoàn tất</div>
            <div class="stat-value" style="color: var(--success);"><%= HtmlUtil.formatVnd(summary.getCompletedRevenue()) %></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
        </div>
        <div>
            <div class="stat-label">Tổng đơn (Hoàn tất: <%= summary.getCompletedOrders() %> · Hủy: <%= summary.getCancelledOrders() %>)</div>
            <div class="stat-value"><%= summary.getTotalOrders() %></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
        </div>
        <div>
            <div class="stat-label">Đã bán / Tổng khách hàng</div>
            <div class="stat-value"><%= summary.getTotalItemsSold() %> sp / <%= summary.getTotalCustomers() %> KH</div>
        </div>
    </div>
</div>

<div class="stats-two-col">
    <div class="card">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 16px;">Doanh Thu Theo Danh Mục</h3>
        <% if (categoryStats == null || categoryStats.isEmpty()) { %>
            <p style="color: var(--muted);">Chưa có dữ liệu danh mục.</p>
        <% } else {
               for (StatRow row : categoryStats) {
                   int pct = (int) Math.round((row.getRevenue() * 100.0) / maxCategoryRev); %>
            <div style="margin-bottom: 15px;">
                <div style="display: flex; justify-content: space-between; font-size: 0.92rem;">
                    <strong><%= HtmlUtil.escape(row.getLabel()) %> (<%= row.getQuantity() %> sp)</strong>
                    <span class="price" style="font-size: 0.95rem;"><%= HtmlUtil.formatVnd(row.getRevenue()) %></span>
                </div>
                <div class="bar-track">
                    <div class="bar-fill" style="width: <%= pct %>%;"></div>
                </div>
            </div>
        <%     }
           } %>
    </div>

    <div class="card">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 16px;">Đơn Hàng Theo Trạng Thái</h3>
        <% if (statusStats == null || statusStats.isEmpty()) { %>
            <p style="color: var(--muted);">Chưa có đơn hàng trong khoảng thời gian đã chọn.</p>
        <% } else {
               for (StatRow row : statusStats) {
                   int pct = (int) Math.round((row.getQuantity() * 100.0) / maxStatusCount); %>
            <div style="margin-bottom: 15px;">
                <div style="display: flex; justify-content: space-between; align-items: center; gap: 8px;">
                    <div>
                        <span class="badge <%= HtmlUtil.statusBadgeClass(row.getLabel()) %>">
                            <%= HtmlUtil.statusLabel(row.getLabel()) %>
                        </span>
                        <strong style="margin-left: 6px;"><%= row.getQuantity() %> đơn</strong>
                    </div>
                    <span style="font-weight: 700;"><%= HtmlUtil.formatVnd(row.getRevenue()) %></span>
                </div>
                <div class="bar-track">
                    <div class="bar-fill bar-fill-gold" style="width: <%= pct %>%;"></div>
                </div>
            </div>
        <%     }
           } %>
    </div>
</div>

<div class="stats-two-col">
    <div class="card table-wrap">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 14px;">Top 5 Sản Phẩm Bán Chạy</h3>
        <table>
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Danh mục</th>
                    <th>Đã bán</th>
                    <th>Doanh thu</th>
                </tr>
            </thead>
            <tbody>
                <% if (topProducts == null || topProducts.isEmpty()) { %>
                    <tr><td colspan="4" style="text-align: center; color: var(--muted);">Chưa có dữ liệu bán hàng.</td></tr>
                <% } else {
                       for (StatRow row : topProducts) { %>
                    <tr>
                        <td><strong><%= HtmlUtil.escape(row.getLabel()) %></strong></td>
                        <td><%= HtmlUtil.escape(row.getSubLabel()) %></td>
                        <td><strong><%= row.getQuantity() %></strong></td>
                        <td class="price" style="font-size: 0.95rem;"><%= HtmlUtil.formatVnd(row.getRevenue()) %></td>
                    </tr>
                <%     }
                   } %>
            </tbody>
        </table>
    </div>

    <div class="card table-wrap">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 14px;">Doanh Thu Theo Ngày (<%= hasDateFilter ? "Theo khoảng lọc" : "14 ngày gần nhất" %>)</h3>
        <table>
            <thead>
                <tr>
                    <th>Ngày</th>
                    <th>Số đơn</th>
                    <th>Doanh thu</th>
                    <th style="width: 32%;">Biểu đồ</th>
                </tr>
            </thead>
            <tbody>
                <% if (dailyStats == null || dailyStats.isEmpty()) { %>
                    <tr><td colspan="4" style="text-align: center; color: var(--muted);">Chưa có đơn hàng trong khoảng thời gian đã chọn.</td></tr>
                <% } else {
                       for (StatRow row : dailyStats) {
                           int pct = (int) Math.round((row.getRevenue() * 100.0) / maxDailyRev); %>
                    <tr>
                        <td><strong><%= HtmlUtil.escape(row.getLabel()) %></strong></td>
                        <td><%= row.getQuantity() %></td>
                        <td class="price" style="font-size: 0.95rem;"><%= HtmlUtil.formatVnd(row.getRevenue()) %></td>
                        <td>
                            <div class="bar-track" style="margin-top: 0;">
                                <div class="bar-fill" style="width: <%= pct %>%;"></div>
                            </div>
                        </td>
                    </tr>
                <%     }
                   } %>
            </tbody>
        </table>
    </div>
</div>

<div class="card table-wrap">
    <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 14px;">Cảnh Báo Sắp Hết Hàng (Tồn kho &le; 5)</h3>
    <table>
        <thead>
            <tr>
                <th>Sản phẩm</th>
                <th>Màu / Size</th>
                <th>Tồn kho còn</th>
                <th>Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <% if (lowStock == null || lowStock.isEmpty()) { %>
                <tr><td colspan="4" style="text-align: center; color: var(--success);">Tất cả biến thể sản phẩm đều còn tồn kho an toàn (&gt; 5).</td></tr>
            <% } else {
                   for (StatRow row : lowStock) { %>
                <tr>
                    <td><strong><%= HtmlUtil.escape(row.getLabel()) %></strong></td>
                    <td><%= HtmlUtil.escape(row.getSubLabel()) %></td>
                    <td>
                        <span class="badge <%= row.getQuantity() == 0 ? "badge-cancelled" : "badge-pending" %>">
                            Còn <%= row.getQuantity() %>
                        </span>
                    </td>
                    <td>
                        <a href="<%= ctx %>/admin/products?editId=<%= row.getId() %>" class="btn btn-outline btn-sm">Nhập thêm kho</a>
                    </td>
                </tr>
            <%     }
               } %>
        </tbody>
    </table>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
