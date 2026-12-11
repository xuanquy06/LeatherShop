<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ page import="model.bean.User" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "LEATHER SHOP | Bộ Sưu Tập Đồ Da Mùa Giáng Sinh");
    request.setAttribute("FULL_WIDTH_PAGE", Boolean.TRUE);
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("USER");
    @SuppressWarnings("unchecked")
    List<Category> categories = (List<Category>) request.getAttribute("CATEGORIES");
    @SuppressWarnings("unchecked")
    List<Product> featured = (List<Product>) request.getAttribute("FEATURED_PRODUCTS");
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<!-- Festive Quick Sub-Navigation Strip -->
<div class="subnav-strip">
    <div class="container subnav-inner">
        <div class="subnav-tagline">
            <span class="subnav-dot" aria-hidden="true"></span>
            <span>MÙA GIÁNG SINH ẤM ÁP &middot; QUÀ TẶNG ĐỒ DA BÒ THẬT NGUYÊN TẤM</span>
        </div>
        <div class="subnav-pills">
            <a href="<%= ctx %>/products">Tất cả</a>
            <a href="<%= ctx %>/products?category=1">Giày da</a>
            <a href="<%= ctx %>/products?category=2">Cặp công sở</a>
            <a href="<%= ctx %>/products?category=3">Túi đeo chéo</a>
            <a href="<%= ctx %>/products?category=4">Ví da</a>
            <a href="<%= ctx %>/products?category=5">Thắt lưng</a>
            <a href="<%= ctx %>/products?category=6">Balo da</a>
            <a href="<%= ctx %>/products?category=7">Túi du lịch</a>
            <a href="<%= ctx %>/products?category=8">Phụ kiện da</a>
        </div>
    </div>
</div>

<!-- Full-Bleed Christmas Hero Campaign Slider + Gentle Snowfall -->
<section class="hero-carousel" aria-label="Chiến dịch Giáng sinh nổi bật" tabindex="0">
    <canvas id="heroSnowCanvas" class="snow-canvas" aria-hidden="true"></canvas>

    <div class="hero-slides">
        <div class="hero-slide active">
            <img src="<%= ctx %>/assets/images/xmas-hero-shoes.jpg" alt="Giày da nam mùa Giáng sinh Leather Shop" class="hero-slide-bg" fetchpriority="high">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Mùa Giáng Sinh - Giày Da Nam</span>
                    <h1>PHONG THÁI QUÝ ÔNG ĐÊM LỄ HỘI</h1>
                    <p>Giày da bò thủ công đánh màu patina ấm áp, phom ôm chân êm ái giúp bạn tự tin trong mọi buổi tiệc cuối năm.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=1" class="btn btn-primary btn-lg">Xem giày da nam</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-briefcase.jpg" alt="Cặp da công sở mùa Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Quà Tặng Giáng Sinh - Cặp Da Công Sở</span>
                    <h2>CẶP DA THỦ CÔNG ĐẲNG CẤP DOANH NHÂN</h2>
                    <p>Chế tác từ da bò nguyên tấm bền bỉ, ngăn chứa laptop gọn gàng - lựa chọn chỉn chu cho công việc và gặp gỡ đối tác.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=2" class="btn btn-primary btn-lg">Xem cặp da công sở</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-crossbody.jpg" alt="Túi đeo chéo nam mùa Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Dạo Phố Mùa Đông - Túi Đeo Chéo Nam</span>
                    <h2>TÚI ĐEO CHÉO DA BÒ GỌN NHẸ</h2>
                    <p>Thiết kế ôm gọn năng động với bề mặt da thật mềm mịn, khóa kim loại chắc chắn đồng hành cùng những buổi dạo phố Giáng sinh.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=3" class="btn btn-primary btn-lg">Xem túi đeo chéo</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-wallet.jpg" alt="Ví da nam quà tặng Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Quà Tặng Ấm Áp - Ví Da Nam</span>
                    <h2>VÍ DA BÒ TINH TẾ CHO MÙA GIÁNG SINH</h2>
                    <p>Đường may chỉ sáp sắc nét, nhiều ngăn thẻ và tiền mặt tiện lợi - món quà nhỏ gọn nhưng đầy ý nghĩa dịp lễ cuối năm.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=4" class="btn btn-primary btn-lg">Xem ví da nam</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-belt.jpg" alt="Thắt lưng da nam mùa Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Điểm Nhấn Lễ Hội - Thắt Lưng Da</span>
                    <h2>THẮT LƯNG DA NGUYÊN MIẾNG KHÓA ĐỒNG</h2>
                    <p>Bản dây da bò chọn lọc kết hợp mặt khóa sang trọng, hoàn thiện phong thái lịch lãm trong những ngày đông cuối năm.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=5" class="btn btn-primary btn-lg">Xem thắt lưng da</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-backpack.jpg" alt="Balo da nam mùa Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Đồng Hành Mùa Lễ - Balo Da Nam</span>
                    <h2>BALO DA BÒ PHOM ĐỨNG HIỆN ĐẠI</h2>
                    <p>Không gian rộng rãi đựng vừa laptop và vật dụng cá nhân, bề mặt da hạt chống trầy giúp giữ phom đẹp suốt cả năm.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=6" class="btn btn-primary btn-lg">Xem balo da nam</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-travel.jpg" alt="Túi du lịch da mùa Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Chuyến Đi Cuối Năm - Túi Du Lịch Da</span>
                    <h2>TÚI DU LỊCH DA THẬT CHO KỲ NGHỈ LỄ</h2>
                    <p>Sức chứa thoải mái, quai xách và dây đeo vai chắc chắn - sẵn sàng cùng bạn trên mọi hành trình nghỉ dưỡng dịp Giáng sinh.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=7" class="btn btn-primary btn-lg">Xem túi du lịch da</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="hero-slide">
            <img src="<%= ctx %>/assets/images/xmas-hero-accessories.jpg" alt="Phụ kiện đồ da mùa Giáng sinh Leather Shop" class="hero-slide-bg" loading="lazy" decoding="async">
            <div class="hero-slide-scrim" aria-hidden="true"></div>
            <div class="container">
                <div class="hero-slide-content">
                    <span class="hero-kicker">Chế Tác Tỉ Mỉ - Phụ Kiện Đồ Da</span>
                    <h2>PHỤ KIỆN DA KHÂU TAY ĐẬM CHẤT RIÊNG</h2>
                    <p>Từ dây đồng hồ da khâu chỉ nổi đến móc khóa da thật - những chi tiết nhỏ làm nổi bật gu thẩm mỹ trong mùa lễ hội.</p>
                    <div class="hero-actions">
                        <a href="<%= ctx %>/products?category=8" class="btn btn-primary btn-lg">Xem phụ kiện đồ da</a>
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
        <button type="button" class="hero-dot active" onclick="goHeroSlide(0)" aria-label="Giày da nam" aria-selected="true"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(1)" aria-label="Cặp da công sở" aria-selected="false"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(2)" aria-label="Túi đeo chéo nam" aria-selected="false"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(3)" aria-label="Ví da nam" aria-selected="false"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(4)" aria-label="Thắt lưng da" aria-selected="false"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(5)" aria-label="Balo da nam" aria-selected="false"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(6)" aria-label="Túi du lịch da" aria-selected="false"></button>
        <button type="button" class="hero-dot" onclick="goHeroSlide(7)" aria-label="Phụ kiện đồ da" aria-selected="false"></button>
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
                       String catImg = (c.getImageUrl() != null && !c.getImageUrl().isEmpty())
                               ? c.getImageUrl()
                               : "assets/images/products/sp-1.webp"; %>
                <a class="cat-tile" href="<%= ctx %>/products?category=<%= c.getId() %>">
                    <div class="cat-tile-img">
                        <img src="<%= ctx %>/<%= HtmlUtil.escape(catImg) %>" alt="<%= HtmlUtil.escape(c.getName()) %>" loading="lazy" decoding="async">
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
                <img src="<%= ctx %>/assets/images/products/sp-9.webp" alt="Bộ sưu tập giày da nam Leather Shop" loading="lazy" decoding="async">
                <div class="lookbook-overlay">
                    <span class="lookbook-eyebrow">Giày Da Mùa Lễ Hội</span>
                    <h3>Giày Tây &amp; Boots Da Thật</h3>
                    <p>Loafer cổ điển, Oxford Cap-Toe và Chelsea Boot da lộn - ấm áp, chuẩn phom cho những buổi tiệc cuối năm.</p>
                    <span class="btn btn-white btn-sm">Khám phá giày nam</span>
                </div>
            </a>

            <a href="<%= ctx %>/products?category=2" class="lookbook-card">
                <img src="<%= ctx %>/assets/images/products/sp-3.webp" alt="Túi xách và cặp công sở da bò thật" loading="lazy" decoding="async">
                <div class="lookbook-overlay">
                    <span class="lookbook-eyebrow">Quà Tặng Tinh Tế</span>
                    <h3>Túi Xách &amp; Cặp Công Sở</h3>
                    <p>Cặp laptop Full-Grain, cặp doanh nhân khóa số và túi đeo chéo da bò sáp Crazy Horse bền bỉ mỗi ngày.</p>
                    <span class="btn btn-white btn-sm">Khám phá túi xách</span>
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
                <p>Đa dạng chất liệu Full-Grain, Veg-Tan, Saffiano, da sáp Crazy Horse và da lộn tuyển chọn.</p>
            </div>
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                    </svg>
                </div>
                <h3>Đủ Màu &amp; Kích Cỡ</h3>
                <p>Chọn nhanh màu sắc, kích cỡ và kiểm tra số lượng tồn kho thực tế của từng phiên bản.</p>
            </div>
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <rect x="1" y="3" width="15" height="13"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/>
                    </svg>
                </div>
                <h3>Thanh Toán COD Tiện Lợi</h3>
                <p>Đặt hàng nhanh chóng, hỗ trợ mở hộp kiểm tra sản phẩm trước khi thanh toán khi nhận hàng.</p>
            </div>
            <div class="pillar-card">
                <div class="pillar-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/>
                    </svg>
                </div>
                <h3>Theo Dõi Đơn Hàng Trực Tuyến</h3>
                <p>Tra cứu chi tiết sản phẩm đã mua và trạng thái xử lý đơn hàng mọi lúc trong tài khoản.</p>
            </div>
        </div>
    </div>
</section>

<!-- Customer Membership CTA -->
<section class="club-banner">
    <div class="container club-banner-inner">
        <% if (currentUser != null) { %>
            <div>
                <span class="section-eyebrow">&#10022; Thành Viên Leather Shop</span>
                <h2>Xin Chào, <%= HtmlUtil.escape(currentUser.getFullName()) %></h2>
                <p>Quản lý giỏ hàng và theo dõi tiến độ giao hàng các đơn đồ da của bạn trực tiếp trên hệ thống.</p>
            </div>
            <div style="display: flex; gap: 12px; flex-wrap: wrap;">
                <a href="<%= ctx %>/profile" class="btn btn-outline btn-lg">Tài khoản</a>
                <a href="<%= ctx %>/orders" class="btn btn-primary btn-lg">Lịch sử đơn hàng</a>
                <a href="<%= ctx %>/cart" class="btn btn-outline btn-lg">Giỏ hàng</a>
                <% if (currentUser.isAdmin()) { %>
                    <a href="<%= ctx %>/admin" class="btn btn-pine btn-lg">Trang quản trị</a>
                <% } %>
            </div>
        <% } else { %>
            <div>
                <span class="section-eyebrow">&#10022; Ưu Đãi Mùa Lễ Hội</span>
                <h2>Tài Khoản Thành Viên Leather Shop</h2>
                <p>Đăng ký tài khoản để lưu địa chỉ nhận hàng mặc định, đặt mua nhanh chóng và theo dõi lịch sử đơn hàng trực tuyến.</p>
            </div>
            <div style="display: flex; gap: 12px; flex-wrap: wrap;">
                <a href="<%= ctx %>/register" class="btn btn-primary btn-lg">Đăng ký tài khoản</a>
                <a href="<%= ctx %>/login" class="btn btn-outline btn-lg">Đăng nhập</a>
            </div>
        <% } %>
    </div>
</section>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
