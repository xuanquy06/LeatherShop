<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Bộ sưu tập đồ da - Atelier Da");
    String ctx = request.getContextPath();
    @SuppressWarnings("unchecked")
    List<Category> categories = (List<Category>) request.getAttribute("CATEGORIES");
    @SuppressWarnings("unchecked")
    List<String> materials = (List<String>) request.getAttribute("MATERIALS");
    @SuppressWarnings("unchecked")
    List<Product> products = (List<Product>) request.getAttribute("PRODUCTS");
    Integer selectedCat = (Integer) request.getAttribute("SELECTED_CATEGORY");
    String keyword = (String) request.getAttribute("KEYWORD");
    String selectedMat = (String) request.getAttribute("SELECTED_MATERIAL");
    String sort = (String) request.getAttribute("SORT");
%>
<jsp:include page="/views/common/header.jsp" />

<div class="section-header">
    <div>
        <span class="section-eyebrow">Atelier Da Catalog</span>
        <h2>Bộ Sưu Tập Đồ Da</h2>
    </div>
    <span style="color: var(--muted); font-size: 0.92rem;">
        Hiển thị <strong><%= products != null ? products.size() : 0 %></strong> sản phẩm phù hợp
    </span>
</div>

<div class="pill-row">
    <a href="<%= ctx %>/products" class="filter-pill <%= selectedCat == null ? "active" : "" %>">Tất cả</a>
    <% if (categories != null) {
           for (Category c : categories) {
               boolean active = selectedCat != null && selectedCat == c.getId(); %>
        <a href="<%= ctx %>/products?category=<%= c.getId() %>" class="filter-pill <%= active ? "active" : "" %>">
            <%= HtmlUtil.escape(c.getName()) %>
        </a>
    <%     }
       } %>
</div>

<form class="filter-bar" action="<%= ctx %>/products" method="get">
    <div class="form-group">
        <label for="q">Tìm kiếm sản phẩm</label>
        <input type="text" id="q" name="q" value="<%= HtmlUtil.escape(keyword) %>" placeholder="Tên giày, túi, ví, chất liệu...">
    </div>
    <div class="form-group">
        <label for="category">Danh mục</label>
        <select id="category" name="category">
            <option value="">Tất cả danh mục</option>
            <% if (categories != null) {
                   for (Category c : categories) {
                       boolean sel = selectedCat != null && selectedCat == c.getId(); %>
                <option value="<%= c.getId() %>" <%= sel ? "selected" : "" %>><%= HtmlUtil.escape(c.getName()) %></option>
            <%     }
               } %>
        </select>
    </div>
    <div class="form-group">
        <label for="material">Chất liệu da</label>
        <select id="material" name="material">
            <option value="">Tất cả chất liệu</option>
            <% if (materials != null) {
                   for (String mat : materials) {
                       boolean sel = mat.equals(selectedMat); %>
                <option value="<%= HtmlUtil.escape(mat) %>" <%= sel ? "selected" : "" %>><%= HtmlUtil.escape(mat) %></option>
            <%     }
               } %>
        </select>
    </div>
    <div class="form-group">
        <label for="sort">Sắp xếp theo</label>
        <select id="sort" name="sort">
            <option value="newest" <%= "newest".equals(sort) ? "selected" : "" %>>Mới nhất</option>
            <option value="price_asc" <%= "price_asc".equals(sort) ? "selected" : "" %>>Giá tăng dần</option>
            <option value="price_desc" <%= "price_desc".equals(sort) ? "selected" : "" %>>Giá giảm dần</option>
        </select>
    </div>
    <div style="display: flex; gap: 8px;">
        <button type="submit" class="btn btn-primary">Áp dụng</button>
        <a href="<%= ctx %>/products" class="btn btn-outline">Đặt lại</a>
    </div>
</form>

<% if (products == null || products.isEmpty()) { %>
    <div class="card" style="text-align: center; padding: 48px 24px;">
        <h3 style="font-family: var(--font-serif); margin-bottom: 8px;">Không tìm thấy sản phẩm phù hợp</h3>
        <p style="color: var(--muted); margin-bottom: 18px;">Thử đổi từ khóa hoặc xóa bộ lọc để xem toàn bộ sản phẩm đồ da.</p>
        <a href="<%= ctx %>/products" class="btn btn-primary">Xem toàn bộ sản phẩm</a>
    </div>
<% } else { %>
    <div class="product-grid">
        <% for (Product p : products) {
               String stockClass = p.getTotalStock() == 0 ? "out" : (p.getTotalStock() <= 5 ? "low" : "");
               String stockText = p.getTotalStock() == 0 ? "Tạm hết" : ("Còn " + p.getTotalStock() + " sp"); %>
            <article class="product-card">
                <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-thumb">
                    <img src="<%= ctx %>/<%= HtmlUtil.escape(p.getImageUrl()) %>" alt="<%= HtmlUtil.escape(p.getName()) %>">
                    <span class="thumb-badge"><%= HtmlUtil.escape(p.getCategoryName()) %></span>
                    <span class="thumb-stock-pill <%= stockClass %>"><%= stockText %></span>
                </a>
                <div class="product-body">
                    <div class="product-meta"><%= HtmlUtil.escape(p.getMaterial()) %></div>
                    <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-title"><%= HtmlUtil.escape(p.getName()) %></a>
                    <div class="product-material">Nhiều phiên bản màu sắc &amp; kích cỡ</div>
                    <div class="product-footer">
                        <span class="price"><%= HtmlUtil.formatVnd(p.getPrice()) %></span>
                        <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="btn btn-primary btn-sm">Chọn size/màu</a>
                    </div>
                </div>
            </article>
        <% } %>
    </div>
<% } %>

<jsp:include page="/views/common/footer.jsp" />
