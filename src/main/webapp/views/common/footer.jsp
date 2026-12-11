<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String ctx = request.getContextPath();
    boolean fullWidthPage = Boolean.TRUE.equals(request.getAttribute("FULL_WIDTH_PAGE"));
%>
<% if (!fullWidthPage) { %></div><% } %>
</main>

<footer class="site-footer">
    <div class="festive-trim" aria-hidden="true"></div>
    <div class="footer-top-strip">
        <div class="container footer-top-inner">
            <div class="footer-brand-block">
                <a href="<%= ctx %>/home" class="footer-wordmark">LEATHER SHOP</a>
                <span class="footer-brand-divider" aria-hidden="true"></span>
                <span class="footer-tagline">Quà tặng đồ da bò thật mùa Giáng sinh</span>
            </div>
            <div class="footer-badges">
                <span class="footer-pill festive">&#10022; Holiday Edition</span>
                <span class="footer-pill">100% Da Thật</span>
                <span class="footer-pill">Kiểm Tra Hàng COD</span>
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
                <div class="footer-meta-line"><strong>Mở cửa:</strong> 07:00 – 21:00 hằng ngày</div>
            </div>

            <div>
                <h4>Danh Mục Sản Phẩm</h4>
                <ul class="footer-links">
                    <li><a href="<%= ctx %>/products">Tất cả sản phẩm</a></li>
                    <li><a href="<%= ctx %>/products?category=1">Giày da nam</a></li>
                    <li><a href="<%= ctx %>/products?category=2">Túi xách &amp; Cặp công sở</a></li>
                    <li><a href="<%= ctx %>/products?category=3">Ví da thủ công</a></li>
                    <li><a href="<%= ctx %>/products?category=4">Thắt lưng da nguyên tấm</a></li>
                </ul>
            </div>

            <div>
                <h4>Chính Sách &amp; Dịch Vụ</h4>
                <ul class="footer-links">
                    <li><a href="<%= ctx %>/products">Tra cứu chất liệu &amp; kích cỡ</a></li>
                    <li><a href="<%= ctx %>/cart">Giao hàng &amp; Thanh toán COD</a></li>
                    <li><a href="<%= ctx %>/orders">Theo dõi trạng thái đơn hàng</a></li>
                    <li><span>Đổi size miễn phí trong 7 ngày</span></li>
                    <li><span>Bảo hành bề mặt da 24 tháng</span></li>
                </ul>
            </div>

            <div>
                <h4>Tài Khoản Khách Hàng</h4>
                <ul class="footer-links">
                    <li><a href="<%= ctx %>/login">Đăng nhập tài khoản</a></li>
                    <li><a href="<%= ctx %>/register">Đăng ký thành viên mới</a></li>
                    <li><a href="<%= ctx %>/cart">Giỏ hàng của bạn</a></li>
                    <li><a href="<%= ctx %>/orders">Lịch sử mua hàng</a></li>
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
<script src="<%= ctx %>/assets/js/main.js" defer></script>
</body>
</html>
