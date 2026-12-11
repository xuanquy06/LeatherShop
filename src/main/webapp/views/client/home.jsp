<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "LEATHER SHOP | Bộ Sưu Tập Đồ Da Mùa Giáng Sinh");
    request.setAttribute("FULL_WIDTH_PAGE", Boolean.TRUE);
    String ctx = request.getContextPath();
    @SuppressWarnings("unchecked")
    List<Category> categories = (List<Category>) request.getAttribute("CATEGORIES");
    @SuppressWarnings("unchecked")
    List<Product> featured = (List<Product>) request.getAttribute("FEATURED_PRODUCTS");
%>
<jsp:include page="/views/common/header.jsp" />

<!-- Festive Quick Sub-Navigation Strip -->
<div class="subnav-strip">
    <div class="container subnav-inner">
        <div class="subnav-tagline">
            <span class="subnav-dot" aria-hidden="true"></span>
            <span>MÙA GIÁNG SINH ẤM ÁP &middot; QUÀ TẶNG ĐỒ DA BÒ THẬT NGUYÊN TẤM</span>
        </div>
        <div class="subnav-pills">
            <a href="<%= ctx %>/products?sort=newest">Quà tặng mùa lễ</a>
            <a href="<%= ctx %>/products?category=1">Giày tây nam</a>
            <a href="<%= ctx %>/products?category=2">Cặp &amp; Túi công sở</a>
            <a href="<%= ctx %>/products?category=3">Ví da thủ công</a>
            <a href="<%= ctx %>/products?category=4">Thắt lưng da</a>
        </div>
    </div>
</div>

<!-- Full-Bleed Christmas Hero Campaign Slider + Gentle Snowfall -->
<section class="hero-carousel" aria-label="Chiến dịch Giáng sinh nổi bật" tabindex="0">
    <canvas id="heroSnowCanvas" class="snow-canvas" aria-hidden="true"></canvas>

    <div class="hero-slides">
        <div class="hero-slide active">
            <img src="<%= ctx %>/assets/images/xmas-hero-1.jpg" alt="Bộ sưu tập Giáng sinh Leather Shop" class="hero-slide-bg" fetchpriority="high">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Bộ Sưu Tập Giáng Sinh &amp; Năm Mới</span>
                    <h1>MÙA LỄ HỘI ĐỒ DA THỦ CÔNG</h1>
                    <p>Trao gửi dấu ấn ấm áp mùa Giáng sinh với giày tây Oxford, Loafer khâu đế chuẩn phom và cặp da công sở Full-Grain chế tác từ da bò thật tuyển chọn.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products" class="btn btn-white btn-lg">Khám phá quà tặng</a>
                        <a href="<%= ctx %>/products?category=1" class="btn btn-ghost-light btn-lg">Xem giày da nam</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-2.jpg" alt="Hộp quà ví da và thắt lưng Giáng sinh" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Holiday Gift Edition</span>
                    <h2>HỘP QUÀ PHỤ KIỆN DA SANG TRỌNG</h2>
                    <p>Ví da Veg-Tan khâu chỉ sáp thủ công và thắt lưng da bò nguyên miếng khóa đồng — món quà tinh tế đồng hành bền bỉ cùng năm mới.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=3" class="btn btn-white btn-lg">Chọn ví da tặng quà</a>
                        <a href="<%= ctx %>/products?category=4" class="btn btn-ghost-light btn-lg">Xem thắt lưng da</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <button type="button" class="hero-nav-btn hero-nav-prev" onclick="moveHeroSlide(-1)" aria-label="Banner trước">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="20" height="20">
            <polyline points="15 18 9 12 15 6"/>
        </svg>
    </button>
    <button type="button" class="hero-nav-btn hero-nav-next" onclick="moveHeroSlide(1)" aria-label="Banner tiếp theo">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="20" height="20">
            <polyline points="9 18 15 12 9 6"/>
        </svg>
    </button>

    <div class="hero-dots" role="tablist" aria-label="Chọn banner">
        <button type="button" class="hero-dot active" onclick="goHeroSlide(0)" aria-label="Slide 1" aria-selected="true"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(1)" aria-label="Slide 2" aria-selected="false"></button>
    </div>
</section>

<!-- Quick Category Grid -->
<section class="section-block">
    <div class="container">
        <div class="section-header">
            <div>
                <span class="section-eyebrow">&#10022; Gợi Ý Quà Tặng Mùa Lễ</span>
                <h2>Danh Mục Đồ Da</h2>
            </div>
            <a href="<%= ctx %>/products" class="section-link">Xem tất cả sản phẩm &rarr;</a>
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
                        <img src="<%= ctx %>/<%= catImg %>" alt="<%= HtmlUtil.escape(c.getName()) %>" loading="lazy" decoding="async">
                    </div>
                    <div class="cat-tile-body">
                        <h3><%= HtmlUtil.escape(c.getName()) %></h3>
                        <p><%= HtmlUtil.escape(c.getDescription()) %></p>
                        <span class="cat-tile-cta">Khám phá ngay &rarr;</span>
                    </div>
                </a>
            <%     }
               } %>
        </div>
    </div>
</section>

<!-- Featured Products Grid -->
<section class="section-block-gray">
    <div class="container">
        <div class="section-header">
            <div>
                <span class="section-eyebrow">&#10022; Tuyển Chọn Mùa Giáng Sinh</span>
                <h2>Sản Phẩm Nổi Bật</h2>
            </div>
            <a href="<%= ctx %>/products" class="section-link">Lọc theo chất liệu &amp; giá &rarr;</a>
        </div>

        <div class="product-grid">
            <% if (featured != null) {
                   for (Product p : featured) {
                       String stockClass = p.getTotalStock() == 0 ? "out" : (p.getTotalStock() <= 5 ? "low" : "");
                       String stockText = p.getTotalStock() == 0 ? "Hết hàng" : (p.getTotalStock() <= 5 ? "Sắp hết" : "Còn hàng"); %>
                <article class="product-card">
                    <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-thumb">
                        <img src="<%= ctx %>/<%= HtmlUtil.escape(p.getImageUrl()) %>" alt="<%= HtmlUtil.escape(p.getName()) %>" loading="lazy" decoding="async">
                        <span class="thumb-badge"><%= HtmlUtil.escape(p.getCategoryName()) %></span>
                        <span class="thumb-stock-pill <%= stockClass %>"><%= stockText %></span>
                        <span class="thumb-quickbar">Xem chi tiết &amp; chọn size</span>
                    </a>
                    <div class="product-body">
                        <div class="product-meta"><%= HtmlUtil.escape(p.getMaterial()) %></div>
                        <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-title"><%= HtmlUtil.escape(p.getName()) %></a>
                        <div class="product-footer">
                            <span class="price"><%= HtmlUtil.formatVnd(p.getPrice()) %></span>
                            <a href="<%= ctx %>/product?id=<%= p.getId() %>" class="product-detail-link">Mua ngay</a>
                        </div>
                    </div>
                </article>
            <%     }
               } %>
        </div>

        <div style="text-align: center; margin-top: 40px;">
            <a href="<%= ctx %>/products" class="btn btn-pine btn-lg">Xem toàn bộ bộ sưu tập</a>
        </div>
    </div>
</section>

<!-- Editorial Lookbook Split -->
<section class="section-block">
    <div class="container">
        <div class="section-header centered">
            <span class="section-eyebrow">&#10022; Phong Cách Mùa Đông</span>
            <h2>Dấu Ấn Quý Ông Lịch Lãm</h2>
        </div>

        <div class="lookbook-grid">
            <a href="<%= ctx %>/products?category=1" class="lookbook-card">
                <img src="<%= ctx %>/assets/images/chelsea-boot.jpg" alt="Bộ sưu tập giày da nam Leather Shop" loading="lazy" decoding="async">
                <div class="lookbook-overlay">
                    <span class="lookbook-eyebrow">Giày Da Mùa Lễ Hội</span>
                    <h3>Giày Tây &amp; Boots Da Thật</h3>
                    <p>Loafer cổ điển, Oxford Cap-Toe và Chelsea Boot da lộn — ấm áp, chuẩn phom cho những buổi tiệc cuối năm.</p>
                    <span class="btn btn-white btn-sm">Khám phá giày nam</span>
                </div>
            </a>

            <a href="<%= ctx %>/products?category=2" class="lookbook-card">
                <img src="<%= ctx %>/assets/images/crossbody.jpg" alt="Túi xách và phụ kiện da bò thật" loading="lazy" decoding="async">
                <div class="lookbook-overlay">
                    <span class="lookbook-eyebrow">Quà Tặng Tinh Tế</span>
                    <h3>Túi Xách, Ví &amp; Thắt Lưng</h3>
                    <p>Cặp laptop Full-Grain, túi đeo chéo da sáp Crazy Horse và phụ kiện khâu tay bền bỉ theo năm tháng.</p>
                    <span class="btn btn-white btn-sm">Khám phá phụ kiện</span>
                </div>
            </a>
        </div>
    </div>
</section>

<!-- Christmas Pine & Golden Bokeh Background Promise Strip -->
<section class="navy-statement">
    <div class="container">
        <div class="pillars-grid">
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                    </svg>
                </div>
                <h3>100% Da Bò Thật</h3>
                <p>Da bò nguyên tấm Full-Grain, Veg-Tan và da sáp tuyển chọn, càng dùng càng lên nước bóng tự nhiên.</p>
            </div>
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <rect x="1" y="3" width="15" height="13"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/>
                    </svg>
                </div>
                <h3>Miễn Phí Giao Hàng</h3>
                <p>Miễn phí vận chuyển toàn quốc cho đơn từ 1.000.000 đ. Hỗ trợ kiểm tra hàng trước khi thanh toán COD.</p>
            </div>
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <polyline points="23 4 23 10 17 10"/><path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/>
                    </svg>
                </div>
                <h3>Đổi Size Trong 7 Ngày</h3>
                <p>An tâm chọn quà Giáng sinh với chính sách đổi kích cỡ và màu sắc linh hoạt trong vòng 7 ngày.</p>
            </div>
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <circle cx="12" cy="8" r="7"/><polyline points="8.21 13.89 7 23 12 20 17 23 15.79 13.88"/>
                    </svg>
                </div>
                <h3>Bảo Hành 24 Tháng</h3>
                <p>Cam kết bảo hành keo chỉ, khóa kim loại và bảo dưỡng bề mặt da định kỳ tại hệ thống Leather Shop.</p>
            </div>
        </div>
    </div>
</section>

<!-- Customer Membership CTA -->
<section class="club-banner">
    <div class="container club-banner-inner">
        <div>
            <span class="section-eyebrow">&#10022; Ưu Đãi Mùa Lễ Hội</span>
            <h2>Tài Khoản Thành Viên Leather Shop</h2>
            <p>Đăng ký tài khoản để lưu địa chỉ nhận quà mặc định, đặt mua nhanh chóng và tra cứu lịch sử bảo hành đồ da.</p>
        </div>
        <div style="display: flex; gap: 12px; flex-wrap: wrap;">
            <a href="<%= ctx %>/register" class="btn btn-primary btn-lg">Đăng ký tài khoản</a>
            <a href="<%= ctx %>/login" class="btn btn-outline btn-lg">Đăng nhập</a>
        </div>
    </div>
</section>

<jsp:include page="/views/common/footer.jsp" />
