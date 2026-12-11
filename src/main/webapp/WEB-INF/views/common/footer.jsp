<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.bean.User" %>
<%
    String ctx = request.getContextPath();
    boolean fullWidthPage = Boolean.TRUE.equals(request.getAttribute("FULL_WIDTH_PAGE"));
    User currentUser = (User) session.getAttribute("USER");
%>
<% if (!fullWidthPage) { %></div><% } %>
</main>

<footer class="site-footer">
    <div class="festive-trim" aria-hidden="true"></div>
    <div class="footer-top-strip">
        <div class="container footer-top-inner">
            <div class="footer-brand-block">
                <a href="<%= ctx %>/home" class="footer-wordmark">
                    <span>LEATHER SHOP</span>
                    <svg class="brand-xmas-tree" viewBox="0 0 24 24" aria-hidden="true">
                        <path d="M12 0.8L12.9 2.5L14.6 3.4L12.9 4.3L12 6L11.1 4.3L9.4 3.4L11.1 2.5Z" fill="#D9A45B"/>
                        <path d="M12 5.2L7.8 10.6H10L6.4 15H9L5 19.4H19L15 15H17.6L14 10.6H16.2Z" fill="#17593C"/>
                        <rect x="10.4" y="19.4" width="3.2" height="3.2" rx="0.5" fill="#8E4B26"/>
                        <circle cx="12" cy="9.2" r="0.95" fill="#F2C46D"/>
                        <circle cx="10.2" cy="13.5" r="1.05" fill="#B91C28"/>
                        <circle cx="14.2" cy="17" r="1.1" fill="#B91C28"/>
                        <circle cx="9.2" cy="17.4" r="0.95" fill="#F2C46D"/>
                    </svg>
                </a>
                <span class="footer-brand-divider" aria-hidden="true"></span>
                <span class="footer-tagline">Chế tác đồ da bò thật nguyên tấm</span>
            </div>
            <div class="footer-badges">
                <span class="footer-pill">&#10022; 100% Da Bò Thật</span>
                <span class="footer-pill">&#10022; Bảo Hành 24 Tháng</span>
                <span class="footer-pill">&#10022; Kiểm Tra Hàng COD</span>
            </div>
        </div>
    </div>

    <div class="footer-main">
        <div class="container">
            <div class="footer-grid">
            <div>
                <h4>Về Leather Shop</h4>
                <p class="footer-desc">
                    Chuyên chế tác và phân phối đồ da bò thật tuyển chọn dành cho phái mạnh: giày tây Goodyear, cặp công sở Full-Grain, ví khâu tay Veg-Tan và thắt lưng da nguyên miếng.
                </p>
                <div class="footer-meta-line"><strong>Cửa hàng:</strong> Đại học Bách Khoa Đà Nẵng</div>
                <div class="footer-meta-line"><strong>Mở cửa:</strong> 07:00 - 21:00 hằng ngày</div>
            </div>

            <div>
                <h4>Danh Mục Sản Phẩm</h4>
                <ul class="footer-links footer-links-2col">
                    <li><a href="<%= ctx %>/products?category=1">Giày da nam</a></li>
                    <li><a href="<%= ctx %>/products?category=2">Cặp da công sở</a></li>
                    <li><a href="<%= ctx %>/products?category=3">Túi đeo chéo nam</a></li>
                    <li><a href="<%= ctx %>/products?category=4">Ví da nam</a></li>
                    <li><a href="<%= ctx %>/products?category=5">Thắt lưng da</a></li>
                    <li><a href="<%= ctx %>/products?category=6">Balo da nam</a></li>
                    <li><a href="<%= ctx %>/products?category=7">Túi du lịch da</a></li>
                    <li><a href="<%= ctx %>/products?category=8">Phụ kiện đồ da</a></li>
                </ul>
            </div>

            <div>
                <h4>Tài Khoản Khách Hàng</h4>
                <ul class="footer-links">
                    <% if (currentUser != null) { %>
                        <li><a href="<%= ctx %>/profile">Thông tin tài khoản</a></li>
                        <li><a href="<%= ctx %>/cart">Giỏ hàng của bạn</a></li>
                        <li><a href="<%= ctx %>/orders">Lịch sử đơn hàng</a></li>
                        <% if (currentUser.isAdmin()) { %>
                            <li><a href="<%= ctx %>/admin">Trang quản trị</a></li>
                        <% } %>
                        <li><a href="<%= ctx %>/logout">Đăng xuất</a></li>
                    <% } else { %>
                        <li><a href="<%= ctx %>/login">Đăng nhập tài khoản</a></li>
                        <li><a href="<%= ctx %>/register">Đăng ký thành viên mới</a></li>
                        <li><a href="<%= ctx %>/cart">Giỏ hàng của bạn</a></li>
                        <li><a href="<%= ctx %>/orders">Lịch sử đơn hàng</a></li>
                    <% } %>
                </ul>
            </div>
            </div>
        </div>
    </div>

    <div class="footer-bottom-bar">
        <div class="container footer-bottom">
            <span>&copy; 2026 LEATHER SHOP. Chế tác từ da bò thật tuyển chọn.</span>
            <span>Website Kinh Doanh Đồ Da &middot; Java JSP/Servlet MVC</span>
        </div>
    </div>
</footer>
<script src="<%= ctx %>/assets/js/main.js?v=20261211t" defer></script>
</body>
</html>
