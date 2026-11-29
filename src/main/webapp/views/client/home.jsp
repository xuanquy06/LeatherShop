<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Atelier Da - Đồ Da Thật Thủ Công");
    String ctx = request.getContextPath();
    @SuppressWarnings("unchecked")
    List<Category> categories = (List<Category>) request.getAttribute("CATEGORIES");
    @SuppressWarnings("unchecked")
    List<Product> featured = (List<Product>) request.getAttribute("FEATURED_PRODUCTS");
%>
<jsp:include page="/views/common/header.jsp" />

<section class="hero-editorial">
    <div>
        <span class="hero-tag">Bộ Sưu Tập Thu Đông · Da Bò Nguyên Tấm</span>
        <h1>Chế Tác Đồ Da Tinh Xảo Cho Phong Cách Quý Ông</h1>
        <p>Khám phá giày tây Oxford, Loafer khâu đế chắc chắn, cặp da công sở Full-Grain, ví Veg-Tan thủ công và thắt lưng da nguyên miếng bền bỉ theo năm tháng.</p>
        <div class="hero-actions">
            <a href="<%= ctx %>/products" class="btn btn-gold btn-lg">
                Khám phá bộ sưu tập
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/>
                </svg>
            </a>
            <a href="<%= ctx %>/products?category=1" class="btn btn-ghost-light btn-lg">Xem giày tây nam</a>
        </div>
        <div class="hero-metrics">
            <div class="hero-metric">
                <strong>100% Da Thật</strong>
                <span>Full-Grain &amp; Veg-Tan</span>
            </div>
            <div class="hero-metric">
                <strong>24 Tháng</strong>
                <span>Bảo hành bề mặt da</span>
            </div>
            <div class="hero-metric">
                <strong>Đổi Size 7 Ngày</strong>
                <span>Miễn phí toàn quốc</span>
            </div>
        </div>
    </div>

    <div class="hero-mosaic">
        <a href="<%= ctx %>/products?category=1" class="mosaic-tile tall">
            <img src="<%= ctx %>/assets/images/oxford.jpg" alt="Giày tây Oxford da thật">
            <span class="mosaic-caption">Giày Tây Thủ Công</span>
        </a>
        <a href="<%= ctx %>/products?category=2" class="mosaic-tile">
            <img src="<%= ctx %>/assets/images/briefcase.jpg" alt="Cặp da công sở">
            <span class="mosaic-caption">Cặp &amp; Túi Da</span>
        </a>
        <a href="<%= ctx %>/products?category=3" class="mosaic-tile">
            <img src="<%= ctx %>/assets/images/bifold-wallet.jpg" alt="Ví da thủ công">
            <span class="mosaic-caption">Ví &amp; Thắt Lưng</span>
        </a>
    </div>
</section>

<section>
    <div class="section-header">
        <div>
            <span class="section-eyebrow">Phân Loại Sản Phẩm</span>
            <h2>Danh Mục Đồ Da</h2>
        </div>
        <a href="<%= ctx %>/products" class="section-link">Xem tất cả sản phẩm →</a>
    </div>

    <div class="category-showcase">
        <% if (categories != null) {
               for (Category c : categories) {
                   String catImg = "assets/images/loafer.jpg";
                   if (c.getId() == 2) catImg = "assets/images/briefcase.jpg";
                   else if (c.getId() == 3) catImg = "assets/images/bifold-wallet.jpg";
                   else if (c.getId() == 4) catImg = "assets/images/belt.jpg"; %>
            <a class="cat-tile" href="<%= ctx %>/products?category=<%= c.getId() %>">
                <div class="cat-tile-img">
                    <img src="<%= ctx %>/<%= catImg %>" alt="<%= HtmlUtil.escape(c.getName()) %>">
                </div>
                <div class="cat-tile-body">
                    <h3><%= HtmlUtil.escape(c.getName()) %></h3>
                    <p><%= HtmlUtil.escape(c.getDescription()) %></p>
                </div>
            </a>
        <%     }
           } %>
    </div>
</section>

<section>
    <div class="section-header">
        <div>
            <span class="section-eyebrow">Tuyển Chọn Hàng Đầu</span>
            <h2>Sản Phẩm Nổi Bật</h2>
        </div>
        <a href="<%= ctx %>/products" class="section-link">Lọc theo chất liệu &amp; giá →</a>
    </div>

    <div class="product-grid">
        <% if (featured != null) {
               for (Product p : featured) {
                   String stockClass = p.getTotalStock() == 0 ? "out" : (p.getTotalStock() <= 5 ? "low" : "");
                   String stockText = p.getTotalStock() == 0 ? "Hết hàng" : ("Còn " + p.getTotalStock()); %>
            <article class="product-card">
                <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-thumb">
                    <img src="<%= ctx %>/<%= HtmlUtil.escape(p.getImageUrl()) %>" alt="<%= HtmlUtil.escape(p.getName()) %>">
                    <span class="thumb-badge"><%= HtmlUtil.escape(p.getCategoryName()) %></span>
                    <span class="thumb-stock-pill <%= stockClass %>"><%= stockText %></span>
                </a>
                <div class="product-body">
                    <div class="product-meta"><%= HtmlUtil.escape(p.getMaterial()) %></div>
                    <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-title"><%= HtmlUtil.escape(p.getName()) %></a>
                    <div class="product-material">Thiết kế chuẩn phom, chọn màu &amp; size trực tiếp</div>
                    <div class="product-footer">
                        <span class="price"><%= HtmlUtil.formatVnd(p.getPrice()) %></span>
                        <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="btn btn-primary btn-sm">Xem chi tiết</a>
                    </div>
                </div>
            </article>
        <%     }
           } %>
    </div>
</section>

<section class="pillars-grid">
    <div class="pillar-card">
        <div class="pillar-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
            </svg>
        </div>
        <h3>Da Thật Tuyển Chọn</h3>
        <p>Sử dụng da bò nguyên tấm Full-Grain, Veg-Tan và da sáp Crazy Horse, càng sử dụng bề mặt da càng lên nước bóng đẹp.</p>
    </div>
    <div class="pillar-card">
        <div class="pillar-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <circle cx="12" cy="8" r="7"/><polyline points="8.21 13.89 7 23 12 20 17 23 15.79 13.88"/>
            </svg>
        </div>
        <h3>Hoàn Thiện Thủ Công</h3>
        <p>Từng đường chỉ sáp, mép sơn cạnh và khóa đồng nguyên khối được kiểm tra kỹ lưỡng trước khi đóng gói giao khách.</p>
    </div>
    <div class="pillar-card">
        <div class="pillar-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <rect x="1" y="3" width="15" height="13"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/>
            </svg>
        </div>
        <h3>Giao Hàng Kiểm Tra COD</h3>
        <p>Khách hàng được kiểm tra đúng mẫu mã, màu sắc và size giày trước khi thanh toán tiền mặt khi nhận hàng.</p>
    </div>
</section>

<jsp:include page="/views/common/footer.jsp" />
