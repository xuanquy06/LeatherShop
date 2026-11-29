<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String ctx = request.getContextPath();
%>
</div>
</main>
<footer class="site-footer">
    <div class="container">
        <div class="footer-grid">
            <div>
                <h4>ATELIER DA</h4>
                <p style="line-height: 1.7; max-width: 380px;">
                    Thương hiệu đồ da thủ công dành cho quý ông hiện đại: giày tây Goodyear, cặp da công sở, ví khâu tay Veg-Tan và thắt lưng da bò nguyên miếng.
                </p>
            </div>
            <div>
                <h4>Danh Mục Nổi Bật</h4>
                <ul class="footer-links">
                    <li><a href="<%= ctx %>/products?category=1">Giày da nam</a></li>
                    <li><a href="<%= ctx %>/products?category=2">Túi xách &amp; Cặp công sở</a></li>
                    <li><a href="<%= ctx %>/products?category=3">Ví da thủ công</a></li>
                    <li><a href="<%= ctx %>/products?category=4">Thắt lưng da nguyên tấm</a></li>
                </ul>
            </div>
            <div>
                <h4>Dịch Vụ &amp; Hỗ Trợ</h4>
                <ul class="footer-links">
                    <li><a href="<%= ctx %>/products">Tra cứu sản phẩm &amp; size</a></li>
                    <li><a href="<%= ctx %>/cart">Giỏ hàng &amp; thanh toán COD</a></li>
                    <li><a href="<%= ctx %>/orders">Theo dõi đơn hàng</a></li>
                    <li><span>Hotline: 1900 6868 (08:00 – 21:00)</span></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <span>&copy; 2026 Atelier Da. Chế tác từ da thật tuyển chọn.</span>
            <span>Đồ án Website Kinh Doanh Đồ Da · Java JSP/Servlet MVC</span>
        </div>
    </div>
</footer>
<script src="<%= ctx %>/assets/js/main.js"></script>
</body>
</html>
