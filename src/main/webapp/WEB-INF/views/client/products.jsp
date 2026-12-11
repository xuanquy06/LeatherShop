<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="java.nio.charset.StandardCharsets" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Bộ Sưu Tập Đồ Da | LEATHER SHOP");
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
    if (keyword == null) keyword = "";
    if (selectedMat == null) selectedMat = "";
    if (sort == null || sort.isEmpty()) sort = "newest";

    String activeCatName = "Tất Cả Sản Phẩm";
    if (categories != null && selectedCat != null) {
        for (Category c : categories) {
            if (c.getId() == selectedCat) {
                activeCatName = c.getName();
                break;
            }
        }
    }

    String encKw = URLEncoder.encode(keyword, StandardCharsets.UTF_8);
    String encMat = URLEncoder.encode(selectedMat, StandardCharsets.UTF_8);
    String encSort = URLEncoder.encode(sort, StandardCharsets.UTF_8);
    boolean hasFilters = (selectedCat != null) || !keyword.isEmpty() || !selectedMat.isEmpty();
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<nav class="breadcrumb" aria-label="Breadcrumb">
    <a href="<%= ctx %>/home">Trang chủ</a>
    <span>/</span>
    <a href="<%= ctx %>/products">Bộ sưu tập</a>
    <% if (selectedCat != null) { %>
        <span>/</span>
        <strong style="color: var(--brand-navy);"><%= HtmlUtil.escape(activeCatName) %></strong>
    <% } %>
</nav>

<div class="xmas-page-banner">
    <span class="section-eyebrow">&#10022; Bộ Sưu Tập Đồ Da Mùa Giáng Sinh</span>
    <h1><%= HtmlUtil.escape(activeCatName) %></h1>
    <p>Chế tác từ da bò nguyên tấm tuyển chọn - món quà ấm áp, sang trọng và bền bỉ cho mùa lễ hội cuối năm.</p>
</div>

<div class="catalog-layout">
    <!-- Left Sticky Filter Sidebar -->
    <aside class="catalog-sidebar" aria-label="Bộ lọc sản phẩm">
        <div class="sidebar-heading">Bộ Lọc Sản Phẩm</div>

        <div class="sidebar-group">
            <div class="form-group" style="margin-bottom: 8px;">
                <label>Danh mục</label>
            </div>
            <ul class="sidebar-cat-list">
                <li>
                    <a href="<%= ctx %>/products?q=<%= encKw %>&amp;material=<%= encMat %>&amp;sort=<%= encSort %>" class="<%= selectedCat == null ? "active" : "" %>">
                        <span>Tất cả sản phẩm</span>
                    </a>
                </li>
                <% if (categories != null) {
                       for (Category c : categories) {
                           boolean active = selectedCat != null && selectedCat == c.getId(); %>
                    <li>
                        <a href="<%= ctx %>/products?category=<%= c.getId() %>&amp;q=<%= encKw %>&amp;material=<%= encMat %>&amp;sort=<%= encSort %>" class="<%= active ? "active" : "" %>">
                            <span><%= HtmlUtil.escape(c.getName()) %></span>
                        </a>
                    </li>
                <%     }
                   } %>
            </ul>
        </div>

        <form action="<%= ctx %>/products" method="get" class="form-stack">
            <% if (selectedCat != null) { %>
                <input type="hidden" name="category" value="<%= selectedCat %>">
            <% } %>
            <input type="hidden" name="sort" value="<%= HtmlUtil.escape(sort) %>">

            <div class="sidebar-group" style="margin-bottom: 0; padding-bottom: 0; border-bottom: none;">
                <div class="form-group" style="margin-bottom: 14px;">
                    <label for="q">Từ khóa</label>
                    <input type="text" id="q" name="q" value="<%= HtmlUtil.escape(keyword) %>" placeholder="Tên giày, túi, ví...">
                </div>

                <div class="form-group" style="margin-bottom: 16px;">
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

                <div style="display: grid; gap: 8px;">
                    <button type="submit" class="btn btn-primary" style="width: 100%;">Áp dụng bộ lọc</button>
                    <% if (hasFilters) { %>
                        <a href="<%= ctx %>/products" class="btn btn-outline btn-sm" style="width: 100%;">Xóa tất cả lọc</a>
                    <% } %>
                </div>
            </div>
        </form>
    </aside>

    <!-- Right Main Catalog Area -->
    <div>
        <div class="catalog-toolbar">
            <span class="catalog-count">
                Hiển thị <strong><%= products != null ? products.size() : 0 %></strong> sản phẩm
            </span>

            <form action="<%= ctx %>/products" method="get" style="display: flex; align-items: center; gap: 10px;">
                <% if (selectedCat != null) { %>
                    <input type="hidden" name="category" value="<%= selectedCat %>">
                <% } %>
                <% if (!keyword.isEmpty()) { %>
                    <input type="hidden" name="q" value="<%= HtmlUtil.escape(keyword) %>">
                <% } %>
                <% if (!selectedMat.isEmpty()) { %>
                    <input type="hidden" name="material" value="<%= HtmlUtil.escape(selectedMat) %>">
                <% } %>
                <label for="sort" style="font-size: 0.72rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.08em; color: var(--ink-muted); white-space: nowrap;">Sắp xếp:</label>
                <select id="sort" name="sort" onchange="submitPartialForm(this.form)" style="width: auto; min-width: 175px; padding: 8px 12px; font-size: 0.82rem;">
                    <option value="newest" <%= "newest".equals(sort) ? "selected" : "" %>>Mới nhất</option>
                    <option value="price_asc" <%= "price_asc".equals(sort) ? "selected" : "" %>>Giá: Thấp đến cao</option>
                    <option value="price_desc" <%= "price_desc".equals(sort) ? "selected" : "" %>>Giá: Cao đến thấp</option>
                </select>
            </form>
        </div>

        <% if (hasFilters) { %>
            <div class="active-filters" aria-label="Bộ lọc đang áp dụng">
                <% if (selectedCat != null) { %>
                    <a class="filter-tag" href="<%= ctx %>/products?q=<%= encKw %>&amp;material=<%= encMat %>&amp;sort=<%= encSort %>" title="Bỏ lọc danh mục">
                        Danh mục: <%= HtmlUtil.escape(activeCatName) %> &times;
                    </a>
                <% } %>
                <% if (!keyword.isEmpty()) { %>
                    <a class="filter-tag" href="<%= ctx %>/products?<%= selectedCat != null ? "category=" + selectedCat + "&amp;" : "" %>material=<%= encMat %>&amp;sort=<%= encSort %>" title="Bỏ lọc từ khóa">
                        Từ khóa: "<%= HtmlUtil.escape(keyword) %>" &times;
                    </a>
                <% } %>
                <% if (!selectedMat.isEmpty()) { %>
                    <a class="filter-tag" href="<%= ctx %>/products?<%= selectedCat != null ? "category=" + selectedCat + "&amp;" : "" %>q=<%= encKw %>&amp;sort=<%= encSort %>" title="Bỏ lọc chất liệu">
                        Chất liệu: <%= HtmlUtil.escape(selectedMat) %> &times;
                    </a>
                <% } %>
            </div>
        <% } %>

        <% if (products == null || products.isEmpty()) { %>
            <div class="card" style="text-align: center; padding: 56px 24px;">
                <h3 style="font-size: 1.15rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--brand-navy); margin-bottom: 8px;">Không tìm thấy sản phẩm phù hợp</h3>
                <p style="color: var(--ink-muted); margin-bottom: 20px;">Thử đổi từ khóa hoặc xóa bộ lọc để xem toàn bộ sản phẩm đồ da của Leather Shop.</p>
                <a href="<%= ctx %>/products" class="btn btn-primary">Xem toàn bộ sản phẩm</a>
            </div>
        <% } else { %>
            <div class="product-grid catalog-grid">
                <% for (Product p : products) {
                       String stockClass = p.getTotalStock() == 0 ? "out" : (p.getTotalStock() <= 5 ? "low" : "");
                       String stockText = p.getTotalStock() == 0 ? "Tạm hết" : (p.getTotalStock() <= 5 ? "Sắp hết (" + p.getTotalStock() + ")" : "Còn " + p.getTotalStock()); %>
                    <article class="product-card">
                        <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-thumb">
                            <img src="<%= ctx %>/<%= HtmlUtil.escape(p.getImageUrl()) %>" alt="<%= HtmlUtil.escape(p.getName()) %>" loading="lazy" decoding="async">
                            <span class="thumb-badge"><%= HtmlUtil.escape(p.getCategoryName()) %></span>
                            <span class="thumb-stock-pill <%= stockClass %>"><%= stockText %></span>
                            <span class="thumb-quickbar">Chọn màu &amp; size</span>
                        </a>
                        <div class="product-body">
                            <div class="product-meta"><%= HtmlUtil.escape(p.getMaterial()) %></div>
                            <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-title"><%= HtmlUtil.escape(p.getName()) %></a>
                            <div class="product-footer">
                                <span class="price"><%= HtmlUtil.formatVnd(p.getPrice()) %></span>
                                <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-detail-link">Chi tiết</a>
                            </div>
                        </div>
                    </article>
                <% } %>
            </div>
        <% } %>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
