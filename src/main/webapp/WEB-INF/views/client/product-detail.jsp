<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Product" %>
<%@ page import="model.bean.ProductVariant" %>
<%@ page import="util.HtmlUtil" %>
<%
    Product product = (Product) request.getAttribute("PRODUCT");
    if (product == null) {
        response.sendRedirect(request.getContextPath() + "/products");
        return;
    }
    @SuppressWarnings("unchecked")
    List<Product> related = (List<Product>) request.getAttribute("RELATED_PRODUCTS");
    request.setAttribute("PAGE_TITLE", product.getName() + " | LEATHER SHOP");
    String ctx = request.getContextPath();
    List<ProductVariant> variants = product.getVariants();
    ProductVariant defaultVariant = null;
    if (variants != null && !variants.isEmpty()) {
        for (ProductVariant v : variants) {
            if (v.getStockQuantity() > 0) {
                defaultVariant = v;
                break;
            }
        }
        if (defaultVariant == null) {
            defaultVariant = variants.get(0);
        }
    }
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<nav class="breadcrumb" aria-label="Breadcrumb">
    <a href="<%= ctx %>/home">Trang chủ</a>
    <span>/</span>
    <a href="<%= ctx %>/products?category=<%= product.getCategoryId() %>"><%= HtmlUtil.escape(product.getCategoryName()) %></a>
    <span>/</span>
    <strong style="color: var(--brand-navy);"><%= HtmlUtil.escape(product.getName()) %></strong>
</nav>

<div class="detail-layout">
    <div class="detail-gallery">
        <div class="detail-image">
            <img src="<%= ctx %>/<%= HtmlUtil.escape(product.getImageUrl()) %>" alt="<%= HtmlUtil.escape(product.getName()) %>" fetchpriority="high">
        </div>
        <div class="detail-gallery-caption">
            <span>LEATHER SHOP HANDCRAFTED</span>
            <span><%= HtmlUtil.escape(product.getMaterial()) %></span>
        </div>
    </div>

    <div class="detail-info">
        <span class="section-eyebrow">LEATHER SHOP &middot; <%= HtmlUtil.escape(product.getCategoryName()) %></span>
        <h1><%= HtmlUtil.escape(product.getName()) %></h1>

        <div class="detail-tags">
            <span class="spec-chip">Chất liệu: <%= HtmlUtil.escape(product.getMaterial()) %></span>
            <span class="spec-chip">Tổng tồn kho: <%= product.getTotalStock() %> sản phẩm</span>
        </div>

        <div class="detail-price"><%= HtmlUtil.formatVnd(product.getPrice()) %></div>
        <p class="detail-desc"><%= HtmlUtil.escape(product.getDescription()) %></p>

        <form action="<%= ctx %>/cart" method="post" class="variant-box">
            <input type="hidden" name="action" value="add">
            <% if (variants == null || variants.isEmpty()) { %>
                <p class="stock-info out">Sản phẩm hiện chưa có biến thể để đặt mua.</p>
            <% } else { %>
                <input type="hidden" id="variantIdInput" name="variantId" value="<%= defaultVariant.getId() %>">

                <div class="form-group" style="margin-bottom: 18px;">
                    <label>Chọn màu sắc &amp; kích cỡ</label>
                    <div class="variant-pills">
                        <% for (ProductVariant v : variants) {
                               boolean isSel = defaultVariant != null && v.getId() == defaultVariant.getId();
                               boolean isOut = v.getStockQuantity() <= 0; %>
                            <button type="button"
                                    class="variant-pill <%= isSel ? "active" : "" %> <%= isOut ? "out" : "" %>"
                                    data-id="<%= v.getId() %>"
                                    data-stock="<%= v.getStockQuantity() %>"
                                    aria-pressed="<%= isSel ? "true" : "false" %>"
                                    onclick="selectVariantPill(this)">
                                <strong><%= HtmlUtil.escape(v.getColor()) %> &middot; <%= HtmlUtil.escape(v.getSize()) %></strong>
                                <span><%= isOut ? "Hết hàng" : ("Còn " + v.getStockQuantity()) %></span>
                            </button>
                        <% } %>
                    </div>
                </div>

                <div class="form-group">
                    <label for="qtyInput">Số lượng</label>
                    <div class="qty-stepper">
                        <button type="button" class="qty-btn" onclick="stepQty('qtyInput', -1)" aria-label="Giảm số lượng">&minus;</button>
                        <input type="number" id="qtyInput" name="quantity" value="1" min="1" max="99">
                        <button type="button" class="qty-btn" onclick="stepQty('qtyInput', 1)" aria-label="Tăng số lượng">+</button>
                    </div>
                </div>

                <div id="stockInfo" class="stock-info"></div>

                <div class="detail-actions" style="margin-top: 20px; display: grid; grid-template-columns: 1fr auto; gap: 10px;">
                    <button type="submit" id="addBtn" class="btn btn-primary btn-lg" style="width: 100%;">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/>
                        </svg>
                        Thêm vào giỏ hàng
                    </button>
                    <a href="<%= ctx %>/products" class="btn btn-outline btn-lg">Tiếp tục xem</a>
                </div>
            <% } %>
        </form>

        <div class="assurance-list">
            <div class="assurance-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                <span>100% Da thật tuyển chọn</span>
            </div>
            <div class="assurance-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="1" y="3" width="15" height="13"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>
                <span>Kiểm tra hàng khi nhận (COD)</span>
            </div>
            <div class="assurance-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
                <span>Theo dõi trạng thái đơn hàng</span>
            </div>
        </div>

        <div class="pdp-meta-panels">
            <details class="pdp-accordion" open>
                <summary>Chất liệu &amp; Hướng dẫn bảo quản da thật</summary>
                <div class="pdp-accordion-body">
                    Chế tác từ <strong><%= HtmlUtil.escape(product.getMaterial()) %></strong> tuyển chọn. Hạn chế ngâm nước mưa lâu; lau khô bằng khăn mềm và dưỡng xi sáp không màu định kỳ mỗi 2–3 tháng để bề mặt da luôn mềm và bóng đẹp tự nhiên.
                </div>
            </details>
            <details class="pdp-accordion">
                <summary>Đặt hàng &amp; Thanh toán COD</summary>
                <div class="pdp-accordion-body">
                    Đặt hàng trực tuyến nhanh chóng và thanh toán tiền mặt khi nhận hàng (COD). Quý khách được kiểm tra đúng mẫu mã, bề mặt da trước khi thanh toán và có thể theo dõi trạng thái xử lý trong mục Lịch sử đơn hàng.
                </div>
            </details>
        </div>
    </div>
</div>

<% if (related != null && !related.isEmpty()) { %>
    <section style="margin-top: 64px; padding-top: 44px; border-top: 1px solid var(--border-light);">
        <div class="section-header">
            <div>
                <span class="section-eyebrow">Gợi Ý Phối Đồ</span>
                <h2>Sản Phẩm Cùng Danh Mục</h2>
            </div>
            <a href="<%= ctx %>/products?category=<%= product.getCategoryId() %>" class="section-link">Xem tất cả &rarr;</a>
        </div>
        <div class="product-grid">
            <% for (Product rp : related) {
                   String rStockClass = rp.getTotalStock() == 0 ? "out" : (rp.getTotalStock() <= 5 ? "low" : "");
                   String rStockText = rp.getTotalStock() == 0 ? "Hết hàng" : (rp.getTotalStock() <= 5 ? "Sắp hết" : "Còn hàng"); %>
                <article class="product-card">
                    <a href="<%= ctx %>/product?id=<%= rp.getId() %>" class="product-thumb">
                        <img src="<%= ctx %>/<%= HtmlUtil.escape(rp.getImageUrl()) %>" alt="<%= HtmlUtil.escape(rp.getName()) %>" loading="lazy" decoding="async">
                        <span class="thumb-badge"><%= HtmlUtil.escape(rp.getCategoryName()) %></span>
                        <span class="thumb-stock-pill <%= rStockClass %>"><%= rStockText %></span>
                        <span class="thumb-quickbar">Xem chi tiết</span>
                    </a>
                    <div class="product-body">
                        <div class="product-meta"><%= HtmlUtil.escape(rp.getMaterial()) %></div>
                        <a href="<%= ctx %>/product?id=<%= rp.getId() %>" class="product-title"><%= HtmlUtil.escape(rp.getName()) %></a>
                        <div class="product-footer">
                            <span class="price"><%= HtmlUtil.formatVnd(rp.getPrice()) %></span>
                            <a href="<%= ctx %>/product?id=<%= rp.getId() %>" class="product-detail-link">Chi tiết</a>
                        </div>
                    </div>
                </article>
            <% } %>
        </div>
    </section>
<% } %>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
