<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Product" %>
<%@ page import="model.bean.ProductVariant" %>
<%@ page import="util.HtmlUtil" %>
<%
    Product product = (Product) request.getAttribute("PRODUCT");
    request.setAttribute("PAGE_TITLE", product != null ? product.getName() + " - Atelier Da" : "Chi tiết sản phẩm");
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
<jsp:include page="/views/common/header.jsp" />

<nav class="breadcrumb">
    <a href="<%= ctx %>/home">Trang chủ</a>
    <span>/</span>
    <a href="<%= ctx %>/products?category=<%= product.getCategoryId() %>"><%= HtmlUtil.escape(product.getCategoryName()) %></a>
    <span>/</span>
    <strong style="color: var(--espresso);"><%= HtmlUtil.escape(product.getName()) %></strong>
</nav>

<div class="detail-layout">
    <div class="detail-image">
        <img src="<%= ctx %>/<%= HtmlUtil.escape(product.getImageUrl()) %>" alt="<%= HtmlUtil.escape(product.getName()) %>">
    </div>

    <div class="detail-info">
        <span class="section-eyebrow"><%= HtmlUtil.escape(product.getCategoryName()) %></span>
        <h1><%= HtmlUtil.escape(product.getName()) %></h1>

        <div class="detail-tags">
            <span class="spec-chip">Chất liệu: <%= HtmlUtil.escape(product.getMaterial()) %></span>
            <span class="spec-chip">Tổng tồn kho: <%= product.getTotalStock() %> sp</span>
        </div>

        <div class="detail-price"><%= HtmlUtil.formatVnd(product.getPrice()) %></div>
        <p style="color: var(--text-soft); line-height: 1.7;"><%= HtmlUtil.escape(product.getDescription()) %></p>

        <form action="<%= ctx %>/cart" method="post" class="variant-box">
            <input type="hidden" name="action" value="add">
            <% if (variants == null || variants.isEmpty()) { %>
                <p class="stock-info out">Sản phẩm hiện chưa có biến thể để đặt mua.</p>
            <% } else { %>
                <input type="hidden" id="variantIdInput" name="variantId" value="<%= defaultVariant.getId() %>">

                <div class="form-group" style="margin-bottom: 16px;">
                    <label>Chọn Màu sắc &amp; Kích cỡ</label>
                    <div class="variant-pills">
                        <% for (ProductVariant v : variants) {
                               boolean isSel = defaultVariant != null && v.getId() == defaultVariant.getId();
                               boolean isOut = v.getStockQuantity() <= 0; %>
                            <button type="button"
                                    class="variant-pill <%= isSel ? "active" : "" %> <%= isOut ? "out" : "" %>"
                                    data-id="<%= v.getId() %>"
                                    data-stock="<%= v.getStockQuantity() %>"
                                    onclick="selectVariantPill(this)">
                                <strong><%= HtmlUtil.escape(v.getColor()) %> · <%= HtmlUtil.escape(v.getSize()) %></strong>
                                <span><%= isOut ? "Hết hàng" : ("Còn " + v.getStockQuantity()) %></span>
                            </button>
                        <% } %>
                    </div>
                </div>

                <div class="form-group">
                    <label for="qtyInput">Số lượng đặt mua</label>
                    <div class="qty-stepper">
                        <button type="button" class="qty-btn" onclick="stepQty('qtyInput', -1)">−</button>
                        <input type="number" id="qtyInput" name="quantity" value="1" min="1" max="99">
                        <button type="button" class="qty-btn" onclick="stepQty('qtyInput', 1)">+</button>
                    </div>
                </div>

                <div id="stockInfo" class="stock-info"></div>

                <div style="margin-top: 18px; display: flex; gap: 12px; flex-wrap: wrap;">
                    <button type="submit" id="addBtn" class="btn btn-primary btn-lg">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/>
                        </svg>
                        Thêm vào giỏ hàng
                    </button>
                    <a href="<%= ctx %>/products" class="btn btn-outline btn-lg">Xem thêm sản phẩm</a>
                </div>
            <% } %>
        </form>

        <div class="assurance-list">
            <div class="assurance-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                <span>Da thật 100% kiểm định</span>
            </div>
            <div class="assurance-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="23 4 23 10 17 10"/><path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/></svg>
                <span>Đổi size trong 7 ngày</span>
            </div>
            <div class="assurance-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
                <span>Bảo hành keo chỉ 24T</span>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", function () {
    var activePill = document.querySelector(".variant-pill.active");
    if (activePill && typeof selectVariantPill === "function") {
        selectVariantPill(activePill);
    }
});
</script>

<jsp:include page="/views/common/footer.jsp" />
